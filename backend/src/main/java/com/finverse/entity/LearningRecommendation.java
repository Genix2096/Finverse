package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Engine-persisted recommendation record.
 * Created by {@link com.finverse.service.WeakTopicService} and returned
 * via GET /roadmap/weak-topics.
 */
@Entity
@Table(
    name = "learning_recommendations",
    indexes = {
        @Index(name = "idx_lr_user_id", columnList = "user_id"),
        @Index(name = "idx_lr_type",    columnList = "user_id, type")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningRecommendation {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    /** The lesson this recommendation points to (nullable for WEAK_TOPIC). */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "lesson_id")
    private Lesson lesson;

    /** The category this recommendation is about (for WEAK_TOPIC). */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    private Category category;

    @Enumerated(EnumType.STRING)
    @Column(name = "type", nullable = false, length = 30)
    @Builder.Default
    private RecommendationType type = RecommendationType.NEXT_LESSON;

    @Column(name = "reason", columnDefinition = "TEXT")
    private String reason;

    /** Average quiz score (0–100) for WEAK_TOPIC recommendations. */
    @Column(name = "avg_score", precision = 5, scale = 2)
    private BigDecimal avgScore;

    @Column(name = "created_at", nullable = false, updatable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();

    // ─── Enum ─────────────────────────────────────────────────────

    public enum RecommendationType {
        NEXT_LESSON,
        WEAK_TOPIC,
        REVISION,
        QUIZ_RETAKE
    }
}
