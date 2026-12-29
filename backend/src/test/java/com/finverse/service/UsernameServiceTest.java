package com.finverse.service;

import com.finverse.dto.UsernameAvailabilityDto.Status;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.stream.IntStream;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@SpringJUnitConfig(DatabaseTestConfig.class)
class UsernameServiceTest {

    @Autowired UsernameService usernames;
    @Autowired UserRepository  users;
    @Autowired JdbcTemplate    db;

    private UUID asha;
    private UUID ravi;

    @BeforeEach
    void twoUsers() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = DatabaseTestConfig.addUser(db, "asha1111");
        ravi = DatabaseTestConfig.addUser(db, "ravi2222");
    }

    private String usernameOf(UUID id) {
        return users.findById(id).orElseThrow().getHandle();
    }

    private void lastChanged(UUID id, Duration ago) {
        db.update("UPDATE users SET username_changed_at = ? WHERE id = ?", java.sql.Timestamp.from(Instant.now().minus(ago)), id);
    }

    private void assertRefused(UUID id, String username, HttpStatus status) {
        String before = usernameOf(id);
        assertThatThrownBy(() -> usernames.change(id, username)).as(username)
            .isInstanceOf(FinVerseException.class).hasFieldOrPropertyWithValue("status", status);
        assertThat(usernameOf(id)).isEqualTo(before);
    }

    // ─── Rules ────────────────────────────────────────────────────

    @ParameterizedTest
    @ValueSource(strings = {"abc", "a_1", "arjun_rao_1234567890", "123", "helper", "root_beer",
        "padmini", "padmini_rao", "badminton_fan", "modi_fan", "supporter", "h3llo_w0rld", "ali_1990"})
    void validNames(String name) {
        assertThat(UsernameService.problemWith(name)).isNull();
    }

    @ParameterizedTest
    @ValueSource(strings = {
        "", "ab", "arjun_rao_12345678901", "Arjun", "arjun rao", "arjun-rao", "arjun.rao", "arjún", "arjun\n",
        "admin", "administrator", "finverse", "support", "moderator", "system", "root", "help",
        "admin_1", "_support_", "f1i2n3verse", "deleted_user", "anonymous_7",
        "adm1n", "4dm1n", "1adm1n", "ad_min", "r00t", "he1p", "5upport", "m0derator", "flnverse", "f1nverse_app",
        "finverse_help", "support_team", "the_admin", "adminteam", "official_ravi", "staff_2", "mod_asha",
    })
    void badOrReservedNames_are400(String name) {
        assertThat(UsernameService.problemWith(name)).isNotNull();
        assertRefused(asha, name, HttpStatus.BAD_REQUEST);
        assertThat(usernames.check(asha, name).status()).isEqualTo(Status.INVALID);
    }

    // ─── Checking and changing ────────────────────────────────────

    @Test
    void check_tellsTakenFromAvailable() {
        assertThat(usernames.check(asha, "ravi2222").status()).isEqualTo(Status.TAKEN);
        assertThat(usernames.check(asha, "asha_rao").status()).isEqualTo(Status.AVAILABLE);
        assertThat(usernames.check(asha, "asha1111").status()).as("their own name").isEqualTo(Status.AVAILABLE);
    }

    @Test
    void change_savesTheName_andLeavesTheLoginAlone() {
        usernames.change(asha, "asha_rao");

        User user = users.findById(asha).orElseThrow();
        assertThat(user.getHandle()).isEqualTo("asha_rao");
        assertThat(user.getUsername()).as("what Spring Security logs in with").isEqualTo("asha1111@example.com");
        assertThat(user.getFirstName()).isEqualTo("Asha");
    }

    @Test
    void aTakenName_is409() {
        assertRefused(asha, "ravi2222", HttpStatus.CONFLICT);
    }

    // ─── 30-day limit ─────────────────────────────────────────────

    @Test
    void theFirstChangeIsFree_andTheNextOneHasToWait() {
        assertThat(UsernameService.nextChangeAt(users.findById(asha).orElseThrow())).isNull();

        usernames.change(asha, "asha_rao");

        assertRefused(asha, "asha_two", HttpStatus.TOO_MANY_REQUESTS);
        assertThat(UsernameService.nextChangeAt(users.findById(asha).orElseThrow()))
            .isBetween(Instant.now().plus(Duration.ofDays(29)), Instant.now().plus(Duration.ofDays(30)));
    }

    @Test
    void theLimitEndsAfter30Days() {
        lastChanged(asha, Duration.ofDays(30).minusMinutes(1));
        assertRefused(asha, "asha_rao", HttpStatus.TOO_MANY_REQUESTS);

        lastChanged(asha, Duration.ofDays(30).plusMinutes(1));
        usernames.change(asha, "asha_rao");
        assertThat(usernameOf(asha)).isEqualTo("asha_rao");
    }

    @Test
    void savingTheSameNameAgain_doesNotUseUpTheChange() {
        usernames.change(asha, "asha1111");
        assertThatCode(() -> usernames.change(asha, "asha_rao")).doesNotThrowAnyException();
    }

    // ─── Two requests at once ─────────────────────────────────────

    @Test
    void twoPeopleTakingTheSameNameAtOnce_onlyOneGetsIt() throws Exception {
        List<Object> results = atTheSameTime(() -> changeTo(asha, "popular"), () -> changeTo(ravi, "popular"));

        assertThat(results).containsExactlyInAnyOrder("ok", HttpStatus.CONFLICT);
        assertThat(db.queryForObject("SELECT COUNT(*) FROM users WHERE username = 'popular'", Long.class)).isOne();
    }

    @Test
    void onePersonChangingTwiceAtOnce_onlyGetsOneChange() throws Exception {
        List<Object> results = atTheSameTime(() -> changeTo(asha, "asha_one"), () -> changeTo(asha, "asha_two"));

        assertThat(results).containsExactlyInAnyOrder("ok", HttpStatus.TOO_MANY_REQUESTS);
    }

    private Object changeTo(UUID id, String name) {
        try {
            usernames.change(id, name);
            return "ok";
        } catch (FinVerseException ex) {
            return ex.getStatus();
        }
    }

    @SafeVarargs
    private static List<Object> atTheSameTime(Callable<Object>... calls) throws Exception {
        CountDownLatch start = new CountDownLatch(1);
        try (var pool = Executors.newFixedThreadPool(calls.length)) {
            var futures = List.of(calls).stream().map(call -> pool.submit(() -> { start.await(); return call.call(); })).toList();
            start.countDown();
            List<Object> results = new java.util.ArrayList<>();
            for (var future : futures) results.add(future.get());
            return results;
        }
    }

    // ─── Generated names ──────────────────────────────────────────

    @ParameterizedTest
    @CsvSource({
        "Arjun, arjun", "José María, josemaria", "D'Souza, dsouza", "Bartholomew-Maximilian, bartholomewmaxim",
        "అర్జున్, learner", "42, learner", "Admin, learner", "Padmini, padmini", "Q, q",
    })
    void generatedNames_comeFromTheFirstName(String firstName, String base) {
        String name = usernames.generate(firstName);

        assertThat(name).matches(base + "\\d{4}");
        assertThat(UsernameService.problemWith(name)).isNull();
    }

    @Test
    void generate_neverReturnsATakenName_evenWhenAllFourDigitNumbersAreUsed() {
        db.batchUpdate("INSERT INTO users (first_name, last_name, email, password, username, avatar_id) VALUES ('Sam', 'X', ?, 'x', ?, 1)",
            IntStream.range(0, 10_000).mapToObj(i -> new Object[] {"sam" + i + "@example.com", "sam%04d".formatted(i)}).toList());

        assertThat(usernames.generate("Sam")).matches("sam\\d{8}");
    }
}
