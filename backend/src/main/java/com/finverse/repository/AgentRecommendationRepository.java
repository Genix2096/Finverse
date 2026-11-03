package com.finverse.repository;

import com.finverse.entity.AgentRecommendation;
import com.finverse.entity.AgentRecommendationStatus;
import com.finverse.entity.AgentRecommendationType;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AgentRecommendationRepository extends JpaRepository<AgentRecommendation, UUID> {

    /** All PENDING + VIEWED recommendations for the user, newest first. */
    @Query("SELECT r FROM AgentRecommendation r WHERE r.user.id = :userId " +
           "AND r.status IN ('PENDING','VIEWED') ORDER BY r.priorityScore DESC, r.createdAt DESC")
    List<AgentRecommendation> findActiveByUserId(@Param("userId") UUID userId);

    /** Top-priority recommendation (first result). */
    @Query("SELECT r FROM AgentRecommendation r WHERE r.user.id = :userId " +
           "AND r.status IN ('PENDING','VIEWED') ORDER BY r.priorityScore DESC, r.createdAt DESC")
    List<AgentRecommendation> findTopByUserId(@Param("userId") UUID userId, Pageable pageable);

    /** Recent history (all terminal statuses), newest first. */
    @Query("SELECT r FROM AgentRecommendation r WHERE r.user.id = :userId " +
           "AND r.status IN ('COMPLETED','DISMISSED','EXPIRED','ACCEPTED') " +
           "ORDER BY r.updatedAt DESC")
    List<AgentRecommendation> findHistoryByUserId(@Param("userId") UUID userId, Pageable pageable);

    /**
     * Duplicate detection: is there already a PENDING or VIEWED recommendation of this type
     * targeting this specific resource, created within the dedup window?
     */
    @Query("SELECT COUNT(r) > 0 FROM AgentRecommendation r " +
           "WHERE r.user.id = :userId " +
           "AND r.recommendationType = :type " +
           "AND r.status IN ('PENDING', 'VIEWED') " +
           "AND (:targetLessonId IS NULL OR r.targetLessonId = :targetLessonId) " +
           "AND (:targetCategoryId IS NULL OR r.targetCategoryId = :targetCategoryId) " +
           "AND (:targetNewsId IS NULL OR r.targetNewsArticleId = :targetNewsId) " +
           "AND (:targetTermId IS NULL OR r.targetDictionaryTermId = :targetTermId) " +
           "AND (:targetSlug IS NULL OR r.targetLessonSlug = :targetSlug) " +
           "AND r.createdAt >= :since")
    boolean existsDuplicate(
            @Param("userId")           UUID userId,
            @Param("type")             AgentRecommendationType type,
            @Param("targetLessonId")   UUID targetLessonId,
            @Param("targetCategoryId") UUID targetCategoryId,
            @Param("targetNewsId")     UUID targetNewsId,
            @Param("targetTermId")     UUID targetTermId,
            @Param("targetSlug")       String targetSlug,
            @Param("since")            LocalDateTime since);

    /** Overload for backward compatibility in tests/callers. */
    default boolean existsDuplicate(
            UUID userId,
            AgentRecommendationType type,
            UUID targetLessonId,
            UUID targetCategoryId,
            UUID targetNewsId,
            LocalDateTime since) {
        return existsDuplicate(userId, type, targetLessonId, targetCategoryId, targetNewsId, null, null, since);
    }

    /** Find a specific recommendation owned by a user (security check). */
    Optional<AgentRecommendation> findByIdAndUserId(UUID id, UUID userId);

    /** Expire PENDING/VIEWED recommendations older than the given cutoff or past expiresAt. */
    @Modifying
    @Query("UPDATE AgentRecommendation r SET r.status = 'EXPIRED', r.updatedAt = :now " +
           "WHERE r.status IN ('PENDING', 'VIEWED') " +
           "AND (r.createdAt < :cutoff OR (r.expiresAt IS NOT NULL AND r.expiresAt < :now))")
    int expireOldRecommendations(@Param("cutoff") LocalDateTime cutoff, @Param("now") LocalDateTime now);

    /** Count active (PENDING/VIEWED) recommendations for a user. */
    @Query("SELECT COUNT(r) FROM AgentRecommendation r WHERE r.user.id = :userId " +
           "AND r.status IN ('PENDING','VIEWED')")
    long countActiveByUserId(@Param("userId") UUID userId);
}
