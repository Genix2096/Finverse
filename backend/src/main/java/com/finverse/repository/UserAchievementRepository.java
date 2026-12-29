package com.finverse.repository;

import com.finverse.entity.UserAchievement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@Repository
public interface UserAchievementRepository extends JpaRepository<UserAchievement, UUID> {

    @Query("SELECT ua FROM UserAchievement ua JOIN FETCH ua.achievement WHERE ua.user.id = :userId ORDER BY ua.unlockedAt DESC")
    List<UserAchievement> findByUserIdWithAchievement(@Param("userId") UUID userId);

    @Query("SELECT ua.achievement.code FROM UserAchievement ua WHERE ua.user.id = :userId")
    Set<String> findCodesByUserId(@Param("userId") UUID userId);

    boolean existsByUserIdAndAchievementCode(UUID userId, String code);

    long countByUserId(UUID userId);
}
