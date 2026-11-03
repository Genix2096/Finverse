package com.finverse.dto;

import com.finverse.entity.UserOnboarding.KnowledgeLevel;
import com.finverse.entity.UserOnboarding.LearningGoal;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request body for POST /roadmap/onboarding.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OnboardingRequest {

    @NotNull
    private KnowledgeLevel knowledgeLevel;

    @NotNull
    private LearningGoal learningGoal;

    /** Allowed values: 15, 30, 60 */
    @NotNull
    private Integer dailyStudyMinutes;
}
