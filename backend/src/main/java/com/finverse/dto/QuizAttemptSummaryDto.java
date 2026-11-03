package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizAttemptSummaryDto {
    private UUID attemptId;
    private String lessonSlug;
    private String lessonTitle;
    private int score;
    private int maxScore;
    private int correctCount;
    private int totalQuestions;
    private double percentage;
    private boolean passed;
    private boolean perfectScore;
    private int xpAwarded;
    private LocalDateTime completedAt;
}
