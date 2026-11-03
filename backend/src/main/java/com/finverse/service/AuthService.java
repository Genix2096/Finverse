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

@Slf4j
@Service
@RequiredArgsConstructor
@Transactional
public class AuthService {

    private final UserRepository  userRepository;
    private final UserService     userService;
    private final JwtService      jwtService;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final org.springframework.jdbc.core.JdbcTemplate jdbcTemplate;

    private boolean consentColumnsExist;

    @jakarta.annotation.PostConstruct
    public void init() {
        if (jdbcTemplate != null && jdbcTemplate.getDataSource() != null) {
            try (var conn = jdbcTemplate.getDataSource().getConnection()) {
                var rs = conn.getMetaData().getColumns(null, "public", "users", "terms_accepted");
                consentColumnsExist = rs.next();
                log.info("Users table legal consent columns present in database: {}", consentColumnsExist);
            } catch (Exception ex) {
                log.warn("Could not inspect database metadata for legal consent columns: {}", ex.getMessage());
                consentColumnsExist = false;
            }
        }
    }

    // ─── Register ────────────────────────────────────────────────

    /**
     * Register a new user account.
     *
     * @param request Registration details (firstName, lastName, email, password, termsAccepted, privacyAccepted)
     * @return AuthResponse containing a JWT token and the new user's public profile
     */
    public AuthResponse register(AuthRequest.Register request) {
        log.debug("Attempting registration for email: {}", request.getEmail());

        if (userRepository.existsByEmail(request.getEmail())) {
            throw new FinVerseException("Email already exists.", HttpStatus.CONFLICT);
        }

        java.time.Instant consentTime = java.time.Instant.now();
        String policyVer = request.getPolicyVersion() != null && !request.getPolicyVersion().isBlank()
                ? request.getPolicyVersion()
                : "1.0";

        User user = User.builder()
            .firstName(request.getFirstName())
            .lastName(request.getLastName())
            .email(request.getEmail().toLowerCase().trim())
            .password(passwordEncoder.encode(request.getPassword()))
            .role(User.Role.USER)
            .termsAccepted(request.isTermsAccepted())
            .privacyAccepted(request.isPrivacyAccepted())
            .consentTimestamp(consentTime)
            .policyVersion(policyVer)
            .build();

        User savedUser = userService.save(user);
        String token   = jwtService.generateAccessToken(savedUser);

        log.info("User registered successfully: {} [Legal Consent: Terms={}, Privacy={}, Version={}, Timestamp={}]",
                savedUser.getEmail(), request.isTermsAccepted(), request.isPrivacyAccepted(), policyVer, consentTime);

        // Persist to database columns if migration V27 has been executed
        if (consentColumnsExist && jdbcTemplate != null) {
            try {
                jdbcTemplate.update(
                    "UPDATE users SET terms_accepted = ?, privacy_accepted = ?, consent_timestamp = ?, policy_version = ? WHERE id = ?",
                    request.isTermsAccepted(),
                    request.isPrivacyAccepted(),
                    java.sql.Timestamp.from(consentTime),
                    policyVer,
                    savedUser.getId()
                );
            } catch (Exception ex) {
                log.warn("Database consent columns update failed: {}", ex.getMessage());
            }
        }

        return AuthResponse.builder()
            .token(token)
            .user(userService.toDto(savedUser))
            .build();
    }

    // ─── Login ───────────────────────────────────────────────────

    /**
     * Authenticate a user with email and password.
     *
     * @param request Login credentials (email, password)
     * @return AuthResponse containing a JWT token and the user's public profile
     */
    public AuthResponse login(AuthRequest.Login request) {
        log.debug("Attempting login for email: {}", request.getEmail());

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
        String token = jwtService.generateAccessToken(user);

        log.info("User logged in successfully: {}", user.getEmail());

        return AuthResponse.builder()
            .token(token)
            .user(userService.toDto(user))
            .build();
    }
}
