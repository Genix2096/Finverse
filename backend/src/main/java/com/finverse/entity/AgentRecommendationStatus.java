package com.finverse.entity;

/**
 * Lifecycle status of an agent recommendation.
 */
public enum AgentRecommendationStatus {
    /** Created, not yet seen by the user. */
    PENDING,
    /** User has viewed the recommendation. */
    VIEWED,
    /** User clicked the CTA / accepted the recommendation. */
    ACCEPTED,
    /** User completed the recommended action (lesson done, quiz passed, etc.). */
    COMPLETED,
    /** User explicitly dismissed the recommendation. */
    DISMISSED,
    /** Recommendation is too old to be relevant (auto-expired after 7 days). */
    EXPIRED
}
