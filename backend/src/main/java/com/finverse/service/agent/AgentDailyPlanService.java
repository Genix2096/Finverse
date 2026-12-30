package com.finverse.service.agent;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;
import com.finverse.dto.AgentDailyPlanDto;
import com.finverse.dto.AgentDailyPlanItemDto;
import com.finverse.entity.AgentDailyPlan;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.AgentDailyPlanRepository;
import com.finverse.util.IndiaTime;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Generates and retrieves the user's adaptive daily learning plan.
 *
 * <p>The plan respects the user's {@code dailyStudyMinutes} budget (15/30/60).
 * Items are filled in priority order: REVIEW (weak topic) → LEARN (next lesson)
 * → QUIZ (retake/practice) → READ (relevant news / dictionary term).
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AgentDailyPlanService {

    private final AgentDailyPlanRepository planRepo;
    private final ObjectMapper             objectMapper;

    // ── Public API ─────────────────────────────────────────────────────────────

    @Transactional
    public AgentDailyPlanDto getTodaysPlan(User user, UserLearningContext ctx) {
        LocalDate today = IndiaTime.today();
        Optional<AgentDailyPlan> existing = planRepo.findByUserIdAndPlanDate(user.getId(), today);
        if (existing.isPresent()) {
            return toDto(existing.get());
        }
        return fillAndSave(newPlan(user, today), ctx);
    }

    /** Refills today's plan. The row is kept, because there can only be one per user and day. */
    @Transactional
    public AgentDailyPlanDto regenerate(User user, UserLearningContext ctx) {
        LocalDate today = IndiaTime.today();
        AgentDailyPlan plan = planRepo.findByUserIdAndPlanDate(user.getId(), today)
                .orElseGet(() -> newPlan(user, today));
        return fillAndSave(plan, ctx);
    }

    /** Ticks or unticks one item of the user's own plan. */
    @Transactional
    public AgentDailyPlanDto setItemCompleted(UUID userId, UUID planId, int index, boolean completed) {
        AgentDailyPlan plan = planRepo.findByIdAndUserId(planId, userId)
                .orElseThrow(() -> FinVerseException.notFound("Study plan"));
        List<AgentDailyPlanItemDto> items = readItems(plan);
        if (index < 0 || index >= items.size()) {
            throw FinVerseException.notFound("Study plan item");
        }
        items.get(index).setCompleted(completed);
        plan.setItems(writeItems(items));
        return toDto(planRepo.save(plan));
    }

    // ── Plan Generation ────────────────────────────────────────────────────────

    private AgentDailyPlan newPlan(User user, LocalDate date) {
        return AgentDailyPlan.builder().user(user).planDate(date).build();
    }

    private AgentDailyPlanDto fillAndSave(AgentDailyPlan plan, UserLearningContext ctx) {
        int budget = ctx.getDailyStudyMinutes() > 0 ? ctx.getDailyStudyMinutes() : 30;
        List<AgentDailyPlanItemDto> items = buildItems(ctx, budget);
        int total = items.stream().mapToInt(AgentDailyPlanItemDto::getEstimatedMinutes).sum();

        plan.setItems(writeItems(items));
        plan.setTotalMinutes(total);
        plan.setBudgetMinutes(budget);

        AgentDailyPlan saved = planRepo.save(plan);
        log.info("AgentDailyPlanService: generated {}-min plan ({} items, budget={}m) for user {}",
                 total, items.size(), budget, saved.getUser().getId());
        return toDto(saved);
    }

    /**
     * Deterministically builds daily plan items that never exceed {@code budget} minutes.
     */
    public List<AgentDailyPlanItemDto> buildItems(UserLearningContext ctx, int budget) {
        List<AgentDailyPlanItemDto> items = new ArrayList<>();
        int remaining = Math.max(5, budget);

        // 1. REVIEW weak topic (if any and budget allows)
        if (ctx.getWeakCategoryName() != null && ctx.getWeakCategoryAvgScore() < 70 && remaining >= 10) {
            int mins = Math.min(remaining, 10);
            String lessonTitle = ctx.getWeakLessonTitle() != null
                ? ctx.getWeakLessonTitle()
                : ctx.getWeakCategoryName() + " Fundamentals";
            String lessonUrl = buildLessonUrl(ctx.getWeakLessonCategorySlug(), ctx.getWeakLessonSlug());
            items.add(AgentDailyPlanItemDto.builder()
                .itemType("REVIEW")
                .title("Review: " + lessonTitle)
                .description("Strengthen " + ctx.getWeakCategoryName() + " fundamentals")
                .reason(String.format("Your %s quiz average is %.0f%% (target: 70%%).",
                    ctx.getWeakCategoryName(), ctx.getWeakCategoryAvgScore()))
                .priority("CRITICAL")
                .targetSlug(ctx.getWeakLessonSlug())
                .targetUrl(lessonUrl)
                .estimatedMinutes(mins)
                .completed(false)
                .icon("📖")
                .build());
            remaining -= mins;
        }

        // 2. LEARN next lesson (if budget allows)
        if (ctx.getCurrentLessonSlug() != null && remaining >= 5) {
            int rawMins = ctx.getCurrentLessonEstimatedMinutes() > 0
                ? ctx.getCurrentLessonEstimatedMinutes() : 12;
            int mins = Math.min(remaining, Math.min(rawMins, 20));
            String pathTitle = ctx.getActiveLearningPathTitle() != null
                ? ctx.getActiveLearningPathTitle()
                : "Personal Finance";
            String lessonUrl = buildLessonUrl(ctx.getCurrentLessonCategorySlug(), ctx.getCurrentLessonSlug());
            items.add(AgentDailyPlanItemDto.builder()
                .itemType("LEARN")
                .title("Learn: " + ctx.getCurrentLessonTitle())
                .description("Continue your " + pathTitle + " curriculum")
                .reason("Next incomplete lesson in your progressive learning sequence.")
                .priority("HIGH")
                .targetSlug(ctx.getCurrentLessonSlug())
                .targetUrl(lessonUrl)
                .estimatedMinutes(mins)
                .completed(false)
                .icon("🎓")
                .build());
            remaining -= mins;
        }

        // 3. QUIZ retake or mastery check (if budget allows)
        if (ctx.getCurrentLessonSlug() != null && remaining >= 5) {
            int mins = Math.min(remaining, 8);
            String title = ctx.isCurrentLessonQuizFailed()
                ? "Retake Quiz: " + ctx.getCurrentLessonTitle()
                : "Practice Quiz: " + ctx.getCurrentLessonTitle();
            String reason = ctx.isCurrentLessonQuizFailed()
                ? String.format("Previous attempt scored %.0f%% — retake to cross 70%% mastery.",
                    ctx.getLatestQuizScoreForCurrentLesson())
                : "Verify your understanding with a short concept quiz.";
            items.add(AgentDailyPlanItemDto.builder()
                .itemType("QUIZ")
                .title(title)
                .description("Test your recall and earn XP")
                .reason(reason)
                .priority(ctx.isCurrentLessonQuizFailed() ? "HIGH" : "MEDIUM")
                .targetSlug(ctx.getCurrentLessonSlug())
                .targetUrl("/quizzes/" + ctx.getCurrentLessonSlug())
                .estimatedMinutes(mins)
                .completed(false)
                .icon("📝")
                .build());
            remaining -= mins;
        }

        // 4. READ dictionary term or relevant news (if budget allows)
        if (remaining >= 5) {
            int mins = Math.min(remaining, 5);
            if (ctx.isHasRelevantNews() && ctx.getRelevantNewsSlug() != null) {
                items.add(AgentDailyPlanItemDto.builder()
                    .itemType("READ")
                    .title("Read: " + ctx.getRelevantNewsTitle())
                    .description("Connect your learning to live market developments")
                    .reason("Selected to match your financial learning goal.")
                    .priority("LOW")
                    .targetSlug(ctx.getRelevantNewsSlug())
                    .targetUrl("/news/" + ctx.getRelevantNewsSlug())
                    .estimatedMinutes(mins)
                    .completed(false)
                    .icon("📰")
                    .build());
                remaining -= mins;
            } else if (ctx.getTopDictionaryTermSlug() != null) {
                items.add(AgentDailyPlanItemDto.builder()
                    .itemType("READ")
                    .title("Term Review: " + ctx.getTopDictionaryTermTitle())
                    .description("Reinforce your bookmarked financial terminology")
                    .reason("Quick 5-minute vocabulary reinforcement.")
                    .priority("LOW")
                    .targetSlug(ctx.getTopDictionaryTermSlug())
                    .targetUrl("/dictionary/" + ctx.getTopDictionaryTermSlug())
                    .estimatedMinutes(mins)
                    .completed(false)
                    .icon("📚")
                    .build());
                remaining -= mins;
            }
        }

        // Fallback: at least one introductory item for a brand-new user
        if (items.isEmpty()) {
            int mins = Math.min(budget, 15);
            items.add(AgentDailyPlanItemDto.builder()
                .itemType("LEARN")
                .title("Start Your First Financial Lesson")
                .description("Begin with foundational Personal Finance & Investing concepts")
                .reason("Recommended introductory module tailored to your onboarding profile.")
                .priority("HIGH")
                .targetUrl("/learn")
                .estimatedMinutes(mins)
                .completed(false)
                .icon("🚀")
                .build());
        }

        return items;
    }

    private String buildLessonUrl(String categorySlug, String lessonSlug) {
        if (lessonSlug == null) return "/learn";
        if (categorySlug != null && !categorySlug.isBlank()) {
            return "/learn/" + categorySlug + "/" + lessonSlug;
        }
        // Lesson pages are nested under a category, so a bare slug would 404
        return "/learn";
    }

    // ── Mapping ────────────────────────────────────────────────────────────────

    private String writeItems(List<AgentDailyPlanItemDto> items) {
        try {
            return objectMapper.writeValueAsString(items);
        } catch (Exception ex) {
            return "[]";
        }
    }

    private List<AgentDailyPlanItemDto> readItems(AgentDailyPlan plan) {
        try {
            return objectMapper.readValue(
                plan.getItems(), new TypeReference<List<AgentDailyPlanItemDto>>() {});
        } catch (Exception ex) {
            return List.of();
        }
    }

    private AgentDailyPlanDto toDto(AgentDailyPlan plan) {
        List<AgentDailyPlanItemDto> items = readItems(plan);

        int completedMins = items.stream()
            .filter(AgentDailyPlanItemDto::isCompleted)
            .mapToInt(AgentDailyPlanItemDto::getEstimatedMinutes).sum();
        double progress = plan.getTotalMinutes() > 0
            ? Math.round((double) completedMins / plan.getTotalMinutes() * 1000) / 10.0 : 0;

        return AgentDailyPlanDto.builder()
            .id(plan.getId())
            .planDate(plan.getPlanDate())
            .items(items)
            .totalMinutes(plan.getTotalMinutes())
            .budgetMinutes(plan.getBudgetMinutes())
            .completedMinutes(completedMins)
            .progressPercent(progress)
            .build();
    }
}
