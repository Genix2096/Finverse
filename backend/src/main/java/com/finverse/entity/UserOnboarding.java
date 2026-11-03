package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Stores the one-time onboarding questionnaire answers for a user.
 * Used by {@link com.finverse.service.OnboardingService} to recommend
 * the most suitable learning path.
 */
@Entity
@Table(
    name = "user_onboarding",
    indexes = {
        @Index(name = "idx_user_onboarding_user_id", columnList = "user_id")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserOnboarding {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    /**
     * Self-assessed knowledge level: BEGINNER | INTERMEDIATE | ADVANCED
     */
    @Enumerated(EnumType.STRING)
    @Column(name = "knowledge_level", nullable = false, length = 20)
    @Builder.Default
    private KnowledgeLevel knowledgeLevel = KnowledgeLevel.BEGINNER;

    /**
     * Primary learning goal: INVESTING | SAVING | BUDGETING | TAXATION | RETIREMENT | INSURANCE
     */
    @Enumerated(EnumType.STRING)
    @Column(name = "learning_goal", nullable = false, length = 50)
    @Builder.Default
    private LearningGoal learningGoal = LearningGoal.INVESTING;

    /**
     * Daily study commitment in minutes: 15 | 30 | 60
     */
    @Column(name = "daily_study_minutes", nullable = false)
    @Builder.Default
    private int dailyStudyMinutes = 30;

    /**
     * The slug of the learning path recommended by the engine.
     */
    @Column(name = "recommended_path_slug", length = 200)
    private String recommendedPathSlug;

    @Column(name = "completed", nullable = false)
    @Builder.Default
    private boolean completed = true;

    @Column(name = "created_at", nullable = false, updatable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();

    @Column(name = "updated_at", nullable = false)
    @Builder.Default
    private LocalDateTime updatedAt = LocalDateTime.now();

    // ─── Enums ────────────────────────────────────────────────────

    public enum KnowledgeLevel {
        BEGINNER, INTERMEDIATE, ADVANCED
    }

    public enum LearningGoal {
        INVESTING, SAVING, BUDGETING, TAXATION, RETIREMENT, INSURANCE
    }
}
