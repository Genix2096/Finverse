package com.finverse.security;

import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.stream.IntStream;

import static org.assertj.core.api.Assertions.assertThat;

class RateLimiterTest {

    private final AtomicLong now = new AtomicLong(1_000);
    private final RateLimiter limiter = new RateLimiter(2, Duration.ofSeconds(60), now::get);

    @Test
    void blocksOverTheLimit_andReportsTheWait() {
        assertThat(limiter.tryAcquire("a")).isZero();
        assertThat(limiter.tryAcquire("a")).isZero();
        now.addAndGet(20_000);
        assertThat(limiter.tryAcquire("a")).isEqualTo(40);
        assertThat(limiter.tryAcquire("b")).isZero();
    }

    @Test
    void allowsAgainOnceTheWindowEnds() {
        limiter.tryAcquire("a");
        limiter.tryAcquire("a");
        now.addAndGet(60_000);
        assertThat(limiter.tryAcquire("a")).isZero();
    }

    @Test
    void releaseGivesBackOneRequest_andResetClearsTheKey() {
        limiter.tryAcquire("a");
        limiter.tryAcquire("a");
        limiter.release("a");
        assertThat(limiter.tryAcquire("a")).isZero();
        assertThat(limiter.tryAcquire("a")).isPositive();
        limiter.reset("a");
        assertThat(limiter.tryAcquire("a")).isZero();
    }

    @Test
    void zeroLimitTurnsItOff() {
        RateLimiter off = new RateLimiter(0, Duration.ofSeconds(60), now::get);
        assertThat(IntStream.range(0, 100).mapToLong(i -> off.tryAcquire("a"))).containsOnly(0L);
    }

    @Test
    void parallelRequestsCannotExceedTheLimit() {
        RateLimiter shared = new RateLimiter(10, Duration.ofSeconds(60), now::get);
        AtomicInteger allowed = new AtomicInteger();
        IntStream.range(0, 500).parallel().forEach(i -> {
            if (shared.tryAcquire("a") == 0) allowed.incrementAndGet();
        });
        assertThat(allowed).hasValue(10);
    }
}
