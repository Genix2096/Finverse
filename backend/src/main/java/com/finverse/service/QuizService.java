package com.finverse.service;

import com.finverse.dto.*;
import com.finverse.entity.*;
import com.finverse.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class QuizService {

    private final QuizQuestionRepository   questionRepository;
    private final QuizOptionRepository     optionRepository;
    private final QuizAttemptRepository    attemptRepository;
    private final QuizResultRepository     resultRepository;
    private final LessonRepository         lessonRepository;
    private final UserRepository           userRepository;
    private final LessonProgressRepository lessonProgressRepository;
    private final XpService                xpService;
    private final StreakService            streakService;
    private final BadgeService             badgeService;
    private final AchievementService       achievementService;

    // ─── Fetch quiz questions for a lesson ──────────────────────

    @Transactional(readOnly = true)
    public QuizDto getQuizForLesson(String lessonSlug) {
        Lesson lesson = lessonRepository.findBySlug(lessonSlug)
            .orElseThrow(() -> new RuntimeException("Lesson not found: " + lessonSlug));

        List<QuizQuestion> questions = questionRepository.findByLessonSlug(lessonSlug);
        if (questions.isEmpty()) {
            throw new RuntimeException("No quiz questions found for lesson: " + lessonSlug);
        }

        List<UUID> questionIds = questions.stream().map(BaseEntity::getId).collect(Collectors.toList());
        List<QuizOption> allOptions = optionRepository.findByQuestionIdIn(questionIds);

        Map<UUID, List<QuizOption>> optionsByQuestion = allOptions.stream()
            .collect(Collectors.groupingBy(o -> o.getQuestion().getId()));

        List<QuizQuestionDto> questionDtos = questions.stream().map(q -> {
            List<QuizOptionDto> opts = optionsByQuestion
                .getOrDefault(q.getId(), List.of())
                .stream()
                .map(o -> QuizOptionDto.builder()
                    .id(o.getId())
                    .optionText(o.getOptionText())
                    .displayOrder(o.getDisplayOrder())
                    .build())
                .collect(Collectors.toList());

            return QuizQuestionDto.builder()
                .id(q.getId())
                .questionText(q.getQuestionText())
                .difficulty(q.getDifficulty().name())
                .points(q.getPoints())
                .displayOrder(q.getDisplayOrder())
                .options(opts)
                .build();
        }).collect(Collectors.toList());

        int totalPoints = questions.stream().mapToInt(QuizQuestion::getPoints).sum();

        return QuizDto.builder()
            .lessonSlug(lesson.getSlug())
            .lessonTitle(lesson.getTitle())
            .totalQuestions(questions.size())
            .totalPoints(totalPoints)
            .questions(questionDtos)
            .build();
    }

    // ─── Get all quizzes summary (lessons that have quizzes) ────

    @Transactional(readOnly = true)
    public List<LessonSummaryWithQuizDto> getAllQuizSummaries() {
        // Get distinct lesson IDs that have questions
        List<Lesson> allLessons = lessonRepository.findAll();
        List<LessonSummaryWithQuizDto> result = new ArrayList<>();

        for (Lesson lesson : allLessons) {
            long count = questionRepository.countByLessonId(lesson.getId());
            if (count > 0) {
                result.add(LessonSummaryWithQuizDto.builder()
                    .lessonSlug(lesson.getSlug())
                    .lessonTitle(lesson.getTitle())
                    .difficulty(lesson.getDifficulty().name())
                    .questionCount((int) count)
                    .categoryName(lesson.getCategory().getName())
                    .build());
            }
        }

        return result;
    }

    // ─── Submit quiz ─────────────────────────────────────────────

    @Transactional
    public QuizAttemptResultDto submitQuiz(UUID userId, QuizSubmitRequest request) {
        String slug = request.getLessonSlug();

        Lesson lesson = lessonRepository.findBySlug(slug)
            .orElseThrow(() -> new RuntimeException("Lesson not found: " + slug));

        List<QuizQuestion> questions = questionRepository.findByLessonSlug(slug);
        if (questions.isEmpty()) {
            throw new RuntimeException("No quiz found for: " + slug);
        }

        // Build question map
        Map<UUID, QuizQuestion> questionMap = questions.stream()
            .collect(Collectors.toMap(q -> q.getId(), q -> q));

        // Load all options for these questions
        List<UUID> qIds = questions.stream().map(BaseEntity::getId).collect(Collectors.toList());
        List<QuizOption> allOptions = optionRepository.findByQuestionIdIn(qIds);
        Map<UUID, List<QuizOption>> optsByQ = allOptions.stream()
            .collect(Collectors.groupingBy(o -> o.getQuestion().getId()));

        // Evaluate each answer
        int totalScore    = 0;
        int maxScore      = questions.stream().mapToInt(QuizQuestion::getPoints).sum();
        int correctCount  = 0;
        List<QuizResultItemDto> resultItems = new ArrayList<>();

        User user   = userRepository.getReferenceById(userId);

        // Create the attempt first (need ID for result rows)
        QuizAttempt attempt = QuizAttempt.builder()
            .user(user)
            .lesson(lesson)
            .totalQuestions(questions.size())
            .maxScore(maxScore)
            .build();
        // Save draft — we'll update scores after eval
        attempt = attemptRepository.save(attempt);

        Set<UUID> answeredQuestionIds = new HashSet<>();

        for (QuizAnswerDto answer : request.getAnswers()) {
            QuizQuestion question = questionMap.get(answer.getQuestionId());
            if (question == null) continue;
            // Only the first answer to each question counts
            if (!answeredQuestionIds.add(question.getId())) continue;

            List<QuizOption> opts = optsByQ.getOrDefault(question.getId(), List.of());
            QuizOption correct   = opts.stream().filter(QuizOption::isCorrect).findFirst().orElse(null);
            QuizOption selected  = answer.getSelectedOptionId() == null ? null :
                opts.stream().filter(o -> o.getId().equals(answer.getSelectedOptionId())).findFirst().orElse(null);

            boolean isCorrect = selected != null && selected.isCorrect();

            if (isCorrect) {
                totalScore += question.getPoints();
                correctCount++;
            }

            QuizResult qr = QuizResult.builder()
                .attempt(attempt)
                .question(question)
                .selectedOption(selected)
                .correct(isCorrect)
                .build();
            resultRepository.save(qr);

            resultItems.add(QuizResultItemDto.builder()
                .questionId(question.getId())
                .questionText(question.getQuestionText())
                .explanation(question.getExplanation())
                .selectedOptionId(selected != null ? selected.getId() : null)
                .selectedOptionText(selected != null ? selected.getOptionText() : null)
                .correctOptionId(correct != null ? correct.getId() : null)
                .correctOptionText(correct != null ? correct.getOptionText() : null)
                .correct(isCorrect)
                .points(isCorrect ? question.getPoints() : 0)
                .build());
        }

        boolean passed      = maxScore > 0 && (double) totalScore / maxScore >= 0.6;
        boolean perfectScore = totalScore == maxScore;

        // Calculate XP. A retake only tops up what earlier attempts at this quiz already gave.
        int xpEarned = 0;
        if (passed)       xpEarned = XpService.XP_QUIZ_PASS;
        if (perfectScore) xpEarned = XpService.XP_QUIZ_PERFECT;
        int xpAwarded = Math.max(0,
            xpEarned - attemptRepository.sumXpAwarded(userId, lesson.getId()));

        // Update attempt
        attempt.setScore(totalScore);
        attempt.setCorrectCount(correctCount);
        attempt.setXpAwarded(xpAwarded);
        attempt.setPassed(passed);
        attempt.setPerfectScore(perfectScore);
        attemptRepository.save(attempt);

        // Award XP
        if (xpAwarded > 0) {
            xpService.awardXp(userId, xpAwarded);
        }

        // Record streak activity
        streakService.recordActivity(userId);

        // Reload user for current stats
        User freshUser = userRepository.findById(userId).orElseThrow();

        // Evaluate badges and achievements
        long lessonsCompleted = lessonProgressRepository.findByUserIdAndCompletedTrue(userId).size();
        long quizzesCompleted = attemptRepository.countByUserId(userId);
        long quizzesPassed    = attemptRepository.countByUserIdAndPassedTrue(userId);
        long perfects         = attemptRepository.countByUserIdAndPerfectScoreTrue(userId);
        StreakDto streakInfo  = streakService.getStreak(userId);

        BadgeService.BadgeEvaluationContext bCtx = BadgeService.BadgeEvaluationContext.builder()
            .lessonsCompleted(lessonsCompleted)
            .allLessonsCompleted(false) // simplified — can be enhanced
            .quizzesCompleted(quizzesCompleted)
            .perfectScores(perfects)
            .currentStreak(streakInfo.getCurrentStreak())
            .totalXp(freshUser.getXpPoints())
            .currentLevel(freshUser.getLevel())
            .build();

        AchievementService.AchievementEvaluationContext aCtx = AchievementService.AchievementEvaluationContext.builder()
            .lessonsCompleted(lessonsCompleted)
            .allLessonsCompleted(false)
            .quizzesCompleted(quizzesCompleted)
            .quizzesPassed(quizzesPassed)
            .perfectScores(perfects)
            .currentStreak(streakInfo.getCurrentStreak())
            .totalXp(freshUser.getXpPoints())
            .currentLevel(freshUser.getLevel())
            .build();

        List<BadgeDto>       newBadges       = badgeService.evaluateBadges(userId, bCtx);
        List<AchievementDto> newAchievements = achievementService.evaluateAchievements(userId, aCtx);

        double percentage = maxScore > 0 ? (double) totalScore / maxScore * 100 : 0;

        return QuizAttemptResultDto.builder()
            .attemptId(attempt.getId())
            .lessonSlug(lesson.getSlug())
            .lessonTitle(lesson.getTitle())
            .score(totalScore)
            .maxScore(maxScore)
            .correctCount(correctCount)
            .totalQuestions(questions.size())
            .xpAwarded(xpAwarded)
            .passed(passed)
            .perfectScore(perfectScore)
            .percentage(Math.round(percentage * 10.0) / 10.0)
            .completedAt(attempt.getCompletedAt())
            .results(resultItems)
            .newBadgesUnlocked(newBadges)
            .newAchievementsUnlocked(newAchievements)
            .build();
    }

    // ─── Quiz history for user ────────────────────────────────────

    @Transactional(readOnly = true)
    public List<QuizAttemptSummaryDto> getQuizHistory(UUID userId) {
        return attemptRepository.findByUserIdOrderByCompletedAtDesc(userId)
            .stream()
            .map(a -> {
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
            }).collect(Collectors.toList());
    }
}
