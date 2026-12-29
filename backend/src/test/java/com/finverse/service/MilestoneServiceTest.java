package com.finverse.service;

import com.finverse.dto.StreakDto;
import com.finverse.entity.User;
import com.finverse.repository.LessonProgressRepository;
import com.finverse.repository.LessonRepository;
import com.finverse.repository.QuizAttemptRepository;
import com.finverse.repository.UserLearningPathRepository;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class MilestoneServiceTest {

    @Mock UserRepository           userRepository;
    @Mock LessonRepository         lessonRepository;
    @Mock LessonProgressRepository lessonProgressRepository;
    @Mock QuizAttemptRepository    attemptRepository;
    @Mock UserLearningPathRepository userLearningPathRepository;
    @Mock StreakService            streakService;
    @Mock BadgeService             badgeService;
    @Mock AchievementService       achievementService;

    @InjectMocks MilestoneService service;

    @ParameterizedTest
    @CsvSource({"96, 97, false", "97, 97, true", "0, 0, false"})
    void allLessonsCompleted_isBasedOnPublishedLessons(long completed, long published, boolean expected) {
        UUID userId = UUID.randomUUID();
        when(userRepository.findById(userId)).thenReturn(Optional.of(User.builder().build()));
        when(streakService.getStreak(userId)).thenReturn(StreakDto.builder().build());
        when(lessonRepository.countByPublishedTrue()).thenReturn(published);
        when(lessonProgressRepository.countCompletedPublishedLessons(userId)).thenReturn(completed);

        service.unlockEarned(userId);

        var badges = ArgumentCaptor.forClass(BadgeService.BadgeEvaluationContext.class);
        var achievements = ArgumentCaptor.forClass(AchievementService.AchievementEvaluationContext.class);
        verify(badgeService).evaluateBadges(eq(userId), badges.capture());
        verify(achievementService).evaluateAchievements(eq(userId), achievements.capture());
        assertThat(badges.getValue().isAllLessonsCompleted()).isEqualTo(expected);
        assertThat(achievements.getValue().isAllLessonsCompleted()).isEqualTo(expected);
    }
}
