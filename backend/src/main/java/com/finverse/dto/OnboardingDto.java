package com.finverse.dto;

import com.finverse.entity.UserOnboarding.KnowledgeLevel;
import com.finverse.entity.UserOnboarding.LearningGoal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response for GET /roadmap/onboarding/status and POST /roadmap/onboarding.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OnboardingDto {

    private boolean completed;
    private KnowledgeLevel knowledgeLevel;
    private LearningGoal learningGoal;
    private int dailyStudyMinutes;
    /** Slug of the recommended learning path. */
    private String recommendedPathSlug;
    /** Full DTO of the recommended learning path (populated on POST). */
    private LearningPathDto recommendedPath;
}
