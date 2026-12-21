package com.finverse.config;

import com.finverse.controller.HealthController;
import com.finverse.controller.QuizController;
import com.finverse.entity.User;
import com.finverse.exception.GlobalExceptionHandler;
import com.finverse.security.JwtAuthFilter;
import com.finverse.security.SecurityErrorHandler;
import com.finverse.service.JwtService;
import com.finverse.service.QuizService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpHeaders;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.test.context.junit.jupiter.web.SpringJUnitWebConfig;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;

import static org.mockito.Mockito.mock;
import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Runs requests through the real security filter chain, without a database. */
@SpringJUnitWebConfig(SecurityConfigTest.TestApp.class)
class SecurityConfigTest {

    private static final User USER = User.builder()
        .email("user@example.com").password("x").role(User.Role.USER).build();

    @Autowired WebApplicationContext context;
    @Autowired JwtService jwtService;
    @Autowired JwtConfig jwtConfig;

    private MockMvc mvc;

    @BeforeEach
    void setUp() {
        jwtConfig.setExpirationMs(60_000);
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
    }

    private String bearer() {
        return "Bearer " + jwtService.generateAccessToken(USER);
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
        mvc.perform(get("/private").header("Authorization", bearer())).andExpect(status().isUnauthorized());
        mvc.perform(get("/private").header("Authorization", "Bearer nonsense")).andExpect(status().isUnauthorized());
    }

    @Test
    void validToken_isAccepted() throws Exception {
        mvc.perform(get("/private").header("Authorization", bearer()))
            .andExpect(status().isOk()).andExpect(content().string("private"));
    }

    @Test
    void signedInWithoutPermission_isStill403() throws Exception {
        mvc.perform(get("/admin").header("Authorization", bearer()))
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
        mvc.perform(get("/quizzes").header("Authorization", bearer())).andExpect(status().isOk());
    }

    @Test
    void healthCheck_isPublic() throws Exception {
        mvc.perform(get("/health")).andExpect(status().isOk()).andExpect(jsonPath("$.data.status").value("UP"));
    }

    @Test
    void quizHistory_needsALogin() throws Exception {
        mvc.perform(get("/quizzes/results")).andExpect(status().isUnauthorized());
        mvc.perform(get("/quizzes/results").header("Authorization", bearer())).andExpect(status().isOk());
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

        @GetMapping("/admin")
        @PreAuthorize("hasRole('ADMIN')")
        String admin() { return "admin"; }

        @GetMapping("/news/bookmarks")
        @PreAuthorize("isAuthenticated()")
        String bookmarks() { return "bookmarks"; }
    }
}
