package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.security.AiRateLimiter;
import com.finverse.service.PersonalFinanceAgent;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

/**
 * REST controller for the Personal Finance Intelligence Agent (Phase 11).
 *
 * <p>All endpoints require authentication — the user ID is derived exclusively
 * from the authenticated JWT, never from request parameters.
 */
@RestController
@RequestMapping("/agent")
@RequiredArgsConstructor
@PreAuthorize("isAuthenticated()")
@Tag(name = "Agent", description = "Personal Finance Intelligence Agent")
public class AgentController {

    private final PersonalFinanceAgent agent;
    private final AiRateLimiter aiRateLimiter;

    // ── Run ───────────────────────────────────────────────────────────────────

    @PostMapping("/run")
    @Operation(
        summary     = "Run the agent pipeline for the authenticated user",
        description = "Observe → Collect → Analyze → Score → Plan → Execute → Store. Returns new recommendations. "
                    + "Returns 429 with a Retry-After header at the AI usage limit."
    )
    public ResponseEntity<ApiResponse<AgentRunResultDto>> run(
            @AuthenticationPrincipal User user) {

        aiRateLimiter.acquire(user.getId());
        return ResponseEntity.ok(ApiResponse.success(agent.run(user)));
    }

    // ── Overview ──────────────────────────────────────────────────────────────

    @GetMapping("/overview")
    @Operation(summary = "Get agent overview, user learning context summary, and active recommendations")
    public ResponseEntity<ApiResponse<AgentRunResultDto>> getOverview(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(agent.getOverview(user)));
    }

    // ── Recommendations ───────────────────────────────────────────────────────

    @GetMapping("/recommendations")
    @Operation(summary = "Get all current active recommendations")
    public ResponseEntity<ApiResponse<List<AgentRecommendationDto>>> getRecommendations(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(agent.getRecommendations(user)));
    }

    @GetMapping("/recommendations/next")
    @Operation(summary = "Get the top-priority recommendation (marks as VIEWED)")
    public ResponseEntity<ApiResponse<AgentRecommendationDto>> getNextRecommendation(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(agent.getTopRecommendation(user)));
    }

    @PostMapping("/recommendations/{id}/accept")
    @Operation(summary = "Accept a recommendation")
    public ResponseEntity<ApiResponse<AgentRecommendationDto>> accept(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id) {

        return ResponseEntity.ok(ApiResponse.success("Recommendation accepted", agent.accept(user, id)));
    }

    @PostMapping("/recommendations/{id}/dismiss")
    @Operation(summary = "Dismiss a recommendation")
    public ResponseEntity<ApiResponse<AgentRecommendationDto>> dismiss(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id) {

        return ResponseEntity.ok(ApiResponse.success("Recommendation dismissed", agent.dismiss(user, id)));
    }

    // ── Daily Plan ────────────────────────────────────────────────────────────

    @GetMapping("/daily-plan")
    @Operation(summary = "Get today's adaptive learning plan (auto-generated if not exists)")
    public ResponseEntity<ApiResponse<AgentDailyPlanDto>> getDailyPlan(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(agent.getDailyPlan(user)));
    }

    @PostMapping("/daily-plan/generate")
    @Operation(summary = "Force-regenerate today's learning plan")
    public ResponseEntity<ApiResponse<AgentDailyPlanDto>> regenerateDailyPlan(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success("Daily plan regenerated", agent.regenerateDailyPlan(user)));
    }

    // ── History ───────────────────────────────────────────────────────────────

    @GetMapping("/history")
    @Operation(summary = "Get recent recommendation outcomes (last 30 days)")
    public ResponseEntity<ApiResponse<List<AgentHistoryDto>>> getHistory(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(agent.getHistory(user)));
    }
}
