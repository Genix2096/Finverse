package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Stores one adaptive daily learning plan per user per calendar day.
 *
 * <p>The {@code items} column holds a JSON array of plan items serialised by
 * {@link com.finverse.service.agent.AgentDailyPlanService}.
 */
@Entity
@Table(
    name = "agent_daily_plans",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_agent_plan_user_date",
                          columnNames = {"user_id", "plan_date"})
    },
    indexes = {
        @Index(name = "idx_agent_plan_user_date", columnList = "user_id, plan_date")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentDailyPlan {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "plan_date", nullable = false)
    private LocalDate planDate;

    /** JSON array of AgentDailyPlanItemDto serialised as a string. */
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "items", nullable = false, columnDefinition = "JSONB")
    @Builder.Default
    private String items = "[]";

    @Column(name = "total_minutes", nullable = false)
    @Builder.Default
    private int totalMinutes = 0;

    @Column(name = "budget_minutes", nullable = false)
    @Builder.Default
    private int budgetMinutes = 30;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;
}
