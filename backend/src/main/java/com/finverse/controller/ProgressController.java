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
        int totalXp    = user.getXpPoints();
        int level      = user.getLevel();
        int xpForLevel = xpService.xpForLevel(level);
        int xpForNext  = xpService.xpForLevel(level + 1);
        int progress   = totalXp - xpForLevel;
        int needed     = xpForNext - xpForLevel;
        double pct     = needed > 0 ? Math.round((double) progress / needed * 1000) / 10.0 : 100.0;

        XpSummaryDto dto = XpSummaryDto.builder()
            .totalXp(totalXp)
            .level(level)
            .xpForCurrentLevel(xpForLevel)
            .xpForNextLevel(xpForNext)
            .xpProgressInLevel(progress)
            .xpNeededForNextLevel(needed)
            .progressPercent(pct)
            .levelTitle(xpService.levelTitle(level))
            .build();

        return ResponseEntity.ok(ApiResponse.success(dto));
    }
}
