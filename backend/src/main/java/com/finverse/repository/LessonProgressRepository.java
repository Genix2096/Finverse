package com.finverse.repository;

import com.finverse.entity.LessonProgress;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.Set;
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

    /** The slugs of the categories in which the user has completed every published lesson. */
    @Query("""
            SELECT c.slug FROM Lesson l JOIN l.category c
            LEFT JOIN LessonProgress lp ON lp.lesson = l AND lp.user.id = :userId AND lp.completed = true
            WHERE l.published = true
            GROUP BY c.slug
            HAVING COUNT(lp) = COUNT(l)
            """)
    Set<String> findCompletedCategorySlugs(@Param("userId") UUID userId);

    boolean existsByUserIdAndLessonId(UUID userId, UUID lessonId);
}
