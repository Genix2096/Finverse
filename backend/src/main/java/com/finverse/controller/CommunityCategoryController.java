package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.CommunityCategoryDto;
import com.finverse.entity.User;
import com.finverse.service.CommunityCategoryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/community/categories")
@RequiredArgsConstructor
@Tag(name = "Community Categories", description = "Community category management")
public class CommunityCategoryController {

    private final CommunityCategoryService categoryService;

    @GetMapping
    @Operation(summary = "Get all active community categories")
    public ResponseEntity<ApiResponse<List<CommunityCategoryDto>>> getCategories() {
        return ResponseEntity.ok(ApiResponse.success(categoryService.getActiveCategories()));
    }

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Create a new community category (Admin only)")
    public ResponseEntity<ApiResponse<CommunityCategoryDto>> createCategory(
            @AuthenticationPrincipal User user,
            @RequestParam String name,
            @RequestParam String slug,
            @RequestParam(required = false) String description,
            @RequestParam(defaultValue = "💬") String icon,
            @RequestParam(defaultValue = "#FF6B35") String color,
            @RequestParam(defaultValue = "0") int displayOrder) {
        return ResponseEntity.ok(ApiResponse.success("Category created",
                categoryService.create(name, slug, description, icon, color, displayOrder)));
    }
}
