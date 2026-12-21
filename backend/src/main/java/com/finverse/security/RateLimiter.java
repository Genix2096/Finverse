package com.finverse.security;

import java.time.Duration;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.LongSupplier;

/**
 * Fixed-window counter, held in memory.
 *
 * <p>Counts are per application instance: with several instances behind a load
 * balancer, each one enforces the limit separately.
 */
public class RateLimiter {

    private static final int  CLEANUP_THRESHOLD   = 10_000;
    private static final long CLEANUP_INTERVAL_MS = 60_000;

    private record Window(long startedAt, int count) {}

    private final int          limit;
    private final long         windowMs;
    private final LongSupplier clock;

    private final ConcurrentMap<String, Window> windows = new ConcurrentHashMap<>();
    private final AtomicLong lastCleanup = new AtomicLong();

    /** @param limit requests allowed per window; zero or less turns the limit off */
    public RateLimiter(int limit, Duration window) {
        this(limit, window, System::currentTimeMillis);
    }

    RateLimiter(int limit, Duration window, LongSupplier clock) {
        this.limit    = limit;
        this.windowMs = window.toMillis();
        this.clock    = clock;
    }

    /**
     * Counts one request for the key if it is within the limit.
     *
     * @return 0 if allowed, otherwise the number of seconds until the window ends
     */
    public long tryAcquire(String key) {
        if (limit <= 0) return 0;

        long now = clock.getAsLong();
        removeExpired(now);

        long[] retryAfter = {0};
        windows.compute(key, (k, w) -> {
            if (w == null || isExpired(w, now)) return new Window(now, 1);
            if (w.count() >= limit) {
                retryAfter[0] = Math.max(1, (w.startedAt() + windowMs - now + 999) / 1000);
                return w;
            }
            return new Window(w.startedAt(), w.count() + 1);
        });
        return retryAfter[0];
    }

    /** Gives back one request counted by {@link #tryAcquire}. */
    public void release(String key) {
        windows.computeIfPresent(key, (k, w) ->
            w.count() <= 1 ? null : new Window(w.startedAt(), w.count() - 1));
    }

    /** Forgets everything counted for the key. */
    public void reset(String key) {
        windows.remove(key);
    }

    private boolean isExpired(Window w, long now) {
        return now - w.startedAt() >= windowMs;
    }

    private void removeExpired(long now) {
        if (windows.size() < CLEANUP_THRESHOLD) return;
        long last = lastCleanup.get();
        if (now - last >= CLEANUP_INTERVAL_MS && lastCleanup.compareAndSet(last, now)) {
            windows.values().removeIf(w -> isExpired(w, now));
        }
    }
}
