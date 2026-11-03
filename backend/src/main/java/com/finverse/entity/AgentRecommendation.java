package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * A persisted agent recommendation for a specific user.
 *
 * <p>Created by {@link com.finverse.service.PersonalFinanceAgent} after
 * the observe→score→plan→explain pipeline runs.
 *
 * <p>Lifecycle: PENDING → VIEWED → ACCEPTED/DISMISSED → COMPLETED/EXPIRED
 */
@Entity
@Table(
    name = "agent_recommendations",
    indexes = {
        @Index(name = "idx_agent_rec_user_id",     columnList = "user_id"),
        @Index(name = "idx_agent_rec_user_status", columnList = "user_id, status"),
        @Index(name = "idx_agent_rec_user_type",   columnList = "user_id, recommendation_type"),
        @Index(name = "idx_agent_rec_created_at",  columnList = "created_at")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentRecommendation {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Enumerated(EnumType.STRING)
    @Column(name = "recommendation_type", nullable = false, length = 50)
    private AgentRecommendationType recommendationType;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 20)
    @Builder.Default
    private AgentRecommendationStatus status = AgentRecommendationStatus.PENDING;

    @Column(name = "title", nullable = false, columnDefinition = "TEXT")
    private String title;

    /** Short summary description of the recommended action. */
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    /** Natural-language reason (may be Grok-generated or deterministic fallback). */
    @Column(name = "reason", columnDefinition = "TEXT")
    private String reason;

    /** Priority score 0–100 from the deterministic scoring engine. */
    @Column(name = "priority_score", nullable = false)
    @Builder.Default
    private double priorityScore = 0.0;

    // ── Optional target references (at most one will be non-null per recommendation) ──

    @Column(name = "target_lesson_id")
    private UUID targetLessonId;

    @Column(name = "target_category_id")
    private UUID targetCategoryId;

    @Column(name = "target_news_article_id")
    private UUID targetNewsArticleId;

    @Column(name = "target_dictionary_term_id")
    private UUID targetDictionaryTermId;

    /** Slug used to build the frontend URL (lesson/category/news/term). */
    @Column(name = "target_lesson_slug", length = 400)
    private String targetLessonSlug;

    /** Full resource URL if the target is not a slug-based FinVerse page. */
    @Column(name = "target_resource_url", columnDefinition = "TEXT")
    private String targetResourceUrl;

    /** Estimated time to complete this action in minutes. */
    @Column(name = "estimated_minutes", nullable = false)
    @Builder.Default
    private int estimatedMinutes = 10;

    /** Scoring breakdown as JSON (for transparency/debugging). */
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "metadata", columnDefinition = "JSONB")
    private String metadata;

    /** When the user acted on this recommendation (accepted/dismissed). */
    @Column(name = "acted_at")
    private LocalDateTime actedAt;

    /** When this recommendation expires if not acted upon. */
    @Column(name = "expires_at")
    private LocalDateTime expiresAt;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;
}
