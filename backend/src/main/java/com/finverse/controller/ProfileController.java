package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.BadgeDto;
import com.finverse.dto.ChangeUsernameRequest;
import com.finverse.dto.PinnedBadgesRequest;
import com.finverse.dto.ProfileDto;
import com.finverse.dto.ProfileProgressDto;
import com.finverse.dto.UpdateAvatarRequest;
import com.finverse.dto.UpdateProfileRequest;
import com.finverse.dto.UsernameAvailabilityDto;
import com.finverse.entity.User;
import com.finverse.service.BadgeService;
import com.finverse.service.ProfileProgressService;
import com.finverse.service.ProfileService;
import com.finverse.service.UsernameService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** The signed-in user's own profile. No endpoint here accepts a user id: profiles are private. */
@RestController
@RequestMapping("/users/me")
@PreAuthorize("isAuthenticated()")
@RequiredArgsConstructor
@SecurityRequirement(name = "bearerAuth")
@Tag(name = "Profile", description = "The signed-in user's private profile")
public class ProfileController {

    private final ProfileService  profileService;
    private final UsernameService usernameService;
    private final ProfileProgressService progressService;
    private final BadgeService    badgeService;

    @GetMapping("/profile")
    @Operation(summary = "Get my profile", description = "Details, avatar, frames, level, XP and streak.")
    public ResponseEntity<ApiResponse<ProfileDto>> getProfile(@AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(profileService.getProfile(user.getId())));
    }

    @PutMapping("/profile")
    @Operation(
        summary = "Update my name and date of birth",
        description = "The date of birth is optional and only ever returned by this API to its owner. "
            + "400 if it is in the future or under 14 years ago."
    )
    public ResponseEntity<ApiResponse<ProfileDto>> updateDetails(
        @AuthenticationPrincipal User user,
        @Valid @RequestBody UpdateProfileRequest request
    ) {
        profileService.updateDetails(user.getId(), request);
        return ResponseEntity.ok(ApiResponse.success("Details saved.", profileService.getProfile(user.getId())));
    }

    @GetMapping("/username-availability")
    @Operation(summary = "Check a username while typing", description = "AVAILABLE, TAKEN or INVALID, with a message.")
    public ResponseEntity<ApiResponse<UsernameAvailabilityDto>> checkUsername(
        @AuthenticationPrincipal User user,
        @RequestParam String username
    ) {
        return ResponseEntity.ok(ApiResponse.success(usernameService.check(user.getId(), username)));
    }

    @PutMapping("/username")
    @Operation(
        summary = "Change my username",
        description = "400 if it breaks a rule, 409 if it is taken, 429 if the last change was under 30 days ago. "
            + "Logging in still uses the email address."
    )
    public ResponseEntity<ApiResponse<ProfileDto>> changeUsername(
        @AuthenticationPrincipal User user,
        @Valid @RequestBody ChangeUsernameRequest request
    ) {
        usernameService.change(user.getId(), request.getUsername());
        return ResponseEntity.ok(ApiResponse.success("Username changed.", profileService.getProfile(user.getId())));
    }

    @GetMapping("/profile/progress")
    @Operation(
        summary = "Get my progress",
        description = "Active days of the last 12 months, earned badges, certificates and quiz statistics."
    )
    public ResponseEntity<ApiResponse<ProfileProgressDto>> getProgress(@AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(progressService.getProgress(user.getId())));
    }

    @PutMapping("/pinned-badges")
    @Operation(summary = "Choose my pinned badges", description = "Up to 3 earned badges, in order. An empty list removes all pins.")
    public ResponseEntity<ApiResponse<List<BadgeDto>>> pinBadges(
        @AuthenticationPrincipal User user,
        @Valid @RequestBody PinnedBadgesRequest request
    ) {
        badgeService.pinBadges(user.getId(), request.getBadgeIds());
        return ResponseEntity.ok(ApiResponse.success("Pinned badges saved.", badgeService.getEarnedBadges(user.getId())));
    }

    @PutMapping("/avatar")
    @Operation(summary = "Change my avatar and frame", description = "403 if the frame has not been unlocked.")
    public ResponseEntity<ApiResponse<ProfileDto>> updateAvatar(
        @AuthenticationPrincipal User user,
        @Valid @RequestBody UpdateAvatarRequest request
    ) {
        profileService.updateAvatar(user.getId(), request);
        return ResponseEntity.ok(ApiResponse.success("Avatar saved.", profileService.getProfile(user.getId())));
    }
}
