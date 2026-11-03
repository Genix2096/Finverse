package com.finverse.repository;

import com.finverse.entity.DailyStreak;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface DailyStreakRepository extends JpaRepository<DailyStreak, UUID> {
    Optional<DailyStreak> findByUserId(UUID userId);
}
