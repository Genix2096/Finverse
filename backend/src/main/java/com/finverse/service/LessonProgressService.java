package com.finverse.service;

import com.finverse.dto.LessonProgressDto;
import com.finverse.dto.ProgressRequest;
import com.finverse.entity.Lesson;
import com.finverse.entity.LessonProgress;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.LessonProgressRepository;
import com.finverse.repository.LessonRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class LessonProgressService {

    private static final int COMPLETION_THRESHOLD = 95;

    private final LessonProgressRepository progressRepository;
    private final LessonRepository         lessonRepository;
    private final LessonService            lessonService;
    private final XpService                xpService;
    private final StreakService            streakService;
    private final LearningPathService      learningPathService;
    private final MilestoneService         milestoneService;

    // ─── Queries ──────────────────────────────────────────────────

    public List<LessonProgressDto> getProgressForUser(UUID userId) {
        return progressRepository.findByUserIdWithLesson(userId).stream()
                .map(this::toDto)
                .toList();
    }

    public List<LessonProgressDto> getInProgressForUser(UUID userId) {
        return progressRepository.findInProgressByUserId(userId).stream()
                .map(this::toDto)
                .toList();
    }

    public Optional<LessonProgressDto> getProgressForLesson(UUID userId, UUID lessonId) {
        return progressRepository.findByUserIdAndLessonId(userId, lessonId)
                .map(this::toDto);
    }

    // ─── Upsert ───────────────────────────────────────────────────

    @Transactional
    public LessonProgressDto upsertProgress(User user, ProgressRequest request) {
        Lesson lesson = lessonRepository.findById(request.getLessonId())
                .filter(Lesson::isPublished)
                .orElseThrow(() -> FinVerseException.notFound("Lesson"));

        LessonProgress progress = progressRepository
                .findByUserIdAndLessonId(user.getId(), lesson.getId())
                .orElseGet(() -> LessonProgress.builder()
                        .user(user)
                        .lesson(lesson)
                        .build());

        boolean wasCompleted = progress.isCompleted();

        // Re-reading a lesson must never lower saved progress or undo completion
        progress.setProgressPercentage(
                Math.max(progress.getProgressPercentage(), request.getProgressPercentage()));
        progress.setCompleted(progress.isCompleted()
                || request.isCompleted()
                || request.getProgressPercentage() >= COMPLETION_THRESHOLD);
        progress.setLastReadPosition(request.getLastReadPosition());
        progress.setLastOpened(LocalDateTime.now());

        LessonProgress saved = progressRepository.save(progress);

        LessonProgressDto dto = toDto(saved);

        // Completion is never undone, so this runs once per user and lesson
        if (saved.isCompleted() && !wasCompleted) {
            xpService.awardXp(user.getId(), XpService.XP_LESSON_READ);
            if (streakService.recordActivity(user.getId())) {
                dto.setNewStreak(streakService.getStreak(user.getId()).getCurrentStreak());
            }
            learningPathService.completeFinishedPaths(user.getId());
            dto.setNewBadgesUnlocked(milestoneService.unlockEarned(user.getId()).badges());
        }
        return dto;
    }

    // ─── Mapping ──────────────────────────────────────────────────

    private LessonProgressDto toDto(LessonProgress lp) {
        return LessonProgressDto.builder()
                .lessonId(lp.getLesson().getId())
                .lesson(lessonService.toSummaryDto(lp.getLesson()))
                .progressPercentage(lp.getProgressPercentage())
                .completed(lp.isCompleted())
                .lastReadPosition(lp.getLastReadPosition())
                .lastOpened(lp.getLastOpened())
                .build();
    }
}
