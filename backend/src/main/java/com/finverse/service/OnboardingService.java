package com.finverse.service;

import com.finverse.dto.OnboardingDto;
import com.finverse.dto.OnboardingRequest;
import com.finverse.entity.UserOnboarding;
import com.finverse.entity.UserOnboarding.KnowledgeLevel;
import com.finverse.entity.UserOnboarding.LearningGoal;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserOnboardingRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Map;

/**
 * Handles user onboarding questionnaire and path recommendation.
 *
 * <p><strong>Recommendation Algorithm:</strong>
 * A two-dimension decision matrix maps (knowledgeLevel × learningGoal) to a
 * learning path slug. Users with advanced knowledge skip foundation paths and
 * land directly in specialised tracks.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class OnboardingService {

    private final UserOnboardingRepository onboardingRepository;
    private final LearningPathService      learningPathService;

    // ─── Goal → Path mapping (applies to BEGINNER knowledge level) ──
    private static final Map<LearningGoal, String> BEGINNER_PATH_MAP = Map.of(
        LearningGoal.SAVING,      "personal-finance-fundamentals",
        LearningGoal.BUDGETING,   "personal-finance-fundamentals",
        LearningGoal.INVESTING,   "investing-for-beginners",
        LearningGoal.TAXATION,    "tax-planning",
        LearningGoal.RETIREMENT,  "retirement-planning",
        LearningGoal.INSURANCE,   "insurance-essentials"
    );

    // ─── Goal → Path mapping (applies to INTERMEDIATE knowledge) ────
    private static final Map<LearningGoal, String> INTERMEDIATE_PATH_MAP = Map.of(
        LearningGoal.SAVING,      "personal-finance-fundamentals",
        LearningGoal.BUDGETING,   "personal-finance-fundamentals",
        LearningGoal.INVESTING,   "investing-for-beginners",
        LearningGoal.TAXATION,    "tax-planning",
        LearningGoal.RETIREMENT,  "retirement-planning",
        LearningGoal.INSURANCE,   "insurance-essentials"
    );

    // ─── Goal → Path mapping (applies to ADVANCED knowledge) ────────
    private static final Map<LearningGoal, String> ADVANCED_PATH_MAP = Map.of(
        LearningGoal.SAVING,      "investing-for-beginners",
        LearningGoal.BUDGETING,   "investing-for-beginners",
        LearningGoal.INVESTING,   "stock-market-mastery",
        LearningGoal.TAXATION,    "tax-planning",
        LearningGoal.RETIREMENT,  "retirement-planning",
        LearningGoal.INSURANCE,   "insurance-essentials"
    );

    // ─── Public API ───────────────────────────────────────────────

    @Transactional(readOnly = true)
    public OnboardingDto getStatus(User user) {
        return onboardingRepository.findByUserId(user.getId())
                .map(this::toDto)
                .orElseGet(() -> OnboardingDto.builder().completed(false).build());
    }

    @Transactional
    public OnboardingDto submit(User user, OnboardingRequest request) {
        validateStudyTime(request.getDailyStudyMinutes());

        String recommendedSlug = recommend(request.getKnowledgeLevel(), request.getLearningGoal());

        UserOnboarding onboarding = onboardingRepository.findByUserId(user.getId())
                .orElseGet(() -> UserOnboarding.builder().user(user).build());

        onboarding.setKnowledgeLevel(request.getKnowledgeLevel());
        onboarding.setLearningGoal(request.getLearningGoal());
        onboarding.setDailyStudyMinutes(request.getDailyStudyMinutes());
        onboarding.setRecommendedPathSlug(recommendedSlug);
        onboarding.setCompleted(true);
        onboarding.setUpdatedAt(LocalDateTime.now());

        onboardingRepository.save(onboarding);

        // Auto-enroll the user in the recommended path
        try {
            com.finverse.dto.SelectPathRequest selectReq = new com.finverse.dto.SelectPathRequest();
            selectReq.setPathSlug(recommendedSlug);
            learningPathService.selectPath(user, selectReq);
        } catch (Exception e) {
            log.warn("Could not auto-enroll user {} in path {}: {}", user.getId(), recommendedSlug, e.getMessage());
        }

        OnboardingDto dto = OnboardingDto.builder()
                .completed(true)
                .knowledgeLevel(request.getKnowledgeLevel())
                .learningGoal(request.getLearningGoal())
                .dailyStudyMinutes(request.getDailyStudyMinutes())
                .recommendedPathSlug(recommendedSlug)
                .build();

        // Attach path DTO
        try {
            dto.setRecommendedPath(learningPathService.getBySlug(recommendedSlug));
        } catch (Exception ignored) {}

        return dto;
    }

    // ─── Private helpers ──────────────────────────────────────────

    /**
     * Recommend the most suitable learning path slug.
     *
     * <p>Decision matrix:
     * <pre>
     *   BEGINNER  → goal-based beginner track (PF Fundamentals or Investing for Beginners)
     *   INTERMEDIATE → goal-based intermediate track (same mapping as beginner)
     *   ADVANCED  → fast-track to advanced path (Stock Market Mastery for INVESTING)
     * </pre>
     */
    String recommend(KnowledgeLevel level, LearningGoal goal) {
        return switch (level) {
            case BEGINNER     -> BEGINNER_PATH_MAP.getOrDefault(goal, "personal-finance-fundamentals");
            case INTERMEDIATE -> INTERMEDIATE_PATH_MAP.getOrDefault(goal, "investing-for-beginners");
            case ADVANCED     -> ADVANCED_PATH_MAP.getOrDefault(goal, "stock-market-mastery");
        };
    }

    private void validateStudyTime(int minutes) {
        if (minutes != 15 && minutes != 30 && minutes != 60) {
            throw new FinVerseException("dailyStudyMinutes must be 15, 30, or 60.",
                    org.springframework.http.HttpStatus.BAD_REQUEST);
        }
    }

    private OnboardingDto toDto(UserOnboarding o) {
        OnboardingDto dto = OnboardingDto.builder()
                .completed(o.isCompleted())
                .knowledgeLevel(o.getKnowledgeLevel())
                .learningGoal(o.getLearningGoal())
                .dailyStudyMinutes(o.getDailyStudyMinutes())
                .recommendedPathSlug(o.getRecommendedPathSlug())
                .build();

        if (o.getRecommendedPathSlug() != null) {
            try {
                dto.setRecommendedPath(learningPathService.getBySlug(o.getRecommendedPathSlug()));
            } catch (Exception ignored) {}
        }
        return dto;
    }
}
