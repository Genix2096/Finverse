package com.finverse.dto;

import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

/** Full agent recommendation returned to the frontend. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentRecommendationDto {

    private UUID   id;
    private String recommendationType;
    private String status;
    private String title;
    private String description;
    private String reason;
    private double priorityScore;
    /** CRITICAL / HIGH / MEDIUM / LOW derived from score. */
    private String priority;
    private int    estimatedMinutes;

    // Target resource (at most one will be non-null)
    private UUID   targetLessonId;
    private UUID   targetCategoryId;
    private UUID   targetNewsArticleId;
    private UUID   targetDictionaryTermId;
    private String targetLessonSlug;
    private String targetResourceUrl;

    /** Scoring breakdown JSON string (for UI transparency panel). */
    private String metadata;

    private LocalDateTime createdAt;
    private LocalDateTime actedAt;
    private LocalDateTime expiresAt;
}
