package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.DashboardStatsDto;
import com.finverse.dto.UserDto;
import com.finverse.entity.User;
import com.finverse.service.DashboardService;
import com.finverse.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/users")
@RequiredArgsConstructor
@SecurityRequirement(name = "bearerAuth")
@Tag(name = "Users", description = "User profile management")
public class UserController {

    private final UserService       userService;
    private final DashboardService  dashboardService;

    // ─── Current User ─────────────────────────────────────────────

    @GetMapping("/me")
    @PreAuthorize("isAuthenticated()")
    @Operation(
        summary = "Get current user",
        description = "Returns the authenticated user's public profile. Requires Bearer token."
    )
    public ResponseEntity<ApiResponse<UserDto>> getCurrentUser(
        @AuthenticationPrincipal User currentUser
    ) {
        UserDto userDto = userService.toDto(currentUser);
        return ResponseEntity.ok(ApiResponse.success(userDto));
    }

    // ─── Dashboard Stats ──────────────────────────────────────────

    @GetMapping("/me/stats")
    @PreAuthorize("isAuthenticated()")
    @Operation(
        summary = "Get dashboard statistics",
        description = "Returns aggregated stats for the dashboard: XP, streak, lessons, quizzes, badges, achievements, weekly activity, and recommendations."
    )
    public ResponseEntity<ApiResponse<DashboardStatsDto>> getDashboardStats(
        @AuthenticationPrincipal User currentUser
    ) {
        DashboardStatsDto stats = dashboardService.buildDashboard(currentUser);
        return ResponseEntity.ok(ApiResponse.success(stats));
    }
}
