package com.finverse.service.agent;

import com.finverse.dto.RoadmapDto;
import com.finverse.dto.RoadmapNodeDto;
import com.finverse.dto.WeakTopicAnalysisDto;
import com.finverse.dto.WeakTopicDto;
import com.finverse.entity.*;
import com.finverse.repository.*;
import com.finverse.service.RoadmapService;
import com.finverse.service.WeakTopicService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

/**
 * OBSERVE step of the agent pipeline.
 *
 * <p>Collects signals from all existing FinVerse repositories and services into
 * a unified {@link UserLearningContext}. Handles missing data gracefully —
 * never throws; returns a partial context instead.
 *
 * <p>All reads are read-only transactions; no data is modified here.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class UserContextCollector {

    private final UserOnboardingRepository     onboardingRepo;
    private final UserLearningPathRepository   learningPathRepo;
    private final RoadmapService               roadmapService;
    private final WeakTopicService             weakTopicService;
    private final QuizAttemptRepository        quizAttemptRepo;
    private final LessonProgressRepository     lessonProgressRepo;
    private final LessonRepository             lessonRepo;
    private final LessonPrerequisiteRepository prerequisiteRepo;
    private final DictionaryBookmarkRepository dictBookmarkRepo;
    private final NewsBookmarkRepository       newsBookmarkRepo;
    private final NewsArticleRepository        newsArticleRepo;
    private final DailyStreakRepository        dailyStreakRepo;

    @Transactional(readOnly = true)
    public UserLearningContext collect(User user) {
        UserLearningContext.UserLearningContextBuilder ctx = UserLearningContext.builder()
            .userId(user.getId())
            .userDisplayName(user.getFirstName() != null ? user.getFirstName() : user.getEmail())
            .xpPoints(user.getXpPoints())
            .level(user.getLevel());

        UserOnboarding.LearningGoal goal = collectOnboarding(user, ctx);
        collectStreak(user, ctx);

        // Load all published lessons once for dynamic curriculum & prerequisite resolution
        List<Lesson> allLessons = loadAllPublishedLessons();
        Map<String, Lesson> lessonsBySlug = allLessons.stream()
            .collect(Collectors.toMap(Lesson::getSlug, l -> l, (a, b) -> a));

        Set<UUID> completedLessonIds = collectLessonProgress(user, ctx, allLessons);
        String currentSlug = collectRoadmap(user, ctx, lessonsBySlug);

        // If user has no active roadmap lesson (or hasn't enrolled in a path yet),
        // dynamically pick the next incomplete lesson from their goal category or curriculum!
        if (currentSlug == null || completedLessonIds.contains(
                lessonsBySlug.containsKey(currentSlug) ? lessonsBySlug.get(currentSlug).getId() : null)) {
            Lesson nextLesson = findNextDynamicLesson(user, allLessons, completedLessonIds, goal);
            if (nextLesson != null && currentSlug == null) {
                currentSlug = nextLesson.getSlug();
                ctx.currentLessonId(nextLesson.getId())
                   .currentLessonCategorySlug(nextLesson.getCategory().getSlug())
                   .currentLessonSlug(nextLesson.getSlug())
                   .currentLessonTitle(nextLesson.getTitle())
                   .currentLessonEstimatedMinutes(
                       nextLesson.getEstimatedReadingTime() > 0 ? nextLesson.getEstimatedReadingTime() : 12);
            }
        }

        // Check for missing prerequisite lessons on the current lesson
        detectMissingPrerequisite(currentSlug, lessonsBySlug, completedLessonIds, ctx);

        collectQuizPerformance(user, ctx, lessonsBySlug);
        collectDictionaryActivity(user, ctx);
        collectNewsActivity(user, ctx, goal);

        return ctx.build();
    }

    private List<Lesson> loadAllPublishedLessons() {
        try {
            return lessonRepo.findAllPublishedWithCategoryOrdered();
        } catch (Exception ex) {
            log.debug("UserContextCollector: lesson load error: {}", ex.getMessage());
            return List.of();
        }
    }

    // ── ONBOARDING ────────────────────────────────────────────────────────────

    private UserOnboarding.LearningGoal collectOnboarding(
            User user, UserLearningContext.UserLearningContextBuilder ctx) {
        try {
            Optional<UserOnboarding> obOpt = onboardingRepo.findByUserId(user.getId());
            if (obOpt.isPresent()) {
                UserOnboarding ob = obOpt.get();
                ctx.knowledgeLevel(ob.getKnowledgeLevel())
                   .learningGoal(ob.getLearningGoal())
                   .dailyStudyMinutes(ob.getDailyStudyMinutes())
                   .recommendedPathSlug(ob.getRecommendedPathSlug());
                return ob.getLearningGoal();
            }
        } catch (Exception ex) {
            log.debug("UserContextCollector: onboarding error for {}: {}", user.getId(), ex.getMessage());
        }
        ctx.knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
           .learningGoal(UserOnboarding.LearningGoal.INVESTING)
           .dailyStudyMinutes(30)
           .recommendedPathSlug(null);
        return UserOnboarding.LearningGoal.INVESTING;
    }

    // ── STREAK ────────────────────────────────────────────────────────────────

    private void collectStreak(User user, UserLearningContext.UserLearningContextBuilder ctx) {
        try {
            dailyStreakRepo.findByUserId(user.getId()).ifPresentOrElse(
                s -> ctx.currentStreakDays(s.getCurrentStreak()),
                () -> ctx.currentStreakDays(0)
            );
        } catch (Exception ex) {
            ctx.currentStreakDays(0);
        }
    }

    // ── ROADMAP ───────────────────────────────────────────────────────────────

    private String collectRoadmap(
            User user,
            UserLearningContext.UserLearningContextBuilder ctx,
            Map<String, Lesson> lessonsBySlug) {
        try {
            List<UserLearningPath> paths = learningPathRepo.findByUserIdOrderByStartedAtDesc(user.getId());
            if (paths.isEmpty()) {
                ctx.hasActiveLearningPath(false);
                return null;
            }
            UserLearningPath active = paths.get(0);
            String pathSlug = active.getLearningPath().getSlug();

            ctx.hasActiveLearningPath(true)
               .activeLearningPathSlug(pathSlug)
               .activeLearningPathTitle(active.getLearningPath().getTitle());

            RoadmapDto roadmap = roadmapService.getRoadmap(user, pathSlug);
            var stats = roadmap.getStats();
            ctx.roadmapCompletedNodes((int) stats.getCompletedNodes())
               .roadmapTotalNodes((int) stats.getTotalNodes())
               .roadmapProgressPercent(stats.getProgressPercentage());

            Optional<RoadmapNodeDto> nextNode = roadmap.getNodes().stream()
                .filter(n -> n.getState() == RoadmapNodeDto.NodeState.CURRENT
                          || n.getState() == RoadmapNodeDto.NodeState.UNLOCKED)
                .findFirst();

            if (nextNode.isPresent()) {
                RoadmapNodeDto n = nextNode.get();
                Lesson l = lessonsBySlug.get(n.getLessonSlug());
                ctx.currentLessonId(l != null ? l.getId() : n.getLessonId())
                   .currentLessonCategorySlug(l != null ? l.getCategory().getSlug() : n.getCategorySlug())
                   .currentLessonSlug(n.getLessonSlug())
                   .currentLessonTitle(n.getLessonTitle())
                   .currentLessonEstimatedMinutes(n.getEstimatedCompletionTime());
                return n.getLessonSlug();
            }
        } catch (Exception ex) {
            log.debug("UserContextCollector: roadmap error for {}: {}", user.getId(), ex.getMessage());
            ctx.hasActiveLearningPath(false);
        }
        return null;
    }

    // ── DYNAMIC CURRICULUM & PREREQUISITE RESOLUTION ──────────────────────────

    private Lesson findNextDynamicLesson(
            User user,
            List<Lesson> allLessons,
            Set<UUID> completedLessonIds,
            UserOnboarding.LearningGoal goal) {
        if (allLessons.isEmpty()) return null;

        // 1. Check if user has an in-progress lesson first
        try {
            List<LessonProgress> inProgress = lessonProgressRepo.findInProgressByUserId(user.getId());
            if (!inProgress.isEmpty()) {
                return inProgress.get(0).getLesson();
            }
        } catch (Exception ignored) {}

        // 2. Find first incomplete lesson in user's preferred goal category
        List<String> preferredCategorySlugs = goalToCategorySlugs(goal);
        for (String catSlug : preferredCategorySlugs) {
            for (Lesson l : allLessons) {
                if (catSlug.equals(l.getCategory().getSlug()) && !completedLessonIds.contains(l.getId())) {
                    return l;
                }
            }
        }

        // 3. Fallback: first incomplete lesson across the entire curriculum
        return allLessons.stream()
            .filter(l -> !completedLessonIds.contains(l.getId()))
            .findFirst()
            .orElse(null);
    }

    private void detectMissingPrerequisite(
            String currentSlug,
            Map<String, Lesson> lessonsBySlug,
            Set<UUID> completedLessonIds,
            UserLearningContext.UserLearningContextBuilder ctx) {
        if (currentSlug == null || !lessonsBySlug.containsKey(currentSlug)) return;
        try {
            Lesson current = lessonsBySlug.get(currentSlug);
            List<LessonPrerequisite> prereqs = prerequisiteRepo.findByLessonId(current.getId());
            for (LessonPrerequisite lp : prereqs) {
                Lesson req = lp.getRequiredLesson();
                if (req != null && !completedLessonIds.contains(req.getId())) {
                    Lesson fullReq = lessonsBySlug.getOrDefault(req.getSlug(), req);
                    ctx.missingPrerequisiteLessonId(fullReq.getId())
                       .missingPrerequisiteCategorySlug(
                           fullReq.getCategory() != null ? fullReq.getCategory().getSlug() : null)
                       .missingPrerequisiteLessonSlug(fullReq.getSlug())
                       .missingPrerequisiteLessonTitle(fullReq.getTitle())
                       .missingPrerequisiteMinutes(
                           fullReq.getEstimatedReadingTime() > 0 ? fullReq.getEstimatedReadingTime() : 12);
                    break;
                }
            }
        } catch (Exception ex) {
            log.debug("UserContextCollector: prerequisite check error: {}", ex.getMessage());
        }
    }

    private List<String> goalToCategorySlugs(UserOnboarding.LearningGoal goal) {
        if (goal == null) return List.of("personal-finance", "investing-basics");
        return switch (goal) {
            case INVESTING  -> List.of("investing-basics", "stocks", "mutual-funds", "etfs", "bonds");
            case SAVING     -> List.of("saving", "emergency-fund", "banking", "personal-finance");
            case BUDGETING  -> List.of("budgeting", "saving", "personal-finance", "loans", "credit-score");
            case TAXATION   -> List.of("taxation", "personal-finance", "mutual-funds");
            case RETIREMENT -> List.of("retirement-planning", "mutual-funds", "bonds", "insurance");
            case INSURANCE  -> List.of("insurance", "emergency-fund", "personal-finance");
        };
    }

    // ── QUIZ PERFORMANCE ──────────────────────────────────────────────────────

    private void collectQuizPerformance(
            User user,
            UserLearningContext.UserLearningContextBuilder ctx,
            Map<String, Lesson> lessonsBySlug) {
        try {
            WeakTopicAnalysisDto analysis = weakTopicService.analyse(user);
            ctx.hasQuizData(analysis.isHasData())
               .totalQuizAttempts((int) analysis.getTotalAttempts())
               .overallAvgScore(analysis.getOverallAvgScore());

            if (!analysis.getWeakTopics().isEmpty()) {
                List<String> weakNames = analysis.getWeakTopics().stream()
                    .map(WeakTopicDto::getCategoryName)
                    .toList();
                ctx.weakTopicNames(weakNames);

                WeakTopicDto worst = analysis.getWeakTopics().get(0);
                Lesson weakLesson = worst.getReviewLessonSlug() != null
                    ? lessonsBySlug.get(worst.getReviewLessonSlug())
                    : null;

                ctx.weakCategoryName(worst.getCategoryName())
                   .weakCategorySlug(worst.getCategorySlug())
                   .weakCategoryId(worst.getCategoryId())
                   .weakCategoryAvgScore(worst.getAvgScore())
                   .weakLessonId(weakLesson != null ? weakLesson.getId() : null)
                   .weakLessonCategorySlug(
                       weakLesson != null && weakLesson.getCategory() != null
                           ? weakLesson.getCategory().getSlug()
                           : worst.getCategorySlug())
                   .weakLessonSlug(worst.getReviewLessonSlug())
                   .weakLessonTitle(worst.getReviewLessonTitle());
            } else {
                ctx.weakTopicNames(List.of());
            }
        } catch (Exception ex) {
            log.debug("UserContextCollector: quiz error for {}: {}", user.getId(), ex.getMessage());
            ctx.hasQuizData(false).totalQuizAttempts(0).overallAvgScore(0).weakTopicNames(List.of());
        }
    }

    // ── LESSON PROGRESS ───────────────────────────────────────────────────────

    private Set<UUID> collectLessonProgress(
            User user,
            UserLearningContext.UserLearningContextBuilder ctx,
            List<Lesson> allLessons) {
        try {
            List<LessonProgress> completedList = lessonProgressRepo.findByUserIdAndCompletedTrue(user.getId());
            List<LessonProgress> inProgressList = lessonProgressRepo.findInProgressByUserId(user.getId());

            Set<UUID> completedIds = completedList.stream()
                .map(lp -> lp.getLesson().getId())
                .collect(Collectors.toSet());

            int total = allLessons.size();
            int completed = completedIds.size();
            int inProgress = inProgressList.size();
            int pending = Math.max(0, total - completed);

            ctx.completedLessonsCount(completed)
               .inProgressLessonsCount(inProgress)
               .pendingLessonsCount(pending)
               .totalLessonsCount(total);

            return completedIds;
        } catch (Exception ex) {
            log.debug("UserContextCollector: progress error for {}: {}", user.getId(), ex.getMessage());
            ctx.completedLessonsCount(0)
               .inProgressLessonsCount(0)
               .pendingLessonsCount(allLessons.size())
               .totalLessonsCount(allLessons.size());
            return Set.of();
        }
    }

    // ── DICTIONARY ────────────────────────────────────────────────────────────

    private void collectDictionaryActivity(User user, UserLearningContext.UserLearningContextBuilder ctx) {
        try {
            List<DictionaryBookmark> bookmarks = dictBookmarkRepo.findByUserIdWithTerm(user.getId());
            ctx.dictionaryBookmarksCount(bookmarks.size());
            if (!bookmarks.isEmpty()) {
                DictionaryTerm term = bookmarks.get(0).getTerm();
                ctx.topDictionaryTermId(term.getId())
                   .topDictionaryTermSlug(term.getSlug())
                   .topDictionaryTermTitle(term.getTerm());
            }
        } catch (Exception ex) {
            log.debug("UserContextCollector: dictionary error for {}: {}", user.getId(), ex.getMessage());
            ctx.dictionaryBookmarksCount(0);
        }
    }

    // ── NEWS ──────────────────────────────────────────────────────────────────

    private void collectNewsActivity(
            User user,
            UserLearningContext.UserLearningContextBuilder ctx,
            UserOnboarding.LearningGoal goal) {
        try {
            // 1. Check user's bookmarked news articles first
            List<NewsBookmark> bookmarkedNews = newsBookmarkRepo.findByUserWithArticle(user);
            ctx.newsBookmarksCount(bookmarkedNews.size());

            if (!bookmarkedNews.isEmpty()) {
                NewsArticle article = bookmarkedNews.get(0).getArticle();
                ctx.hasRelevantNews(true)
                   .relevantNewsSlug(article.getSlug())
                   .relevantNewsTitle(article.getTitle())
                   .relevantNewsArticleId(article.getId());
                return;
            }

            // 2. Otherwise find a fresh published news article matching the user's learning goal
            NewsCategory newsCategory = goalToNewsCategory(goal);
            List<NewsArticle> articles = newsArticleRepo
                .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(newsCategory, PageRequest.of(0, 1))
                .getContent();

            if (articles.isEmpty()) {
                articles = newsArticleRepo
                    .findByPublishedTrueOrderByPublishedAtDesc(PageRequest.of(0, 1))
                    .getContent();
            }

            if (!articles.isEmpty()) {
                NewsArticle article = articles.get(0);
                ctx.hasRelevantNews(true)
                   .relevantNewsSlug(article.getSlug())
                   .relevantNewsTitle(article.getTitle())
                   .relevantNewsArticleId(article.getId());
                return;
            }
            ctx.hasRelevantNews(false);
        } catch (Exception ex) {
            log.debug("UserContextCollector: news error for {}: {}", user.getId(), ex.getMessage());
            ctx.hasRelevantNews(false).newsBookmarksCount(0);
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
}
