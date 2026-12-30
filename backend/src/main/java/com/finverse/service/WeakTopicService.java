package com.finverse.service;

import com.finverse.dto.WeakTopicAnalysisDto;
import com.finverse.dto.WeakTopicDto;
import com.finverse.entity.QuizAttempt;
import com.finverse.entity.User;
import com.finverse.repository.QuizAttemptRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Analyses a user's quiz performance to identify weak topics.
 *
 * <p><strong>Algorithm:</strong>
 * <ol>
 *   <li>Load all quiz attempts for the user (eager fetch lesson + category).</li>
 *   <li>Group attempts by category and compute the average percentage score.</li>
 *   <li>Mark a category as "weak" if its average score is below {@code WEAK_THRESHOLD}.</li>
 *   <li>For each weak category, find the lesson with the lowest individual score
 *       to recommend for revision.</li>
 * </ol>
 */
@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class WeakTopicService {

    /** A category is weak if the user's average score is below this percentage. */
    static final double WEAK_THRESHOLD = 70.0;

    private final QuizAttemptRepository quizAttemptRepository;

    // ─── Public API ───────────────────────────────────────────────

    /**
     * Build the full weak-topic analysis for the given user.
     */
    public WeakTopicAnalysisDto analyse(User user) {
        List<QuizAttempt> attempts = quizAttemptRepository
                .findByUserIdOrderByCompletedAtDesc(user.getId());

        if (attempts.isEmpty()) {
            return WeakTopicAnalysisDto.builder()
                    .topics(List.of())
                    .weakTopics(List.of())
                    .totalAttempts(0)
                    .overallAvgScore(0)
                    .hasData(false)
                    .build();
        }

        // Group by category
        Map<UUID, List<QuizAttempt>> byCat = attempts.stream()
                .collect(Collectors.groupingBy(a -> a.getLesson().getCategory().getId()));

        List<WeakTopicDto> topics = byCat.values().stream()
                .map(this::toWeakTopic)
                .sorted(Comparator.comparingDouble(WeakTopicDto::getAvgScore))
                .collect(Collectors.toList());

        List<WeakTopicDto> weakTopics = topics.stream()
                .filter(WeakTopicDto::isWeak)
                .collect(Collectors.toList());

        // Of all quizzes, as on the dashboard. An average of the topics would count rare topics too much
        double overall = averagePercent(attempts);

        return WeakTopicAnalysisDto.builder()
                .topics(topics)
                .weakTopics(weakTopics)
                .totalAttempts(attempts.size())
                .overallAvgScore(overall)
                .hasData(true)
                .build();
    }

    // ─── Private helpers ──────────────────────────────────────────

    /** Average score in percent, with one decimal. */
    private static double averagePercent(List<QuizAttempt> attempts) {
        double avg = attempts.stream()
                .mapToDouble(a -> a.getMaxScore() > 0
                        ? (double) a.getScore() / a.getMaxScore() * 100 : 0)
                .average()
                .orElse(0);
        return Math.round(avg * 10.0) / 10.0;
    }

    private WeakTopicDto toWeakTopic(List<QuizAttempt> catAttempts) {
        QuizAttempt first = catAttempts.get(0);
        var category = first.getLesson().getCategory();

        double avg = averagePercent(catAttempts);
        boolean isWeak = avg < WEAK_THRESHOLD;

        // Find the lesson with the lowest score to recommend for revision
        QuizAttempt worst = catAttempts.stream()
                .min(Comparator.comparingDouble(a ->
                        a.getMaxScore() > 0 ? (double) a.getScore() / a.getMaxScore() : 1.0))
                .orElse(first);

        String recommendation = buildRecommendation(avg, isWeak);

        return WeakTopicDto.builder()
                .categoryId(category.getId())
                .categoryName(category.getName())
                .categorySlug(category.getSlug())
                .categoryIcon(category.getIcon())
                .categoryColor(category.getColor())
                .avgScore(avg)
                .attemptCount(catAttempts.size())
                .weak(isWeak)
                .recommendation(recommendation)
                .reviewLessonSlug(worst.getLesson().getSlug())
                .reviewLessonTitle(worst.getLesson().getTitle())
                .build();
    }

    private String buildRecommendation(double avg, boolean isWeak) {
        if (!isWeak) return "Keep it up! Score above 70%.";
        if (avg < 40) return "Review the lesson, then retake the quiz.";
        if (avg < 55) return "Retake the quiz after reviewing key concepts.";
        return "You're close! Brush up and retake the quiz.";
    }
}
