package com.finverse.repository;

import com.finverse.entity.UserLearningPath;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserLearningPathRepository extends JpaRepository<UserLearningPath, UUID> {

    Optional<UserLearningPath> findByUserIdAndLearningPathId(UUID userId, UUID learningPathId);

    @Query("""
            SELECT ulp FROM UserLearningPath ulp
            JOIN FETCH ulp.learningPath
            WHERE ulp.user.id = :userId
            ORDER BY ulp.startedAt DESC
            """)
    List<UserLearningPath> findByUserIdOrderByStartedAtDesc(@Param("userId") UUID userId);
}
