package com.finverse.service;

import com.finverse.config.JwtConfig;
import com.finverse.entity.User;
import com.finverse.entity.UserSession;
import com.finverse.repository.UserSessionRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

class SessionServiceTest {

    private final UserSessionRepository repository = mock(UserSessionRepository.class);
    private final User user = User.builder().email("user@example.com").build();

    private SessionService sessions;

    @BeforeEach
    void setUp() {
        JwtConfig config = new JwtConfig();
        config.setSecret("unit-test-secret-key-must-be-at-least-256-bits-long");
        config.setExpirationMs(60_000);
        user.setId(UUID.randomUUID());
        when(repository.save(any())).thenAnswer(call -> call.getArgument(0));
        sessions = new SessionService(repository, new JwtService(config), config);
    }

    private UserSession saved() {
        ArgumentCaptor<UserSession> captor = ArgumentCaptor.forClass(UserSession.class);
        verify(repository).save(captor.capture());
        return captor.getValue();
    }

    @Test
    void start_storesASessionThatExpiresWithTheToken() {
        String token = sessions.start(user);

        UserSession session = saved();
        assertThat(session.getUserId()).isEqualTo(user.getId());
        assertThat(session.getExpiresAt()).isEqualTo(session.getCreatedAt().plusMillis(60_000));

        when(repository.existsByIdAndUserIdAndExpiresAtAfter(eq(session.getId()), eq(user.getId()), any()))
            .thenReturn(true);
        assertThat(sessions.isActive(token, user)).isTrue();
    }

    @Test
    void end_removesOnlyThatSession() {
        String token = sessions.start(user);
        UUID id = saved().getId();

        sessions.end(token);

        verify(repository).end(id);
    }

    @Test
    void end_ignoresAMissingOrBrokenToken() {
        sessions.end(null);
        sessions.end("nonsense");

        verifyNoInteractions(repository);
    }
}
