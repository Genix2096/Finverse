package com.finverse.service;

import com.finverse.dto.LearningPathDto;
import com.finverse.dto.RoadmapDto;
import com.finverse.dto.RoadmapNodeDto;
import com.finverse.dto.RoadmapNodeDto.NodeState;
import com.finverse.dto.RoadmapStatsDto;
import com.finverse.dto.UserLearningPathDto;
import com.finverse.entity.LearningPath;
import com.finverse.entity.LessonPrerequisite;
import com.finverse.entity.RoadmapNode;
import com.finverse.entity.User;
import com.finverse.entity.UserLearningPath;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.LessonPrerequisiteRepository;
import com.finverse.repository.RoadmapNodeRepository;
import com.finverse.repository.UserLearningPathRepository;
import com.finverse.repository.LessonProgressRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class RoadmapService {

    private final LearningPathService          learningPathService;
    private final RoadmapNodeRepository        roadmapNodeRepository;
    private final UserLearningPathRepository   userLearningPathRepository;
    private final LessonPrerequisiteRepository prerequisiteRepository;
    private final LessonProgressRepository     progressRepository;

    // ─── Public API ───────────────────────────────────────────────

    /**
     * Build the full roadmap for a given path.
     * If user is null (guest), all required-first nodes are UNLOCKED.
     */
    public RoadmapDto getRoadmap(User user, String pathSlug) {
        LearningPath path    = learningPathService.findPublishedBySlug(pathSlug);
        List<RoadmapNode> nodes = roadmapNodeRepository
                .findByLearningPathIdOrderByDisplayOrderAsc(path.getId());

        Set<UUID> completedLessonIds = resolveCompletedLessonIds(user);
        List<RoadmapNodeDto> nodeDtos = assignNodeStates(nodes, completedLessonIds);

        RoadmapStatsDto stats = computeStats(nodes, nodeDtos);
        LearningPathDto pathDto = learningPathService.toDto(path, nodes);
        UserLearningPathDto enrollment = resolveEnrollment(user, path, nodes, stats);

        return RoadmapDto.builder()
                .path(pathDto)
                .nodes(nodeDtos)
                .stats(stats)
                .enrollment(enrollment)
                .build();
    }

    /**
     * Returns the CURRENT node for the user's active path enrollment.
     */
    public RoadmapNodeDto getCurrentNode(User user, String pathSlug) {
        RoadmapDto roadmap = getRoadmap(user, pathSlug);
        return roadmap.getNodes().stream()
                .filter(n -> n.getState() == NodeState.CURRENT)
                .findFirst()
                .orElseGet(() -> roadmap.getNodes().stream()
                        .filter(n -> n.getState() == NodeState.UNLOCKED)
                        .findFirst()
                        .orElseThrow(() -> FinVerseException.notFound("Available lesson")));
    }

    // ─── Roadmap Engine ───────────────────────────────────────────

    /**
     * Core algorithm: assign each roadmap node a state.
     *
     * Rules (in order of priority):
     *  1. If lesson is in completedLessonIds  → COMPLETED
     *  2. If all prerequisites are satisfied  → CURRENT (first match) or UNLOCKED
     *  3. Otherwise                           → LOCKED
     *
     * The first non-completed, unlocked node is labelled CURRENT.
     */
    List<RoadmapNodeDto> assignNodeStates(
            List<RoadmapNode> nodes,
            Set<UUID> completedLessonIds
    ) {
        // Pre-load all prerequisites for nodes in this path in one query
        List<UUID> lessonIds = nodes.stream()
                .map(n -> n.getLesson().getId())
                .toList();

        Map<UUID, List<UUID>> prerequisiteMap = buildPrerequisiteMap(lessonIds);

        boolean currentAssigned = false;
        List<RoadmapNodeDto> result = new ArrayList<>();

        for (RoadmapNode node : nodes) {
            UUID lessonId = node.getLesson().getId();

            NodeState state;

            if (completedLessonIds.contains(lessonId)) {
                state = NodeState.COMPLETED;
            } else {
                List<UUID> required = prerequisiteMap.getOrDefault(lessonId, List.of());
                boolean prereqsMet = completedLessonIds.containsAll(required);

                if (prereqsMet) {
                    if (!currentAssigned) {
                        state = NodeState.CURRENT;
                        currentAssigned = true;
                    } else {
                        state = NodeState.UNLOCKED;
                    }
                } else {
                    state = NodeState.LOCKED;
                }
            }

            result.add(toNodeDto(node, state));
        }

        return result;
    }

    // ─── Stats Computation ────────────────────────────────────────

    RoadmapStatsDto computeStats(List<RoadmapNode> nodes, List<RoadmapNodeDto> nodeDtos) {
        int total     = nodes.size();
        int completed = (int) nodeDtos.stream()
                .filter(n -> n.getState() == NodeState.COMPLETED)
                .count();
        int remaining = total - completed;
        int progress  = total == 0 ? 0 : (int) Math.round((double) completed / total * 100);

        int minutesLeft = nodeDtos.stream()
                .filter(n -> n.getState() != NodeState.COMPLETED)
                .mapToInt(RoadmapNodeDto::getEstimatedCompletionTime)
                .sum();

        return RoadmapStatsDto.builder()
                .totalNodes(total)
                .completedNodes(completed)
                .remainingNodes(remaining)
                .progressPercentage(progress)
                .estimatedMinutesLeft(minutesLeft)
                .estimatedHoursLeft(minutesLeft / 60)
                .build();
    }

    // ─── Internal Helpers ─────────────────────────────────────────

    private Set<UUID> resolveCompletedLessonIds(User user) {
        if (user == null) return Set.of();
        return progressRepository.findByUserIdAndCompletedTrue(user.getId())
                .stream()
                .map(lp -> lp.getLesson().getId())
                .collect(Collectors.toSet());
    }

    private Map<UUID, List<UUID>> buildPrerequisiteMap(List<UUID> lessonIds) {
        // Fetch all prereq records for all lessons in one query, group by lesson
        Map<UUID, List<UUID>> map = new HashMap<>();
        for (UUID lessonId : lessonIds) {
            List<UUID> required = prerequisiteRepository.findByLessonId(lessonId)
                    .stream()
                    .map(lp -> lp.getRequiredLesson().getId())
                    .toList();
            map.put(lessonId, required);
        }
        return map;
    }

    private UserLearningPathDto resolveEnrollment(
            User user,
            LearningPath path,
            List<RoadmapNode> nodes,
            RoadmapStatsDto stats
    ) {
        if (user == null) return null;

        Optional<UserLearningPath> enrollment = userLearningPathRepository
                .findByUserIdAndLearningPathId(user.getId(), path.getId());

        if (enrollment.isEmpty()) return null;

        UserLearningPath ulp = enrollment.get();
        LearningPathDto pathDto = learningPathService.toDto(path, nodes);

        return UserLearningPathDto.builder()
                .id(ulp.getId())
                .learningPath(pathDto)
                .startedAt(ulp.getStartedAt())
                .completedAt(ulp.getCompletedAt())
                .currentLessonSlug(ulp.getCurrentLesson() != null
                        ? ulp.getCurrentLesson().getSlug() : null)
                .currentLessonTitle(ulp.getCurrentLesson() != null
                        ? ulp.getCurrentLesson().getTitle() : null)
                .progressPercentage(stats.getProgressPercentage())
                .completed(ulp.getCompletedAt() != null)
                .build();
    }

    // ─── Mapping ──────────────────────────────────────────────────

    private RoadmapNodeDto toNodeDto(RoadmapNode node, NodeState state) {
        return RoadmapNodeDto.builder()
                .id(node.getId())
                .displayOrder(node.getDisplayOrder())
                .nodeTitle(node.getNodeTitle())
                .nodeDescription(node.getNodeDescription())
                .required(node.isRequired())
                .estimatedCompletionTime(node.getEstimatedCompletionTime())
                .lessonId(node.getLesson().getId())
                .lessonSlug(node.getLesson().getSlug())
                .lessonTitle(node.getLesson().getTitle())
                .difficulty(node.getLesson().getDifficulty())
                .categorySlug(node.getLesson().getCategory().getSlug())
                .categoryName(node.getLesson().getCategory().getName())
                .categoryColor(node.getLesson().getCategory().getColor())
                .categoryIcon(node.getLesson().getCategory().getIcon())
                .state(state)
                .build();
    }
}
