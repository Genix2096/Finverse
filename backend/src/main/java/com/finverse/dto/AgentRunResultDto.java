package com.finverse.dto;

import lombok.*;

import java.util.List;

/** Returned from POST /agent/run — the full result of one agent pipeline run. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentRunResultDto {

    /** How many new recommendations were generated this run. */
    private int newRecommendations;

    /** All current active recommendations (new + pre-existing). */
    private List<AgentRecommendationDto> recommendations;

    /** The top-priority recommendation for quick UI display. */
    private AgentRecommendationDto topRecommendation;

    /** Whether Grok was used for explanation generation. */
    private boolean aiEnhanced;

    /** Human-readable summary of what the agent decided to do. */
    private String agentSummary;

    // ── User Context Overview for Agent Dashboard & Dashboard Card ──
    private String       knowledgeLevel;
    private String       learningGoal;
    private int          dailyStudyMinutes;
    private int          completedLessonsCount;
    private int          inProgressLessonsCount;
    private int          totalLessonsCount;
    private String       currentFocus;
    private double       roadmapProgressPercent;
    private double       overallAvgQuizScore;
    private int          currentStreakDays;
    private List<String> weakTopics;
}
