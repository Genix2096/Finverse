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

    // ─── Register ────────────────────────────────────────────────

    /**
     * Register a new user account.
     *
     * @param request Registration details (firstName, lastName, email, password)
     * @return AuthResponse containing a JWT token and the new user's public profile
     */
    public AuthResponse register(AuthRequest.Register request) {
        log.debug("Attempting registration for email: {}", request.getEmail());

        if (userRepository.existsByEmail(request.getEmail())) {
            throw new FinVerseException("Email already exists.", HttpStatus.CONFLICT);
        }

        User user = User.builder()
            .firstName(request.getFirstName())
            .lastName(request.getLastName())
            .email(request.getEmail().toLowerCase().trim())
            .password(passwordEncoder.encode(request.getPassword()))
            .role(User.Role.USER)
            .build();

        User savedUser = userService.save(user);
        String token   = jwtService.generateAccessToken(savedUser);

        log.info("User registered successfully: {}", savedUser.getEmail());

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
