package com.finverse.service;

import com.finverse.dto.AuthRequest;
import com.finverse.dto.AuthResponse;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.concurrent.ThreadLocalRandom;

@Slf4j
@Service
@RequiredArgsConstructor
@Transactional
public class AuthService {

    private final UserRepository  userRepository;
    private final UserService     userService;
    private final UsernameService usernameService;
    private final SessionService  sessionService;
    private final AccountDeletionService accountDeletionService;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;

    // ─── Register ────────────────────────────────────────────────

    /**
     * Register a new user account.
     *
     * <p>Consent Guarantee: The application registration flow prevents account creation
     * unless both legal consent requirements are satisfied and successfully persisted.
     *
     * @param request Registration details (firstName, lastName, email, password, termsAccepted, privacyAccepted, policyVersion)
     * @return AuthResponse containing a JWT token and the new user's public profile
     */
    public AuthResponse register(AuthRequest.Register request) {
        if (!request.isTermsAccepted() || !request.isPrivacyAccepted()) {
            throw new FinVerseException(
                "Registration requires explicit acceptance of Terms and Conditions and Privacy Policy.",
                HttpStatus.BAD_REQUEST
            );
        }

        // Emails are saved like this, so the check has to use the same form
        String email = request.getEmail().toLowerCase().trim();
        if (userRepository.existsByEmail(email)) {
            throw new FinVerseException("Email already exists.", HttpStatus.CONFLICT);
        }

        java.time.Instant consentTime = java.time.Instant.now();
        String policyVer = request.getPolicyVersion() != null && !request.getPolicyVersion().isBlank()
                ? request.getPolicyVersion().trim()
                : "1.0";

        User user = User.builder()
            .firstName(request.getFirstName().trim())
            .lastName(request.getLastName().trim())
            .email(email)
            .password(passwordEncoder.encode(request.getPassword()))
            .handle(usernameService.generate(request.getFirstName()))
            .avatarId(ThreadLocalRandom.current().nextInt(1, 11))
            .role(User.Role.USER)
            .termsAccepted(true)
            .privacyAccepted(true)
            .consentTimestamp(consentTime)
            .policyVersion(policyVer)
            .build();

        User savedUser;
        try {
            savedUser = userService.save(user);
        } catch (org.springframework.dao.DataAccessException ex) {
            log.error("Database persistence failure during user registration: {}", ex.getMessage(), ex);
            throw new FinVerseException(
                "Registration failed due to a database error while storing legal consent records. Please ensure schema migration V27 is applied.",
                HttpStatus.INTERNAL_SERVER_ERROR
            );
        } catch (Exception ex) {
            log.error("Unexpected error saving user with legal consent: {}", ex.getMessage(), ex);
            throw new FinVerseException(
                "Registration could not be completed. Please try again later.",
                HttpStatus.INTERNAL_SERVER_ERROR
            );
        }

        String token = sessionService.start(savedUser);

        log.info("User registered successfully with durable legal consent: {} [Terms={}, Privacy={}, Version={}, Timestamp={}]",
                savedUser.getId(), savedUser.getTermsAccepted(), savedUser.getPrivacyAccepted(), policyVer, consentTime);

        return AuthResponse.builder()
            .token(token)
            .user(userService.toDto(savedUser))
            .build();
    }

    // ─── Logout ──────────────────────────────────────────────────

    /** Ends the login the token belongs to. Other devices stay signed in. */
    public void logout(String token) {
        sessionService.end(token);
    }

    // ─── Login ───────────────────────────────────────────────────

    /**
     * Authenticate a user with email and password. This also brings back an
     * account that the user deleted less than 15 days ago.
     *
     * @param request Login credentials (email, password)
     * @return AuthResponse containing a JWT token and the user's public profile
     */
    public AuthResponse login(AuthRequest.Login request) {
        try {
            authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                    request.getEmail().toLowerCase().trim(),
                    request.getPassword()
                )
            );
        } catch (BadCredentialsException ex) {
            throw new FinVerseException("Invalid email or password.", HttpStatus.UNAUTHORIZED);
        }

        User user  = userService.findByEmail(request.getEmail().toLowerCase().trim());
        boolean restored = accountDeletionService.restore(user);
        String token = sessionService.start(user);

        log.info("User logged in: {}", user.getId());

        return AuthResponse.builder()
            .token(token)
            .user(userService.toDto(user))
            .accountRestored(restored)
            .build();
    }
}
