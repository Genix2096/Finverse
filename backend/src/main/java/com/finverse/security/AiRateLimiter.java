package com.finverse.security;

import com.finverse.config.AiRateLimitProperties;
import com.finverse.exception.RateLimitExceededException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.util.UUID;
import java.util.function.LongSupplier;

/**
 * Limits AI requests per user, per minute and per day.
 *
 * <p>AI Tutor messages, news analyses and finance agent runs share one allowance,
 * because they are all billed to the same AI account.
 */
@Component
public class AiRateLimiter {

    private final RateLimiter perMinute;
    private final RateLimiter perDay;

    @Autowired
    public AiRateLimiter(AiRateLimitProperties props) {
        this(props, System::currentTimeMillis);
    }

    AiRateLimiter(AiRateLimitProperties props, LongSupplier clock) {
        this.perMinute = new RateLimiter(props.getMaxPerMinute(), Duration.ofMinutes(1), clock);
        this.perDay    = new RateLimiter(props.getMaxPerDay(), Duration.ofDays(1), clock);
    }

    /** Counts one AI request, or throws if the user has reached a limit. */
    public void acquire(UUID userId) {
        String key = userId.toString();

        // Minute first: a request refused here must not use up the daily allowance
        long seconds = perMinute.tryAcquire(key);
        if (seconds > 0) {
            throw new RateLimitExceededException(
                "You're using AI features too quickly. Please try again in " + seconds
                    + (seconds == 1 ? " second." : " seconds."),
                seconds);
        }

        seconds = perDay.tryAcquire(key);
        if (seconds > 0) {
            long hours = (seconds + 3599) / 3600;
            throw new RateLimitExceededException(
                "You've reached today's limit for AI features. Please try again in " + hours
                    + (hours == 1 ? " hour." : " hours."),
                seconds);
        }
    }
}
