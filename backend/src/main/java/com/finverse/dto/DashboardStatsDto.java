package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * Aggregated dashboard statistics for the authenticated user.
 * Returned by GET /users/me/stats.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DashboardStatsDto {

    // ─── Identity ─────────────────────────────────────────────────
    private UserDto user;

    // ─── XP & Level ───────────────────────────────────────────────
    private XpSummaryDto xpSummary;

    // ─── Streak ───────────────────────────────────────────────────
    private StreakDto streak;

    // ─── Lesson Stats ─────────────────────────────────────────────
    private long lessonsCompleted;
    private long lessonsInProgress;
    private long totalLessons;

    // ─── Quiz Stats ───────────────────────────────────────────────
    private long totalQuizAttempts;
    private long quizzesPassed;
    private long perfectScores;
    /** Average quiz score percentage (0–100), rounded to 1 decimal. */
    private double avgQuizScore;

    // ─── Gamification ─────────────────────────────────────────────
    private long badgesEarned;
    private long totalBadges;
    private long achievementsUnlocked;
    private long totalAchievements;

    // ─── Recent Activity ─────────────────────────────────────────
    /** Last 5 lesson progress entries (most recent first). */
    private List<LessonProgressDto> recentProgress;

    /** Last 5 quiz attempts (most recent first). */
    private List<QuizAttemptSummaryDto> recentQuizzes;

    /** User's earned badges (all, most recent first). */
    private List<BadgeDto> earnedBadges;

    /** User's unlocked achievements (all, most recent first). */
    private List<AchievementDto> unlockedAchievements;

    /** User's bookmarked lessons. */
    private List<BookmarkDto> bookmarks;

    // ─── Weekly Activity Chart ────────────────────────────────────
    /** 7 entries, one per day, starting from 6 days ago → today. */
    private List<WeeklyActivityDto> weeklyActivity;

    // ─── AI Recommendation ───────────────────────────────────────
    /**
     * Next recommended lesson. Null if user has no active learning path
     * or all lessons are complete.
     */
    private RecommendationDto recommendation;
}
