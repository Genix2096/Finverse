package com.finverse.security;

import com.finverse.config.AiChatRateLimitProperties;
import com.finverse.exception.RateLimitExceededException;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;

import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class AiChatRateLimiterTest {

    private static final UUID USER = UUID.randomUUID();

    private final AtomicLong now = new AtomicLong();

    private AiChatRateLimiter limiter(int perMinute, int perDay) {
        AiChatRateLimitProperties props = new AiChatRateLimitProperties();
        props.setMaxPerMinute(perMinute);
        props.setMaxPerDay(perDay);
        return new AiChatRateLimiter(props, now::get);
    }

    @Test
    void limitsEachUserPerMinute() {
        AiChatRateLimiter limiter = limiter(2, 100);
        limiter.acquire(USER);
        limiter.acquire(USER);

        assertThatThrownBy(() -> limiter.acquire(USER))
            .isInstanceOf(RateLimitExceededException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.TOO_MANY_REQUESTS)
            .hasFieldOrPropertyWithValue("retryAfterSeconds", 60L)
            .hasMessageContaining("60 seconds");
        assertThatCode(() -> limiter.acquire(UUID.randomUUID())).doesNotThrowAnyException();

        now.addAndGet(60_000);
        assertThatCode(() -> limiter.acquire(USER)).doesNotThrowAnyException();
    }

    @Test
    void limitsEachUserPerDay_withoutCountingMessagesRefusedByTheMinuteLimit() {
        AiChatRateLimiter limiter = limiter(1, 2);
        limiter.acquire(USER);
        for (int i = 0; i < 5; i++) {
            assertThatThrownBy(() -> limiter.acquire(USER)).hasMessageContaining("too quickly");
        }

        now.addAndGet(60_000);
        limiter.acquire(USER);

        now.addAndGet(60_000);
        assertThatThrownBy(() -> limiter.acquire(USER)).hasMessageContaining("today's AI Tutor limit");

        now.addAndGet(24 * 3_600_000L);
        assertThatCode(() -> limiter.acquire(USER)).doesNotThrowAnyException();
    }
}
