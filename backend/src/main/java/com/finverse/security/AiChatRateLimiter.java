package com.finverse.security;

import com.finverse.config.AiChatRateLimitProperties;
import com.finverse.exception.RateLimitExceededException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.util.UUID;
import java.util.function.LongSupplier;

/** Limits AI Tutor messages per user, per minute and per day. */
@Component
public class AiChatRateLimiter {

    private final RateLimiter perMinute;
    private final RateLimiter perDay;

    @Autowired
    public AiChatRateLimiter(AiChatRateLimitProperties props) {
        this(props, System::currentTimeMillis);
    }

    AiChatRateLimiter(AiChatRateLimitProperties props, LongSupplier clock) {
        this.perMinute = new RateLimiter(props.getMaxPerMinute(), Duration.ofMinutes(1), clock);
        this.perDay    = new RateLimiter(props.getMaxPerDay(), Duration.ofDays(1), clock);
    }

    /** Counts one message, or throws if the user has reached a limit. */
    public void acquire(UUID userId) {
        String key = userId.toString();

        // Minute first: a message refused here must not use up the daily allowance
        long seconds = perMinute.tryAcquire(key);
        if (seconds > 0) {
            throw new RateLimitExceededException(
                "You're sending messages too quickly. Please try again in " + seconds
                    + (seconds == 1 ? " second." : " seconds."),
                seconds);
        }

        seconds = perDay.tryAcquire(key);
        if (seconds > 0) {
            long hours = (seconds + 3599) / 3600;
            throw new RateLimitExceededException(
                "You've reached today's AI Tutor limit. Please try again in " + hours
                    + (hours == 1 ? " hour." : " hours."),
                seconds);
        }
    }
}
