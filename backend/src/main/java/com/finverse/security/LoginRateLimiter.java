package com.finverse.security;

import com.finverse.config.LoginRateLimitProperties;
import com.finverse.exception.FinVerseException;
import com.finverse.exception.RateLimitExceededException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;

import java.util.Locale;
import java.util.function.Supplier;

/** Limits failed logins per account and per IP address. */
@Component
public class LoginRateLimiter {

    private final RateLimiter perAccount;
    private final RateLimiter perIp;

    public LoginRateLimiter(LoginRateLimitProperties props) {
        this.perAccount = new RateLimiter(props.getMaxFailuresPerAccount(), props.getWindow());
        this.perIp      = new RateLimiter(props.getMaxFailuresPerIp(), props.getWindow());
    }

    /**
     * Runs a login attempt if the account and IP address are within their limits.
     *
     * <p>The attempt is counted before it runs, so parallel requests cannot slip
     * past the limit, and is given back unless the credentials were wrong.
     */
    public <T> T attempt(String email, String ip, Supplier<T> login) {
        String account = email.trim().toLowerCase(Locale.ROOT);

        // IP first: a blocked address must not use up other people's accounts
        check(perIp.tryAcquire(ip));
        check(perAccount.tryAcquire(account));

        try {
            T result = login.get();
            perAccount.reset(account);
            perIp.release(ip);
            return result;
        } catch (RuntimeException ex) {
            boolean wrongCredentials = ex instanceof FinVerseException fe
                && fe.getStatus() == HttpStatus.UNAUTHORIZED;
            if (!wrongCredentials) {
                perAccount.release(account);
                perIp.release(ip);
            }
            throw ex;
        }
    }

    /** Lets the account log in again at once, after its owner chose a new password. */
    public void clearAccount(String email) {
        perAccount.reset(email.trim().toLowerCase(Locale.ROOT));
    }

    private static void check(long retryAfterSeconds) {
        if (retryAfterSeconds > 0) {
            long minutes = (retryAfterSeconds + 59) / 60;
            throw new RateLimitExceededException(
                "Too many login attempts. Please try again in " + minutes
                    + (minutes == 1 ? " minute." : " minutes."),
                retryAfterSeconds);
        }
    }
}
