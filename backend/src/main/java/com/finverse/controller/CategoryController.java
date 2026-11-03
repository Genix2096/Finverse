package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.CategoryDto;
import com.finverse.dto.LessonSummaryDto;
import com.finverse.service.CategoryService;
import com.finverse.service.LessonService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/categories")
@RequiredArgsConstructor
@Tag(name = "Categories", description = "Finance learning categories")
public class CategoryController {

    private final CategoryService categoryService;
    private final LessonService   lessonService;

    @GetMapping
    @Operation(summary = "Get all categories", description = "Returns all learning categories ordered by display order.")
    public ResponseEntity<ApiResponse<List<CategoryDto>>> getAllCategories() {
        return ResponseEntity.ok(ApiResponse.success(categoryService.getAllCategories()));
    }

    @GetMapping("/{slug}")
    @Operation(summary = "Get category by slug", description = "Returns a specific category with lesson count.")
    public ResponseEntity<ApiResponse<CategoryDto>> getCategoryBySlug(
            @PathVariable String slug) {
        return ResponseEntity.ok(ApiResponse.success(categoryService.getCategoryBySlug(slug)));
    }

    @GetMapping("/{slug}/lessons")
    @Operation(summary = "Get lessons for a category", description = "Returns all published lessons for the given category slug, ordered by display order.")
    public ResponseEntity<ApiResponse<List<LessonSummaryDto>>> getLessonsByCategory(
            @PathVariable String slug) {
        return ResponseEntity.ok(ApiResponse.success(lessonService.getLessonsByCategorySlug(slug)));
    }
}
