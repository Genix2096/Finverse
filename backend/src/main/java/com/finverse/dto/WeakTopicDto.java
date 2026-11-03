package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

/**
 * A weak topic identified by the recommendation engine.
 * A topic is "weak" when the user's average quiz score in that category is below 70%.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WeakTopicDto {

    /** Category ID */
    private UUID categoryId;
    private String categoryName;
    private String categorySlug;
    private String categoryIcon;
    private String categoryColor;

    /** Average quiz score 0–100 for this category. */
    private double avgScore;

    /** Number of quiz attempts in this category. */
    private long attemptCount;

    /** Whether the score is weak (< 70%). */
    private boolean weak;

    /** Recommended action for this topic. */
    private String recommendation;

    /** Lesson to review (slug) — the lesson with the lowest score. */
    private String reviewLessonSlug;
    private String reviewLessonTitle;
}
