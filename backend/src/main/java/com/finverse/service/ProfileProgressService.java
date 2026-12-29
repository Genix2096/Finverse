package com.finverse.service;

import com.finverse.dto.ProfileProgressDto;
import com.finverse.dto.ProfileProgressDto.Activity;
import com.finverse.dto.ProfileProgressDto.Certificate;
import com.finverse.dto.ProfileProgressDto.QuizStats;
import com.finverse.dto.ProfileProgressDto.Topic;
import com.finverse.repository.QuizAttemptRepository;
import com.finverse.repository.UserActivityRepository;
import com.finverse.repository.UserLearningPathRepository;
import com.finverse.util.IndiaTime;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

/** Everything on the profile page that shows what the user has achieved. */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class ProfileProgressService {

    private final UserActivityRepository     activityRepository;
    private final UserLearningPathRepository userLearningPathRepository;
    private final QuizAttemptRepository      quizAttemptRepository;
    private final BadgeService               badgeService;

    public ProfileProgressDto getProgress(UUID userId) {
        LocalDate today = IndiaTime.today();
        LocalDate from  = today.minusYears(1).plusDays(1);

        return ProfileProgressDto.builder()
            .activity(new Activity(from, today, activityRepository.findDays(userId, from, today)))
            .badges(badgeService.getEarnedBadges(userId))
            .certificates(userLearningPathRepository.findCompletedByUserId(userId).stream()
                .map(path -> new Certificate(
                    path.getLearningPath().getTitle(), path.getLearningPath().getSlug(), path.getCompletedAt()))
                .toList())
            .quizStats(quizStats(userId))
            .build();
    }

    private QuizStats quizStats(UUID userId) {
        // Lowest average first
        List<Topic> topics = quizAttemptRepository.findCategoryScoresByUserId(userId).stream()
            .map(row -> new Topic((String) row[1], (Double) row[5], (Long) row[6]))
            .toList();

        // Weighted by attempts, so this is the average of all quizzes, as on the dashboard
        long attempts = topics.stream().mapToLong(Topic::attempts).sum();
        double average = attempts == 0 ? 0
            : topics.stream().mapToDouble(t -> t.averageScore() * t.attempts()).sum() / attempts;

        Topic weakest   = topics.isEmpty() ? null : rounded(topics.getFirst());
        Topic strongest = topics.isEmpty() ? null : rounded(topics.getLast());
        boolean comparable = weakest != null && weakest.averageScore() < strongest.averageScore();
        return new QuizStats(attempts, round(average), comparable ? strongest : null, comparable ? weakest : null);
    }

    private static Topic rounded(Topic topic) {
        return new Topic(topic.name(), round(topic.averageScore()), topic.attempts());
    }

    private static double round(double value) {
        return Math.round(value * 10) / 10.0;
    }
}
