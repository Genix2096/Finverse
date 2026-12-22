package com.finverse.service;

import com.finverse.dto.AchievementDto;
import com.finverse.entity.Achievement;
import com.finverse.entity.User;
import com.finverse.entity.UserAchievement;
import com.finverse.repository.AchievementRepository;
import com.finverse.repository.UserAchievementRepository;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class AchievementService {

    private final AchievementRepository     achievementRepository;
    private final UserAchievementRepository userAchievementRepository;
    private final UserRepository            userRepository;
    private final XpService                 xpService;

    /** Returns all achievements with unlock status for user. */
    @Transactional(readOnly = true)
    public List<AchievementDto> getAllAchievementsForUser(UUID userId) {
        List<Achievement> all       = achievementRepository.findAll();
        List<UserAchievement> earned = userAchievementRepository.findByUserIdWithAchievement(userId);

        return all.stream().map(a -> {
            UserAchievement ua = earned.stream()
                .filter(e -> e.getAchievement().getId().equals(a.getId()))
                .findFirst().orElse(null);

            return AchievementDto.builder()
                .id(a.getId())
                .code(a.getCode())
                .name(a.getName())
                .description(a.getDescription())
                .icon(a.getIcon())
                .xpReward(a.getXpReward())
                .unlocked(ua != null)
                .unlockedAt(ua != null ? ua.getUnlockedAt() : null)
                .build();
        }).collect(Collectors.toList());
    }

    /**
     * Try to unlock achievement by code.
     * Returns dto if newly unlocked, null if already had it or not found.
     */
    @Transactional
    public AchievementDto tryUnlock(UUID userId, String code) {
        if (userAchievementRepository.existsByUserIdAndAchievementCode(userId, code)) {
            return null;
        }

        Achievement achievement = achievementRepository.findByCode(code).orElse(null);
        if (achievement == null) {
            log.warn("Achievement code {} not found", code);
            return null;
        }

        User user = userRepository.getReferenceById(userId);
        UserAchievement ua = UserAchievement.builder()
            .user(user)
            .achievement(achievement)
            .build();
        userAchievementRepository.save(ua);

        // Award XP for the achievement
        if (achievement.getXpReward() > 0) {
            xpService.awardXp(userId, achievement.getXpReward());
        }

        log.info("Achievement {} unlocked for user {}", code, userId);

        return AchievementDto.builder()
            .id(achievement.getId())
            .code(achievement.getCode())
            .name(achievement.getName())
            .description(achievement.getDescription())
            .icon(achievement.getIcon())
            .xpReward(achievement.getXpReward())
            .unlocked(true)
            .unlockedAt(ua.getUnlockedAt())
            .build();
    }

    /**
     * Evaluate and unlock applicable achievements.
     * Returns list of newly unlocked achievements.
     */
    @Transactional
    public List<AchievementDto> evaluateAchievements(UUID userId, AchievementEvaluationContext ctx) {
        List<AchievementDto> newlyUnlocked = new ArrayList<>();

        // Lesson achievements
        addIfNew(userId, "COMPLETE_FIRST_LESSON",       ctx.getLessonsCompleted() >= 1,   newlyUnlocked);
        addIfNew(userId, "COMPLETE_5_LESSONS",          ctx.getLessonsCompleted() >= 5,   newlyUnlocked);
        addIfNew(userId, "COMPLETE_10_LESSONS",         ctx.getLessonsCompleted() >= 10,  newlyUnlocked);
        addIfNew(userId, "COMPLETE_25_LESSONS",         ctx.getLessonsCompleted() >= 25,  newlyUnlocked);
        addIfNew(userId, "COMPLETE_ALL_LESSONS",        ctx.isAllLessonsCompleted(),      newlyUnlocked);

        // Quiz achievements
        addIfNew(userId, "COMPLETE_FIRST_QUIZ",         ctx.getQuizzesCompleted() >= 1,   newlyUnlocked);
        addIfNew(userId, "PASS_FIRST_QUIZ",             ctx.getQuizzesPassed() >= 1,      newlyUnlocked);
        addIfNew(userId, "PERFECT_SCORE_FIRST",         ctx.getPerfectScores() >= 1,      newlyUnlocked);
        addIfNew(userId, "COMPLETE_10_QUIZZES",         ctx.getQuizzesCompleted() >= 10,  newlyUnlocked);
        addIfNew(userId, "PASS_10_QUIZZES",             ctx.getQuizzesPassed() >= 10,     newlyUnlocked);
        addIfNew(userId, "PERFECT_SCORE_5",             ctx.getPerfectScores() >= 5,      newlyUnlocked);

        // Streak achievements
        addIfNew(userId, "STREAK_3_DAYS",               ctx.getCurrentStreak() >= 3,      newlyUnlocked);
        addIfNew(userId, "STREAK_7_DAYS",               ctx.getCurrentStreak() >= 7,      newlyUnlocked);
        addIfNew(userId, "STREAK_14_DAYS",              ctx.getCurrentStreak() >= 14,     newlyUnlocked);
        addIfNew(userId, "STREAK_30_DAYS",              ctx.getCurrentStreak() >= 30,     newlyUnlocked);

        // Learning path achievements
        addIfNew(userId, "COMPLETE_ANY_PATH",              !ctx.getCompletedPaths().isEmpty(),                                   newlyUnlocked);
        addIfNew(userId, "COMPLETE_PERSONAL_FINANCE_PATH", ctx.getCompletedPaths().contains("personal-finance-fundamentals"), newlyUnlocked);
        addIfNew(userId, "COMPLETE_INVESTING_PATH",        ctx.getCompletedPaths().contains("investing-for-beginners"),       newlyUnlocked);

        // XP achievements
        addIfNew(userId, "EARN_1000_XP",                ctx.getTotalXp() >= 1000,         newlyUnlocked);
        addIfNew(userId, "EARN_5000_XP",                ctx.getTotalXp() >= 5000,         newlyUnlocked);

        // Level achievements
        addIfNew(userId, "REACH_LEVEL_5",               ctx.getCurrentLevel() >= 5,       newlyUnlocked);
        addIfNew(userId, "REACH_LEVEL_10",              ctx.getCurrentLevel() >= 10,      newlyUnlocked);

        return newlyUnlocked;
    }

    private void addIfNew(UUID userId, String code, boolean condition, List<AchievementDto> result) {
        if (condition) {
            AchievementDto dto = tryUnlock(userId, code);
            if (dto != null) result.add(dto);
        }
    }

    @lombok.Data
    @lombok.Builder
    @lombok.NoArgsConstructor
    @lombok.AllArgsConstructor
    public static class AchievementEvaluationContext {
        private long lessonsCompleted;
        private boolean allLessonsCompleted;
        private long quizzesCompleted;
        private long quizzesPassed;
        private long perfectScores;
        /** Slugs of the finished learning paths. */
        @lombok.Builder.Default
        private Set<String> completedPaths = Set.of();
        private int currentStreak;
        private int totalXp;
        private int currentLevel;
    }
}
