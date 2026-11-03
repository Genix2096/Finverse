package com.finverse.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.finverse.dto.*;
import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.*;
import com.finverse.service.agent.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

/**
 * Orchestrates the full Personal Finance Intelligence Agent pipeline:
 *
 * <pre>
 * 1. OBSERVE   — UserContextCollector.collect()
 * 2. COLLECT   — Enrich context with quiz scores for current lesson
 * 3. ANALYZE   — AgentDecisionEngine.score()
 * 4. PLAN      — AgentActionPlanner.plan()
 * 5. EXPLAIN   — AgentExplanationService.generateReason()
 * 6. EXECUTE   — Persist AgentRecommendation entities
 * 7. RETURN    — AgentRunResultDto
 * </pre>
 *
 * <p>The agent is stateful (via the DB) and adaptive: future runs observe
 * the result of previous recommendations.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class PersonalFinanceAgent {

    private static final double QUIZ_FAIL_THRESHOLD       = 60.0;
    private static final double QUIZ_BORDERLINE_THRESHOLD = 74.0;
    private static final int    EXPIRY_DAYS               = 7;

    private final UserContextCollector           contextCollector;
    private final AgentDecisionEngine            decisionEngine;
    private final AgentActionPlanner             actionPlanner;
    private final AgentExplanationService        explanationService;
    private final AgentDailyPlanService          dailyPlanService;
    private final AgentRecommendationRepository  recommendationRepo;
    private final QuizAttemptRepository          quizAttemptRepo;
    private final LessonProgressRepository       lessonProgressRepo;
    private final NewsArticleRepository          newsArticleRepo;
    private final ObjectMapper                   objectMapper;

    // ── EXECUTE: run the full agent pipeline ──────────────────────────────────

    @Transactional
    public AgentRunResultDto run(User user) {
        log.info("PersonalFinanceAgent: running for user {}", user.getId());

        // 1. EXPIRE old PENDING/VIEWED recommendations (older than 7 days or past expiresAt)
        expireOldRecommendations();

        // 2. OBSERVE — collect all signals
        UserLearningContext ctx = collectFullContext(user);

        // 3. ANALYZE — score all possible actions
        List<ScoredAction> scored = decisionEngine.score(ctx);

        // 4. PLAN — deduplicate and select top-N
        List<ScoredAction> planned = actionPlanner.plan(user.getId(), scored);

        // 5. EXPLAIN & STORE — generate Grok reasons (with deterministic fallback) and persist
        boolean aiEnhanced = false;
        List<AgentRecommendation> newRecs = new ArrayList<>();
        for (ScoredAction action : planned) {
            String reason = explanationService.generateReason(action, ctx);
            if (reason != null && !reason.equals(action.getDeterministicReason())) {
                aiEnhanced = true;
            }
            AgentRecommendation rec = persist(user, action, reason);
            newRecs.add(rec);
        }

        // 6. RETURN — load all active recommendations + user context overview
        List<AgentRecommendation> allActive = recommendationRepo.findActiveByUserId(user.getId());
        List<AgentRecommendationDto> dtos = allActive.stream()
            .map(this::toDto)
            .collect(Collectors.toList());

        AgentRecommendationDto top = dtos.isEmpty() ? null : dtos.get(0);
        String summary = buildAgentSummary(ctx, newRecs.size(), scored);

        log.info("PersonalFinanceAgent: completed — {} new recs, {} total active, aiEnhanced={}",
                 newRecs.size(), allActive.size(), aiEnhanced);

        return buildRunResultDto(ctx, newRecs.size(), dtos, top, aiEnhanced, summary);
    }

    // ── READ: overview + current active recommendations ───────────────────────

    @Transactional(readOnly = true)
    public AgentRunResultDto getOverview(User user) {
        UserLearningContext ctx = collectFullContext(user);
        List<AgentRecommendationDto> dtos = recommendationRepo.findActiveByUserId(user.getId())
            .stream().map(this::toDto).collect(Collectors.toList());
        AgentRecommendationDto top = dtos.isEmpty() ? null : dtos.get(0);
        String summary = dtos.isEmpty()
            ? "Run your Finance Agent to generate personalised learning recommendations."
            : String.format("You have %d active recommendation%s ready for your %d-minute daily study goal.",
                dtos.size(), dtos.size() == 1 ? "" : "s", ctx.getDailyStudyMinutes());

        return buildRunResultDto(ctx, 0, dtos, top, false, summary);
    }

    @Transactional(readOnly = true)
    public List<AgentRecommendationDto> getRecommendations(User user) {
        return recommendationRepo.findActiveByUserId(user.getId())
            .stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional
    public AgentRecommendationDto getTopRecommendation(User user) {
        expireOldRecommendations();
        List<AgentRecommendation> recs = recommendationRepo
            .findTopByUserId(user.getId(), PageRequest.of(0, 1));
        if (recs.isEmpty()) return null;
        AgentRecommendation rec = recs.get(0);
        if (rec.getStatus() == AgentRecommendationStatus.PENDING) {
            rec.setStatus(AgentRecommendationStatus.VIEWED);
            rec = recommendationRepo.save(rec);
        }
        return toDto(rec);
    }

    // ── WRITE: accept / dismiss ────────────────────────────────────────────────

    @Transactional
    public AgentRecommendationDto accept(User user, UUID recId) {
        AgentRecommendation rec = findOwnedRec(user, recId);
        rec.setStatus(AgentRecommendationStatus.ACCEPTED);
        rec.setActedAt(LocalDateTime.now());
        return toDto(recommendationRepo.save(rec));
    }

    @Transactional
    public AgentRecommendationDto dismiss(User user, UUID recId) {
        AgentRecommendation rec = findOwnedRec(user, recId);
        rec.setStatus(AgentRecommendationStatus.DISMISSED);
        rec.setActedAt(LocalDateTime.now());
        return toDto(recommendationRepo.save(rec));
    }

    // ── READ: history ──────────────────────────────────────────────────────────

    @Transactional(readOnly = true)
    public List<AgentHistoryDto> getHistory(User user) {
        return recommendationRepo.findHistoryByUserId(user.getId(), PageRequest.of(0, 30))
            .stream().map(this::toHistoryDto).collect(Collectors.toList());
    }

    // ── Daily Plan ─────────────────────────────────────────────────────────────

    @Transactional
    public AgentDailyPlanDto getDailyPlan(User user) {
        UserLearningContext ctx = collectFullContext(user);
        return dailyPlanService.getTodaysPlan(user, ctx);
    }

    @Transactional
    public AgentDailyPlanDto regenerateDailyPlan(User user) {
        UserLearningContext ctx = collectFullContext(user);
        return dailyPlanService.regenerate(user, ctx);
    }

    // ── Private Helpers ────────────────────────────────────────────────────────

    private UserLearningContext collectFullContext(User user) {
        UserLearningContext ctx = contextCollector.collect(user);
        ctx = enrichWithCurrentLessonQuiz(user, ctx);
        ctx = enrichWithRelevantNews(ctx);
        return ctx;
    }

    private UserLearningContext enrichWithCurrentLessonQuiz(User user, UserLearningContext ctx) {
        if (ctx.getCurrentLessonSlug() == null) return ctx;
        try {
            List<QuizAttempt> attempts = quizAttemptRepo
                .findByUserIdAndLessonSlug(user.getId(), ctx.getCurrentLessonSlug());
            if (attempts.isEmpty()) return ctx;

            QuizAttempt latest = attempts.get(0); // sorted desc by completedAt
            double pct = latest.getMaxScore() > 0
                ? (double) latest.getScore() / latest.getMaxScore() * 100 : 0;

            boolean lessonCompleted = lessonProgressRepo
                .findByUserIdAndLessonId(user.getId(), latest.getLesson().getId())
                .map(LessonProgress::isCompleted)
                .orElse(false);

            return ctx.toBuilder()
                .latestQuizScoreForCurrentLesson(pct)
                .currentLessonQuizFailed(pct < QUIZ_FAIL_THRESHOLD)
                .currentLessonQuizBorderline(pct >= QUIZ_FAIL_THRESHOLD && pct < QUIZ_BORDERLINE_THRESHOLD)
                .currentLessonCompleted(lessonCompleted)
                .build();
        } catch (Exception ex) {
            log.debug("PersonalFinanceAgent: quiz enrichment failed: {}", ex.getMessage());
            return ctx;
        }
    }

    private UserLearningContext enrichWithRelevantNews(UserLearningContext ctx) {
        if (ctx.isHasRelevantNews()) return ctx;
        try {
            NewsCategory cat = goalToNewsCategory(ctx.getLearningGoal());
            if (cat == null) return ctx;
            List<NewsArticle> articles = newsArticleRepo
                .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(cat, PageRequest.of(0, 1))
                .getContent();
            if (articles.isEmpty()) return ctx;
            NewsArticle a = articles.get(0);
            return ctx.toBuilder()
                .hasRelevantNews(true)
                .relevantNewsSlug(a.getSlug())
                .relevantNewsTitle(a.getTitle())
                .relevantNewsArticleId(a.getId())
                .build();
        } catch (Exception ex) {
            log.debug("PersonalFinanceAgent: news enrichment failed: {}", ex.getMessage());
            return ctx;
        }
    }

    private NewsCategory goalToNewsCategory(UserOnboarding.LearningGoal goal) {
        if (goal == null) return NewsCategory.PERSONAL_FINANCE;
        return switch (goal) {
            case INVESTING  -> NewsCategory.STOCKS;
            case TAXATION   -> NewsCategory.TAX;
            case RETIREMENT -> NewsCategory.MUTUAL_FUNDS;
            case SAVING, BUDGETING, INSURANCE -> NewsCategory.PERSONAL_FINANCE;
        };
    }

    private AgentRecommendation persist(User user, ScoredAction action, String reason) {
        String metadata = null;
        try {
            metadata = objectMapper.writeValueAsString(action.getScoreBreakdown());
        } catch (JsonProcessingException ex) {
            log.debug("Could not serialise score breakdown: {}", ex.getMessage());
        }

        LocalDateTime now = LocalDateTime.now();
        return recommendationRepo.save(AgentRecommendation.builder()
            .user(user)
            .recommendationType(action.getType())
            .status(AgentRecommendationStatus.PENDING)
            .title(action.getTitle())
            .description(action.getDescription())
            .reason(reason)
            .priorityScore(action.getScore())
            .targetLessonId(action.getTargetLessonId())
            .targetCategoryId(action.getTargetCategoryId())
            .targetNewsArticleId(action.getTargetNewsArticleId())
            .targetDictionaryTermId(action.getTargetDictionaryTermId())
            .targetLessonSlug(action.getTargetSlug())
            .targetResourceUrl(action.getTargetUrl())
            .estimatedMinutes(action.getEstimatedMinutes())
            .metadata(metadata)
            .expiresAt(now.plusDays(EXPIRY_DAYS))
            .build());
    }

    private void expireOldRecommendations() {
        try {
            LocalDateTime now = LocalDateTime.now();
            LocalDateTime cutoff = now.minusDays(EXPIRY_DAYS);
            int expired = recommendationRepo.expireOldRecommendations(cutoff, now);
            if (expired > 0) {
                log.info("PersonalFinanceAgent: expired {} old recommendations", expired);
            }
        } catch (Exception ex) {
            log.warn("PersonalFinanceAgent: expiry failed: {}", ex.getMessage());
        }
    }

    private AgentRecommendation findOwnedRec(User user, UUID id) {
        return recommendationRepo.findByIdAndUserId(id, user.getId())
            .orElseThrow(() -> new FinVerseException(
                "Recommendation not found or access denied", HttpStatus.NOT_FOUND));
    }

    private String buildAgentSummary(UserLearningContext ctx, int newCount, List<ScoredAction> scored) {
        String userName = ctx.getUserDisplayName() != null ? ctx.getUserDisplayName() : "there";
        if (scored.isEmpty()) {
            return "No new actions needed — keep up the great work!";
        }
        ScoredAction top = scored.get(0);
        String focus = resolveCurrentFocus(ctx);
        if (newCount > 0) {
            return String.format(
                "Hi %s! Based on your %s focus and %.0f%% quiz average, I prioritised '%s' (%d new recommendation%s generated).",
                userName, focus, ctx.getOverallAvgScore(), top.getTitle(),
                newCount, newCount == 1 ? "" : "s");
        }
        return String.format(
            "Hi %s! Your current active focus is %s. Complete your top recommendation ('%s') to advance your progress.",
            userName, focus, top.getTitle());
    }

    private String resolveCurrentFocus(UserLearningContext ctx) {
        if (ctx.getWeakCategoryName() != null && ctx.getWeakCategoryAvgScore() < 70) {
            return "Strengthening " + ctx.getWeakCategoryName();
        }
        if (ctx.isHasActiveLearningPath() && ctx.getActiveLearningPathTitle() != null) {
            return ctx.getActiveLearningPathTitle();
        }
        if (ctx.getCurrentLessonTitle() != null) {
            return ctx.getCurrentLessonTitle();
        }
        if (ctx.getLearningGoal() != null) {
            return formatEnum(ctx.getLearningGoal().name());
        }
        return "Personal Finance Foundations";
    }

    private String formatEnum(String raw) {
        if (raw == null || raw.isBlank()) return "General Finance";
        String lower = raw.toLowerCase().replace('_', ' ');
        return Character.toUpperCase(lower.charAt(0)) + lower.substring(1);
    }

    private AgentRunResultDto buildRunResultDto(
            UserLearningContext ctx,
            int newRecsCount,
            List<AgentRecommendationDto> dtos,
            AgentRecommendationDto top,
            boolean aiEnhanced,
            String summary) {
        return AgentRunResultDto.builder()
            .newRecommendations(newRecsCount)
            .recommendations(dtos)
            .topRecommendation(top)
            .aiEnhanced(aiEnhanced)
            .agentSummary(summary)
            .knowledgeLevel(ctx.getKnowledgeLevel() != null ? ctx.getKnowledgeLevel().name() : "BEGINNER")
            .learningGoal(ctx.getLearningGoal() != null ? ctx.getLearningGoal().name() : "INVESTING")
            .dailyStudyMinutes(ctx.getDailyStudyMinutes() > 0 ? ctx.getDailyStudyMinutes() : 30)
            .completedLessonsCount(ctx.getCompletedLessonsCount())
            .inProgressLessonsCount(ctx.getInProgressLessonsCount())
            .totalLessonsCount(ctx.getTotalLessonsCount())
            .currentFocus(resolveCurrentFocus(ctx))
            .roadmapProgressPercent(ctx.getRoadmapProgressPercent())
            .overallAvgQuizScore(ctx.getOverallAvgScore())
            .currentStreakDays(ctx.getCurrentStreakDays())
            .weakTopics(ctx.getWeakTopicNames() != null ? ctx.getWeakTopicNames() : List.of())
            .build();
    }

    private AgentRecommendationDto toDto(AgentRecommendation rec) {
        return AgentRecommendationDto.builder()
            .id(rec.getId())
            .recommendationType(rec.getRecommendationType() != null ? rec.getRecommendationType().name() : null)
            .status(rec.getStatus() != null ? rec.getStatus().name() : null)
            .title(rec.getTitle())
            .description(rec.getDescription())
            .reason(rec.getReason())
            .priorityScore(rec.getPriorityScore())
            .priority(scoreToPriority(rec.getPriorityScore()))
            .estimatedMinutes(rec.getEstimatedMinutes())
            .targetLessonId(rec.getTargetLessonId())
            .targetCategoryId(rec.getTargetCategoryId())
            .targetNewsArticleId(rec.getTargetNewsArticleId())
            .targetDictionaryTermId(rec.getTargetDictionaryTermId())
            .targetLessonSlug(rec.getTargetLessonSlug())
            .targetResourceUrl(rec.getTargetResourceUrl())
            .metadata(rec.getMetadata())
            .createdAt(rec.getCreatedAt())
            .actedAt(rec.getActedAt())
            .expiresAt(rec.getExpiresAt())
            .build();
    }

    private AgentHistoryDto toHistoryDto(AgentRecommendation rec) {
        return AgentHistoryDto.builder()
            .id(rec.getId())
            .recommendationType(rec.getRecommendationType() != null ? rec.getRecommendationType().name() : null)
            .status(rec.getStatus() != null ? rec.getStatus().name() : null)
            .title(rec.getTitle())
            .description(rec.getDescription())
            .reason(rec.getReason())
            .priorityScore(rec.getPriorityScore())
            .createdAt(rec.getCreatedAt())
            .actedAt(rec.getActedAt())
            .expiresAt(rec.getExpiresAt())
            .build();
    }

    private String scoreToPriority(double score) {
        if (score >= 80) return "CRITICAL";
        if (score >= 60) return "HIGH";
        if (score >= 40) return "MEDIUM";
        return "LOW";
    }
}
