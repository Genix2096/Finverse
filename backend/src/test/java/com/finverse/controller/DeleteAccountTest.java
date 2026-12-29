package com.finverse.controller;

import com.finverse.config.AuthCookieProperties;
import com.finverse.config.JwtConfig;
import com.finverse.config.LoginRateLimitProperties;
import com.finverse.dto.DeleteAccountRequest;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.exception.RateLimitExceededException;
import com.finverse.security.ClientIpResolver;
import com.finverse.security.LoginRateLimiter;
import com.finverse.security.SessionCookie;
import com.finverse.service.AccountDeletionMailer;
import com.finverse.service.AccountDeletionService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;

class DeleteAccountTest {

    private final AccountDeletionService  deletion = mock(AccountDeletionService.class);
    private final AccountDeletionMailer   mailer   = mock(AccountDeletionMailer.class);
    private final User                    user     = User.builder().email("user@example.com").build();
    private final MockHttpServletResponse response = new MockHttpServletResponse();

    private UserController controller;

    @BeforeEach
    void setUp() {
        LoginRateLimitProperties limits = new LoginRateLimitProperties();
        limits.setMaxFailuresPerAccount(2);
        controller = new UserController(null, null, deletion, mailer, new LoginRateLimiter(limits),
            new ClientIpResolver(""), new SessionCookie(new AuthCookieProperties(), new JwtConfig()));
        doThrow(new FinVerseException("no", HttpStatus.UNAUTHORIZED)).when(deletion).request(user, "wrong");
    }

    private void delete(String password) {
        DeleteAccountRequest request = new DeleteAccountRequest();
        request.setPassword(password);
        controller.deleteAccount(user, request, new MockHttpServletRequest(), response);
    }

    @Test
    void success_removesTheLoginCookie_andEmailsTheOwner() {
        delete("right");
        verify(mailer).send(user);
        assertThat(response.getCookie(SessionCookie.NAME).getMaxAge()).isZero();
    }

    /** 401 would make the website sign the user out. */
    @Test
    void wrongPassword_is400_andGuessingIsLimited() {
        for (int i = 0; i < 2; i++) {
            assertThatThrownBy(() -> delete("wrong"))
                .isInstanceOf(FinVerseException.class)
                .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST);
        }
        assertThatThrownBy(() -> delete("right")).isInstanceOf(RateLimitExceededException.class);
        assertThat(response.getCookie(SessionCookie.NAME)).isNull();
        verifyNoInteractions(mailer);
    }
}
