package com.finverse.migration;

import com.finverse.entity.User;
import com.finverse.support.TestDatabase;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

/** Fills a database the way it was before V33, runs V33, and checks what it did to the existing data. */
class UserProfilesMigrationTest {

    private static final int SAME_NAME_COUNT = 600;

    private static DataSource   database;
    private static JdbcTemplate db;

    private static UUID streakUser;
    private static UUID finisher;
    private static UUID halfway;

    @BeforeAll
    static void migrateExistingData() {
        database = TestDatabase.create();
        db = new JdbcTemplate(database);
        TestDatabase.migrate(database, "32");

        db.update("""
            INSERT INTO users (first_name, last_name, email, password)
            SELECT 'Arjun', 'Rao', 'arjun' || n || '@example.com', 'x' FROM generate_series(1, ?) n
            """, SAME_NAME_COUNT);
        addUser("José María", "O'Neil");
        addUser("అర్జున్", "Rao");
        addUser("Admin", "Person");
        addUser("Bartholomew-Maximilian", "Longname");
        addUser("Q", "Short");

        streakUser = addUser("Streak", "User");
        db.update("INSERT INTO daily_streaks (user_id, current_streak, longest_streak, last_activity_date) VALUES (?, 3, 9, '2026-03-10')", streakUser);
        // One quiz inside the streak, one long before it
        addQuiz(streakUser, "2026-03-09 12:00");
        addQuiz(streakUser, "2026-01-05 12:00");

        finisher = addUser("Fini", "Sher");
        halfway  = addUser("Half", "Way");
        String path = "a1000000-0000-0000-0000-000000000007";
        for (UUID user : List.of(finisher, halfway)) {
            db.update("INSERT INTO user_learning_paths (user_id, learning_path_id) VALUES (?, ?::uuid)", user, path);
            db.update("""
                INSERT INTO lesson_progress (user_id, lesson_id, completed, progress_percentage, last_opened)
                SELECT ?, lesson_id, TRUE, 100, TIMESTAMPTZ '2026-02-01 12:00' + display_order * INTERVAL '1 day'
                FROM roadmap_nodes WHERE learning_path_id = ?::uuid
                """, user, path);
        }
        // One lesson of the path is only half read
        db.update("""
            UPDATE lesson_progress SET completed = FALSE WHERE user_id = ? AND lesson_id =
                (SELECT lesson_id FROM roadmap_nodes WHERE learning_path_id = ?::uuid ORDER BY display_order LIMIT 1)
            """, halfway, path);

        TestDatabase.migrate(database, "33");
    }

    private static UUID addUser(String firstName, String lastName) {
        return db.queryForObject(
            "INSERT INTO users (first_name, last_name, email, password) VALUES (?, ?, gen_random_uuid() || '@example.com', 'x') RETURNING id",
            UUID.class, firstName, lastName);
    }

    private static void addQuiz(UUID user, String completedAt) {
        db.update("INSERT INTO quiz_attempts (user_id, lesson_id, completed_at) VALUES (?, (SELECT id FROM lessons LIMIT 1), ?::timestamptz)",
            user, completedAt);
    }

    private static String usernameOf(String firstName) {
        return db.queryForObject("SELECT username FROM users WHERE first_name = ?", String.class, firstName);
    }

    @Test
    void everyUserGetsAUniqueUsername_evenWithTheSameFirstName() {
        List<String> names = db.queryForList("SELECT username FROM users WHERE first_name = 'Arjun'", String.class);

        assertThat(names).hasSize(SAME_NAME_COUNT).doesNotHaveDuplicates().allMatch(n -> n.matches("arjun\\d{4}"));
        assertThat(db.queryForObject("SELECT COUNT(*) - COUNT(DISTINCT lower(username)) FROM users", Long.class)).isZero();
    }

    @Test
    void unusualFirstNames_stillGiveAValidUsername() {
        assertThat(usernameOf("José María")).matches("josemaria\\d{4}");
        assertThat(usernameOf("అర్జున్")).matches("learner\\d{4}");
        assertThat(usernameOf("Admin")).matches("learner\\d{4}");
        assertThat(usernameOf("Bartholomew-Maximilian")).matches("bartholomewmaxim\\d{4}").hasSize(20);
        assertThat(usernameOf("Q")).matches("q\\d{4}");
    }

    @Test
    void namesAreUntouched_andAvatarsAreFilledIn() {
        Map<String, Object> user = db.queryForMap("SELECT * FROM users WHERE last_name = 'O''Neil'");

        assertThat(user).containsEntry("first_name", "José María").containsEntry("avatar_bg", "GREEN")
            .containsEntry("username_changed_at", null).containsEntry("date_of_birth", null)
            .containsEntry("selected_frame", null);
        assertThat(db.queryForList("SELECT DISTINCT avatar_id FROM users WHERE first_name = 'Arjun' ORDER BY 1", Integer.class))
            .containsExactly(1, 2, 3, 4, 5, 6, 7, 8, 9, 10);
    }

    @Test
    void theDeletedUserAccount_getsAReservedName() {
        assertThat(db.queryForObject("SELECT username FROM users WHERE id = ?", String.class, User.DELETED_USER_ID))
            .isEqualTo("deleted_user");
    }

    @Test
    void theDatabaseItselfRejectsBadOrTakenUsernames() {
        String taken = usernameOf("Q");
        for (String bad : List.of(taken, taken.toUpperCase(), "ab", "has space", "x".repeat(21))) {
            assertThatThrownBy(() -> db.update("UPDATE users SET username = ? WHERE id = ?", bad, halfway))
                .as(bad).isInstanceOf(DataIntegrityViolationException.class);
        }
    }

    @Test
    void activeDays_comeFromTheLatestStreakAndPastQuizzes() {
        assertThat(db.queryForList("SELECT activity_date FROM user_activity_days WHERE user_id = ? ORDER BY 1",
                java.sql.Date.class, streakUser)).extracting(java.sql.Date::toLocalDate)
            .containsExactly(LocalDate.of(2026, 1, 5), LocalDate.of(2026, 3, 8), LocalDate.of(2026, 3, 9), LocalDate.of(2026, 3, 10));
    }

    @Test
    void onlyFullyFinishedPaths_getACompletionDate() {
        String sql = "SELECT completed_at FROM user_learning_paths WHERE user_id = ?";
        java.sql.Timestamp lastOpened = db.queryForObject(
            "SELECT MAX(last_opened) FROM lesson_progress WHERE user_id = ?", java.sql.Timestamp.class, finisher);

        assertThat(db.queryForObject(sql, java.sql.Timestamp.class, finisher)).isEqualTo(lastOpened);
        assertThat(db.queryForObject(sql, java.sql.Timestamp.class, halfway)).isNull();
    }

    @Test
    void theNewTable_isClosedToSupabaseClients() {
        assertThat(db.queryForObject("SELECT relrowsecurity FROM pg_class WHERE relname = 'user_activity_days'", Boolean.class)).isTrue();
        for (String role : List.of("anon", "authenticated")) {
            assertThat(db.queryForObject("SELECT has_table_privilege(?, 'public.user_activity_days', 'SELECT')", Boolean.class, role)).isFalse();
            assertThat(db.queryForObject("SELECT has_table_privilege(?, 'public.users', 'SELECT')", Boolean.class, role)).isFalse();
        }
    }

    @Test
    void theRollbackScript_works() throws Exception {
        DataSource other = TestDatabase.create();
        TestDatabase.migrate(other, "33");
        JdbcTemplate otherDb = new JdbcTemplate(other);

        otherDb.execute(Files.readString(Path.of("../docs/migrations/U33__rollback_user_profiles.sql")));

        assertThat(otherDb.queryForObject("SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = 'public' AND column_name IN "
            + "('username', 'username_changed_at', 'date_of_birth', 'avatar_id', 'avatar_bg', 'selected_frame', 'pinned_position')", Long.class)).isZero();
        assertThat(otherDb.queryForObject("SELECT to_regclass('public.user_activity_days')::text", String.class)).isNull();
    }
}
