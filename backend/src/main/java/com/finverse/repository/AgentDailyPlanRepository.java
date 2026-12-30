package com.finverse.repository;

import com.finverse.entity.AgentDailyPlan;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AgentDailyPlanRepository extends JpaRepository<AgentDailyPlan, UUID> {

    Optional<AgentDailyPlan> findByUserIdAndPlanDate(UUID userId, LocalDate planDate);

    /** For changing the plan: locked, so two ticks at the same moment can't undo each other. */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    Optional<AgentDailyPlan> findByIdAndUserId(UUID id, UUID userId);
}

