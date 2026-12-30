package com.finverse.migration;

import com.finverse.support.TestDatabase;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

/** Runs V35 on a database that already has a learner's progress and quiz results, and checks what it did. */
class SavingLessonsMigrationTest {

    private static final String LADDER = "fixed-deposits-recurring-deposits-and-laddering";
    private static final String IN_SAVING =
        " lessons l JOIN categories c ON c.id = l.category_id AND c.slug = 'saving' ";

    private static JdbcTemplate db;
    private static UUID learner;
    private static List<Map<String, Object>> otherLessonsBefore;
    private static List<UUID> savingIdsBefore;

    @BeforeAll
    static void migrateExistingData() {
        DataSource database = TestDatabase.create();
        db = new JdbcTemplate(database);
        TestDatabase.migrate(database, "34");

        learner = db.queryForObject("""
            INSERT INTO users (first_name, last_name, email, password, username, avatar_id)
            VALUES ('Asha', 'Rao', 'asha@example.com', 'x', 'asha1234', 1) RETURNING id
            """, UUID.class);
        db.update("""
            INSERT INTO lesson_progress (user_id, lesson_id, completed, progress_percentage)
            SELECT ?, id, TRUE, 100 FROM lessons WHERE slug = ?
            """, learner, LADDER);
        db.update("INSERT INTO bookmarks (user_id, lesson_id) SELECT ?, id FROM lessons WHERE slug = ?", learner, LADDER);
        UUID attempt = db.queryForObject(
            "INSERT INTO quiz_attempts (user_id, lesson_id, score) SELECT ?, id, 30 FROM lessons WHERE slug = ? RETURNING id",
            UUID.class, learner, LADDER);
        db.update("""
            INSERT INTO quiz_results (attempt_id, question_id, selected_option_id, is_correct)
            SELECT ?, q.id, o.id, TRUE FROM quiz_questions q
            JOIN quiz_options o ON o.question_id = q.id AND o.is_correct
            JOIN lessons l ON l.id = q.lesson_id WHERE l.slug = ?
            """, attempt, LADDER);

        otherLessonsBefore = otherLessons();
        savingIdsBefore = db.queryForList("SELECT l.id FROM" + IN_SAVING, UUID.class);

        TestDatabase.migrate(database, "35");
    }

    private static List<Map<String, Object>> otherLessons() {
        return db.queryForList("""
            SELECT l.id, l.title, l.display_order, md5(l.markdown_content) AS content
            FROM lessons l JOIN categories c ON c.id = l.category_id WHERE c.slug <> 'saving' ORDER BY l.id
            """);
    }

    @Test
    void savingHasNineLessons_inOrder_andKeepsTheOldOnes() {
        assertThat(db.queryForList("SELECT l.display_order FROM" + IN_SAVING + "ORDER BY 1", Integer.class))
            .containsExactly(1, 2, 3, 4, 5, 6, 7, 8, 9);
        assertThat(db.queryForList("SELECT l.id FROM" + IN_SAVING + "WHERE l.published", UUID.class))
            .hasSize(9).containsAll(savingIdsBefore);
    }

    @Test
    void everySavingLessonHasFiveQuestions_withFourOptionsAndOneAnswer() {
        List<Map<String, Object>> questions = db.queryForList("""
            SELECT l.slug, q.display_order, COUNT(o.id) AS options, COUNT(DISTINCT o.option_text) AS different,
                   COUNT(*) FILTER (WHERE o.is_correct) AS correct
            FROM lessons l JOIN categories c ON c.id = l.category_id AND c.slug = 'saving'
            JOIN quiz_questions q ON q.lesson_id = l.id JOIN quiz_options o ON o.question_id = q.id
            GROUP BY l.slug, q.id ORDER BY l.slug, q.display_order
            """);

        assertThat(questions).hasSize(45).allSatisfy(q -> assertThat(q)
            .containsEntry("options", 4L).containsEntry("different", 4L).containsEntry("correct", 1L));
    }

    @Test
    void progressBookmarksAndQuizResultsSurvive() {
        for (String table : List.of("lesson_progress", "bookmarks", "quiz_attempts")) {
            assertThat(db.queryForObject("SELECT COUNT(*) FROM " + table + " WHERE user_id = ?", Long.class, learner))
                .as(table).isOne();
        }
        assertThat(db.queryForObject("SELECT COUNT(*) FROM quiz_results WHERE is_correct", Long.class)).isEqualTo(3);
    }

    @Test
    void lessonsInOtherCategoriesAreUntouched() {
        assertThat(otherLessons()).isEqualTo(otherLessonsBefore);
    }
}
