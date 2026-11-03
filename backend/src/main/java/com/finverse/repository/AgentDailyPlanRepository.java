package com.finverse.repository;

import com.finverse.entity.AgentDailyPlan;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AgentDailyPlanRepository extends JpaRepository<AgentDailyPlan, UUID> {

    Optional<AgentDailyPlan> findByUserIdAndPlanDate(UUID userId, LocalDate planDate);

    @Query("SELECT p FROM AgentDailyPlan p WHERE p.user.id = :userId ORDER BY p.planDate DESC")
    Page<AgentDailyPlan> findLatestByUserId(@Param("userId") UUID userId, Pageable pageable);
}

