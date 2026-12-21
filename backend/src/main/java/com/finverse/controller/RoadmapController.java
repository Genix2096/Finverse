package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.service.LearningPathService;
import com.finverse.service.OnboardingService;
import com.finverse.service.RecommendationService;
import com.finverse.service.RoadmapService;
import com.finverse.service.WeakTopicService;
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
@RequiredArgsConstructor
@Tag(name = "Roadmap", description = "Learning paths and personalised roadmap")
public class RoadmapController {

    private final LearningPathService   learningPathService;
    private final RoadmapService        roadmapService;
    private final RecommendationService recommendationService;
    private final OnboardingService     onboardingService;
    private final WeakTopicService      weakTopicService;

    // ─── Learning Paths (public) ──────────────────────────────────

    @GetMapping("/learning-paths")
    @Operation(summary = "List all published learning paths",
               description = "Returns all published learning paths with node counts and estimated durations.")
    public ResponseEntity<ApiResponse<List<LearningPathDto>>> getAllPaths() {
        return ResponseEntity.ok(ApiResponse.success(learningPathService.getAllPublished()));
    }

    @GetMapping("/learning-paths/{slug}")
    @Operation(summary = "Get a learning path by slug",
               description = "Returns a single published learning path with metadata.")
    public ResponseEntity<ApiResponse<LearningPathDto>> getPath(
            @PathVariable String slug) {
        return ResponseEntity.ok(ApiResponse.success(learningPathService.getBySlug(slug)));
    }

    @PostMapping("/learning-paths/select")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Enroll in a learning path",
               description = "Authenticated users enroll in or switch to a learning path.")
    public ResponseEntity<ApiResponse<UserLearningPathDto>> selectPath(
            @AuthenticationPrincipal User user,
            @Valid @RequestBody SelectPathRequest request) {
        return ResponseEntity.ok(
                ApiResponse.success("Enrolled in learning path", learningPathService.selectPath(user, request)));
    }

    // ─── Roadmap ──────────────────────────────────────────────────

    @GetMapping("/roadmap")
    @Operation(summary = "Get full roadmap for a learning path",
               description = "Returns all nodes with computed states. Guest users see all nodes as UNLOCKED. "
                             + "Requires ?path={slug} query parameter.")
    public ResponseEntity<ApiResponse<RoadmapDto>> getRoadmap(
            @AuthenticationPrincipal User user,
            @RequestParam(defaultValue = "personal-finance-fundamentals") String path) {
        return ResponseEntity.ok(ApiResponse.success(roadmapService.getRoadmap(user, path)));
    }

    @GetMapping("/roadmap/current")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Get current lesson node",
               description = "Returns the current CURRENT-state node for the authenticated user.")
    public ResponseEntity<ApiResponse<RoadmapNodeDto>> getCurrentNode(
            @AuthenticationPrincipal User user,
            @RequestParam(defaultValue = "personal-finance-fundamentals") String path) {
        return ResponseEntity.ok(ApiResponse.success(roadmapService.getCurrentNode(user, path)));
    }

    @GetMapping("/roadmap/recommended")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Get recommendation",
               description = "Returns the next recommended lesson for the user's most recently active path. "
                             + "The data is null when there is none, for example before a path is chosen.")
    public ResponseEntity<ApiResponse<RecommendationDto>> getRecommendation(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(
                recommendationService.findRecommendation(user).orElse(null)));
    }

    // ─── Weak Topics ──────────────────────────────────────────────

    @GetMapping("/roadmap/weak-topics")
    @SecurityRequirement(name = "bearerAuth")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Analyse weak topics",
               description = "Returns quiz score analysis per category. Topics below 70% are flagged as weak.")
    public ResponseEntity<ApiResponse<WeakTopicAnalysisDto>> getWeakTopics(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(weakTopicService.analyse(user)));
    }

    // ─── Onboarding ───────────────────────────────────────────────

    @GetMapping("/roadmap/onboarding/status")
    @SecurityRequirement(name = "bearerAuth")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get onboarding status",
               description = "Returns whether the user has completed onboarding and their answers.")
    public ResponseEntity<ApiResponse<OnboardingDto>> getOnboardingStatus(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(onboardingService.getStatus(user)));
    }

    @PostMapping("/roadmap/onboarding")
    @SecurityRequirement(name = "bearerAuth")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Submit onboarding answers",
               description = "Submit knowledge level, learning goal, and study time. "
                           + "Returns the recommended learning path and auto-enrolls the user.")
    public ResponseEntity<ApiResponse<OnboardingDto>> submitOnboarding(
            @AuthenticationPrincipal User user,
            @Valid @RequestBody OnboardingRequest request) {
        return ResponseEntity.ok(ApiResponse.success("Onboarding complete", onboardingService.submit(user, request)));
    }
}

