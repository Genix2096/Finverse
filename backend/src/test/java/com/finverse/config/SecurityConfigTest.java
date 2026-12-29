package com.finverse.config;

import com.finverse.controller.AuthController;
import com.finverse.controller.HealthController;
import com.finverse.controller.QuizController;
import com.finverse.dto.AuthResponse;
import com.finverse.entity.User;
import com.finverse.exception.GlobalExceptionHandler;
import com.finverse.repository.UserSessionRepository;
import com.finverse.security.ClientIpResolver;
import com.finverse.security.JwtAuthFilter;
import com.finverse.security.LoginRateLimiter;
import com.finverse.security.PasswordResetRateLimiter;
import com.finverse.security.SecurityErrorHandler;
import com.finverse.security.SessionCookie;
import com.finverse.service.AuthService;
import com.finverse.service.JwtService;
import com.finverse.service.PasswordResetService;
import com.finverse.service.QuizService;
import com.finverse.service.SessionService;
import jakarta.servlet.http.Cookie;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;
import org.springframework.dao.DataAccessResourceFailureException;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.test.context.junit.jupiter.web.SpringJUnitWebConfig;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;

import java.util.UUID;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.reset;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.cookie;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Runs requests through the real security filter chain, without a database. */
@SpringJUnitWebConfig(SecurityConfigTest.TestApp.class)
class SecurityConfigTest {

    private static final User USER = User.builder()
        .email("user@example.com").password("x").role(User.Role.USER).build();
    private static final UUID SESSION_ID = UUID.randomUUID();

    static {
        USER.setId(UUID.randomUUID());
    }

    @Autowired WebApplicationContext context;
    @Autowired JwtService jwtService;
    @Autowired JwtConfig jwtConfig;
    @Autowired UserSessionRepository sessions;
    @Autowired AuthService authService;
    @Autowired PasswordResetService passwordResets;

    private MockMvc mvc;

    @BeforeEach
    void setUp() {
        jwtConfig.setExpirationMs(60_000);
        reset(sessions, authService);
        sessionIsActive(true);
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
    }

    private Cookie login() {
        return new Cookie(SessionCookie.NAME, jwtService.generateAccessToken(USER, SESSION_ID));
    }

    /** The same steps the website takes: fetch the cookie, then send its value back in a header. */
    private Cookie csrfCookie() throws Exception {
        return mvc.perform(get("/auth/csrf"))
            .andExpect(status().isNoContent())
            .andExpect(cookie().httpOnly("XSRF-TOKEN", false))
            .andExpect(cookie().secure("XSRF-TOKEN", true))
            .andExpect(cookie().path("XSRF-TOKEN", "/"))
            .andReturn().getResponse().getCookie("XSRF-TOKEN");
    }

    private void sessionIsActive(boolean active) {
        when(sessions.existsByIdAndUserIdAndExpiresAtAfter(eq(SESSION_ID), eq(USER.getId()), any())).thenReturn(active);
    }

    @Test
    void missingToken_is401WithTheUsualBody() throws Exception {
        mvc.perform(get("/private"))
            .andExpect(status().isUnauthorized())
            .andExpect(header().string(HttpHeaders.WWW_AUTHENTICATE, "Bearer"))
            .andExpect(jsonPath("$.success").value(false))
            .andExpect(jsonPath("$.message").value("Please log in to continue."));
    }

    @Test
    void expiredOrInvalidToken_is401() throws Exception {
        jwtConfig.setExpirationMs(-1_000);
        mvc.perform(get("/private").cookie(login())).andExpect(status().isUnauthorized());
        mvc.perform(get("/private").cookie(new Cookie(SessionCookie.NAME, "nonsense"))).andExpect(status().isUnauthorized());
    }

    @Test
    void validToken_isAccepted() throws Exception {
        mvc.perform(get("/private").cookie(login()))
            .andExpect(status().isOk()).andExpect(content().string("private"));
    }

    @Test
    void signedInWithoutPermission_isStill403() throws Exception {
        mvc.perform(get("/admin").cookie(login()))
            .andExpect(status().isForbidden())
            .andExpect(jsonPath("$.message").value("Access denied."));
    }

    @Test
    void signedOutOnAMethodSecuredPublicPath_is401() throws Exception {
        mvc.perform(get("/news/bookmarks")).andExpect(status().isUnauthorized());
    }

    @Test
    void publicPath_staysOpen_evenWithAnExpiredToken() throws Exception {
        jwtConfig.setExpirationMs(-1_000);
        mvc.perform(get("/quizzes")).andExpect(status().isOk());
        mvc.perform(get("/quizzes").cookie(login())).andExpect(status().isOk());
    }

    @Test
    void healthCheck_isPublic() throws Exception {
        mvc.perform(get("/health")).andExpect(status().isOk()).andExpect(jsonPath("$.data.status").value("UP"));
    }

    @Test
    void quizHistory_needsALogin() throws Exception {
        mvc.perform(get("/quizzes/results")).andExpect(status().isUnauthorized());
        mvc.perform(get("/quizzes/results").cookie(login())).andExpect(status().isOk());
    }

    @Test
    void tokenInAHeader_isNoLongerAccepted() throws Exception {
        mvc.perform(get("/private").header("Authorization", "Bearer " + login().getValue()))
            .andExpect(status().isUnauthorized());
    }

    @Test
    void loggedOutToken_is401AndItsCookieIsRemoved() throws Exception {
        sessionIsActive(false);
        mvc.perform(get("/private").cookie(login()))
            .andExpect(status().isUnauthorized())
            .andExpect(cookie().maxAge(SessionCookie.NAME, 0));
    }

    @Test
    void databaseFailure_doesNotSignTheUserOut() throws Exception {
        when(sessions.existsByIdAndUserIdAndExpiresAtAfter(any(), any(), any()))
            .thenThrow(new DataAccessResourceFailureException("down"));
        mvc.perform(get("/private").cookie(login()))
            .andExpect(status().isInternalServerError())
            .andExpect(cookie().doesNotExist(SessionCookie.NAME));
    }

    @Test
    void login_putsTheTokenInASafeCookieOnly() throws Exception {
        when(authService.login(any())).thenReturn(AuthResponse.builder().token("secret-token").build());

        Cookie csrf = csrfCookie();
        mvc.perform(post("/auth/login").cookie(csrf).header("X-XSRF-TOKEN", csrf.getValue()).contentType(MediaType.APPLICATION_JSON)
                .content("{\"email\":\"user@example.com\",\"password\":\"password1\"}"))
            .andExpect(status().isOk())
            .andExpect(cookie().value(SessionCookie.NAME, "secret-token"))
            .andExpect(cookie().httpOnly(SessionCookie.NAME, true))
            .andExpect(cookie().secure(SessionCookie.NAME, true))
            .andExpect(cookie().attribute(SessionCookie.NAME, "SameSite", "Lax"))
            .andExpect(content().string(not(containsString("secret-token"))));
    }

    @Test
    void logout_endsTheSessionAndRemovesTheCookie() throws Exception {
        Cookie login = login();
        Cookie csrf = csrfCookie();
        mvc.perform(post("/auth/logout").cookie(login, csrf).header("X-XSRF-TOKEN", csrf.getValue()))
            .andExpect(status().isOk())
            .andExpect(cookie().maxAge(SessionCookie.NAME, 0));
        verify(authService).logout(login.getValue());
    }

    @Test
    void changeWithoutACsrfToken_is403_not401() throws Exception {
        mvc.perform(post("/private").cookie(login()))
            .andExpect(status().isForbidden())
            .andExpect(jsonPath("$.message").value(containsString("refresh the page")))
            .andExpect(cookie().doesNotExist(SessionCookie.NAME));
    }

    @Test
    void changeWithTheCsrfCookieValue_isAccepted() throws Exception {
        Cookie csrf = csrfCookie();

        mvc.perform(post("/private").cookie(login(), csrf).header("X-XSRF-TOKEN", csrf.getValue()))
            .andExpect(status().isOk());
        mvc.perform(post("/private").cookie(login(), csrf).header("X-XSRF-TOKEN", "wrong"))
            .andExpect(status().isForbidden());
    }

    @Test
    void passwordReset_worksSignedOut_andSignsThisBrowserOut() throws Exception {
        when(passwordResets.reset("t", "new-password")).thenReturn("user@example.com");
        Cookie csrf = csrfCookie();

        mvc.perform(post("/auth/reset-password").cookie(csrf).header("X-XSRF-TOKEN", csrf.getValue())
                .contentType(MediaType.APPLICATION_JSON).content("{\"token\":\"t\",\"password\":\"new-password\"}"))
            .andExpect(status().isOk())
            .andExpect(cookie().maxAge(SessionCookie.NAME, 0));
    }

    @Test
    void passwordResetRequests_areLimitedPerAddress() throws Exception {
        Cookie csrf = csrfCookie();
        for (int i = 1; i <= 4; i++) {
            mvc.perform(post("/auth/forgot-password").cookie(csrf).header("X-XSRF-TOKEN", csrf.getValue())
                    .contentType(MediaType.APPLICATION_JSON).content("{\"email\":\"flood@example.com\"}"))
                .andExpect(status().is(i <= 3 ? 200 : 429));
        }
    }

    @Test
    void profilesAndOtherPeoplesPosts_needALogin() throws Exception {
        for (String url : new String[] {"/users/me/profile", "/users/me/profile/progress",
                "/users/me/username-availability?username=asha", "/community/users/" + USER.getId() + "/posts"}) {
            mvc.perform(get(url)).andExpect(status().isUnauthorized());
        }
    }

    @Test
    void apiDocs_areNotPublicByDefault() throws Exception {
        mvc.perform(get("/v3/api-docs")).andExpect(status().isUnauthorized());
        mvc.perform(get("/swagger-ui/index.html")).andExpect(status().isUnauthorized());
    }

    @Configuration
    @EnableWebMvc
    @Import({
        SecurityConfig.class, CorsConfig.class, JwtService.class, JwtAuthFilter.class,
        SecurityErrorHandler.class, GlobalExceptionHandler.class, TestController.class,
        SessionService.class, SessionCookie.class, AuthCookieProperties.class, AuthController.class,
        ClientIpResolver.class, LoginRateLimiter.class, LoginRateLimitProperties.class,
        PasswordResetRateLimiter.class,
        HealthController.class, QuizController.class
    })
    static class TestApp {
        @Bean
        JwtConfig jwtConfig() {
            JwtConfig config = new JwtConfig();
            config.setSecret("unit-test-secret-key-must-be-at-least-256-bits-long");
            return config;
        }

        @Bean
        UserSessionRepository userSessionRepository() {
            return mock(UserSessionRepository.class);
        }

        @Bean
        AuthService authService() {
            return mock(AuthService.class);
        }

        @Bean
        PasswordResetService passwordResetService() {
            return mock(PasswordResetService.class);
        }

        @Bean
        QuizService quizService() {
            return mock(QuizService.class);
        }

        @Bean
        UserDetailsService userDetailsService() {
            return email -> USER;
        }
    }

    @RestController
    static class TestController {
        @GetMapping("/private") String privatePage() { return "private"; }

        @PostMapping("/private") String change() { return "changed"; }

        @GetMapping("/admin")
        @PreAuthorize("hasRole('ADMIN')")
        String admin() { return "admin"; }

        @GetMapping("/news/bookmarks")
        @PreAuthorize("isAuthenticated()")
        String bookmarks() { return "bookmarks"; }
    }
}
