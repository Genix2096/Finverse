package com.finverse.util;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Date;

public final class DateUtil {

    private static final DateTimeFormatter ISO_FORMATTER =
        DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss");

    private static final DateTimeFormatter DISPLAY_FORMATTER =
        DateTimeFormatter.ofPattern("dd MMM yyyy, HH:mm");

    private DateUtil() {
        // Utility class — do not instantiate
    }

    public static String toIsoString(LocalDateTime dateTime) {
        return dateTime != null ? dateTime.format(ISO_FORMATTER) : null;
    }

    public static String toDisplayString(LocalDateTime dateTime) {
        return dateTime != null ? dateTime.format(DISPLAY_FORMATTER) : null;
    }

    public static LocalDateTime toLocalDateTime(Date date) {
        return date != null
            ? date.toInstant().atZone(ZoneId.systemDefault()).toLocalDateTime()
            : null;
    }

    public static Date toDate(LocalDateTime localDateTime) {
        return localDateTime != null
            ? Date.from(localDateTime.atZone(ZoneId.systemDefault()).toInstant())
            : null;
    }

    public static LocalDateTime now() {
        return LocalDateTime.now();
    }
}
