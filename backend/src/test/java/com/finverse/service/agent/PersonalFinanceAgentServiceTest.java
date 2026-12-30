package com.finverse.service.agent;

import tools.jackson.databind.ObjectMapper;
import com.finverse.dto.AgentRecommendationDto;
import com.finverse.dto.AgentRunResultDto;
import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.*;
import com.finverse.service.PersonalFinanceAgent;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import org.springframework.http.HttpStatus;
import org.springframework.test.util.ReflectionTestUtils;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

/**
 * Comprehensive unit & service tests for Phase 11 Personal Finance Intelligence Agent.
 *
 * <p>Covers:
 * <ul>
 *   <li>No duplicate pending recommendations (AgentActionPlanner)</li>
 *   <li>Grok failure / unconfigured fallback (AgentExplanationService)</li>
 *   <li>User isolation between accounts</li>
 *   <li>Accept recommendation lifecycle</li>
 *   <li>Dismiss recommendation lifecycle</li>
 *   <li>Accessing another user's recommendation is rejected (404/403)</li>
 *   <li>Expired recommendation handling</li>
 *   <li>Prerequisite lesson detection & recommendation</li>
 * </ul>
 */
class PersonalFinanceAgentServiceTest {

    private AgentRecommendationRepository recommendationRepo;
    private QuizAttemptRepository         quizAttemptRepo;
    private LessonProgressRepository      lessonProgressRepo;
    private NewsArticleRepository         newsArticleRepo;
    private AgentDailyPlanRepository      dailyPlanRepo;

    private UserLearningContext      stubbedContext;
    private UserContextCollector     contextCollector;
    private AgentDecisionEngine      decisionEngine;
    private AgentActionPlanner       actionPlanner;
    private AgentExplanationService  explanationService;
    private AgentDailyPlanService    dailyPlanService;
    private PersonalFinanceAgent     agent;

    private User userA;
    private User userB;

    @BeforeEach
    void setUp() {
        // Mock only interfaces so JDK 24 runs without ByteBuddy concrete-class attachment issues
        recommendationRepo = Mockito.mock(AgentRecommendationRepository.class);
        quizAttemptRepo    = Mockito.mock(QuizAttemptRepository.class);
        lessonProgressRepo = Mockito.mock(LessonProgressRepository.class);
        newsArticleRepo    = Mockito.mock(NewsArticleRepository.class);
        dailyPlanRepo      = Mockito.mock(AgentDailyPlanRepository.class);

        contextCollector = new UserContextCollector(
            null, null, null, null, lessonProgressRepo,
            null, null, null, null, newsArticleRepo, null
        ) {
            @Override
            public UserLearningContext collect(User user) {
                return stubbedContext;
            }
        };

        decisionEngine     = new AgentDecisionEngine();
        actionPlanner      = new AgentActionPlanner(recommendationRepo);
        explanationService = new AgentExplanationService();
        ObjectMapper mapper = new ObjectMapper();
        dailyPlanService   = new AgentDailyPlanService(dailyPlanRepo, mapper);

        agent = new PersonalFinanceAgent(
            contextCollector,
            decisionEngine,
            actionPlanner,
            explanationService,
            dailyPlanService,
            recommendationRepo,
            quizAttemptRepo,
            lessonProgressRepo,
            newsArticleRepo,
            mapper
        );

        userA = User.builder()
            .email("userA@finverse.app")
            .firstName("Aarav")
            .xpPoints(250)
            .level(3)
            .build();
        userA.setId(UUID.randomUUID());

        userB = User.builder()
            .email("userB@finverse.app")
            .firstName("Diya")
            .xpPoints(100)
            .level(1)
            .build();
        userB.setId(UUID.randomUUID());
    }

    // ── CASE 5: No duplicate pending recommendations ─────────────────────────

    @Test
    @DisplayName("Case 5: AgentActionPlanner skips duplicate pending/viewed recommendations within 48h")
    void planner_shouldNotCreateDuplicatePendingRecommendations() {
        UUID lessonId = UUID.randomUUID();
        ScoredAction action1 = ScoredAction.builder()
            .type(AgentRecommendationType.NEXT_LESSON)
            .score(80.0)
            .title("Continue Learning: SIP vs Lump Sum Investing")
            .deterministicReason("Next lesson in your path.")
            .targetLessonId(lessonId)
            .targetSlug("sip-vs-lump-sum-investing")
            .estimatedMinutes(12)
            .scoreBreakdown(Map.of("roadmap_progression", 35.0))
            .build();

        // Simulate that this recommendation already exists as PENDING in DB
        when(recommendationRepo.existsDuplicate(
            eq(userA.getId()),
            eq(AgentRecommendationType.NEXT_LESSON),
            eq(lessonId),
            isNull(),
            isNull(),
            isNull(),
            eq("sip-vs-lump-sum-investing"),
            any(LocalDateTime.class)
        )).thenReturn(true);

        List<ScoredAction> planned = actionPlanner.plan(userA.getId(), List.of(action1));

        assertThat(planned).isEmpty();
    }

    // ── CASE 7: Grok failure fallback ────────────────────────────────────────

    @Test
    @DisplayName("Case 7: AgentExplanationService falls back to deterministic reason when Grok fails or is unavailable")
    void explanationService_shouldFallbackWhenGrokFails() {
        // Point Grok to an unreachable local port to simulate network/API failure
        ReflectionTestUtils.setField(explanationService, "grokApiKey", "test-invalid-key");
        ReflectionTestUtils.setField(explanationService, "grokBaseUrl", "http://localhost:1");
        ReflectionTestUtils.setField(explanationService, "model", "grok-3-mini");

        String deterministicReason = "Your average quiz score in Taxation is 52% (below the 70% mastery target).";
        ScoredAction action = ScoredAction.builder()
            .type(AgentRecommendationType.REVIEW_WEAK_TOPIC)
            .score(85.0)
            .title("Review Weak Topic: Old vs New Tax Regime")
            .deterministicReason(deterministicReason)
            .estimatedMinutes(15)
            .scoreBreakdown(Map.of("weak_topic_severity", 30.0))
            .build();

        UserLearningContext ctx = UserLearningContext.builder()
            .userId(userA.getId())
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.TAXATION)
            .dailyStudyMinutes(30)
            .overallAvgScore(52.0)
            .weakCategoryName("Taxation")
            .build();

        String resultReason = explanationService.generateReason(action, ctx);

        // Must never throw and must return the exact deterministic fallback reason
        assertThat(resultReason).isEqualTo(deterministicReason);
    }

    // ── CASE 9: User isolation between accounts ──────────────────────────────

    @Test
    @DisplayName("Case 9: Recommendations generated and queried for User A are isolated from User B")
    void userIsolation_betweenAccounts() {
        AgentRecommendation recA = AgentRecommendation.builder()
            .id(UUID.randomUUID())
            .user(userA)
            .recommendationType(AgentRecommendationType.NEXT_LESSON)
            .status(AgentRecommendationStatus.PENDING)
            .title("User A Lesson")
            .priorityScore(80.0)
            .estimatedMinutes(12)
            .build();

        when(recommendationRepo.findActiveByUserId(userA.getId())).thenReturn(List.of(recA));
        when(recommendationRepo.findActiveByUserId(userB.getId())).thenReturn(List.of());
        stubbedContext = UserLearningContext.builder().build();

        List<AgentRecommendationDto> listA = agent.getOverview(userA).getRecommendations();
        List<AgentRecommendationDto> listB = agent.getOverview(userB).getRecommendations();

        assertThat(listA).hasSize(1);
        assertThat(listA.get(0).getTitle()).isEqualTo("User A Lesson");
        assertThat(listB).isEmpty();
    }

    // ── CASE 10: Accept recommendation ───────────────────────────────────────

    @Test
    @DisplayName("Case 10: Accepting a recommendation transitions status to ACCEPTED and sets actedAt")
    void acceptRecommendation_updatesStatusAndTimestamp() {
        UUID recId = UUID.randomUUID();
        AgentRecommendation rec = AgentRecommendation.builder()
            .id(recId)
            .user(userA)
            .recommendationType(AgentRecommendationType.NEXT_LESSON)
            .status(AgentRecommendationStatus.PENDING)
            .title("Continue Learning: What is a Budget?")
            .priorityScore(78.0)
            .estimatedMinutes(10)
            .build();

        when(recommendationRepo.findByIdAndUserId(recId, userA.getId()))
            .thenReturn(Optional.of(rec));
        when(recommendationRepo.save(any(AgentRecommendation.class)))
            .thenAnswer(inv -> inv.getArgument(0));

        AgentRecommendationDto result = agent.accept(userA, recId);

        assertThat(result.getStatus()).isEqualTo("ACCEPTED");
        assertThat(result.getActedAt()).isNotNull();
        verify(recommendationRepo).save(rec);
    }

    // ── CASE 11: Dismiss recommendation ──────────────────────────────────────

    @Test
    @DisplayName("Case 11: Dismissing a recommendation transitions status to DISMISSED and sets actedAt")
    void dismissRecommendation_updatesStatusAndTimestamp() {
        UUID recId = UUID.randomUUID();
        AgentRecommendation rec = AgentRecommendation.builder()
            .id(recId)
            .user(userA)
            .recommendationType(AgentRecommendationType.READ_RELEVANT_NEWS)
            .status(AgentRecommendationStatus.VIEWED)
            .title("Read Market News: RBI Repo Rate Update")
            .priorityScore(45.0)
            .estimatedMinutes(5)
            .build();

        when(recommendationRepo.findByIdAndUserId(recId, userA.getId()))
            .thenReturn(Optional.of(rec));
        when(recommendationRepo.save(any(AgentRecommendation.class)))
            .thenAnswer(inv -> inv.getArgument(0));

        AgentRecommendationDto result = agent.dismiss(userA, recId);

        assertThat(result.getStatus()).isEqualTo("DISMISSED");
        assertThat(result.getActedAt()).isNotNull();
        verify(recommendationRepo).save(rec);
    }

    // ── CASE 12: Accessing another user's recommendation is rejected ─────────

    @Test
    @DisplayName("Case 12: User B attempting to accept or dismiss User A's recommendation is rejected with 404")
    void crossUserAccess_isRejected() {
        UUID recBelongingToUserA = UUID.randomUUID();

        // Repository returns empty when queried with User B's ID
        when(recommendationRepo.findByIdAndUserId(recBelongingToUserA, userB.getId()))
            .thenReturn(Optional.empty());

        assertThatThrownBy(() -> agent.accept(userB, recBelongingToUserA))
            .isInstanceOf(FinVerseException.class)
            .satisfies(ex -> assertThat(((FinVerseException) ex).getStatus()).isEqualTo(HttpStatus.NOT_FOUND));

        assertThatThrownBy(() -> agent.dismiss(userB, recBelongingToUserA))
            .isInstanceOf(FinVerseException.class)
            .satisfies(ex -> assertThat(((FinVerseException) ex).getStatus()).isEqualTo(HttpStatus.NOT_FOUND));

        verify(recommendationRepo, never()).save(any());
    }

    // ── CASE 13: Expired recommendation handling ─────────────────────────────

    @Test
    @DisplayName("Case 13: Running the agent expires stale recommendations and sets expiresAt on new ones")
    void runAgent_expiresOldRecommendationsAndSetsExpiresAt() {
        stubbedContext = UserLearningContext.builder()
            .userId(userA.getId())
            .userDisplayName("Aarav")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(30)
            .hasActiveLearningPath(true)
            .activeLearningPathSlug("investing-for-beginners")
            .activeLearningPathTitle("Investing for Beginners")
            .currentLessonId(UUID.randomUUID())
            .currentLessonCategorySlug("mutual-funds")
            .currentLessonSlug("what-are-mutual-funds")
            .currentLessonTitle("What Are Mutual Funds?")
            .currentLessonEstimatedMinutes(12)
            .roadmapCompletedNodes(2)
            .roadmapTotalNodes(8)
            .roadmapProgressPercent(25.0)
            .completedLessonsCount(2)
            .totalLessonsCount(97)
            .build();

        when(recommendationRepo.expireOldRecommendations(any(LocalDateTime.class), any(LocalDateTime.class)))
            .thenReturn(2);
        when(recommendationRepo.save(any(AgentRecommendation.class)))
            .thenAnswer(inv -> {
                AgentRecommendation saved = inv.getArgument(0);
                saved.setId(UUID.randomUUID());
                saved.setCreatedAt(LocalDateTime.now());
                return saved;
            });
        when(recommendationRepo.findActiveByUserId(userA.getId()))
            .thenAnswer(inv -> List.of(
                AgentRecommendation.builder()
                    .id(UUID.randomUUID())
                    .user(userA)
                    .recommendationType(AgentRecommendationType.NEXT_LESSON)
                    .status(AgentRecommendationStatus.PENDING)
                    .title("Continue Learning: What Are Mutual Funds?")
                    .description("Estimated 12 min read in your 'Investing for Beginners' roadmap.")
                    .reason("Next recommended lesson in your roadmap.")
                    .priorityScore(75.0)
                    .targetResourceUrl("/learn/mutual-funds/what-are-mutual-funds")
                    .estimatedMinutes(12)
                    .expiresAt(LocalDateTime.now().plusDays(7))
                    .build()
            ));

        AgentRunResultDto result = agent.run(userA);

        // Verify expiry query was invoked
        verify(recommendationRepo).expireOldRecommendations(any(LocalDateTime.class), any(LocalDateTime.class));
        assertThat(result.getNewRecommendations()).isGreaterThanOrEqualTo(1);
        assertThat(result.getTopRecommendation()).isNotNull();
        assertThat(result.getTopRecommendation().getExpiresAt()).isAfter(LocalDateTime.now());
        assertThat(result.getTopRecommendation().getTargetResourceUrl())
            .isEqualTo("/learn/mutual-funds/what-are-mutual-funds");
    }

    // ── Missing prerequisite detection test ──────────────────────────────────

    @Test
    @DisplayName("Prerequisite awareness: Missing prerequisite generates REVISE_BEFORE_ADVANCING for foundational lesson")
    void missingPrerequisite_recommendsFoundationalLessonFirst() {
        UserLearningContext ctx = UserLearningContext.builder()
            .userId(userA.getId())
            .userDisplayName("Aarav")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.INTERMEDIATE)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(30)
            .currentLessonSlug("valuation-ratios-pe-pb-roe-and-roce")
            .currentLessonTitle("Valuation Ratios: P/E, P/B, ROE, and ROCE")
            .missingPrerequisiteLessonId(UUID.randomUUID())
            .missingPrerequisiteCategorySlug("stocks")
            .missingPrerequisiteLessonSlug("reading-financial-statements-and-annual-reports")
            .missingPrerequisiteLessonTitle("Reading Financial Statements: P&L, Balance Sheet, and Cash Flow")
            .missingPrerequisiteMinutes(15)
            .build();

        List<ScoredAction> actions = decisionEngine.score(ctx);

        boolean hasPrerequisiteAction = actions.stream()
            .anyMatch(a -> a.getType() == AgentRecommendationType.REVISE_BEFORE_ADVANCING
                        && "reading-financial-statements-and-annual-reports".equals(a.getTargetSlug())
                        && "/learn/stocks/reading-financial-statements-and-annual-reports".equals(a.getTargetUrl()));
        assertThat(hasPrerequisiteAction).isTrue();
    }
}
