package com.finverse.service;

import com.finverse.dto.LearningPathDto;
import com.finverse.dto.SelectPathRequest;
import com.finverse.dto.UserLearningPathDto;
import com.finverse.entity.LearningPath;
import com.finverse.entity.Lesson;
import com.finverse.entity.RoadmapNode;
import com.finverse.entity.User;
import com.finverse.entity.UserLearningPath;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.LearningPathRepository;
import com.finverse.repository.RoadmapNodeRepository;
import com.finverse.repository.UserLearningPathRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class LearningPathService {

    private final LearningPathRepository    learningPathRepository;
    private final RoadmapNodeRepository     roadmapNodeRepository;
    private final UserLearningPathRepository userLearningPathRepository;
    private final MilestoneService           milestoneService;

    // ─── Queries ──────────────────────────────────────────────────

    public List<LearningPathDto> getAllPublished() {
        return learningPathRepository.findAllByPublishedTrueOrderByTitleAsc()
                .stream()
                .map(path -> toDto(path, loadNodes(path.getId())))
                .toList();
    }

    public LearningPathDto getBySlug(String slug) {
        LearningPath path = findPublishedBySlug(slug);
        return toDto(path, loadNodes(path.getId()));
    }

    public List<UserLearningPathDto> getUserEnrollments(UUID userId) {
        return userLearningPathRepository.findByUserIdOrderByStartedAtDesc(userId)
                .stream()
                .map(this::toUserPathDto)
                .toList();
    }

    // ─── Mutations ────────────────────────────────────────────────

    @Transactional
    public UserLearningPathDto selectPath(User user, SelectPathRequest request) {
        LearningPath path = findPublishedBySlug(request.getPathSlug());

        UserLearningPath enrollment = userLearningPathRepository
                .findByUserIdAndLearningPathId(user.getId(), path.getId())
                .orElseGet(() -> UserLearningPath.builder()
                        .user(user)
                        .learningPath(path)
                        .startedAt(LocalDateTime.now())
                        .build());

        // Reset start time only if re-selecting an existing enrollment
        if (enrollment.getId() != null) {
            enrollment.setStartedAt(LocalDateTime.now());
        }

        UserLearningPath saved = userLearningPathRepository.save(enrollment);
        // Its lessons may all have been read before the path was chosen
        if (saved.getCompletedAt() == null && completeIfFinished(saved)) {
            milestoneService.unlockEarned(user.getId());
        }
        return toUserPathDto(saved);
    }

    /** Records the completion date of every chosen path whose lessons are now all completed. */
    @Transactional
    public void completeFinishedPaths(UUID userId) {
        userLearningPathRepository.findByUserIdAndCompletedAtIsNull(userId).forEach(this::completeIfFinished);
    }

    private boolean completeIfFinished(UserLearningPath enrollment) {
        LocalDateTime finishedAt = userLearningPathRepository.findFinishedAt(
                enrollment.getUser().getId(), enrollment.getLearningPath().getId());
        if (finishedAt == null) return false;
        enrollment.setCompletedAt(finishedAt);
        enrollment.setProgressPercentage(100);
        return true;
    }

    // ─── Internal Helpers ─────────────────────────────────────────

    LearningPath findPublishedBySlug(String slug) {
        return learningPathRepository.findBySlugAndPublishedTrue(slug)
                .orElseThrow(() -> FinVerseException.notFound("Learning path"));
    }

    private List<RoadmapNode> loadNodes(UUID pathId) {
        return roadmapNodeRepository.findByLearningPathIdOrderByDisplayOrderAsc(pathId);
    }

    // ─── Mapping ──────────────────────────────────────────────────

    LearningPathDto toDto(LearningPath path, List<RoadmapNode> nodes) {
        int totalMinutes = nodes.stream()
                .mapToInt(RoadmapNode::getEstimatedCompletionTime)
                .sum();

        return LearningPathDto.builder()
                .id(path.getId())
                .title(path.getTitle())
                .slug(path.getSlug())
                .description(path.getDescription())
                .icon(path.getIcon())
                .color(path.getColor())
                .nodeCount(nodes.size())
                .estimatedTotalMinutes(totalMinutes)
                .build();
    }

    private UserLearningPathDto toUserPathDto(UserLearningPath ulp) {
        List<RoadmapNode> nodes = loadNodes(ulp.getLearningPath().getId());
        LearningPathDto pathDto = toDto(ulp.getLearningPath(), nodes);

        Lesson currentLesson = ulp.getCurrentLesson();

        return UserLearningPathDto.builder()
                .id(ulp.getId())
                .learningPath(pathDto)
                .startedAt(ulp.getStartedAt())
                .completedAt(ulp.getCompletedAt())
                .currentLessonSlug(currentLesson != null ? currentLesson.getSlug() : null)
                .currentLessonTitle(currentLesson != null ? currentLesson.getTitle() : null)
                .progressPercentage(ulp.getProgressPercentage())
                .completed(ulp.getCompletedAt() != null)
                .build();
    }
}
