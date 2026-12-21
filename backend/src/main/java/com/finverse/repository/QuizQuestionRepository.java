package com.finverse.repository;

import com.finverse.dto.LessonSummaryWithQuizDto;
import com.finverse.entity.QuizQuestion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface QuizQuestionRepository extends JpaRepository<QuizQuestion, UUID> {

    @Query("SELECT q FROM QuizQuestion q WHERE q.lesson.id = :lessonId ORDER BY q.displayOrder ASC")
    List<QuizQuestion> findByLessonId(@Param("lessonId") UUID lessonId);

    @Query("SELECT q FROM QuizQuestion q WHERE q.lesson.slug = :slug ORDER BY q.displayOrder ASC")
    List<QuizQuestion> findByLessonSlug(@Param("slug") String slug);

    /** Every lesson that has a quiz, in curriculum order, with its question count. A single query. */
    @Query("""
            SELECT new com.finverse.dto.LessonSummaryWithQuizDto(
                l.slug, l.title, l.difficulty, c.name, COUNT(q))
            FROM QuizQuestion q
            JOIN q.lesson l
            JOIN l.category c
            GROUP BY l.id, l.slug, l.title, l.difficulty, l.displayOrder, c.name, c.displayOrder
            ORDER BY c.displayOrder, c.name, l.displayOrder, l.title
            """)
    List<LessonSummaryWithQuizDto> findQuizSummaries();
}
