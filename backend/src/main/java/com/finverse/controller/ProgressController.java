package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.StreakDto;
import com.finverse.dto.XpSummaryDto;
import com.finverse.entity.User;
import com.finverse.service.StreakService;
import com.finverse.service.XpService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping
@RequiredArgsConstructor
@Tag(name = "Progress", description = "XP and streak tracking")
public class ProgressController {

    private final StreakService streakService;
    private final XpService     xpService;

    @GetMapping("/streak")
    @Operation(summary = "Get current and longest streak for authenticated user")
    public ResponseEntity<ApiResponse<StreakDto>> getStreak(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(
            streakService.getStreak(user.getId())
        ));
    }

    @GetMapping("/xp")
    @Operation(summary = "Get XP summary and level progress for authenticated user")
    public ResponseEntity<ApiResponse<XpSummaryDto>> getXpSummary(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(xpService.summary(user)));
    }
}
