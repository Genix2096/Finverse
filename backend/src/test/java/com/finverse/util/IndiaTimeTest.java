package com.finverse.util;

import org.junit.jupiter.api.Test;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;

import static org.assertj.core.api.Assertions.assertThat;

class IndiaTimeTest {

    private static final Instant BEFORE_MIDNIGHT = Instant.parse("2026-12-29T18:29:59Z");
    private static final Instant MIDNIGHT        = Instant.parse("2026-12-29T18:30:00Z");

    @Test
    void aNewDay_startsAtMidnightInIndia() {
        assertThat(IndiaTime.dayOf(BEFORE_MIDNIGHT)).isEqualTo(LocalDate.of(2026, 12, 29));
        assertThat(IndiaTime.dayOf(MIDNIGHT)).isEqualTo(LocalDate.of(2026, 12, 30));
    }

    @Test
    void savedServerTimes_areConverted() {
        LocalDateTime saved = LocalDateTime.ofInstant(MIDNIGHT, ZoneId.systemDefault());
        assertThat(IndiaTime.dayOf(saved)).isEqualTo(LocalDate.of(2026, 12, 30));
    }
}
