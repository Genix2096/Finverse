package com.finverse.service;

import com.finverse.dto.XpSummaryDto;
import com.finverse.entity.User;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

/**
 * XP and Level management service.
 *
 * Level thresholds (cumulative XP required):
 *  Level  1:      0 XP
 *  Level  2:    100 XP
 *  Level  3:    250 XP
 *  Level  4:    500 XP
 *  Level  5:    900 XP
 *  Level  6:  1,400 XP
 *  Level  7:  2,000 XP
 *  Level  8:  2,700 XP
 *  Level  9:  3,500 XP
 *  Level 10:  4,400 XP
 *  Level N:   4,400 + 500*(N-10) XP  (for N > 10)
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class XpService {

    // XP award constants
    public static final int XP_LESSON_READ     = 10;
    public static final int XP_QUIZ_PASS       = 50;
    public static final int XP_QUIZ_PERFECT    = 100;
    public static final int XP_DAILY_STREAK    = 25;
    public static final int XP_BOOKMARK_LESSON = 5;

    // Level thresholds for levels 1–10
    private static final int[] LEVEL_THRESHOLDS = {
        0, 100, 250, 500, 900, 1400, 2000, 2700, 3500, 4400
    };
    private static final int XP_PER_LEVEL_AFTER_10 = 500;

    private final UserRepository userRepository;

    /** Award XP to a user and update level if needed. Returns new XP total. */
    @Transactional
    public int awardXp(UUID userId, int xp) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new RuntimeException("User not found: " + userId));

        int newXp   = user.getXpPoints() + xp;
        int newLevel = computeLevel(newXp);

        user.setXpPoints(newXp);
        user.setLevel(newLevel);
        userRepository.save(user);

        log.debug("Awarded {} XP to user {}. Total: {}, Level: {}", xp, userId, newXp, newLevel);
        return newXp;
    }

    /** Takes XP back, for example for a deleted post. The total never goes below zero. */
    @Transactional
    public void takeBackXp(UUID userId, int xp) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new RuntimeException("User not found: " + userId));

        user.setXpPoints(Math.max(0, user.getXpPoints() - xp));
        user.setLevel(computeLevel(user.getXpPoints()));
        userRepository.save(user);
        log.debug("Took back {} XP from user {}. Total: {}", xp, userId, user.getXpPoints());
    }

    /** Compute the user level for a given XP total. */
    public int computeLevel(int xp) {
        if (xp < 0) return 1;

        // Levels beyond 10: the inverse of xpForLevel
        int lastFixedThreshold = LEVEL_THRESHOLDS[LEVEL_THRESHOLDS.length - 1];
        if (xp >= lastFixedThreshold) {
            return LEVEL_THRESHOLDS.length + (xp - lastFixedThreshold) / XP_PER_LEVEL_AFTER_10;
        }

        // Check fixed thresholds (levels 1–10)
        for (int i = LEVEL_THRESHOLDS.length - 1; i >= 0; i--) {
            if (xp >= LEVEL_THRESHOLDS[i]) {
                return i + 1;
            }
        }
        return 1;
    }

    /** Compute the XP threshold to reach a given level. */
    public int xpForLevel(int level) {
        if (level <= 1) return 0;
        if (level <= LEVEL_THRESHOLDS.length) {
            return LEVEL_THRESHOLDS[level - 1];
        }
        // levels beyond 10
        return LEVEL_THRESHOLDS[LEVEL_THRESHOLDS.length - 1]
            + XP_PER_LEVEL_AFTER_10 * (level - LEVEL_THRESHOLDS.length);
    }

    /** Total XP, level and the progress towards the next level. */
    public XpSummaryDto summary(User user) {
        int totalXp    = user.getXpPoints();
        int level      = user.getLevel();
        int xpForLevel = xpForLevel(level);
        int xpForNext  = xpForLevel(level + 1);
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
            .levelTitle(levelTitle(level))
            .build();
    }

    /** Human-readable level title. */
    public String levelTitle(int level) {
        return switch (level) {
            case 1  -> "Novice";
            case 2  -> "Explorer";
            case 3  -> "Learner";
            case 4  -> "Apprentice";
            case 5  -> "Student";
            case 6  -> "Practitioner";
            case 7  -> "Analyst";
            case 8  -> "Strategist";
            case 9  -> "Expert";
            case 10 -> "Master";
            default -> level <= 15 ? "Elite" : level <= 20 ? "Finance Guru" : "Legend";
        };
    }
}
