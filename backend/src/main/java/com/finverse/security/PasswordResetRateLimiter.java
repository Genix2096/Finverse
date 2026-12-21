package com.finverse.security;

import com.finverse.exception.RateLimitExceededException;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.util.Locale;

/** Stops anyone from flooding an inbox with password reset emails. */
@Component
public class PasswordResetRateLimiter {

    private static final Duration WINDOW = Duration.ofHours(1);

    private final RateLimiter perEmail = new RateLimiter(3, WINDOW);
    private final RateLimiter perIp    = new RateLimiter(20, WINDOW);

    /** Counts every request, so the answer does not show whether the address has an account. */
    public void check(String email, String ip) {
        long wait = perIp.tryAcquire(ip);
        if (wait == 0) wait = perEmail.tryAcquire(email.trim().toLowerCase(Locale.ROOT));
        if (wait > 0) {
            long minutes = (wait + 59) / 60;
            throw new RateLimitExceededException(
                "Too many password reset requests. Please try again in " + minutes
                    + (minutes == 1 ? " minute." : " minutes."), wait);
        }
    }
}
