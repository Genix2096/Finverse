package com.finverse.controller;

import com.finverse.dto.AchievementDto;
import com.finverse.dto.ApiResponse;
import com.finverse.dto.BadgeDto;
import com.finverse.entity.User;
import com.finverse.service.AchievementService;
import com.finverse.service.BadgeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping
@RequiredArgsConstructor
@Tag(name = "Gamification", description = "Badges and achievements")
public class GamificationController {

    private final BadgeService       badgeService;
    private final AchievementService achievementService;

    @GetMapping("/badges")
    @Operation(summary = "Get all badges with earned status for authenticated user")
    public ResponseEntity<ApiResponse<List<BadgeDto>>> getBadges(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(
            badgeService.getAllBadgesForUser(user.getId())
        ));
    }

    @GetMapping("/achievements")
    @Operation(summary = "Get all achievements with unlock status for authenticated user")
    public ResponseEntity<ApiResponse<List<AchievementDto>>> getAchievements(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(
            achievementService.getAllAchievementsForUser(user.getId())
        ));
    }
}
