package com.finverse.service;

import com.finverse.dto.UsernameAvailabilityDto;
import com.finverse.dto.UsernameAvailabilityDto.Status;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.util.IndiaTime;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.Normalizer;
import java.time.Duration;
import java.time.Instant;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * Rules for the public username shown in the forum. It has nothing to do with
 * logging in, which uses the email address.
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class UsernameService {

    static final Duration CHANGE_INTERVAL = Duration.ofDays(30);

    private static final Pattern FORMAT = Pattern.compile("[a-z0-9_]{3,20}");

    /** Not allowed as the whole name. */
    private static final Set<String> RESERVED = simplified(
        "admin", "administrator", "finverse", "support", "moderator", "mod", "staff", "official",
        "system", "root", "help", "deleteduser", "anonymous");

    /** Not allowed as a word of the name either, as in "support_team". */
    private static final Set<String> STAFF_WORDS = simplified("admin", "support", "mod", "staff", "official");

    /** Not allowed anywhere in the name. "admin" can't be here because of names like Padmini. */
    private static final Set<String> NEVER = simplified("finverse", "moderator");

    private static final String FALLBACK_NAME = "learner";
    /** Leaves room for the four digits within the limit of 20 characters. */
    private static final int    MAX_BASE_LENGTH = 16;

    private static final String TAKEN    = "That username is taken.";
    private static final String RESERVED_MESSAGE = "That username is reserved. Please choose another one.";
    private static final String BAD_FORMAT =
        "Use 3 to 20 characters: lowercase letters, numbers and underscores only.";

    private static final DateTimeFormatter DATE = DateTimeFormatter.ofPattern("d MMMM yyyy", Locale.ENGLISH);

    private final UserRepository userRepository;

    // ─── Generated names ──────────────────────────────────────────

    /**
     * A free username made of the first name and random digits, such as "arjun4821".
     *
     * <p>If someone else takes the same one before the caller saves it, the
     * database refuses the second, so two users never share a username.
     */
    public String generate(String firstName) {
        String base = baseFor(firstName);
        for (int tries = 0; ; tries++) {
            // After many misses almost every four-digit number is taken, so use eight
            String candidate = tries < 50
                ? base + randomDigits(4)
                : base.substring(0, Math.min(base.length(), 12)) + randomDigits(8);
            if (!userRepository.existsByHandle(candidate)) return candidate;
        }
    }

    private static String baseFor(String firstName) {
        String base = Normalizer.normalize(firstName, Normalizer.Form.NFD)
            .toLowerCase(Locale.ROOT)
            .replaceAll("[^a-z0-9]", "");
        if (base.length() > MAX_BASE_LENGTH) base = base.substring(0, MAX_BASE_LENGTH);
        return lettersOf(base).isEmpty() || isReserved(base) ? FALLBACK_NAME : base;
    }

    private static String randomDigits(int count) {
        int limit = (int) Math.pow(10, count);
        return String.format(Locale.ROOT, "%0" + count + "d", ThreadLocalRandom.current().nextInt(limit));
    }

    // ─── Checking ─────────────────────────────────────────────────

    /** Tells the user while typing whether a username can be used. Saving it checks everything again. */
    public UsernameAvailabilityDto check(UUID userId, String username) {
        String problem = problemWith(username);
        if (problem != null) return new UsernameAvailabilityDto(Status.INVALID, problem);
        if (userRepository.existsByHandleAndIdNot(username, userId)) {
            return new UsernameAvailabilityDto(Status.TAKEN, TAKEN);
        }
        return new UsernameAvailabilityDto(Status.AVAILABLE, "That username is available.");
    }

    /** @return what is wrong with the username, or null if it follows the rules */
    static String problemWith(String username) {
        if (username == null || !FORMAT.matcher(username).matches()) return BAD_FORMAT;
        return isReserved(username) ? RESERVED_MESSAGE : null;
    }

    /** Whether the name could be mistaken for FinVerse or its staff, also when written like "adm1n". */
    private static boolean isReserved(String username) {
        return readings(username.replace("_", "")).anyMatch(name ->
                RESERVED.contains(name) || NEVER.stream().anyMatch(name::contains))
            || Arrays.stream(username.split("_")).flatMap(UsernameService::readings).anyMatch(word ->
                STAFF_WORDS.contains(word) || word.startsWith("admin"));
    }

    /** What a word can be read as: without its numbers, or with numbers in place of letters. */
    private static Stream<String> readings(String word) {
        int start = 0;
        int end = word.length();
        while (end > 0 && isDigit(word.charAt(end - 1))) end--;
        while (start < end && isDigit(word.charAt(start))) start++;
        return Stream.of(
            simplify(lettersOf(word)),
            simplify(word.substring(0, end)),
            simplify(word.substring(start, end)));
    }

    private static boolean isDigit(char c) {
        return c >= '0' && c <= '9';
    }

    /** Replaces numbers by the letters they look like, and l by i because 1 looks like both. */
    private static String simplify(String word) {
        return word.replace('0', 'o').replace('1', 'i').replace('3', 'e').replace('4', 'a')
            .replace('5', 's').replace('7', 't').replace('l', 'i');
    }

    private static Set<String> simplified(String... words) {
        return Arrays.stream(words).map(UsernameService::simplify).collect(Collectors.toUnmodifiableSet());
    }

    private static String lettersOf(String username) {
        return username.replaceAll("[0-9_]", "");
    }

    // ─── Changing ─────────────────────────────────────────────────

    /** When the username may be changed again, or null if it may be changed now. */
    public static Instant nextChangeAt(User user) {
        if (user.getHandleChangedAt() == null) return null;
        Instant next = user.getHandleChangedAt().plus(CHANGE_INTERVAL);
        return next.isAfter(Instant.now()) ? next : null;
    }

    /**
     * @throws FinVerseException 400 if the username breaks a rule, 409 if it is
     *         taken, 429 if the last change was less than 30 days ago
     */
    @Transactional
    public void change(UUID userId, String username) {
        String problem = problemWith(username);
        if (problem != null) throw new FinVerseException(problem);

        User user = userRepository.findById(userId).orElseThrow(() -> FinVerseException.notFound("User"));
        if (username.equals(user.getHandle())) return;

        Instant next = nextChangeAt(user);
        if (next != null) throw tooSoon(next);
        if (userRepository.existsByHandle(username)) throw FinVerseException.conflict(TAKEN);

        Instant now = Instant.now();
        try {
            if (userRepository.changeHandle(userId, username, now, now.minus(CHANGE_INTERVAL)) == 0) {
                // Another request of this user changed it a moment ago
                throw tooSoon(now.plus(CHANGE_INTERVAL));
            }
        } catch (DataIntegrityViolationException ex) {
            // Someone else took it after the check above
            throw FinVerseException.conflict(TAKEN);
        }
    }

    private static FinVerseException tooSoon(Instant next) {
        return new FinVerseException(
            "You can change your username once every 30 days. The next change is possible on "
                + DATE.format(next.atZone(IndiaTime.ZONE)) + ".",
            HttpStatus.TOO_MANY_REQUESTS);
    }
}
