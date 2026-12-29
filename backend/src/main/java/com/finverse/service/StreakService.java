package com.finverse.service;

import com.finverse.dto.StreakDto;
import com.finverse.entity.DailyStreak;
import com.finverse.entity.User;
import com.finverse.repository.DailyStreakRepository;
import com.finverse.repository.UserActivityRepository;
import com.finverse.repository.UserRepository;
import com.finverse.util.IndiaTime;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class StreakService {

    private final DailyStreakRepository streakRepository;
    private final UserRepository        userRepository;
    private final XpService             xpService;
    private final UserActivityRepository activityRepository;

    /**
     * Record activity for today.
     * Returns true if a new streak day was recorded (XP was awarded).
     */
    @Transactional
    public boolean recordActivity(UUID userId) {
        LocalDate today = IndiaTime.today();

        DailyStreak streak = streakRepository.findByUserId(userId)
            .orElseGet(() -> {
                User user = userRepository.getReferenceById(userId);
                return DailyStreak.builder()
                    .user(user)
                    .currentStreak(0)
                    .longestStreak(0)
                    .build();
            });

        // Already recorded today — no change
        if (today.equals(streak.getLastActivityDate())) {
            return false;
        }

        LocalDate yesterday = today.minusDays(1);
        boolean isConsecutive = yesterday.equals(streak.getLastActivityDate());

        if (isConsecutive) {
            streak.setCurrentStreak(streak.getCurrentStreak() + 1);
        } else {
            // Streak broken or first day
            streak.setCurrentStreak(1);
        }

        if (streak.getCurrentStreak() > streak.getLongestStreak()) {
            streak.setLongestStreak(streak.getCurrentStreak());
        }

        streak.setLastActivityDate(today);
        streak.setUpdatedAt(LocalDateTime.now());
        streakRepository.save(streak);

        activityRepository.record(userId, today);

        // Award streak XP
        xpService.awardXp(userId, XpService.XP_DAILY_STREAK);
        log.debug("Streak updated for user {}. Current: {}", userId, streak.getCurrentStreak());

        return true;
    }

    @Transactional(readOnly = true)
    public StreakDto getStreak(UUID userId) {
        DailyStreak streak = streakRepository.findByUserId(userId).orElse(null);
        if (streak == null) {
            return StreakDto.builder()
                .currentStreak(0)
                .longestStreak(0)
                .activeToday(false)
                .build();
        }

        LocalDate today = IndiaTime.today();
        LocalDate last  = streak.getLastActivityDate();
        boolean activeToday = today.equals(last);
        // The saved number only changes on the next activity, so a missed day has to be noticed here
        boolean ongoing = last != null && !last.isBefore(today.minusDays(1));

        return StreakDto.builder()
            .currentStreak(ongoing ? streak.getCurrentStreak() : 0)
            .longestStreak(streak.getLongestStreak())
            .lastActivityDate(streak.getLastActivityDate())
            .activeToday(activeToday)
            .build();
    }
}
