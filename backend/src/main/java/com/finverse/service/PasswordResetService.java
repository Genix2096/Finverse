package com.finverse.service;

import com.finverse.entity.PasswordResetToken;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.PasswordResetTokenRepository;
import com.finverse.repository.UserRepository;
import com.finverse.repository.UserSessionRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.task.TaskExecutor;
import org.springframework.http.HttpStatus;
import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Duration;
import java.time.Instant;
import java.util.Base64;
import java.util.HexFormat;

/** Lets users who forgot their password choose a new one through an emailed link. */
@Slf4j
@Service
public class PasswordResetService {

    private static final Duration LINK_LIFETIME = Duration.ofHours(1);

    /** BCrypt cannot handle more. */
    private static final int MAX_PASSWORD_BYTES = 72;

    private final UserRepository               userRepository;
    private final PasswordResetTokenRepository tokenRepository;
    private final UserSessionRepository        sessionRepository;
    private final PasswordEncoder              passwordEncoder;
    private final MailSender                   mailSender;
    private final TaskExecutor                 executor;
    private final String                       mailHost;
    private final String                       mailFrom;
    private final String                       siteUrl;

    private final SecureRandom random = new SecureRandom();

    public PasswordResetService(
        UserRepository userRepository,
        PasswordResetTokenRepository tokenRepository,
        UserSessionRepository sessionRepository,
        PasswordEncoder passwordEncoder,
        MailSender mailSender,
        @Qualifier("applicationTaskExecutor") TaskExecutor executor,
        @Value("${spring.mail.host:}") String mailHost,
        @Value("${finverse.mail.from:}") String mailFrom,
        @Value("${finverse.site-url}") String siteUrl
    ) {
        this.userRepository    = userRepository;
        this.tokenRepository   = tokenRepository;
        this.sessionRepository = sessionRepository;
        this.passwordEncoder   = passwordEncoder;
        this.mailSender        = mailSender;
        this.executor          = executor;
        this.mailHost          = mailHost;
        this.mailFrom          = mailFrom;
        this.siteUrl           = siteUrl.replaceAll("/+$", "");
    }

    /**
     * Emails a reset link if the address has an account. The caller can't tell
     * whether it does: the work happens in the background, so even the response
     * time is the same.
     */
    public void requestLink(String email) {
        if (mailHost.isBlank() || mailFrom.isBlank()) {
            log.error("Password reset requested, but MAIL_HOST or MAIL_FROM is not set");
            throw new FinVerseException(
                "Password reset is not available right now. Please try again later.", HttpStatus.SERVICE_UNAVAILABLE);
        }
        executor.execute(() -> sendLink(email.toLowerCase().trim()));
    }

    private void sendLink(String email) {
        User user = userRepository.findByEmail(email).filter(User::isActive).orElse(null);
        if (user == null) return;

        try {
            byte[] bytes = new byte[32];
            random.nextBytes(bytes);
            String token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
            tokenRepository.replace(user.getId(), hash(token), Instant.now().plus(LINK_LIFETIME));

            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom(mailFrom);
            message.setTo(user.getEmail());
            message.setSubject("Reset your FinVerse password");
            // After the #, so that browsers never send the token to a server or another site
            message.setText("""
                Hello,

                Someone asked to reset the password of your FinVerse account. To choose a new password, open this link:

                %s/reset-password#token=%s

                The link works once and expires in 1 hour. If this wasn't you, you can ignore this email: your password stays the same.

                FinVerse
                """.formatted(siteUrl, token));
            mailSender.send(message);
        } catch (RuntimeException ex) {
            log.error("Could not send a password reset email to user {}", user.getId(), ex);
        }
    }

    /**
     * Sets a new password and signs the user out on every device.
     *
     * @return the account's email address
     */
    @Transactional
    public String reset(String token, String newPassword) {
        if (newPassword.getBytes(StandardCharsets.UTF_8).length > MAX_PASSWORD_BYTES) {
            throw new FinVerseException("Password is too long. Please use at most 72 characters.");
        }

        String hash = hash(token);
        User user = tokenRepository.findByTokenHash(hash)
            .filter(t -> t.getExpiresAt().isAfter(Instant.now()))
            .map(PasswordResetToken::getUserId)
            .flatMap(userRepository::findById)
            .filter(User::isActive)
            .orElse(null);
        if (user == null || tokenRepository.use(hash) == 0) {
            throw new FinVerseException("This link is no longer valid. Please request a new one.");
        }

        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
        sessionRepository.endAll(user.getId());
        log.info("Password reset for user {}", user.getId());
        return user.getEmail();
    }

    static String hash(String token) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(token.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(digest);
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException(ex);
        }
    }
}
