package com.finverse.entity;

/**
 * The type of action the Personal Finance Intelligence Agent recommends.
 */
public enum AgentRecommendationType {
    /** Continue to the next unlocked lesson on the roadmap. */
    NEXT_LESSON,
    /** Review a topic where quiz scores are below 70%. */
    REVIEW_WEAK_TOPIC,
    /** Retake a failed quiz for a specific lesson. */
    RETAKE_QUIZ,
    /** Learn a dictionary term relevant to the current learning goal. */
    LEARN_DICTIONARY_TERM,
    /** Read a current news article relevant to the learning path. */
    READ_RELEVANT_NEWS,
    /** Resume a learning path that is in progress. */
    CONTINUE_ROADMAP,
    /** Revise current lesson before advancing (borderline pass). */
    REVISE_BEFORE_ADVANCING,
    /** Celebrate a milestone (path completion, streak, XP level). */
    CELEBRATE_PROGRESS
}
