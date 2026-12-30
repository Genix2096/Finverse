package com.finverse.repository;

import com.finverse.entity.AgentDailyPlan;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AgentDailyPlanRepository extends JpaRepository<AgentDailyPlan, UUID> {

    Optional<AgentDailyPlan> findByUserIdAndPlanDate(UUID userId, LocalDate planDate);
}

