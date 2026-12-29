package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizAttemptResultDto {
    private UUID attemptId;
    private String lessonSlug;
    private String lessonTitle;
    private int score;
    private int maxScore;
    private int correctCount;
    private int totalQuestions;
    private int xpAwarded;     // from the quiz itself
    private int totalXpGained; // also includes achievements and the daily streak
    private boolean passed;
    private boolean perfectScore;
    private double percentage;
    private LocalDateTime completedAt;
    private List<QuizResultItemDto> results;
    private Integer newStreak; // only set when this quiz made the streak go up
    private List<BadgeDto> newBadgesUnlocked;
    private List<AchievementDto> newAchievementsUnlocked;
}
