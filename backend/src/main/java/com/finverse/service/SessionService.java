package com.finverse.service;

import com.finverse.config.JwtConfig;
import com.finverse.entity.User;
import com.finverse.entity.UserSession;
import com.finverse.repository.UserSessionRepository;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.UUID;

/** Logins that can be cancelled: one session per device. */
@Service
@RequiredArgsConstructor
public class SessionService {

    private final UserSessionRepository sessionRepository;
    private final JwtService            jwtService;
    private final JwtConfig             jwtConfig;

    /** @return the token for a new login */
    @Transactional
    public String start(User user) {
        Instant now = Instant.now();
        sessionRepository.deleteExpired(user.getId(), now);

        UserSession session = sessionRepository.save(new UserSession(
            UUID.randomUUID(), user.getId(), now, now.plusMillis(jwtConfig.getExpirationMs())));
        return jwtService.generateAccessToken(user, session.getId());
    }

    /** Whether the token's login has not been ended or expired. */
    @Transactional(readOnly = true)
    public boolean isActive(String token, User user) {
        UUID id = sessionId(token);
        return id != null
            && sessionRepository.existsByIdAndUserIdAndExpiresAtAfter(id, user.getId(), Instant.now());
    }

    /** Ends the token's login. Does nothing if the token is missing or no longer valid. */
    @Transactional
    public void end(String token) {
        UUID id = token == null ? null : sessionId(token);
        if (id != null) sessionRepository.end(id);
    }

    private UUID sessionId(String token) {
        try {
            String id = jwtService.extractClaim(token, Claims::getId);
            return id == null ? null : UUID.fromString(id);
        } catch (JwtException | IllegalArgumentException ex) {
            return null;
        }
    }
}
