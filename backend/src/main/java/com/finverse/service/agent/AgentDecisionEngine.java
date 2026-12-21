package com.finverse.service.agent;

import com.finverse.entity.AgentRecommendationType;
import com.finverse.entity.UserOnboarding;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.*;

/**
 * SCORE step of the agent pipeline — 100% deterministic Java.
 *
 * <p>Evaluates the user's {@link UserLearningContext} and produces a ranked list
 * of {@link ScoredAction} candidates with transparent 0–100 priority scores.
 *
 * <h3>Scoring Weights</h3>
 * <ul>
 *   <li>Weak topic severity (quiz score below 70%): up to 40 pts</li>
 *   <li>Roadmap blockage / progress momentum: up to 35 pts</li>
 *   <li>Quiz failure / borderline pass: up to 30 pts</li>
 *   <li>Goal alignment (onboarding goal matches action): up to 20 pts</li>
 *   <li>Engagement & streak bonus: up to 10 pts</li>
 * </ul>
 *
 * <p>Grok is NEVER called here. Decisions are purely rule-based and reproducible.
 */
@Slf4j
@Component
public class AgentDecisionEngine {

    private static final double WEAK_SCORE_THRESHOLD       = 70.0;
    private static final double QUIZ_FAIL_THRESHOLD        = 60.0;
    private static final double QUIZ_BORDERLINE_THRESHOLD  = 74.0;

    /**
     * Score all applicable actions for the given user context.
     *
     * @return sorted list of {@link ScoredAction} (highest score first, never empty)
     */
    public List<ScoredAction> score(UserLearningContext ctx) {
        List<ScoredAction> actions = new ArrayList<>();

        // ── 1. CELEBRATE_PROGRESS (highest priority if milestone reached) ──────
        if (ctx.isRecentMilestone() || isPathJustCompleted(ctx)) {
            actions.add(scoreCelebrateProgress(ctx));
        }

        // ── 2. REVIEW_WEAK_TOPIC (when user has a weak category below 70%) ────
        if (ctx.isHasQuizData() && ctx.getWeakCategoryName() != null
                && ctx.getWeakCategoryAvgScore() < WEAK_SCORE_THRESHOLD) {
            actions.add(scoreReviewWeakTopic(ctx));
        }

        // ── 3. RETAKE_QUIZ (last quiz attempt on current lesson failed) ────────
        if (ctx.isHasQuizData() && ctx.isCurrentLessonQuizFailed()
                && ctx.getCurrentLessonSlug() != null) {
            actions.add(scoreRetakeQuiz(ctx));
        }

        // ── 4. REVISE_BEFORE_ADVANCING (borderline pass 60–74% OR missing prerequisite) ──
        if (ctx.isHasQuizData() && ctx.isCurrentLessonQuizBorderline()
                && !ctx.isCurrentLessonQuizFailed()
                && ctx.getCurrentLessonSlug() != null) {
            actions.add(scoreReviseBeforeAdvancing(ctx));
        } else if (ctx.getMissingPrerequisiteLessonSlug() != null) {
            actions.add(scoreMissingPrerequisite(ctx));
        }

        // ── 5. NEXT_LESSON (advance on active roadmap or dynamic curriculum) ──
        if (ctx.getCurrentLessonSlug() != null && !ctx.isCurrentLessonQuizFailed()
                && (ctx.isHasActiveLearningPath() || !ctx.isCurrentLessonCompleted())) {
            actions.add(scoreNextLesson(ctx));
        }

        // ── 6. CONTINUE_ROADMAP (no active path or stalled) ───────────────────
        if (!ctx.isHasActiveLearningPath() || ctx.getRoadmapProgressPercent() < 100.0) {
            actions.add(scoreContinueRoadmap(ctx));
        }

        // ── 7. LEARN_DICTIONARY_TERM (reinforce vocabulary) ───────────────────
        if (ctx.getTopDictionaryTermSlug() != null || ctx.getDictionaryBookmarksCount() == 0) {
            actions.add(scoreLearnDictionaryTerm(ctx));
        }

        // ── 8. READ_RELEVANT_NEWS (connect learning to real markets) ──────────
        if (ctx.isHasRelevantNews() && ctx.getRelevantNewsSlug() != null) {
            actions.add(scoreReadRelevantNews(ctx));
        }

        // Sort descending by score
        actions.sort(Comparator.comparingDouble(ScoredAction::getScore).reversed());

        // Guarantee at least one fallback action
        if (actions.isEmpty()) {
            actions.add(buildFallbackAction(ctx));
        }

        log.debug("AgentDecisionEngine: scored {} actions for user {} — top={} ({})",
            actions.size(), ctx.getUserId(),
            actions.get(0).getType(), String.format("%.1f", actions.get(0).getScore()));

        return actions;
    }

    // ── Individual action scorers ──────────────────────────────────────────────

    private ScoredAction scoreCelebrateProgress(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();
        breakdown.put("milestone_bonus", 100.0);
        double total = Math.min(100.0, sum(breakdown));

        String title = ctx.getRoadmapProgressPercent() >= 100.0
            ? "🎉 You completed the " + ctx.getActiveLearningPathTitle() + " path!"
            : "🏆 Great milestone! You're at Level " + ctx.getLevel() + "!";

        String description = "Review your earned badges, XP milestones, and unlock your next advanced financial roadmap.";

        String reason = String.format(
            "You've completed %d lessons and reached %d XP (Level %d). " +
            "Celebrate your consistency and choose your next challenge!",
            ctx.getCompletedLessonsCount(), ctx.getXpPoints(), ctx.getLevel());

        return ScoredAction.builder()
            .type(AgentRecommendationType.CELEBRATE_PROGRESS)
            .score(total)
            .title(title)
            .description(description)
            .deterministicReason(reason)
            .targetUrl("/achievements")
            .estimatedMinutes(5)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreReviewWeakTopic(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();

        // Severity: the lower the score below 70%, the more urgent (base 20 + up to 25 pts)
        double deficit = WEAK_SCORE_THRESHOLD - ctx.getWeakCategoryAvgScore();
        double severityScore = 20.0 + Math.min(25.0, (deficit / WEAK_SCORE_THRESHOLD) * 50.0);
        breakdown.put("weak_topic_severity", round(severityScore));

        // Goal alignment: +20 if weak topic matches user's learning goal
        double goalBonus = isWeakTopicAlignedWithGoal(ctx) ? 20.0 : 10.0;
        breakdown.put("goal_alignment", goalBonus);

        // Roadmap impact: +20 if user is on an active path
        double roadmapImpact = ctx.isHasActiveLearningPath() ? 20.0 : 10.0;
        breakdown.put("roadmap_impact", roadmapImpact);

        // Attempt depth: more attempts with low score = more confirmed weakness (up to 10 pts)
        double attemptWeight = Math.min(10.0, ctx.getTotalQuizAttempts() * 2.0);
        breakdown.put("attempt_confidence", round(attemptWeight));

        double total = Math.min(95.0, sum(breakdown));

        String lessonTitle = ctx.getWeakLessonTitle() != null
            ? ctx.getWeakLessonTitle()
            : ctx.getWeakCategoryName() + " Fundamentals";

        String description = String.format(
            "Strengthen your foundation in %s by reviewing %s before moving to advanced modules.",
            ctx.getWeakCategoryName(), lessonTitle);

        String reason = String.format(
            "Your average quiz score in %s is %.0f%% (below the 70%% mastery target). " +
            "Reviewing '%s' will strengthen your foundation before advancing.",
            ctx.getWeakCategoryName(), ctx.getWeakCategoryAvgScore(), lessonTitle);

        String lessonUrl = buildLessonUrl(ctx.getWeakLessonCategorySlug(), ctx.getWeakLessonSlug());

        return ScoredAction.builder()
            .type(AgentRecommendationType.REVIEW_WEAK_TOPIC)
            .score(round(total))
            .title("Review Weak Topic: " + lessonTitle)
            .description(description)
            .deterministicReason(reason)
            .targetCategoryId(ctx.getWeakCategoryId())
            .targetLessonId(ctx.getWeakLessonId())
            .targetSlug(ctx.getWeakLessonSlug())
            .targetUrl(lessonUrl)
            .estimatedMinutes(15)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreRetakeQuiz(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();

        // Urgency based on how far below 60% the score was (up to 35 pts)
        double failDepth = Math.max(0, QUIZ_FAIL_THRESHOLD - ctx.getLatestQuizScoreForCurrentLesson());
        double urgency = 25.0 + Math.min(15.0, (failDepth / QUIZ_FAIL_THRESHOLD) * 20.0);
        breakdown.put("quiz_failure_urgency", round(urgency));

        // Blocks roadmap progression (+25 pts)
        breakdown.put("roadmap_blocker", 25.0);

        // Goal alignment (+15 pts)
        breakdown.put("goal_alignment", 15.0);

        double total = Math.min(92.0, sum(breakdown));

        String description = String.format(
            "Retake the %s assessment to reach the 70%% mastery benchmark and unlock the next module.",
            ctx.getCurrentLessonTitle());

        String reason = String.format(
            "You scored %.0f%% on the '%s' quiz (pass mark: 70%%). " +
            "A quick review and retake will unlock the next step in your learning path.",
            ctx.getLatestQuizScoreForCurrentLesson(), ctx.getCurrentLessonTitle());

        return ScoredAction.builder()
            .type(AgentRecommendationType.RETAKE_QUIZ)
            .score(round(total))
            .title("Retake Quiz: " + ctx.getCurrentLessonTitle())
            .description(description)
            .deterministicReason(reason)
            .targetLessonId(ctx.getCurrentLessonId())
            .targetSlug(ctx.getCurrentLessonSlug())
            .targetUrl("/quizzes/" + ctx.getCurrentLessonSlug())
            .estimatedMinutes(10)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreReviseBeforeAdvancing(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();
        breakdown.put("borderline_quiz_score", 30.0);
        breakdown.put("retention_boost", 20.0);
        breakdown.put("goal_alignment", 15.0);
        double total = Math.min(80.0, sum(breakdown));

        String description = String.format(
            "Consolidate key concepts in %s so you are fully prepared for upcoming advanced lessons.",
            ctx.getCurrentLessonTitle());

        String reason = String.format(
            "You passed '%s' with %.0f%% — a solid effort, but a quick 10-minute revision " +
            "will solidify key concepts before the next lesson builds on them.",
            ctx.getCurrentLessonTitle(), ctx.getLatestQuizScoreForCurrentLesson());

        String lessonUrl = buildLessonUrl(ctx.getCurrentLessonCategorySlug(), ctx.getCurrentLessonSlug());

        return ScoredAction.builder()
            .type(AgentRecommendationType.REVISE_BEFORE_ADVANCING)
            .score(round(total))
            .title("Quick Revision: " + ctx.getCurrentLessonTitle())
            .description(description)
            .deterministicReason(reason)
            .targetLessonId(ctx.getCurrentLessonId())
            .targetSlug(ctx.getCurrentLessonSlug())
            .targetUrl(lessonUrl)
            .estimatedMinutes(10)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreMissingPrerequisite(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();
        breakdown.put("prerequisite_gap", 35.0);
        breakdown.put("foundation_priority", 25.0);
        breakdown.put("goal_alignment", 15.0);
        double total = Math.min(85.0, sum(breakdown));

        String prereqTitle = ctx.getMissingPrerequisiteLessonTitle();
        String description = String.format(
            "Complete the foundational prerequisite '%s' before tackling '%s'.",
            prereqTitle, ctx.getCurrentLessonTitle());

        String reason = String.format(
            "'%s' builds directly on concepts taught in '%s'. Completing this prerequisite lesson first " +
            "will make advanced topics much clearer.",
            ctx.getCurrentLessonTitle() != null ? ctx.getCurrentLessonTitle() : "Your current module",
            prereqTitle);

        String lessonUrl = buildLessonUrl(
            ctx.getMissingPrerequisiteCategorySlug(), ctx.getMissingPrerequisiteLessonSlug());

        return ScoredAction.builder()
            .type(AgentRecommendationType.REVISE_BEFORE_ADVANCING)
            .score(round(total))
            .title("Complete Prerequisite: " + prereqTitle)
            .description(description)
            .deterministicReason(reason)
            .targetLessonId(ctx.getMissingPrerequisiteLessonId())
            .targetSlug(ctx.getMissingPrerequisiteLessonSlug())
            .targetUrl(lessonUrl)
            .estimatedMinutes(ctx.getMissingPrerequisiteMinutes() > 0 ? ctx.getMissingPrerequisiteMinutes() : 12)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreNextLesson(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();

        // Base progression priority (35 pts)
        breakdown.put("roadmap_progression", 35.0);

        // Momentum bonus: if user has a streak or good quiz scores (+20 pts)
        double momentumBonus = 0.0;
        if (ctx.getOverallAvgScore() >= WEAK_SCORE_THRESHOLD) momentumBonus += 15.0;
        if (ctx.getCurrentStreakDays() > 0) momentumBonus += Math.min(10.0, ctx.getCurrentStreakDays() * 2.0);
        breakdown.put("momentum_bonus", round(momentumBonus));

        // Goal alignment (+20 pts)
        breakdown.put("goal_alignment", 20.0);

        // Study time fit: +10 if lesson fits within daily budget
        int lessonMins = ctx.getCurrentLessonEstimatedMinutes() > 0
            ? ctx.getCurrentLessonEstimatedMinutes() : 15;
        double timeFit = lessonMins <= ctx.getDailyStudyMinutes() ? 10.0 : 5.0;
        breakdown.put("time_budget_fit", timeFit);

        double total = Math.min(90.0, sum(breakdown));

        String pathInfo = ctx.getActiveLearningPathTitle() != null
            ? " in your '" + ctx.getActiveLearningPathTitle() + "' roadmap"
            : " aligned with your " + (ctx.getLearningGoal() != null ? ctx.getLearningGoal().name().toLowerCase().replace('_', ' ') : "finance") + " goal";

        String description = String.format(
            "Estimated %d min read%s. Builds progressive mastery toward your financial goal.",
            lessonMins, pathInfo);

        String reason = String.format(
            "'%s' is your next recommended lesson%s (%.0f%% path complete, ~%d min read).",
            ctx.getCurrentLessonTitle(), pathInfo,
            ctx.getRoadmapProgressPercent(), lessonMins);

        String lessonUrl = buildLessonUrl(ctx.getCurrentLessonCategorySlug(), ctx.getCurrentLessonSlug());

        return ScoredAction.builder()
            .type(AgentRecommendationType.NEXT_LESSON)
            .score(round(total))
            .title("Continue Learning: " + ctx.getCurrentLessonTitle())
            .description(description)
            .deterministicReason(reason)
            .targetLessonId(ctx.getCurrentLessonId())
            .targetSlug(ctx.getCurrentLessonSlug())
            .targetUrl(lessonUrl)
            .estimatedMinutes(lessonMins)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreContinueRoadmap(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();

        if (!ctx.isHasActiveLearningPath()) {
            // New user who hasn't started a roadmap yet — high priority!
            breakdown.put("onboarding_start", 50.0);
            breakdown.put("goal_alignment", 20.0);
        } else {
            breakdown.put("roadmap_continuation", 30.0);
            breakdown.put("completion_proximity",
                round(Math.min(15.0, ctx.getRoadmapProgressPercent() * 0.15)));
        }

        double total = Math.min(85.0, sum(breakdown));

        String pathSlug = ctx.getActiveLearningPathSlug() != null
            ? ctx.getActiveLearningPathSlug()
            : (ctx.getRecommendedPathSlug() != null ? ctx.getRecommendedPathSlug() : "investing-for-beginners");

        String title = ctx.isHasActiveLearningPath()
            ? "Continue Your Roadmap: " + ctx.getActiveLearningPathTitle()
            : "Start Your Recommended Learning Roadmap";

        String description = ctx.isHasActiveLearningPath()
            ? String.format("You have completed %d of %d nodes (%.0f%%). Keep your momentum going!",
                ctx.getRoadmapCompletedNodes(), ctx.getRoadmapTotalNodes(), ctx.getRoadmapProgressPercent())
            : "Enroll in a structured step-by-step financial learning path tailored to your onboarding profile.";

        String reason = ctx.isHasActiveLearningPath()
            ? String.format("You're %d/%d lessons through '%s' (%.0f%% complete). Keep the momentum going!",
                ctx.getRoadmapCompletedNodes(), ctx.getRoadmapTotalNodes(),
                ctx.getActiveLearningPathTitle(), ctx.getRoadmapProgressPercent())
            : "Based on your learning goal and knowledge level, we've prepared a structured roadmap to guide your journey step by step.";

        return ScoredAction.builder()
            .type(AgentRecommendationType.CONTINUE_ROADMAP)
            .score(round(total))
            .title(title)
            .description(description)
            .deterministicReason(reason)
            .targetSlug(pathSlug)
            .targetUrl("/roadmap")
            .estimatedMinutes(15)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreLearnDictionaryTerm(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();
        breakdown.put("vocabulary_reinforcement", 25.0);
        breakdown.put("quick_win_bonus", 15.0);
        if (ctx.getDictionaryBookmarksCount() > 0) {
            breakdown.put("bookmark_review", 10.0);
        }
        double total = Math.min(55.0, sum(breakdown));

        boolean hasTerm = ctx.getTopDictionaryTermSlug() != null;
        String title = hasTerm
            ? "Review Bookmarked Term: " + ctx.getTopDictionaryTermTitle()
            : "Explore Financial Terms in the Dictionary";

        String description = hasTerm
            ? "Revisit practical definitions, formulas, and real-world Indian examples for " + ctx.getTopDictionaryTermTitle() + "."
            : "Master key financial terminology with concise definitions and practical Indian market examples.";

        String reason = hasTerm
            ? String.format("You bookmarked '%s' earlier. A 5-minute review will lock this concept into long-term memory.",
                ctx.getTopDictionaryTermTitle())
            : "Building a strong financial vocabulary makes every lesson and market news article easier to understand.";

        return ScoredAction.builder()
            .type(AgentRecommendationType.LEARN_DICTIONARY_TERM)
            .score(round(total))
            .title(title)
            .description(description)
            .deterministicReason(reason)
            .targetDictionaryTermId(ctx.getTopDictionaryTermId())
            .targetSlug(ctx.getTopDictionaryTermSlug())
            .targetUrl(hasTerm ? "/dictionary/" + ctx.getTopDictionaryTermSlug() : "/dictionary")
            .estimatedMinutes(5)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction scoreReadRelevantNews(UserLearningContext ctx) {
        Map<String, Double> breakdown = new LinkedHashMap<>();
        breakdown.put("market_awareness", 25.0);
        breakdown.put("goal_relevance", 15.0);
        if (ctx.getNewsBookmarksCount() > 0) {
            breakdown.put("bookmark_interest", 5.0);
        }
        double total = Math.min(50.0, sum(breakdown));

        String description = "Connect your classroom finance concepts to live macroeconomic and Indian market developments.";

        String reason = String.format(
            "Stay connected to real-world finance: '%s' is directly relevant to your %s learning goal.",
            ctx.getRelevantNewsTitle(),
            ctx.getLearningGoal() != null ? ctx.getLearningGoal().name().toLowerCase().replace('_', ' ') : "finance");

        return ScoredAction.builder()
            .type(AgentRecommendationType.READ_RELEVANT_NEWS)
            .score(round(total))
            .title("Read Market News: " + truncate(ctx.getRelevantNewsTitle(), 60))
            .description(description)
            .deterministicReason(reason)
            .targetNewsArticleId(ctx.getRelevantNewsArticleId())
            .targetSlug(ctx.getRelevantNewsSlug())
            .targetUrl("/news/" + ctx.getRelevantNewsSlug())
            .estimatedMinutes(5)
            .scoreBreakdown(breakdown)
            .build();
    }

    private ScoredAction buildFallbackAction(UserLearningContext ctx) {
        return ScoredAction.builder()
            .type(AgentRecommendationType.CONTINUE_ROADMAP)
            .score(50.0)
            .title("Start Your Personalised Financial Learning Journey")
            .description("Explore structured finance lessons across 16 categories from Budgeting to Stocks and Taxation.")
            .deterministicReason("Explore our structured learning paths to build lasting financial confidence step by step.")
            .targetUrl("/roadmap")
            .estimatedMinutes(15)
            .scoreBreakdown(Map.of("default_start", 50.0))
            .build();
    }

    // ── Helpers ───────────────────────────────────────────────────────────────

    private String buildLessonUrl(String categorySlug, String lessonSlug) {
        if (lessonSlug == null) return "/learn";
        if (categorySlug != null && !categorySlug.isBlank()) {
            return "/learn/" + categorySlug + "/" + lessonSlug;
        }
        // Lesson pages are nested under a category, so a bare slug would 404
        return "/learn";
    }

    private boolean isPathJustCompleted(UserLearningContext ctx) {
        return ctx.isHasActiveLearningPath()
            && ctx.getRoadmapTotalNodes() > 0
            && ctx.getRoadmapCompletedNodes() >= ctx.getRoadmapTotalNodes();
    }

    private boolean isWeakTopicAlignedWithGoal(UserLearningContext ctx) {
        if (ctx.getLearningGoal() == null || ctx.getWeakCategorySlug() == null) return false;
        String slug = ctx.getWeakCategorySlug().toLowerCase();
        return switch (ctx.getLearningGoal()) {
            case INVESTING  -> slug.contains("invest") || slug.contains("stock") || slug.contains("mutual") || slug.contains("etf") || slug.contains("bond");
            case SAVING     -> slug.contains("sav") || slug.contains("emerg") || slug.contains("bank");
            case BUDGETING  -> slug.contains("budget") || slug.contains("sav") || slug.contains("personal") || slug.contains("loan") || slug.contains("credit");
            case TAXATION   -> slug.contains("tax");
            case RETIREMENT -> slug.contains("retire") || slug.contains("pension");
            case INSURANCE  -> slug.contains("insur") || slug.contains("emerg");
        };
    }

    private double sum(Map<String, Double> map) {
        return map.values().stream().mapToDouble(Double::doubleValue).sum();
    }

    private double round(double val) {
        return Math.round(val * 10.0) / 10.0;
    }

    private String truncate(String s, int maxLen) {
        if (s == null) return "";
        return s.length() <= maxLen ? s : s.substring(0, maxLen - 1) + "…";
    }
}
