package com.finverse.service.agent;

import com.finverse.entity.*;
import lombok.Builder;
import lombok.Value;

import java.util.List;
import java.util.UUID;

/**
 * Immutable snapshot of a user's learning context.
 *
 * <p>Collected by {@link UserContextCollector} from multiple existing repositories.
 * Passed into the {@link AgentDecisionEngine} for deterministic scoring.
 *
 * <p>All fields are safe to be null/empty — the agent handles missing data gracefully.
 */
@Value
@Builder(toBuilder = true)
public class UserLearningContext {

    // ── Identity ──────────────────────────────────────────────────────────────
    UUID   userId;
    String userDisplayName;

    // ── Onboarding ────────────────────────────────────────────────────────────
    /** null if user has not completed onboarding. */
    UserOnboarding.KnowledgeLevel knowledgeLevel;
    UserOnboarding.LearningGoal   learningGoal;
    /** 15, 30, or 60 minutes. Default 30 if no onboarding. */
    int dailyStudyMinutes;
    String recommendedPathSlug;

    // ── Roadmap / Learning Path ───────────────────────────────────────────────
    boolean hasActiveLearningPath;
    String  activeLearningPathSlug;
    String  activeLearningPathTitle;
    int     roadmapCompletedNodes;
    int     roadmapTotalNodes;
    double  roadmapProgressPercent;

    /** ID, category slug, slug + title of the current/next recommended lesson. */
    UUID   currentLessonId;
    String currentLessonCategorySlug;
    String currentLessonSlug;
    String currentLessonTitle;
    int    currentLessonEstimatedMinutes;

    /** Missing foundational prerequisite lesson (if the user jumped ahead). */
    UUID   missingPrerequisiteLessonId;
    String missingPrerequisiteCategorySlug;
    String missingPrerequisiteLessonSlug;
    String missingPrerequisiteLessonTitle;
    int    missingPrerequisiteMinutes;

    // ── Quiz Performance ─────────────────────────────────────────────────────
    boolean hasQuizData;
    int     totalQuizAttempts;
    double  overallAvgScore;

    /** Weakest category (below 70% threshold), or null if none. */
    String       weakCategoryName;
    String       weakCategorySlug;
    UUID         weakCategoryId;
    double       weakCategoryAvgScore;
    List<String> weakTopicNames;

    /** Lesson with the worst quiz score in the weak category. */
    UUID   weakLessonId;
    String weakLessonCategorySlug;
    String weakLessonSlug;
    String weakLessonTitle;

    /** Most recent quiz score percentage for current lesson. */
    double  latestQuizScoreForCurrentLesson;
    boolean currentLessonQuizFailed;     // last attempt below 60%
    boolean currentLessonQuizBorderline; // last attempt 60–74%

    // ── Lesson Progress ───────────────────────────────────────────────────────
    int     completedLessonsCount;
    int     inProgressLessonsCount;
    int     pendingLessonsCount;
    int     totalLessonsCount;
    boolean currentLessonCompleted;

    // ── Gamification ─────────────────────────────────────────────────────────
    int     currentStreakDays;
    int     xpPoints;
    int     level;
    boolean recentMilestone; // just completed a path, leveled up, etc.

    // ── Dictionary Activity ───────────────────────────────────────────────────
    int    dictionaryBookmarksCount;
    UUID   topDictionaryTermId;
    String topDictionaryTermSlug;
    String topDictionaryTermTitle;

    // ── News Activity ─────────────────────────────────────────────────────────
    int     newsBookmarksCount;
    boolean hasRelevantNews;
    String  relevantNewsSlug;
    String  relevantNewsTitle;
    UUID    relevantNewsArticleId;
}
