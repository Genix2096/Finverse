package com.finverse.service.agent;

import com.finverse.entity.AgentRecommendationType;
import lombok.Builder;
import lombok.Value;

import java.util.Map;
import java.util.UUID;

/**
 * The result of scoring a single potential agent action.
 *
 * <p>Produced by {@link AgentDecisionEngine} and consumed by
 * {@link AgentActionPlanner} to select the best actions.
 */
@Value
@Builder
public class ScoredAction {

    AgentRecommendationType type;

    /** 0–100 priority score. Higher = more urgent. */
    double score;

    String title;

    /** Short description of the action and target content. */
    String description;

    /** Deterministic reason text (used if Grok is unavailable). */
    String deterministicReason;

    /** Optional FK targets (only one will be non-null per action). */
    UUID   targetLessonId;
    UUID   targetCategoryId;
    UUID   targetNewsArticleId;
    UUID   targetDictionaryTermId;
    String targetSlug;
    String targetUrl;

    /** Estimated time for this action in minutes. */
    int estimatedMinutes;

    /**
     * Score breakdown for transparency.
     * e.g. {"weak_topic_score": 35, "recency": 18, "goal_alignment": 20}
     */
    Map<String, Double> scoreBreakdown;
}
