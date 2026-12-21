package com.finverse.repository;

import com.finverse.entity.QuizAttempt;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface QuizAttemptRepository extends JpaRepository<QuizAttempt, UUID> {

    @Query("SELECT a FROM QuizAttempt a JOIN FETCH a.lesson l JOIN FETCH l.category WHERE a.user.id = :userId ORDER BY a.completedAt DESC")
    List<QuizAttempt> findByUserIdOrderByCompletedAtDesc(@Param("userId") UUID userId);

    @Query("SELECT a FROM QuizAttempt a JOIN FETCH a.lesson l JOIN FETCH l.category WHERE a.user.id = :userId AND l.id = :lessonId ORDER BY a.completedAt DESC")
    List<QuizAttempt> findByUserIdAndLessonId(@Param("userId") UUID userId, @Param("lessonId") UUID lessonId);

    @Query("SELECT a FROM QuizAttempt a JOIN FETCH a.lesson l JOIN FETCH l.category WHERE a.user.id = :userId AND l.slug = :slug ORDER BY a.completedAt DESC")
    List<QuizAttempt> findByUserIdAndLessonSlug(@Param("userId") UUID userId, @Param("slug") String slug);

    long countByUserIdAndPassedTrue(UUID userId);

    long countByUserIdAndPerfectScoreTrue(UUID userId);

    long countByUserId(UUID userId);

    boolean existsByUserIdAndLessonId(UUID userId, UUID lessonId);

    /** Total quiz XP a user has already been given for one lesson's quiz. */
    @Query("SELECT COALESCE(SUM(a.xpAwarded), 0) FROM QuizAttempt a WHERE a.user.id = :userId AND a.lesson.id = :lessonId")
    int sumXpAwarded(@Param("userId") UUID userId, @Param("lessonId") UUID lessonId);

    /**
     * Aggregate average quiz score (as percentage 0–100) per category for a user.
     * Returns Object[] rows: [categoryId (UUID), categoryName (String), avgPct (Double), attemptCount (Long)]
     */
    @Query("""
        SELECT l.category.id,
               l.category.name,
               l.category.slug,
               l.category.icon,
               l.category.color,
               AVG(CASE WHEN a.maxScore > 0 THEN (CAST(a.score AS double) / a.maxScore * 100) ELSE 0 END),
               COUNT(a.id)
        FROM QuizAttempt a
        JOIN a.lesson l
        WHERE a.user.id = :userId
        GROUP BY l.category.id, l.category.name, l.category.slug, l.category.icon, l.category.color
        HAVING COUNT(a.id) >= 1
        ORDER BY AVG(CASE WHEN a.maxScore > 0 THEN (CAST(a.score AS double) / a.maxScore * 100) ELSE 0 END) ASC
        """)
    List<Object[]> findCategoryScoresByUserId(@Param("userId") UUID userId);
}

