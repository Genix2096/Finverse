package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.LessonDetailDto;
import com.finverse.dto.LessonSummaryDto;
import com.finverse.entity.Lesson.Difficulty;
import com.finverse.entity.User;
import com.finverse.service.BookmarkService;
import com.finverse.service.LessonService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/lessons")
@RequiredArgsConstructor
@Tag(name = "Lessons", description = "Finance learning lessons")
public class LessonController {

    private final LessonService   lessonService;
    private final BookmarkService bookmarkService;

    @GetMapping
    @Operation(summary = "Get all published lessons", description = "Paginated list of published lessons with optional difficulty filter and sort.")
    public ResponseEntity<ApiResponse<Page<LessonSummaryDto>>> getAllLessons(
            @RequestParam(defaultValue = "0")   @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20")  @Min(1) @Max(1_000) int size,
            @RequestParam(required = false)     String sort,
            @RequestParam(required = false)     Difficulty difficulty
    ) {
        Sort sortOrder = resolveSort(sort);
        PageRequest pageable = PageRequest.of(page, size, sortOrder);
        return ResponseEntity.ok(ApiResponse.success(lessonService.getAllPublished(pageable, difficulty)));
    }

    @GetMapping("/search")
    @Operation(summary = "Search lessons", description = "Search published lessons by title, description, or category name.")
    public ResponseEntity<ApiResponse<List<LessonSummaryDto>>> searchLessons(
            @RequestParam(defaultValue = "") String q) {
        return ResponseEntity.ok(ApiResponse.success(lessonService.search(q)));
    }

    @GetMapping("/{slug}")
    @Operation(summary = "Get lesson by slug", description = "Returns full lesson detail including Markdown content, prev/next navigation and whether the signed-in user bookmarked it.")
    public ResponseEntity<ApiResponse<LessonDetailDto>> getLessonBySlug(
            @AuthenticationPrincipal User user,
            @PathVariable String slug) {
        LessonDetailDto lesson = lessonService.getLessonBySlug(slug);
        lesson.setBookmarked(user != null && bookmarkService.isBookmarked(user.getId(), lesson.getId()));
        return ResponseEntity.ok(ApiResponse.success(lesson));
    }

    // ─── Sort resolver ────────────────────────────────────────────

    private Sort resolveSort(String sort) {
        if (sort == null) return Sort.by(Sort.Direction.DESC, "createdAt");
        return switch (sort) {
            case "oldest"      -> Sort.by(Sort.Direction.ASC,  "createdAt");
            case "readingTime" -> Sort.by(Sort.Direction.ASC,  "estimatedReadingTime");
            case "alphabetical"-> Sort.by(Sort.Direction.ASC,  "title");
            default            -> Sort.by(Sort.Direction.DESC, "createdAt");
        };
    }
}
