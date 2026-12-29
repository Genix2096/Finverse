package com.finverse.service;

import com.finverse.dto.BadgeDto;
import com.finverse.entity.Badge;
import com.finverse.entity.User;
import com.finverse.entity.UserBadge;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.BadgeRepository;
import com.finverse.repository.UserBadgeRepository;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class BadgeService {

    private final BadgeRepository     badgeRepository;
    private final UserBadgeRepository userBadgeRepository;
    private final UserRepository      userRepository;

    /** Return all badges with earned status for a user. */
    @Transactional(readOnly = true)
    public List<BadgeDto> getAllBadgesForUser(UUID userId) {
        List<Badge> all         = badgeRepository.findAll();
        List<UserBadge> earned  = userBadgeRepository.findByUserIdWithBadge(userId);

        Set<String> earnedCodes = earned.stream()
            .map(ub -> ub.getBadge().getCode())
            .collect(Collectors.toSet());

        return all.stream().map(badge -> {
            UserBadge ub = earned.stream()
                .filter(e -> e.getBadge().getId().equals(badge.getId()))
                .findFirst().orElse(null);

            return BadgeDto.builder()
                .id(badge.getId())
                .code(badge.getCode())
                .name(badge.getName())
                .description(badge.getDescription())
                .icon(badge.getIcon())
                .color(badge.getColor())
                .earned(earnedCodes.contains(badge.getCode()))
                .earnedAt(ub != null ? ub.getEarnedAt() : null)
                .build();
        }).collect(Collectors.toList());
    }

    /** Earned badges only: pinned ones first, then the newest. */
    @Transactional(readOnly = true)
    public List<BadgeDto> getEarnedBadges(UUID userId) {
        return userBadgeRepository.findByUserIdPinnedFirst(userId).stream()
            .map(ub -> BadgeDto.builder()
                .id(ub.getBadge().getId())
                .code(ub.getBadge().getCode())
                .name(ub.getBadge().getName())
                .description(ub.getBadge().getDescription())
                .icon(ub.getBadge().getIcon())
                .color(ub.getBadge().getColor())
                .earned(true)
                .earnedAt(ub.getEarnedAt())
                .pinnedPosition(ub.getPinnedPosition())
                .build())
            .toList();
    }

    /**
     * Replaces the pinned badges, in the given order.
     *
     * @throws FinVerseException 400 if a badge is listed twice or has not been earned
     */
    @Transactional
    public void pinBadges(UUID userId, List<UUID> badgeIds) {
        if (new HashSet<>(badgeIds).size() < badgeIds.size()) {
            throw new FinVerseException("Each badge can only be pinned once.");
        }
        userBadgeRepository.clearPins(userId);
        for (int i = 0; i < badgeIds.size(); i++) {
            if (userBadgeRepository.pin(userId, badgeIds.get(i), i + 1) == 0) {
                throw new FinVerseException("You can only pin badges you have earned.");
            }
        }
    }

    /**
     * Try to unlock a badge by code for a user.
     * Returns the BadgeDto if newly unlocked, null if already had it or badge not found.
     */
    @Transactional
    public BadgeDto tryUnlock(UUID userId, String badgeCode) {
        if (userBadgeRepository.existsByUserIdAndBadgeCode(userId, badgeCode)) {
            return null; // already earned
        }

        Badge badge = badgeRepository.findByCode(badgeCode).orElse(null);
        if (badge == null) {
            log.warn("Badge code {} not found in DB", badgeCode);
            return null;
        }

        User user = userRepository.getReferenceById(userId);
        UserBadge ub = UserBadge.builder()
            .user(user)
            .badge(badge)
            .build();
        userBadgeRepository.save(ub);

        log.info("Badge {} unlocked for user {}", badgeCode, userId);

        return BadgeDto.builder()
            .id(badge.getId())
            .code(badge.getCode())
            .name(badge.getName())
            .description(badge.getDescription())
            .icon(badge.getIcon())
            .color(badge.getColor())
            .earned(true)
            .earnedAt(ub.getEarnedAt())
            .build();
    }

    /**
     * Evaluate and unlock all applicable badges based on current user stats.
     * Returns list of newly unlocked badges.
     */
    @Transactional
    public List<BadgeDto> evaluateBadges(UUID userId, BadgeEvaluationContext ctx) {
        List<BadgeDto> newlyUnlocked = new ArrayList<>();

        // Lesson milestones
        addIfNew(userId, "FIRST_LESSON",   ctx.getLessonsCompleted() >= 1,  newlyUnlocked);
        addIfNew(userId, "LESSON_5",       ctx.getLessonsCompleted() >= 5,  newlyUnlocked);
        addIfNew(userId, "LESSON_10",      ctx.getLessonsCompleted() >= 10, newlyUnlocked);
        addIfNew(userId, "LESSON_25",      ctx.getLessonsCompleted() >= 25, newlyUnlocked);
        addIfNew(userId, "LESSON_ALL",     ctx.isAllLessonsCompleted(),     newlyUnlocked);

        // Subjects: every published lesson of the category
        Set<String> categories = ctx.getCompletedCategories();
        addIfNew(userId, "BUDGETING_EXPERT",     categories.contains("budgeting"),           newlyUnlocked);
        addIfNew(userId, "INVESTOR",             categories.contains("stocks") || categories.contains("etfs"), newlyUnlocked);
        addIfNew(userId, "MUTUAL_FUND_EXPLORER", categories.contains("mutual-funds"),        newlyUnlocked);
        addIfNew(userId, "TAX_WIZARD",           categories.contains("taxation"),            newlyUnlocked);
        addIfNew(userId, "INSURANCE_GUARDIAN",   categories.contains("insurance"),           newlyUnlocked);
        addIfNew(userId, "RETIREMENT_PLANNER",   categories.contains("retirement-planning"), newlyUnlocked);

        // Quiz milestones
        addIfNew(userId, "FIRST_QUIZ",     ctx.getQuizzesCompleted() >= 1,  newlyUnlocked);
        addIfNew(userId, "QUIZ_5",         ctx.getQuizzesCompleted() >= 5,  newlyUnlocked);
        addIfNew(userId, "QUIZ_MASTER",    ctx.getQuizzesCompleted() >= 20, newlyUnlocked);
        addIfNew(userId, "PERFECT_SCORE",  ctx.getPerfectScores() >= 1,     newlyUnlocked);
        addIfNew(userId, "PERFECT_SCORE_5",ctx.getPerfectScores() >= 5,     newlyUnlocked);

        // Streak milestones
        addIfNew(userId, "STREAK_3",       ctx.getCurrentStreak() >= 3,     newlyUnlocked);
        addIfNew(userId, "STREAK_7",       ctx.getCurrentStreak() >= 7,     newlyUnlocked);
        addIfNew(userId, "STREAK_30",      ctx.getCurrentStreak() >= 30,    newlyUnlocked);

        // XP milestones
        addIfNew(userId, "XP_500",         ctx.getTotalXp() >= 500,         newlyUnlocked);
        addIfNew(userId, "XP_2000",        ctx.getTotalXp() >= 2000,        newlyUnlocked);
        addIfNew(userId, "XP_5000",        ctx.getTotalXp() >= 5000,        newlyUnlocked);

        // Level milestones
        addIfNew(userId, "LEVEL_5",        ctx.getCurrentLevel() >= 5,      newlyUnlocked);
        addIfNew(userId, "LEVEL_10",       ctx.getCurrentLevel() >= 10,     newlyUnlocked);
        addIfNew(userId, "LEVEL_20",       ctx.getCurrentLevel() >= 20,     newlyUnlocked);

        return newlyUnlocked;
    }

    private void addIfNew(UUID userId, String code, boolean condition, List<BadgeDto> result) {
        if (condition) {
            BadgeDto dto = tryUnlock(userId, code);
            if (dto != null) result.add(dto);
        }
    }

    /** Context object passed to badge evaluation. */
    @lombok.Data
    @lombok.Builder
    @lombok.NoArgsConstructor
    @lombok.AllArgsConstructor
    public static class BadgeEvaluationContext {
        private long lessonsCompleted;
        private boolean allLessonsCompleted;
        @lombok.Builder.Default
        private Set<String> completedCategories = Set.of();
        private long quizzesCompleted;
        private long perfectScores;
        private int currentStreak;
        private int totalXp;
        private int currentLevel;
    }
}
