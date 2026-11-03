package com.finverse.repository;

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

    long countByLessonId(UUID lessonId);
}
