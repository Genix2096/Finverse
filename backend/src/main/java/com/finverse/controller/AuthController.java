package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.AuthRequest;
import com.finverse.dto.AuthResponse;
import com.finverse.security.ClientIpResolver;
import com.finverse.security.LoginRateLimiter;
import com.finverse.security.PasswordResetRateLimiter;
import com.finverse.security.SessionCookie;
import com.finverse.service.AuthService;
import com.finverse.service.PasswordResetService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.web.csrf.CsrfToken;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
@Tag(name = "Authentication", description = "User registration and login")
public class AuthController {

    private final AuthService authService;
    private final LoginRateLimiter loginRateLimiter;
    private final ClientIpResolver clientIpResolver;
    private final SessionCookie sessionCookie;
    private final PasswordResetService passwordResetService;
    private final PasswordResetRateLimiter passwordResetRateLimiter;

    // ─── CSRF ────────────────────────────────────────────────────

    @GetMapping("/csrf")
    @Operation(
        summary = "Get a CSRF token",
        description = "Sets the XSRF-TOKEN cookie. Send its value in the X-XSRF-TOKEN header with every "
            + "POST, PUT, PATCH and DELETE request."
    )
    public ResponseEntity<Void> csrf(@Parameter(hidden = true) CsrfToken token) {
        token.getToken(); // reading the token is what sets the cookie
        return ResponseEntity.noContent().build();
    }

    // ─── Register ────────────────────────────────────────────────

    @PostMapping("/register")
    @Operation(
        summary = "Register a new user",
        description = "Creates a new account, sets the login cookie and returns the user profile."
    )
    public ResponseEntity<ApiResponse<AuthResponse>> register(
        @Valid @RequestBody AuthRequest.Register request,
        HttpServletResponse httpResponse
    ) {
        AuthResponse response = authService.register(request);
        sessionCookie.write(httpResponse, response.getToken());
        return ResponseEntity
            .status(HttpStatus.CREATED)
            .body(ApiResponse.success("User registered successfully.", response));
    }

    // ─── Login ───────────────────────────────────────────────────

    @PostMapping("/login")
    @Operation(
        summary = "Login",
        description = "Authenticates the user, sets the login cookie and returns the user profile. "
            + "Returns 429 with a Retry-After header after too many failed attempts."
    )
    public ResponseEntity<ApiResponse<AuthResponse>> login(
        @Valid @RequestBody AuthRequest.Login request,
        HttpServletRequest httpRequest,
        HttpServletResponse httpResponse
    ) {
        AuthResponse response = loginRateLimiter.attempt(
            request.getEmail(), clientIpResolver.resolve(httpRequest), () -> authService.login(request));
        sessionCookie.write(httpResponse, response.getToken());
        return ResponseEntity.ok(ApiResponse.success("Login successful.", response));
    }

    // ─── Logout ──────────────────────────────────────────────────

    @PostMapping("/logout")
    @Operation(summary = "Log out", description = "Cancels the login on this device and removes its cookie.")
    public ResponseEntity<ApiResponse<Void>> logout(
        HttpServletRequest httpRequest,
        HttpServletResponse httpResponse
    ) {
        authService.logout(sessionCookie.read(httpRequest));
        sessionCookie.clear(httpResponse);
        return ResponseEntity.ok(ApiResponse.success("Logged out.", null));
    }

    // ─── Password Reset ──────────────────────────────────────────

    @PostMapping("/forgot-password")
    @Operation(
        summary = "Request a password reset link",
        description = "Emails a link that works once, for 1 hour. The answer is the same whether or not the "
            + "address has an account. Returns 429 with a Retry-After header after too many requests."
    )
    public ResponseEntity<ApiResponse<Void>> forgotPassword(
        @Valid @RequestBody AuthRequest.ForgotPassword request,
        HttpServletRequest httpRequest
    ) {
        passwordResetRateLimiter.check(request.getEmail(), clientIpResolver.resolve(httpRequest));
        passwordResetService.requestLink(request.getEmail());
        return ResponseEntity.ok(ApiResponse.success(
            "If an account uses that email address, we have sent it a reset link.", null));
    }

    @PostMapping("/reset-password")
    @Operation(
        summary = "Choose a new password",
        description = "Uses the token from the emailed link and signs the user out on every device."
    )
    public ResponseEntity<ApiResponse<Void>> resetPassword(
        @Valid @RequestBody AuthRequest.ResetPassword request,
        HttpServletResponse httpResponse
    ) {
        String email = passwordResetService.reset(request.getToken(), request.getPassword());
        loginRateLimiter.clearAccount(email);
        sessionCookie.clear(httpResponse);
        return ResponseEntity.ok(ApiResponse.success("Password changed. Please sign in.", null));
    }
}
