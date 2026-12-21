package com.finverse.repository;

import com.finverse.entity.LessonProgress;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface LessonProgressRepository extends JpaRepository<LessonProgress, UUID> {

    Optional<LessonProgress> findByUserIdAndLessonId(UUID userId, UUID lessonId);

    @Query("SELECT lp FROM LessonProgress lp JOIN FETCH lp.lesson l JOIN FETCH l.category WHERE lp.user.id = :userId ORDER BY lp.lastOpened DESC")
    List<LessonProgress> findByUserIdWithLesson(@Param("userId") UUID userId);

    @Query("SELECT lp FROM LessonProgress lp JOIN FETCH lp.lesson l JOIN FETCH l.category WHERE lp.user.id = :userId AND lp.completed = false ORDER BY lp.lastOpened DESC")
    List<LessonProgress> findInProgressByUserId(@Param("userId") UUID userId);

    @Query("SELECT lp FROM LessonProgress lp JOIN FETCH lp.lesson l JOIN FETCH l.category WHERE lp.user.id = :userId AND lp.completed = true ORDER BY lp.lastOpened DESC")
    List<LessonProgress> findByUserIdAndCompletedTrue(@Param("userId") UUID userId);

    @Query("SELECT COUNT(lp) FROM LessonProgress lp WHERE lp.user.id = :userId AND lp.completed = true AND lp.lesson.published = true")
    long countCompletedPublishedLessons(@Param("userId") UUID userId);

    boolean existsByUserIdAndLessonId(UUID userId, UUID lessonId);
}
