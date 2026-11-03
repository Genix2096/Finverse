package com.finverse.service.agent;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.finverse.dto.AgentDailyPlanItemDto;
import com.finverse.entity.AgentRecommendationType;
import com.finverse.entity.UserOnboarding;
import com.finverse.repository.AgentDailyPlanRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * Unit tests for {@link AgentDailyPlanService} plan generation logic.
 *
 * <p>Verifies that daily plans respect 15-, 30-, and 60-minute study commitments
 * and never exceed the user's configured time budget.
 */
class AgentDailyPlanTest {

    private AgentDecisionEngine    engine;
    private AgentDailyPlanService  planService;

    @BeforeEach
    void setUp() {
        engine = new AgentDecisionEngine();
        AgentDailyPlanRepository mockRepo = Mockito.mock(AgentDailyPlanRepository.class);
        planService = new AgentDailyPlanService(mockRepo, new ObjectMapper());
    }

    @Test
    @DisplayName("Daily plan respects 15-minute budget and never exceeds it")
    void dailyPlan_15minBudget() {
        UserLearningContext ctx = buildCtxWithBudget(15, true, 50.0);
        List<AgentDailyPlanItemDto> items = planService.buildItems(ctx, 15);

        assertThat(items).isNotEmpty();
        int totalMins = items.stream()
            .mapToInt(AgentDailyPlanItemDto::getEstimatedMinutes)
            .sum();
        assertThat(totalMins).isLessThanOrEqualTo(15);
    }

    @Test
    @DisplayName("Daily plan respects 30-minute budget and never exceeds it")
    void dailyPlan_30minBudget() {
        UserLearningContext ctx = buildCtxWithBudget(30, true, 65.0);
        List<AgentDailyPlanItemDto> items = planService.buildItems(ctx, 30);

        assertThat(items).isNotEmpty();
        int totalMins = items.stream()
            .mapToInt(AgentDailyPlanItemDto::getEstimatedMinutes)
            .sum();
        assertThat(totalMins).isLessThanOrEqualTo(30);
    }

    @Test
    @DisplayName("Daily plan respects 60-minute budget and includes multiple activities")
    void dailyPlan_60minBudget() {
        UserLearningContext ctx = buildCtxWithBudget(60, true, 65.0);
        List<AgentDailyPlanItemDto> items = planService.buildItems(ctx, 60);

        assertThat(items).hasSizeGreaterThanOrEqualTo(2);
        int totalMins = items.stream()
            .mapToInt(AgentDailyPlanItemDto::getEstimatedMinutes)
            .sum();
        assertThat(totalMins).isLessThanOrEqualTo(60);

        List<ScoredAction> actions = engine.score(ctx);
        boolean hasNextLesson = actions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.NEXT_LESSON);
        assertThat(hasNextLesson).isTrue();
    }

    @Test
    @DisplayName("Empty user history still produces a valid introductory daily plan within budget")
    void dailyPlan_emptyHistoryFallback() {
        UserLearningContext emptyCtx = UserLearningContext.builder()
            .userId(UUID.randomUUID())
            .userDisplayName("New Learner")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(15)
            .build();

        List<AgentDailyPlanItemDto> items = planService.buildItems(emptyCtx, 15);
        assertThat(items).hasSize(1);
        assertThat(items.get(0).getEstimatedMinutes()).isLessThanOrEqualTo(15);
    }

    private UserLearningContext buildCtxWithBudget(int budget, boolean hasPath, double avgScore) {
        return UserLearningContext.builder()
            .userId(UUID.randomUUID())
            .userDisplayName("Test")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(budget)
            .hasActiveLearningPath(hasPath)
            .activeLearningPathSlug("investing-for-beginners")
            .activeLearningPathTitle("Investing for Beginners")
            .currentLessonSlug("test-lesson")
            .currentLessonTitle("Test Lesson")
            .currentLessonEstimatedMinutes(Math.min(budget, 15))
            .roadmapCompletedNodes(3).roadmapTotalNodes(9)
            .roadmapProgressPercent(33.0)
            .hasQuizData(true)
            .totalQuizAttempts(3)
            .overallAvgScore(avgScore)
            .weakCategoryName(avgScore < 70 ? "Investing" : null)
            .weakCategorySlug(avgScore < 70 ? "investing" : null)
            .weakCategoryId(avgScore < 70 ? UUID.randomUUID() : null)
            .weakCategoryAvgScore(avgScore < 70 ? avgScore : 0)
            .weakLessonSlug(avgScore < 70 ? "test-lesson" : null)
            .weakLessonTitle(avgScore < 70 ? "Test Lesson" : null)
            .latestQuizScoreForCurrentLesson(avgScore)
            .currentLessonQuizFailed(avgScore < 60)
            .currentLessonQuizBorderline(avgScore >= 60 && avgScore < 74)
            .currentLessonCompleted(avgScore >= 70)
            .completedLessonsCount(3)
            .currentStreakDays(2)
            .xpPoints(100)
            .level(2)
            .dictionaryBookmarksCount(1)
            .topDictionaryTermSlug("sip")
            .topDictionaryTermTitle("SIP (Systematic Investment Plan)")
            .hasRelevantNews(true)
            .relevantNewsSlug("rbi-monetary-policy-update")
            .relevantNewsTitle("RBI Monetary Policy Holds Repo Rate")
            .recentMilestone(false)
            .build();
    }
}
