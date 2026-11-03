package com.finverse.service;

import com.finverse.dto.LessonDetailDto;
import com.finverse.dto.LessonDetailDto.LessonNavDto;
import com.finverse.dto.LessonSummaryDto;
import com.finverse.entity.Lesson;
import com.finverse.entity.Lesson.Difficulty;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.LessonRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class LessonService {

    private final LessonRepository lessonRepository;

    // ─── List Queries ─────────────────────────────────────────────

    public Page<LessonSummaryDto> getAllPublished(Pageable pageable, Difficulty difficulty) {
        Page<Lesson> page = (difficulty != null)
                ? lessonRepository.findByPublishedTrueAndDifficulty(difficulty, pageable)
                : lessonRepository.findByPublishedTrue(pageable);
        return page.map(this::toSummaryDto);
    }

    public List<LessonSummaryDto> getLessonsByCategorySlug(String categorySlug) {
        return lessonRepository
                .findByCategorySlugAndPublishedTrueOrderByDisplayOrderAsc(categorySlug)
                .stream()
                .map(this::toSummaryDto)
                .toList();
    }

    public List<LessonSummaryDto> search(String query) {
        if (!StringUtils.hasText(query)) return List.of();
        return lessonRepository.searchPublished(query.trim()).stream()
                .map(this::toSummaryDto)
                .toList();
    }

    // ─── Detail Query ─────────────────────────────────────────────

    public LessonDetailDto getLessonBySlug(String slug) {
        Lesson lesson = lessonRepository.findBySlugAndPublishedTrue(slug)
                .orElseThrow(() -> FinVerseException.notFound("Lesson"));
        return toDetailDto(lesson);
    }

    public LessonSummaryDto toSummaryDtoBySlug(String slug) {
        Lesson lesson = lessonRepository.findBySlugAndPublishedTrue(slug)
                .orElseThrow(() -> FinVerseException.notFound("Lesson"));
        return toSummaryDto(lesson);
    }

    // ─── Mapping ──────────────────────────────────────────────────

    public LessonSummaryDto toSummaryDto(Lesson lesson) {
        return LessonSummaryDto.builder()
                .id(lesson.getId())
                .slug(lesson.getSlug())
                .title(lesson.getTitle())
                .description(lesson.getDescription())
                .difficulty(lesson.getDifficulty())
                .estimatedReadingTime(lesson.getEstimatedReadingTime())
                .thumbnail(lesson.getThumbnail())
                .categorySlug(lesson.getCategory().getSlug())
                .categoryName(lesson.getCategory().getName())
                .categoryColor(lesson.getCategory().getColor())
                .categoryIcon(lesson.getCategory().getIcon())
                .createdAt(lesson.getCreatedAt())
                .build();
    }

    private LessonDetailDto toDetailDto(Lesson lesson) {
        LessonNavDto prev = findPrevious(lesson);
        LessonNavDto next = findNext(lesson);

        return LessonDetailDto.builder()
                .id(lesson.getId())
                .slug(lesson.getSlug())
                .title(lesson.getTitle())
                .description(lesson.getDescription())
                .markdownContent(lesson.getMarkdownContent())
                .difficulty(lesson.getDifficulty())
                .estimatedReadingTime(lesson.getEstimatedReadingTime())
                .thumbnail(lesson.getThumbnail())
                .categorySlug(lesson.getCategory().getSlug())
                .categoryName(lesson.getCategory().getName())
                .categoryColor(lesson.getCategory().getColor())
                .categoryIcon(lesson.getCategory().getIcon())
                .createdAt(lesson.getCreatedAt())
                .previousLesson(prev)
                .nextLesson(next)
                .build();
    }

    private LessonNavDto findPrevious(Lesson lesson) {
        List<Lesson> results = lessonRepository.findPreviousInCategory(
                lesson.getCategory().getId(),
                lesson.getDisplayOrder(),
                PageRequest.of(0, 1));
        return results.isEmpty() ? null : toLessonNavDto(results.get(0));
    }

    private LessonNavDto findNext(Lesson lesson) {
        List<Lesson> results = lessonRepository.findNextInCategory(
                lesson.getCategory().getId(),
                lesson.getDisplayOrder(),
                PageRequest.of(0, 1));
        return results.isEmpty() ? null : toLessonNavDto(results.get(0));
    }

    private LessonNavDto toLessonNavDto(Lesson lesson) {
        return LessonNavDto.builder()
                .slug(lesson.getSlug())
                .title(lesson.getTitle())
                .build();
    }
}
