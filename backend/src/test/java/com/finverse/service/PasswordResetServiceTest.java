package com.finverse.service;

import com.finverse.entity.PasswordResetToken;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.PasswordResetTokenRepository;
import com.finverse.repository.UserRepository;
import com.finverse.repository.UserSessionRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.core.task.SyncTaskExecutor;
import org.springframework.http.HttpStatus;
import org.springframework.mail.MailSendException;
import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

class PasswordResetServiceTest {

    private final UserRepository               users    = mock(UserRepository.class);
    private final PasswordResetTokenRepository tokens   = mock(PasswordResetTokenRepository.class);
    private final UserSessionRepository        sessions = mock(UserSessionRepository.class);
    private final PasswordEncoder              encoder  = mock(PasswordEncoder.class);
    private final MailSender                   mail     = mock(MailSender.class);

    private final User user = User.builder().email("user@example.com").password("old").build();
    private final PasswordResetService service = service("smtp.example.com");

    private PasswordResetService service(String mailHost) {
        return new PasswordResetService(users, tokens, sessions, encoder, mail, new SyncTaskExecutor(),
            mailHost, "no-reply@example.com", "https://site.example/");
    }

    @BeforeEach
    void setUp() {
        user.setId(UUID.randomUUID());
        when(users.findByEmail("user@example.com")).thenReturn(Optional.of(user));
        when(users.findById(user.getId())).thenReturn(Optional.of(user));
        when(encoder.encode("new-password")).thenReturn("new-hash");
    }

    private void storedToken(Instant expiresAt) {
        PasswordResetToken stored = mock(PasswordResetToken.class);
        when(stored.getUserId()).thenReturn(user.getId());
        when(stored.getExpiresAt()).thenReturn(expiresAt);
        when(tokens.findByTokenHash(PasswordResetService.hash("token"))).thenReturn(Optional.of(stored));
        when(tokens.use(PasswordResetService.hash("token"))).thenReturn(1);
    }

    @Test
    void request_emailsALink_andStoresOnlyItsHash() {
        service.requestLink(" User@Example.com ");

        ArgumentCaptor<SimpleMailMessage> message = ArgumentCaptor.forClass(SimpleMailMessage.class);
        verify(mail).send(message.capture());
        assertThat(message.getValue().getTo()).containsExactly("user@example.com");
        String text = message.getValue().getText();
        assertThat(text).contains("https://site.example/reset-password#token=");
        String token = text.replaceAll("(?s).*#token=([\\w-]+).*", "$1");
        assertThat(token).hasSize(43);
        verify(tokens).replace(eq(user.getId()), eq(PasswordResetService.hash(token)), any());
    }

    @Test
    void request_forAnUnknownOrInactiveAccount_looksTheSameButSendsNothing() {
        user.setActive(false);
        service.requestLink("user@example.com");
        service.requestLink("nobody@example.com");

        verifyNoInteractions(mail, tokens);
    }

    @Test
    void request_hidesAMailFailure() {
        doThrow(new MailSendException("down")).when(mail).send(any(SimpleMailMessage.class));
        assertThatCode(() -> service.requestLink("user@example.com")).doesNotThrowAnyException();
    }

    @Test
    void request_withoutMailSettings_is503ForEveryone() {
        assertThatThrownBy(() -> service("").requestLink("nobody@example.com"))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.SERVICE_UNAVAILABLE);
    }

    @Test
    void reset_changesThePassword_andSignsOutEverywhere() {
        storedToken(Instant.now().plusSeconds(60));

        assertThat(service.reset("token", "new-password")).isEqualTo("user@example.com");

        assertThat(user.getPassword()).isEqualTo("new-hash");
        verify(tokens).use(PasswordResetService.hash("token"));
        verify(sessions).endAll(user.getId());
    }

    @Test
    void reset_refusesExpiredUsedAndUnknownLinks() {
        storedToken(Instant.now().minusSeconds(1));
        assertThatThrownBy(() -> service.reset("token", "new-password")).hasMessageContaining("no longer valid");

        storedToken(Instant.now().plusSeconds(60));
        when(tokens.use(any())).thenReturn(0);
        assertThatThrownBy(() -> service.reset("token", "new-password")).hasMessageContaining("no longer valid");

        assertThatThrownBy(() -> service.reset("other", "new-password")).hasMessageContaining("no longer valid");
        assertThat(user.getPassword()).isEqualTo("old");
        verify(sessions, never()).endAll(any());
    }

    @Test
    void reset_refusesAPasswordBcryptCannotHandle() {
        assertThatThrownBy(() -> service.reset("token", "é".repeat(40)))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST);
    }
}
