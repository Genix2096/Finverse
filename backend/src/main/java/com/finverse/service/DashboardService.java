package com.finverse.service;

import com.finverse.dto.*;
import com.finverse.entity.QuizAttempt;
import com.finverse.entity.User;
import com.finverse.entity.UserBadge;
import com.finverse.entity.UserAchievement;
import com.finverse.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Aggregates all user statistics into a single {@link DashboardStatsDto}.
 * Keeps the controller thin and each computation explicit.
 */
@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class DashboardService {

    private final UserService               userService;
    private final XpService                 xpService;
    private final StreakService             streakService;
    private final LessonProgressService     lessonProgressService;
    private final BookmarkService           bookmarkService;
    private final AchievementService        achievementService;
    private final BadgeService              badgeService;
    private final RecommendationService     recommendationService;

    private final LessonRepository          lessonRepository;
    private final LessonProgressRepository  lessonProgressRepository;
    private final QuizAttemptRepository     quizAttemptRepository;
    private final UserBadgeRepository       userBadgeRepository;
    private final UserAchievementRepository userAchievementRepository;
    private final BadgeRepository           badgeRepository;
    private final AchievementRepository     achievementRepository;

    /**
     * Build the full dashboard payload for the given user.
     *
     * @param user the authenticated {@link User} entity
     * @return fully populated {@link DashboardStatsDto}
     */
    public DashboardStatsDto buildDashboard(User user) {
        UUID userId = user.getId();

        // ── User DTO ─────────────────────────────────────────────
        UserDto userDto = userService.toDto(user);

        // ── XP Summary ───────────────────────────────────────────
        XpSummaryDto xpSummary = buildXpSummary(user);

        // ── Streak ───────────────────────────────────────────────
        StreakDto streak = streakService.getStreak(userId);

        // ── Lesson Stats ─────────────────────────────────────────
        long totalLessons      = lessonRepository.count();
        long lessonsCompleted  = lessonProgressRepository.findByUserIdAndCompletedTrue(userId).size();
        long lessonsInProgress = lessonProgressService.getInProgressForUser(userId).size();

        // ── Quiz Stats ───────────────────────────────────────────
        List<QuizAttempt> attempts = quizAttemptRepository.findByUserIdOrderByCompletedAtDesc(userId);
        long totalAttempts   = attempts.size();
        long quizzesPassed   = attempts.stream().filter(QuizAttempt::isPassed).count();
        long perfectScores   = attempts.stream().filter(QuizAttempt::isPerfectScore).count();
        double avgScore      = attempts.isEmpty() ? 0.0 :
            Math.round(attempts.stream()
                .mapToDouble(a -> a.getMaxScore() > 0 ? (double) a.getScore() / a.getMaxScore() * 100 : 0)
                .average().orElse(0) * 10) / 10.0;

        // ── Gamification ─────────────────────────────────────────
        long badgesEarned         = userBadgeRepository.countByUserId(userId);
        long totalBadges          = badgeRepository.count();
        long achievementsUnlocked = userAchievementRepository.countByUserId(userId);
        long totalAchievements    = achievementRepository.count();

        // ── Recent Progress (top 5) ───────────────────────────────
        List<LessonProgressDto> recentProgress = lessonProgressService
            .getProgressForUser(userId)
            .stream()
            .limit(5)
            .collect(Collectors.toList());

        // ── Recent Quizzes (top 5) ────────────────────────────────
        List<QuizAttemptSummaryDto> recentQuizzes = attempts.stream()
            .limit(5)
            .map(this::toAttemptSummary)
            .collect(Collectors.toList());

        // ── Earned Badges ─────────────────────────────────────────
        List<BadgeDto> earnedBadges = userBadgeRepository
            .findByUserIdWithBadge(userId)
            .stream()
            .map(ub -> BadgeDto.builder()
                .id(ub.getBadge().getId())
                .code(ub.getBadge().getCode())
                .name(ub.getBadge().getName())
                .description(ub.getBadge().getDescription())
                .icon(ub.getBadge().getIcon())
                .color(ub.getBadge().getColor())
                .earned(true)
                .earnedAt(ub.getEarnedAt())
                .build())
            .collect(Collectors.toList());

        // ── Unlocked Achievements ─────────────────────────────────
        List<AchievementDto> unlockedAchievements = userAchievementRepository
            .findByUserIdWithAchievement(userId)
            .stream()
            .map(ua -> AchievementDto.builder()
                .id(ua.getAchievement().getId())
                .code(ua.getAchievement().getCode())
                .name(ua.getAchievement().getName())
                .description(ua.getAchievement().getDescription())
                .icon(ua.getAchievement().getIcon())
                .xpReward(ua.getAchievement().getXpReward())
                .unlocked(true)
                .unlockedAt(ua.getUnlockedAt())
                .build())
            .collect(Collectors.toList());

        // ── Bookmarks ─────────────────────────────────────────────
        List<BookmarkDto> bookmarks = bookmarkService.getBookmarksForUser(userId);

        // ── Weekly Activity ───────────────────────────────────────
        List<WeeklyActivityDto> weeklyActivity = buildWeeklyActivity(attempts);

        // ── AI Recommendation ─────────────────────────────────────
        RecommendationDto recommendation = recommendationService.findRecommendation(user).orElse(null);

        return DashboardStatsDto.builder()
            .user(userDto)
            .xpSummary(xpSummary)
            .streak(streak)
            .lessonsCompleted(lessonsCompleted)
            .lessonsInProgress(lessonsInProgress)
            .totalLessons(totalLessons)
            .totalQuizAttempts(totalAttempts)
            .quizzesPassed(quizzesPassed)
            .perfectScores(perfectScores)
            .avgQuizScore(avgScore)
            .badgesEarned(badgesEarned)
            .totalBadges(totalBadges)
            .achievementsUnlocked(achievementsUnlocked)
            .totalAchievements(totalAchievements)
            .recentProgress(recentProgress)
            .recentQuizzes(recentQuizzes)
            .earnedBadges(earnedBadges)
            .unlockedAchievements(unlockedAchievements)
            .bookmarks(bookmarks)
            .weeklyActivity(weeklyActivity)
            .recommendation(recommendation)
            .build();
    }

    // ─── Private Helpers ─────────────────────────────────────────

    private XpSummaryDto buildXpSummary(User user) {
        int totalXp    = user.getXpPoints();
        int level      = user.getLevel();
        int xpForLevel = xpService.xpForLevel(level);
        int xpForNext  = xpService.xpForLevel(level + 1);
        int progress   = totalXp - xpForLevel;
        int needed     = xpForNext - xpForLevel;
        double pct     = needed > 0 ? Math.round((double) progress / needed * 1000) / 10.0 : 100.0;

        return XpSummaryDto.builder()
            .totalXp(totalXp)
            .level(level)
            .xpForCurrentLevel(xpForLevel)
            .xpForNextLevel(xpForNext)
            .xpProgressInLevel(progress)
            .xpNeededForNextLevel(needed)
            .progressPercent(pct)
            .levelTitle(xpService.levelTitle(level))
            .build();
    }

    private QuizAttemptSummaryDto toAttemptSummary(QuizAttempt a) {
        double pct = a.getMaxScore() > 0 ? (double) a.getScore() / a.getMaxScore() * 100 : 0;
        return QuizAttemptSummaryDto.builder()
            .attemptId(a.getId())
            .lessonSlug(a.getLesson().getSlug())
            .lessonTitle(a.getLesson().getTitle())
            .score(a.getScore())
            .maxScore(a.getMaxScore())
            .correctCount(a.getCorrectCount())
            .totalQuestions(a.getTotalQuestions())
            .percentage(Math.round(pct * 10.0) / 10.0)
            .passed(a.isPassed())
            .perfectScore(a.isPerfectScore())
            .xpAwarded(a.getXpAwarded())
            .completedAt(a.getCompletedAt())
            .build();
    }

    /**
     * Build 7-day activity data by iterating from 6 days ago to today
     * and counting quiz attempts completed on each day.
     * Lessons read are counted from XP awards (10 XP each).
     */
    private List<WeeklyActivityDto> buildWeeklyActivity(List<QuizAttempt> attempts) {
        LocalDate today = LocalDate.now();
        DateTimeFormatter fmt = DateTimeFormatter.ISO_LOCAL_DATE;

        // Build quiz lookup: date → list of attempts
        Map<LocalDate, List<QuizAttempt>> attemptsByDate = attempts.stream()
            .filter(a -> {
                LocalDate d = a.getCompletedAt().toLocalDate();
                return !d.isBefore(today.minusDays(6));
            })
            .collect(Collectors.groupingBy(a -> a.getCompletedAt().toLocalDate()));

        List<WeeklyActivityDto> result = new ArrayList<>();
        for (int i = 6; i >= 0; i--) {
            LocalDate day = today.minusDays(i);
            List<QuizAttempt> dayAttempts = attemptsByDate.getOrDefault(day, List.of());

            int quizXp       = dayAttempts.stream().mapToInt(QuizAttempt::getXpAwarded).sum();
            int quizCount    = dayAttempts.size();

            result.add(WeeklyActivityDto.builder()
                .date(day.format(fmt))
                .xpEarned(quizXp)
                .lessonsRead(0) // populated from lesson progress if available — kept simple
                .quizzesCompleted(quizCount)
                .build());
        }
        return result;
    }
}
