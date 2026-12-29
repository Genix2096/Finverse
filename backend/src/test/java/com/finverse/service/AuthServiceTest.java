package com.finverse.service;

import com.finverse.dto.AuthRequest;
import com.finverse.dto.AuthResponse;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

/**
 * Comprehensive unit tests for AuthService legal consent persistence,
 * validation, database rollback on persistence failure, and authentication.
 *
 * <p>Guarantees tested: The application registration flow prevents account creation
 * unless both legal consent requirements are satisfied and successfully persisted.
 */
class AuthServiceTest {

    private UserRepository userRepository;
    private UserService userService;
    private SessionService sessionService;
    private final AccountDeletionService deletionService = mock(AccountDeletionService.class);
    private PasswordEncoder passwordEncoder;
    private AuthenticationManager authenticationManager;

    private AuthService authService;

    @BeforeEach
    void setUp() {
        userRepository = mock(UserRepository.class);
        userService = new UserService(userRepository);

        sessionService = mock(SessionService.class);
        when(sessionService.start(any(User.class))).thenReturn("login-token");

        passwordEncoder = mock(PasswordEncoder.class);
        authenticationManager = mock(AuthenticationManager.class);

        authService = new AuthService(
            userRepository,
            userService,
            new UsernameService(userRepository),
            sessionService,
            deletionService,
            passwordEncoder,
            authenticationManager
        );
    }

    private AuthRequest.Register createValidRegisterRequest() {
        AuthRequest.Register request = new AuthRequest.Register();
        request.setFirstName("Rahul");
        request.setLastName("Sharma");
        request.setEmail("rahul.sharma@example.com");
        request.setPassword("SecurePass123!");
        request.setTermsAccepted(true);
        request.setPrivacyAccepted(true);
        request.setPolicyVersion("1.0");
        return request;
    }

    // ─── Task 1: Legal Consent Persistence & Validation ───────────

    @Test
    @DisplayName("Registration succeeds and durably persists legal consent fields when both consents are true")
    void register_successfulConsentPersistence() {
        AuthRequest.Register request = createValidRegisterRequest();

        when(userRepository.existsByEmail("rahul.sharma@example.com")).thenReturn(false);
        when(passwordEncoder.encode("SecurePass123!")).thenReturn("encoded_password");

        ArgumentCaptor<User> userCaptor = ArgumentCaptor.forClass(User.class);
        UUID generatedId = UUID.randomUUID();

        when(userRepository.saveAndFlush(userCaptor.capture())).thenAnswer(invocation -> {
            User captured = invocation.getArgument(0);
            captured.setId(generatedId);
            return captured;
        });

        AuthResponse response = authService.register(request);

        assertThat(response).isNotNull();
        assertThat(response.getToken()).isNotBlank();
        assertThat(response.getUser()).isNotNull();
        assertThat(response.getUser().getEmail()).isEqualTo("rahul.sharma@example.com");
        assertThat(response.getUser().getTermsAccepted()).isTrue();
        assertThat(response.getUser().getPrivacyAccepted()).isTrue();
        assertThat(response.getUser().getPolicyVersion()).isEqualTo("1.0");
        assertThat(response.getUser().getConsentTimestamp()).isNotNull();

        User persistedUser = userCaptor.getValue();
        assertThat(persistedUser.isTermsAccepted()).isTrue();
        assertThat(persistedUser.isPrivacyAccepted()).isTrue();
        assertThat(persistedUser.getConsentTimestamp()).isNotNull();
        assertThat(persistedUser.getPolicyVersion()).isEqualTo("1.0");

        verify(userRepository, times(1)).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("New users get a username made from their first name, and an avatar")
    void register_generatesUsernameAndAvatar() {
        when(userRepository.saveAndFlush(any(User.class))).thenAnswer(invocation -> invocation.getArgument(0));

        AuthResponse response = authService.register(createValidRegisterRequest());

        assertThat(response.getUser().getUsername()).matches("rahul\\d{4}");
        assertThat(response.getUser().getAvatarId()).isBetween(1, 10);
    }

    @Test
    @DisplayName("Registration is rejected with 400 Bad Request when terms are not accepted")
    void register_rejectedMissingTermsConsent() {
        AuthRequest.Register request = createValidRegisterRequest();
        request.setTermsAccepted(false);

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST)
            .hasMessageContaining("Terms and Conditions");

        verify(userRepository, never()).existsByEmail(anyString());
        verify(userRepository, never()).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("Registration is rejected with 400 Bad Request when privacy policy is not accepted")
    void register_rejectedMissingPrivacyConsent() {
        AuthRequest.Register request = createValidRegisterRequest();
        request.setPrivacyAccepted(false);

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST)
            .hasMessageContaining("Privacy Policy");

        verify(userRepository, never()).existsByEmail(anyString());
        verify(userRepository, never()).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("Registration is rejected with 400 Bad Request when both consents are false")
    void register_rejectedMissingBothConsents() {
        AuthRequest.Register request = createValidRegisterRequest();
        request.setTermsAccepted(false);
        request.setPrivacyAccepted(false);

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST);

        verify(userRepository, never()).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("Registration fails safely with 500 Server Error if V27 columns are missing or database persistence fails")
    void register_databasePersistenceFailure_throwsClearErrorAndRollsBack() {
        AuthRequest.Register request = createValidRegisterRequest();

        when(userRepository.existsByEmail("rahul.sharma@example.com")).thenReturn(false);
        when(passwordEncoder.encode(anyString())).thenReturn("encoded_password");

        // Simulate PostgreSQL exception when V27 migration has not been applied (column does not exist)
        when(userRepository.saveAndFlush(any(User.class)))
            .thenThrow(new DataIntegrityViolationException("ERROR: column \"terms_accepted\" of relation \"users\" does not exist"));

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.INTERNAL_SERVER_ERROR)
            .hasMessageContaining("schema migration V27");

        verify(userRepository, times(1)).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("Registration is rejected with 409 Conflict if email is already registered")
    void register_duplicateEmailConflict() {
        AuthRequest.Register request = createValidRegisterRequest();
        when(userRepository.existsByEmail("rahul.sharma@example.com")).thenReturn(true);

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.CONFLICT)
            .hasMessageContaining("Email already exists");

        verify(userRepository, never()).saveAndFlush(any(User.class));
    }

    @Test
    @DisplayName("An email that is already registered is also recognised when written with capital letters")
    void register_duplicateEmailInCapitals() {
        AuthRequest.Register request = createValidRegisterRequest();
        request.setEmail("Rahul.Sharma@Example.com");
        when(userRepository.existsByEmail("rahul.sharma@example.com")).thenReturn(true);

        assertThatThrownBy(() -> authService.register(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.CONFLICT);

        verify(userRepository, never()).saveAndFlush(any(User.class));
    }

    // ─── Login Coverage ──────────────────────────────────────────

    @Test
    @DisplayName("Login succeeds and returns JWT and user profile")
    void login_success() {
        AuthRequest.Login request = new AuthRequest.Login();
        request.setEmail("rahul.sharma@example.com");
        request.setPassword("SecurePass123!");

        User user = User.builder()
            .email("rahul.sharma@example.com")
            .firstName("Rahul")
            .lastName("Sharma")
            .password("hashed_pwd")
            .termsAccepted(true)
            .privacyAccepted(true)
            .consentTimestamp(Instant.now())
            .policyVersion("1.0")
            .build();
        user.setId(UUID.randomUUID());

        when(userRepository.findByEmail("rahul.sharma@example.com")).thenReturn(Optional.of(user));

        AuthResponse response = authService.login(request);

        assertThat(response).isNotNull();
        assertThat(response.getToken()).isNotBlank();
        assertThat(response.getUser()).isNotNull();
        assertThat(response.getUser().getEmail()).isEqualTo("rahul.sharma@example.com");
        assertThat(response.isAccountRestored()).isFalse();
        verify(authenticationManager).authenticate(any(UsernamePasswordAuthenticationToken.class));
    }

    @Test
    @DisplayName("Logging in brings back an account that was being deleted, but not after 15 days")
    void login_restoresAnInactiveAccount() {
        AuthRequest.Login request = new AuthRequest.Login();
        request.setEmail("rahul.sharma@example.com");
        request.setPassword("SecurePass123!");
        User user = User.builder().email("rahul.sharma@example.com").build();
        when(userRepository.findByEmail("rahul.sharma@example.com")).thenReturn(Optional.of(user));

        when(deletionService.restore(user)).thenReturn(true);
        assertThat(authService.login(request).isAccountRestored()).isTrue();

        clearInvocations(sessionService);
        when(deletionService.restore(user)).thenThrow(new FinVerseException("no", HttpStatus.UNAUTHORIZED));
        assertThatThrownBy(() -> authService.login(request)).isInstanceOf(FinVerseException.class);
        verify(sessionService, never()).start(any());
    }

    @Test
    @DisplayName("Login fails with 401 Unauthorized when credentials are invalid")
    void login_badCredentials() {
        AuthRequest.Login request = new AuthRequest.Login();
        request.setEmail("rahul.sharma@example.com");
        request.setPassword("WrongPassword");

        when(authenticationManager.authenticate(any()))
            .thenThrow(new BadCredentialsException("Bad credentials"));

        assertThatThrownBy(() -> authService.login(request))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.UNAUTHORIZED);

        verify(userRepository, never()).findByEmail(anyString());
    }
}
