package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.LessonProgressDto;
import com.finverse.dto.ProgressRequest;
import com.finverse.entity.User;
import com.finverse.service.LessonProgressService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/progress")
@RequiredArgsConstructor
@PreAuthorize("isAuthenticated()")
@SecurityRequirement(name = "bearerAuth")
@Tag(name = "Progress", description = "Lesson reading progress tracking")
public class LessonProgressController {

    private final LessonProgressService progressService;

    @GetMapping
    @Operation(summary = "Get all progress", description = "Returns all reading progress for the authenticated user.")
    public ResponseEntity<ApiResponse<List<LessonProgressDto>>> getProgress(
            @AuthenticationPrincipal User currentUser) {
        return ResponseEntity.ok(ApiResponse.success(
                progressService.getProgressForUser(currentUser.getId())));
    }

    @GetMapping("/in-progress")
    @Operation(summary = "Get in-progress lessons", description = "Returns lessons the user has started but not yet completed.")
    public ResponseEntity<ApiResponse<List<LessonProgressDto>>> getInProgress(
            @AuthenticationPrincipal User currentUser) {
        return ResponseEntity.ok(ApiResponse.success(
                progressService.getInProgressForUser(currentUser.getId())));
    }

    @PostMapping
    @Operation(summary = "Save reading progress", description = "Create or update reading progress for a lesson. Auto-marks complete at 95%.")
    public ResponseEntity<ApiResponse<LessonProgressDto>> upsertProgress(
            @AuthenticationPrincipal User currentUser,
            @Valid @RequestBody ProgressRequest request) {
        return ResponseEntity.ok(ApiResponse.success(
                "Progress saved.", progressService.upsertProgress(currentUser, request)));
    }
}
