package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.DashboardStatsDto;
import com.finverse.dto.DeleteAccountRequest;
import com.finverse.dto.UserDto;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.security.ClientIpResolver;
import com.finverse.security.LoginRateLimiter;
import com.finverse.security.SessionCookie;
import com.finverse.service.AccountDeletionMailer;
import com.finverse.service.AccountDeletionService;
import com.finverse.service.DashboardService;
import com.finverse.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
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
    private final AccountDeletionService accountDeletionService;
    private final AccountDeletionMailer accountDeletionMailer;
    private final LoginRateLimiter  loginRateLimiter;
    private final ClientIpResolver  clientIpResolver;
    private final SessionCookie     sessionCookie;

    // ─── Current User ─────────────────────────────────────────────

    @GetMapping("/me")
    @PreAuthorize("isAuthenticated()")
    @Operation(
        summary = "Get current user",
        description = "Returns the authenticated user's public profile. Requires a login."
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

    // ─── Delete Account ───────────────────────────────────────────

    @PostMapping("/me/delete")
    @PreAuthorize("isAuthenticated()")
    @Operation(
        summary = "Delete my account",
        description = "Makes the account inactive after checking the password, and signs the user out everywhere. "
            + "The user gets an email about it. "
            + "Logging in within 15 days brings it back; after that it is permanently deleted. "
            + "Community posts and replies stay, shown as written by \"Anonymous\". "
            + "Wrong passwords count towards the login attempt limit."
    )
    public ResponseEntity<ApiResponse<Void>> deleteAccount(
        @AuthenticationPrincipal User currentUser,
        @Valid @RequestBody DeleteAccountRequest request,
        HttpServletRequest httpRequest,
        HttpServletResponse httpResponse
    ) {
        try {
            loginRateLimiter.attempt(currentUser.getEmail(), clientIpResolver.resolve(httpRequest), () -> {
                accountDeletionService.request(currentUser, request.getPassword());
                return null;
            });
        } catch (FinVerseException ex) {
            // 401 means "your login has ended", which is not the case here
            if (ex.getStatus() == HttpStatus.UNAUTHORIZED) throw new FinVerseException(ex.getMessage());
            throw ex;
        }
        accountDeletionMailer.send(currentUser);
        sessionCookie.clear(httpResponse);
        return ResponseEntity.ok(ApiResponse.success("Your account is now inactive and will be deleted in 15 days. Log in before then to keep it.", null));
    }
}
