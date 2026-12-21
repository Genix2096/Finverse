package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.AuthRequest;
import com.finverse.dto.AuthResponse;
import com.finverse.security.LoginRateLimiter;
import com.finverse.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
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

    // ─── Register ────────────────────────────────────────────────

    @PostMapping("/register")
    @Operation(
        summary = "Register a new user",
        description = "Creates a new account and returns a JWT token along with the user profile."
    )
    public ResponseEntity<ApiResponse<AuthResponse>> register(
        @Valid @RequestBody AuthRequest.Register request
    ) {
        AuthResponse response = authService.register(request);
        return ResponseEntity
            .status(HttpStatus.CREATED)
            .body(ApiResponse.success("User registered successfully.", response));
    }

    // ─── Login ───────────────────────────────────────────────────

    @PostMapping("/login")
    @Operation(
        summary = "Login",
        description = "Authenticates the user and returns a JWT token along with the user profile. "
            + "Returns 429 with a Retry-After header after too many failed attempts."
    )
    public ResponseEntity<ApiResponse<AuthResponse>> login(
        @Valid @RequestBody AuthRequest.Login request,
        HttpServletRequest httpRequest
    ) {
        AuthResponse response = loginRateLimiter.attempt(
            request.getEmail(), httpRequest.getRemoteAddr(), () -> authService.login(request));
        return ResponseEntity.ok(ApiResponse.success("Login successful.", response));
    }
}
