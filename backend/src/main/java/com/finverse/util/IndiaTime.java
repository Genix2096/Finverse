package com.finverse.util;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;

/**
 * Days as FinVerse's users in India see them. A new day starts at midnight in
 * India wherever the server runs, so streaks don't depend on its time zone.
 */
public final class IndiaTime {

    public static final ZoneId ZONE = ZoneId.of("Asia/Kolkata");

    private IndiaTime() {}

    public static LocalDate today() {
        return dayOf(Instant.now());
    }

    public static LocalDate dayOf(Instant moment) {
        return LocalDate.ofInstant(moment, ZONE);
    }

    /** For times that were saved with LocalDateTime.now(), which uses the server's time zone. */
    public static LocalDate dayOf(LocalDateTime serverTime) {
        return dayOf(serverTime.atZone(ZoneId.systemDefault()).toInstant());
    }
}
