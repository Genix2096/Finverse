package com.finverse.repository;

import com.finverse.entity.UserBadge;
import org.springframework.data.jpa.repository.JpaRepository;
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
}
