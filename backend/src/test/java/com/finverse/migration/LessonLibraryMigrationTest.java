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

/** Runs V35 to V50 on a database where a learner has already finished every lesson. */
class LessonLibraryMigrationTest {

    private static JdbcTemplate db;
    private static List<Map<String, Object>> oldLessons;
    private static List<Map<String, Object>> learnerDataBefore;
    private static List<Map<String, Object>> roadmapsBefore;

    @BeforeAll
    static void migrateExistingData() {
        DataSource database = TestDatabase.create();
        db = new JdbcTemplate(database);
        TestDatabase.migrate(database, "34");

        UUID learner = db.queryForObject("""
            INSERT INTO users (first_name, last_name, email, password, username, avatar_id)
            VALUES ('Asha', 'Rao', 'asha@example.com', 'x', 'asha1234', 1) RETURNING id
            """, UUID.class);
        db.update("""
            INSERT INTO lesson_progress (user_id, lesson_id, completed, progress_percentage)
            SELECT ?, id, TRUE, 100 FROM lessons
            """, learner);
        db.update("INSERT INTO bookmarks (user_id, lesson_id) SELECT ?, id FROM lessons", learner);
        db.update("INSERT INTO quiz_attempts (user_id, lesson_id, score) SELECT ?, id, 30 FROM lessons", learner);
        db.update("""
            INSERT INTO quiz_results (attempt_id, question_id, selected_option_id, is_correct)
            SELECT a.id, q.id, o.id, TRUE FROM quiz_attempts a
            JOIN quiz_questions q ON q.lesson_id = a.lesson_id
            JOIN quiz_options o ON o.question_id = q.id AND o.is_correct
            """);

        oldLessons = lessons();
        learnerDataBefore = learnerData();
        roadmapsBefore = roadmaps();

        TestDatabase.migrate(database, "50");
    }

    private static List<Map<String, Object>> lessons() {
        return db.queryForList("SELECT id, slug, category_id FROM lessons WHERE published ORDER BY id");
    }

    private static List<Map<String, Object>> learnerData() {
        return db.queryForList("""
            SELECT 'progress' AS kind, id::text, lesson_id::text AS target FROM lesson_progress
            UNION ALL SELECT 'bookmark', id::text, lesson_id::text FROM bookmarks
            UNION ALL SELECT 'attempt', id::text, lesson_id::text FROM quiz_attempts
            UNION ALL SELECT 'result', id::text, question_id::text || is_correct FROM quiz_results
            ORDER BY 1, 2
            """);
    }

    private static List<Map<String, Object>> roadmaps() {
        return db.queryForList("SELECT to_jsonb(r)::text AS row FROM roadmap_nodes r ORDER BY 1");
    }

    @Test
    void libraryHas145Lessons_andKeepsEveryOldOne() {
        assertThat(lessons()).hasSize(145).containsAll(oldLessons);
    }

    @Test
    void everyCategoryIsNumberedWithoutGaps() {
        assertThat(db.queryForList("""
            SELECT c.slug, COUNT(*) AS lessons, COUNT(DISTINCT l.display_order) AS positions,
                   MIN(l.display_order) AS first, MAX(l.display_order) AS last
            FROM lessons l JOIN categories c ON c.id = l.category_id GROUP BY c.slug
            """)).hasSize(16).allSatisfy(c -> {
                assertThat(c.get("positions")).isEqualTo(c.get("lessons"));
                assertThat(((Number) c.get("first")).intValue()).isOne();
                assertThat(((Number) c.get("last")).longValue()).isEqualTo(c.get("lessons"));
            });
    }

    @Test
    void everyLessonHasFiveQuestions_withFourOptionsAndOneAnswer() {
        assertThat(db.queryForList("""
            SELECT l.slug, q.display_order, COUNT(o.id) AS options, COUNT(DISTINCT o.option_text) AS different,
                   COUNT(*) FILTER (WHERE o.is_correct) AS correct
            FROM lessons l JOIN quiz_questions q ON q.lesson_id = l.id JOIN quiz_options o ON o.question_id = q.id
            GROUP BY l.slug, q.id
            """)).hasSize(145 * 5).allSatisfy(q -> assertThat(q)
            .containsEntry("options", 4L).containsEntry("different", 4L).containsEntry("correct", 1L));
        assertThat(db.queryForObject("""
            SELECT COUNT(*) FROM (SELECT lesson_id FROM quiz_questions
            GROUP BY lesson_id HAVING COUNT(*) = 5 AND COUNT(DISTINCT display_order) = 5) complete
            """, Integer.class)).isEqualTo(145);
    }

    @Test
    void everyLessonIsLongEnough() {
        assertThat(db.queryForList("""
            SELECT slug FROM lessons
            WHERE array_length(regexp_split_to_array(trim(markdown_content), '\\s+'), 1) < 1000
            """, String.class)).isEmpty();
    }

    @Test
    void progressBookmarksAndQuizResultsSurvive() {
        assertThat(learnerData()).isNotEmpty().isEqualTo(learnerDataBefore);
    }

    @Test
    void roadmapsAreUntouched() {
        assertThat(roadmaps()).isNotEmpty().isEqualTo(roadmapsBefore);
    }
}
