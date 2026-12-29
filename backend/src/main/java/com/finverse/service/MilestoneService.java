package com.finverse.service;

import com.finverse.dto.AchievementDto;
import com.finverse.dto.BadgeDto;
import com.finverse.entity.User;
import com.finverse.repository.LessonProgressRepository;
import com.finverse.repository.LessonRepository;
import com.finverse.repository.QuizAttemptRepository;
import com.finverse.repository.UserLearningPathRepository;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

/** Unlocks the badges and achievements a user has earned, based on their current stats. */
@Service
@RequiredArgsConstructor
public class MilestoneService {

    private final UserRepository           userRepository;
    private final LessonRepository         lessonRepository;
    private final LessonProgressRepository lessonProgressRepository;
    private final QuizAttemptRepository    attemptRepository;
    private final UserLearningPathRepository userLearningPathRepository;
    private final StreakService            streakService;
    private final BadgeService             badgeService;
    private final AchievementService       achievementService;

    public record Unlocked(List<BadgeDto> badges, List<AchievementDto> achievements) {}

    @Transactional
    public Unlocked unlockEarned(UUID userId) {
        User user = userRepository.findById(userId).orElseThrow();

        long    lessonsCompleted    = lessonProgressRepository.findByUserIdAndCompletedTrue(userId).size();
        boolean allLessonsCompleted = hasCompletedAllLessons(userId);
        long    quizzesCompleted    = attemptRepository.countByUserId(userId);
        long    quizzesPassed       = attemptRepository.countByUserIdAndPassedTrue(userId);
        long    perfectScores       = attemptRepository.countByUserIdAndPerfectScoreTrue(userId);
        Set<String> completedPaths  = userLearningPathRepository.findCompletedByUserId(userId).stream()
            .map(path -> path.getLearningPath().getSlug())
            .collect(Collectors.toSet());
        int     currentStreak       = streakService.getStreak(userId).getCurrentStreak();
        int     totalXp             = user.getXpPoints();
        int     currentLevel        = user.getLevel();

        List<BadgeDto> badges = badgeService.evaluateBadges(userId,
            BadgeService.BadgeEvaluationContext.builder()
                .lessonsCompleted(lessonsCompleted)
                .allLessonsCompleted(allLessonsCompleted)
                .completedCategories(lessonProgressRepository.findCompletedCategorySlugs(userId))
                .quizzesCompleted(quizzesCompleted)
                .perfectScores(perfectScores)
                .currentStreak(currentStreak)
                .totalXp(totalXp)
                .currentLevel(currentLevel)
                .build());

        List<AchievementDto> achievements = achievementService.evaluateAchievements(userId,
            AchievementService.AchievementEvaluationContext.builder()
                .lessonsCompleted(lessonsCompleted)
                .allLessonsCompleted(allLessonsCompleted)
                .quizzesCompleted(quizzesCompleted)
                .quizzesPassed(quizzesPassed)
                .perfectScores(perfectScores)
                .completedPaths(completedPaths)
                .currentStreak(currentStreak)
                .totalXp(totalXp)
                .currentLevel(currentLevel)
                .build());

        return new Unlocked(badges, achievements);
    }

    private boolean hasCompletedAllLessons(UUID userId) {
        long published = lessonRepository.countByPublishedTrue();
        return published > 0 && lessonProgressRepository.countCompletedPublishedLessons(userId) >= published;
    }
}
