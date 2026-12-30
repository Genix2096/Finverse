package com.finverse.security;

import com.finverse.exception.RateLimitExceededException;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class CommunityRateLimiterTest {

    private final CommunityRateLimiter limiter = new CommunityRateLimiter();
    private final UUID                 user    = UUID.randomUUID();

    @Test
    void discussions_areLimitedPerUserAndDay() {
        for (int i = 0; i < CommunityRateLimiter.MAX_POSTS_PER_DAY; i++) limiter.acquirePost(user);

        assertThatThrownBy(() -> limiter.acquirePost(user))
            .isInstanceOf(RateLimitExceededException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.TOO_MANY_REQUESTS)
            .hasMessage("You can start 5 discussions a day. Please try again in 24 hours.");
        assertThatCode(() -> limiter.acquirePost(UUID.randomUUID())).doesNotThrowAnyException();
    }

    @Test
    void replies_haveALimitOfTheirOwn() {
        for (int i = 0; i < CommunityRateLimiter.MAX_POSTS_PER_DAY; i++) limiter.acquirePost(user);
        for (int i = 0; i < CommunityRateLimiter.MAX_REPLIES_PER_DAY; i++) limiter.acquireReply(user);

        assertThatThrownBy(() -> limiter.acquireReply(user))
            .isInstanceOf(RateLimitExceededException.class)
            .hasMessageStartingWith("You can write 30 replies a day.");
    }
}
