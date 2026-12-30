package com.finverse.security;

import com.finverse.exception.RateLimitExceededException;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.util.UUID;

/** Limits how much one user can post in the forum per day, against spam and collecting XP. */
@Component
public class CommunityRateLimiter {

    static final int MAX_POSTS_PER_DAY   = 5;
    static final int MAX_REPLIES_PER_DAY = 30;

    private final RateLimiter posts   = new RateLimiter(MAX_POSTS_PER_DAY, Duration.ofDays(1));
    private final RateLimiter replies = new RateLimiter(MAX_REPLIES_PER_DAY, Duration.ofDays(1));

    /** Counts one new discussion, or throws if the user has reached the limit. */
    public void acquirePost(UUID userId) {
        acquire(posts, userId, "You can start " + MAX_POSTS_PER_DAY + " discussions a day.");
    }

    /** Counts one new reply, or throws if the user has reached the limit. */
    public void acquireReply(UUID userId) {
        acquire(replies, userId, "You can write " + MAX_REPLIES_PER_DAY + " replies a day.");
    }

    private void acquire(RateLimiter limiter, UUID userId, String rule) {
        long seconds = limiter.tryAcquire(userId.toString());
        if (seconds == 0) return;
        long hours = (seconds + 3599) / 3600;
        throw new RateLimitExceededException(
            rule + " Please try again in " + hours + (hours == 1 ? " hour." : " hours."), seconds);
    }
}
