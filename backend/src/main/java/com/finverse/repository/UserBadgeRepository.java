package com.finverse.repository;

import com.finverse.entity.UserBadge;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserBadgeRepository extends JpaRepository<UserBadge, UUID> {

    @Query("SELECT ub FROM UserBadge ub JOIN FETCH ub.badge WHERE ub.user.id = :userId ORDER BY ub.earnedAt DESC")
    List<UserBadge> findByUserIdWithBadge(@Param("userId") UUID userId);

    Optional<UserBadge> findByUserIdAndBadgeCode(UUID userId, String badgeCode);

    boolean existsByUserIdAndBadgeCode(UUID userId, String badgeCode);

    long countByUserId(UUID userId);

    @Query("""
            SELECT ub FROM UserBadge ub JOIN FETCH ub.badge WHERE ub.user.id = :userId
            ORDER BY ub.pinnedPosition ASC NULLS LAST, ub.earnedAt DESC
            """)
    List<UserBadge> findByUserIdPinnedFirst(@Param("userId") UUID userId);

    @Modifying
    @Query("UPDATE UserBadge ub SET ub.pinnedPosition = NULL WHERE ub.user.id = :userId AND ub.pinnedPosition IS NOT NULL")
    void clearPins(@Param("userId") UUID userId);

    /** @return 1 if pinned, 0 if the user has not earned the badge */
    @Modifying(clearAutomatically = true)
    @Query("UPDATE UserBadge ub SET ub.pinnedPosition = :position WHERE ub.user.id = :userId AND ub.badge.id = :badgeId")
    int pin(@Param("userId") UUID userId, @Param("badgeId") UUID badgeId, @Param("position") int position);
}
