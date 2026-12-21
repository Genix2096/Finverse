package com.finverse.security;

import com.finverse.config.LoginRateLimitProperties;
import com.finverse.exception.FinVerseException;
import com.finverse.exception.RateLimitExceededException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.function.Supplier;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class LoginRateLimiterTest {

    private static final Supplier<String> OK = () -> "token";
    private static final Supplier<String> WRONG = () -> {
        throw FinVerseException.unauthorized("Invalid email or password.");
    };

    private LoginRateLimiter limiter;

    @BeforeEach
    void setUp() {
        LoginRateLimitProperties props = new LoginRateLimitProperties();
        props.setMaxFailuresPerAccount(3);
        props.setMaxFailuresPerIp(5);
        limiter = new LoginRateLimiter(props);
    }

    private void fail(String email, String ip, int times) {
        for (int i = 0; i < times; i++) {
            assertThatThrownBy(() -> limiter.attempt(email, ip, WRONG))
                .isInstanceOf(FinVerseException.class)
                .isNotInstanceOf(RateLimitExceededException.class);
        }
    }

    @Test
    void blocksAnAccount_fromAnyAddress_whateverTheEmailCase() {
        fail("a@example.com", "10.0.0.1", 3);
        assertThatThrownBy(() -> limiter.attempt(" A@Example.com ", "10.0.0.2", OK))
            .isInstanceOf(RateLimitExceededException.class)
            .hasMessageContaining("Too many login attempts");
        assertThat(limiter.attempt("b@example.com", "10.0.0.1", OK)).isEqualTo("token");
    }

    @Test
    void blocksAnAddress_acrossAccounts() {
        for (int i = 0; i < 5; i++) fail("user" + i + "@example.com", "10.0.0.1", 1);
        assertThatThrownBy(() -> limiter.attempt("new@example.com", "10.0.0.1", OK))
            .isInstanceOf(RateLimitExceededException.class);
        assertThat(limiter.attempt("new@example.com", "10.0.0.2", OK)).isEqualTo("token");
    }

    @Test
    void successClearsTheAccount_butNotTheAddress() {
        fail("a@example.com", "10.0.0.1", 2);
        limiter.attempt("a@example.com", "10.0.0.1", OK);
        fail("a@example.com", "10.0.0.1", 3);
        assertThatThrownBy(() -> limiter.attempt("b@example.com", "10.0.0.1", OK))
            .isInstanceOf(RateLimitExceededException.class);
    }

    @Test
    void successesAndServerErrorsAreNotCounted() {
        for (int i = 0; i < 20; i++) {
            limiter.attempt("a@example.com", "10.0.0.1", OK);
            assertThatThrownBy(() -> limiter.attempt("a@example.com", "10.0.0.1", () -> {
                throw new IllegalStateException("database down");
            })).isInstanceOf(IllegalStateException.class);
        }
        assertThat(limiter.attempt("a@example.com", "10.0.0.1", OK)).isEqualTo("token");
    }
}
