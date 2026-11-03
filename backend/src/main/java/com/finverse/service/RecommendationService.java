package com.finverse.service;

import com.finverse.dto.RecommendationDto;
import com.finverse.dto.RoadmapDto;
import com.finverse.dto.RoadmapNodeDto;
import com.finverse.dto.RoadmapNodeDto.NodeState;
import com.finverse.entity.User;
import com.finverse.entity.UserLearningPath;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserLearningPathRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class RecommendationService {

    private final RoadmapService             roadmapService;
    private final LessonService              lessonService;
    private final UserLearningPathRepository userLearningPathRepository;

    /**
     * Return the next recommended lesson for a user's most recently started path.
     */
    public RecommendationDto getRecommendation(User user) {
        return findRecommendation(user)
                .orElseThrow(() -> FinVerseException.notFound("Active learning path"));
    }

    /**
     * Safe lookup returning Optional.empty() when the user has no enrollments or available next lesson,
     * avoiding throwing RuntimeExceptions that mark enclosing read-only transactions as rollback-only.
     */
    public Optional<RecommendationDto> findRecommendation(User user) {
        List<UserLearningPath> enrollments = userLearningPathRepository
                .findByUserIdOrderByStartedAtDesc(user.getId());

        if (enrollments.isEmpty()) {
            return Optional.empty();
        }

        UserLearningPath active = enrollments.get(0);
        String pathSlug = active.getLearningPath().getSlug();

        RoadmapDto roadmap = roadmapService.getRoadmap(user, pathSlug);

        Optional<RoadmapNodeDto> nextOpt = roadmap.getNodes().stream()
                .filter(n -> n.getState() == NodeState.CURRENT || n.getState() == NodeState.UNLOCKED)
                .findFirst();

        if (nextOpt.isEmpty()) {
            return Optional.empty();
        }
        RoadmapNodeDto next = nextOpt.get();

        return Optional.of(RecommendationDto.builder()
                .nextLesson(lessonService.toSummaryDtoBySlug(next.getLessonSlug()))
                .pathTitle(roadmap.getPath().getTitle())
                .pathSlug(roadmap.getPath().getSlug())
                .estimatedStudyMinutes(next.getEstimatedCompletionTime())
                .progressPercentage(roadmap.getStats().getProgressPercentage())
                .completedNodes(roadmap.getStats().getCompletedNodes())
                .totalNodes(roadmap.getStats().getTotalNodes())
                .build());
    }
}
