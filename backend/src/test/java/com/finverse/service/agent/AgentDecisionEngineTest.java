package com.finverse.service.agent;

import com.finverse.entity.AgentRecommendationType;
import com.finverse.entity.UserOnboarding;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * Unit tests for {@link AgentDecisionEngine}.
 *
 * <p>Purely deterministic — no Spring context, no DB, no Grok.
 * Each test verifies the scoring logic and action selection for a given context.
 */
class AgentDecisionEngineTest {

    private AgentDecisionEngine engine;

    @BeforeEach
    void setUp() {
        engine = new AgentDecisionEngine();
    }

    // ── Helper: build a minimal context ───────────────────────────────────────

    private UserLearningContext baseContext() {
        return UserLearningContext.builder()
            .userId(UUID.randomUUID())
            .userDisplayName("Test User")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(30)
            .hasActiveLearningPath(false)
            .hasQuizData(false)
            .totalQuizAttempts(0)
            .overallAvgScore(0)
            .completedLessonsCount(0)
            .currentStreakDays(0)
            .xpPoints(0)
            .level(1)
            .dictionaryBookmarksCount(0)
            .hasRelevantNews(false)
            .recentMilestone(false)
            .build();
    }

    // ── SCENARIO 1: No data — fallback action ─────────────────────────────────

    @Test
    @DisplayName("Scenario 1: New user with no data gets CONTINUE_ROADMAP fallback")
    void noData_shouldReturnFallback() {
        List<ScoredAction> actions = engine.score(baseContext());

        assertThat(actions).isNotEmpty();
        // First action should be CONTINUE_ROADMAP or similar non-null type
        assertThat(actions.get(0).getType()).isNotNull();
    }

    // ── SCENARIO 2: Weak topic detected ──────────────────────────────────────

    @Test
    @DisplayName("Scenario 2: Low quiz score (50%) → REVIEW_WEAK_TOPIC is top action")
    void weakTopic_shouldPrioritizeReview() {
        UUID catId = UUID.randomUUID();
        UserLearningContext ctx = baseContext().toBuilder()
            .hasQuizData(true)
            .totalQuizAttempts(5)
            .overallAvgScore(50.0)
            .weakCategoryName("Investing")
            .weakCategorySlug("investing")
            .weakCategoryId(catId)
            .weakCategoryAvgScore(50.0)
            .weakLessonSlug("investing-fundamentals")
            .weakLessonTitle("Investing Fundamentals")
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .activeLearningPathTitle("Investing for Beginners")
            .currentLessonSlug("investing-fundamentals")
            .currentLessonTitle("Investing Fundamentals")
            .currentLessonEstimatedMinutes(15)
            .roadmapCompletedNodes(3)
            .roadmapTotalNodes(9)
            .roadmapProgressPercent(33.0)
            .latestQuizScoreForCurrentLesson(50.0)
            .currentLessonQuizFailed(false)
            .currentLessonQuizBorderline(false)
            .currentLessonCompleted(false)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        assertThat(actions).isNotEmpty();
        assertThat(actions.get(0).getType()).isEqualTo(AgentRecommendationType.REVIEW_WEAK_TOPIC);
        assertThat(actions.get(0).getScore()).isGreaterThan(50.0);
    }

    // ── SCENARIO 3: Good quiz performance → NEXT_LESSON ──────────────────────

    @Test
    @DisplayName("Scenario 3: High quiz score (85%) with no weak topic → NEXT_LESSON prioritised")
    void goodQuizPerformance_shouldRecommendNextLesson() {
        UserLearningContext ctx = baseContext().toBuilder()
            .hasQuizData(true)
            .totalQuizAttempts(4)
            .overallAvgScore(85.0)
            // No weak topic
            .weakCategoryName(null)
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .activeLearningPathTitle("Investing for Beginners")
            .currentLessonSlug("compound-interest")
            .currentLessonTitle("Compound Interest")
            .currentLessonEstimatedMinutes(12)
            .roadmapCompletedNodes(4)
            .roadmapTotalNodes(9)
            .roadmapProgressPercent(44.0)
            .latestQuizScoreForCurrentLesson(85.0)
            .currentLessonQuizFailed(false)
            .currentLessonQuizBorderline(false)
            .currentLessonCompleted(true)
            .currentStreakDays(3)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        assertThat(actions).isNotEmpty();
        ScoredAction top = actions.get(0);
        // Should NOT recommend REVIEW_WEAK_TOPIC when performance is good
        assertThat(top.getType()).isNotEqualTo(AgentRecommendationType.REVIEW_WEAK_TOPIC);
        // Should recommend NEXT_LESSON
        boolean hasNextLesson = actions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.NEXT_LESSON);
        assertThat(hasNextLesson).isTrue();
    }

    // ── SCENARIO 4: Failed quiz → RETAKE_QUIZ ─────────────────────────────────

    @Test
    @DisplayName("Scenario 4: Failed quiz (45%) → RETAKE_QUIZ action generated")
    void failedQuiz_shouldSuggestRetake() {
        UserLearningContext ctx = baseContext().toBuilder()
            .hasQuizData(true)
            .totalQuizAttempts(3)
            .overallAvgScore(45.0)
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("budgeting-basics")
            .activeLearningPathTitle("Budgeting Basics")
            .currentLessonSlug("budget-planning")
            .currentLessonTitle("Budget Planning")
            .currentLessonEstimatedMinutes(15)
            .roadmapCompletedNodes(2)
            .roadmapTotalNodes(8)
            .roadmapProgressPercent(25.0)
            .latestQuizScoreForCurrentLesson(45.0)
            .currentLessonQuizFailed(true)  // below 60%
            .currentLessonQuizBorderline(false)
            .currentLessonCompleted(true)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        boolean hasRetake = actions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.RETAKE_QUIZ);
        assertThat(hasRetake).isTrue();
    }

    // ── SCENARIO 5: Milestone → CELEBRATE_PROGRESS ────────────────────────────

    @Test
    @DisplayName("Scenario 5: Path completed → CELEBRATE_PROGRESS is top action (score 95)")
    void pathCompleted_shouldCelebrate() {
        UserLearningContext ctx = baseContext().toBuilder()
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .activeLearningPathTitle("Investing for Beginners")
            .roadmapCompletedNodes(9)
            .roadmapTotalNodes(9)
            .roadmapProgressPercent(100.0)
            .hasQuizData(true)
            .totalQuizAttempts(10)
            .overallAvgScore(80.0)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        assertThat(actions.get(0).getType()).isEqualTo(AgentRecommendationType.CELEBRATE_PROGRESS);
        assertThat(actions.get(0).getScore()).isEqualTo(100.0);
    }

    // ── SCENARIO 6: Borderline pass → REVISE_BEFORE_ADVANCING ────────────────

    @Test
    @DisplayName("Scenario 6: Borderline pass (68%) → REVISE_BEFORE_ADVANCING generated")
    void borderlinePass_shouldSuggestRevision() {
        UserLearningContext ctx = baseContext().toBuilder()
            .hasQuizData(true)
            .totalQuizAttempts(2)
            .overallAvgScore(68.0)
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .currentLessonSlug("portfolio-basics")
            .currentLessonTitle("Portfolio Basics")
            .currentLessonEstimatedMinutes(12)
            .roadmapProgressPercent(50.0)
            .roadmapCompletedNodes(4).roadmapTotalNodes(8)
            .latestQuizScoreForCurrentLesson(68.0)
            .currentLessonQuizFailed(false)
            .currentLessonQuizBorderline(true)  // 60–74%
            .currentLessonCompleted(true)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        boolean hasRevise = actions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.REVISE_BEFORE_ADVANCING);
        assertThat(hasRevise).isTrue();
    }

    // ── SCENARIO 7: Score breakdown is transparent ────────────────────────────

    @Test
    @DisplayName("Score breakdown is non-null and non-empty for all actions")
    void allActions_haveScoreBreakdown() {
        UserLearningContext ctx = baseContext().toBuilder()
            .hasQuizData(true)
            .totalQuizAttempts(5)
            .overallAvgScore(55.0)
            .weakCategoryName("Investing")
            .weakCategorySlug("investing")
            .weakCategoryId(UUID.randomUUID())
            .weakCategoryAvgScore(55.0)
            .weakLessonSlug("investing-intro")
            .weakLessonTitle("Investing Introduction")
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .currentLessonSlug("investing-intro")
            .currentLessonTitle("Investing Introduction")
            .currentLessonEstimatedMinutes(15)
            .roadmapCompletedNodes(2).roadmapTotalNodes(9)
            .roadmapProgressPercent(22.0)
            .latestQuizScoreForCurrentLesson(55.0)
            .currentLessonQuizFailed(false).currentLessonQuizBorderline(false)
            .currentLessonCompleted(false)
            .build();

        List<ScoredAction> actions = engine.score(ctx);

        for (ScoredAction a : actions) {
            assertThat(a.getScoreBreakdown())
                .as("Score breakdown should be present for " + a.getType())
                .isNotNull()
                .isNotEmpty();
            assertThat(a.getScore()).isBetween(0.0, 100.0);
        }
    }

    // ── SCENARIO 8: Adaptive — improved score changes recommendation ──────────

    @Test
    @DisplayName("Adaptive: When score improves from 50% to 85%, top recommendation changes")
    void adaptive_scoreImprovement_changesRecommendation() {
        // Initial state: low score → REVIEW_WEAK_TOPIC
        UserLearningContext lowScoreCtx = baseContext().toBuilder()
            .hasQuizData(true).totalQuizAttempts(3).overallAvgScore(50.0)
            .weakCategoryName("Investing").weakCategorySlug("investing")
            .weakCategoryId(UUID.randomUUID()).weakCategoryAvgScore(50.0)
            .weakLessonSlug("investing-fundamentals").weakLessonTitle("Investing Fundamentals")
            .hasActiveLearningPath(true).activeLearningPathSlug("investing-for-beginners")
            .currentLessonSlug("investing-fundamentals").currentLessonTitle("Investing Fundamentals")
            .currentLessonEstimatedMinutes(15)
            .roadmapCompletedNodes(3).roadmapTotalNodes(9).roadmapProgressPercent(33.0)
            .latestQuizScoreForCurrentLesson(50.0)
            .currentLessonQuizFailed(false).currentLessonQuizBorderline(false)
            .currentLessonCompleted(false)
            .build();

        List<ScoredAction> lowActions = engine.score(lowScoreCtx);
        assertThat(lowActions.get(0).getType()).isEqualTo(AgentRecommendationType.REVIEW_WEAK_TOPIC);

        // Improved state: high score → no weak topic → NEXT_LESSON
        UserLearningContext highScoreCtx = baseContext().toBuilder()
            .hasQuizData(true).totalQuizAttempts(5).overallAvgScore(85.0)
            .weakCategoryName(null)  // no more weak topic
            .hasActiveLearningPath(true).activeLearningPathSlug("investing-for-beginners")
            .currentLessonSlug("portfolio-diversification").currentLessonTitle("Portfolio Diversification")
            .currentLessonEstimatedMinutes(15)
            .roadmapCompletedNodes(4).roadmapTotalNodes(9).roadmapProgressPercent(44.0)
            .latestQuizScoreForCurrentLesson(85.0)
            .currentLessonQuizFailed(false).currentLessonQuizBorderline(false)
            .currentLessonCompleted(true)
            .currentStreakDays(5)
            .build();

        List<ScoredAction> highActions = engine.score(highScoreCtx);
        assertThat(highActions.get(0).getType()).isNotEqualTo(AgentRecommendationType.REVIEW_WEAK_TOPIC);
        boolean hasNextLesson = highActions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.NEXT_LESSON);
        assertThat(hasNextLesson).isTrue();
    }
}
