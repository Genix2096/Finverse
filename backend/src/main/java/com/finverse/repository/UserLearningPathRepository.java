package com.finverse.repository;

import com.finverse.entity.UserLearningPath;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserLearningPathRepository extends JpaRepository<UserLearningPath, UUID> {

    Optional<UserLearningPath> findByUserIdAndLearningPathId(UUID userId, UUID learningPathId);

    boolean existsByUserIdAndCompletedAtIsNotNull(UUID userId);

    List<UserLearningPath> findByUserIdAndCompletedAtIsNull(UUID userId);

    @Query("""
            SELECT ulp FROM UserLearningPath ulp
            JOIN FETCH ulp.learningPath
            WHERE ulp.user.id = :userId AND ulp.completedAt IS NOT NULL
            ORDER BY ulp.completedAt DESC
            """)
    List<UserLearningPath> findCompletedByUserId(@Param("userId") UUID userId);

    /** When the user was last in a path whose lessons they have all completed, or null if any is left. */
    @Query("""
            SELECT CASE WHEN COUNT(node) = COUNT(progress) THEN MAX(progress.lastOpened) END
            FROM RoadmapNode node
            LEFT JOIN LessonProgress progress
                ON progress.lesson = node.lesson AND progress.user.id = :userId AND progress.completed = true
            WHERE node.learningPath.id = :pathId
            """)
    LocalDateTime findFinishedAt(@Param("userId") UUID userId, @Param("pathId") UUID pathId);

    @Query("""
            SELECT ulp FROM UserLearningPath ulp
            JOIN FETCH ulp.learningPath
            WHERE ulp.user.id = :userId
            ORDER BY ulp.startedAt DESC
            """)
    List<UserLearningPath> findByUserIdOrderByStartedAtDesc(@Param("userId") UUID userId);
}
