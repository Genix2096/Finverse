package com.finverse.service.agent;

import com.finverse.repository.AgentRecommendationRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * PLAN step of the agent pipeline.
 *
 * <p>Filters the ranked list of {@link ScoredAction} candidates produced by
 * {@link AgentDecisionEngine}:
 * <ol>
 *   <li>Deduplicates against existing PENDING/VIEWED recommendations within a 48-hour window.</li>
 *   <li>Caps the total number of new recommendations per run at {@link #MAX_RECOMMENDATIONS_PER_RUN}.</li>
 *   <li>Ensures variety — at most one recommendation per {@link com.finverse.entity.AgentRecommendationType}.</li>
 * </ol>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class AgentActionPlanner {

    private static final int MAX_RECOMMENDATIONS_PER_RUN = 3;
    private static final int DEDUP_WINDOW_HOURS          = 48;

    private final AgentRecommendationRepository recommendationRepo;

    /**
     * Select up to {@link #MAX_RECOMMENDATIONS_PER_RUN} non-duplicate actions to persist.
     *
     * @param userId     authenticated user's ID
     * @param candidates ranked list from {@link AgentDecisionEngine#score}
     * @return filtered list of actions to save as new recommendations
     */
    public List<ScoredAction> plan(UUID userId, List<ScoredAction> candidates) {
        List<ScoredAction> selected = new ArrayList<>();
        LocalDateTime dedupSince = LocalDateTime.now().minusHours(DEDUP_WINDOW_HOURS);

        for (ScoredAction candidate : candidates) {
            if (selected.size() >= MAX_RECOMMENDATIONS_PER_RUN) break;

            // Ensure variety: one action per type per run
            boolean typeAlreadySelected = selected.stream()
                .anyMatch(s -> s.getType() == candidate.getType());
            if (typeAlreadySelected) continue;

            // Check DB for existing PENDING/VIEWED duplicate within 48h window
            boolean isDuplicate = recommendationRepo.existsDuplicate(
                userId,
                candidate.getType(),
                candidate.getTargetLessonId(),
                candidate.getTargetCategoryId(),
                candidate.getTargetNewsArticleId(),
                candidate.getTargetDictionaryTermId(),
                candidate.getTargetSlug(),
                dedupSince
            );

            if (isDuplicate) {
                log.debug("AgentActionPlanner: skipping duplicate {} for user {}",
                    candidate.getType(), userId);
                continue;
            }

            selected.add(candidate);
        }

        log.debug("AgentActionPlanner: selected {}/{} actions for user {}",
            selected.size(), candidates.size(), userId);
        return selected;
    }
}
