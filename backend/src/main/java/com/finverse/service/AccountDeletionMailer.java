package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.util.IndiaTime;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.task.TaskExecutor;
import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.UUID;

/** Tells users by email that their account is being deleted, in case someone else did it. */
@Slf4j
@Service
public class AccountDeletionMailer {

    private static final DateTimeFormatter TIME =
        DateTimeFormatter.ofPattern("d MMMM yyyy, h:mm a", Locale.ENGLISH).withZone(IndiaTime.ZONE);

    private final MailSender   mailSender;
    private final TaskExecutor executor;
    private final String       mailHost;
    private final String       mailFrom;
    private final String       siteUrl;

    public AccountDeletionMailer(
        MailSender mailSender,
        @Qualifier("applicationTaskExecutor") TaskExecutor executor,
        @Value("${spring.mail.host:}") String mailHost,
        @Value("${finverse.mail.from:}") String mailFrom,
        @Value("${finverse.site-url}") String siteUrl
    ) {
        this.mailSender = mailSender;
        this.executor   = executor;
        this.mailHost   = mailHost;
        this.mailFrom   = mailFrom;
        this.siteUrl    = siteUrl.replaceAll("/+$", "");
    }

    /** Sends the email in the background. A mail problem never stops the deletion. */
    public void send(User user) {
        UUID id = user.getId();
        if (mailHost.isBlank() || mailFrom.isBlank()) {
            log.warn("No email about the deletion of account {}: MAIL_HOST or MAIL_FROM is not set", id);
            return;
        }

        SimpleMailMessage message = new SimpleMailMessage();
        message.setFrom(mailFrom);
        message.setTo(user.getEmail());
        message.setSubject("Your FinVerse account will be deleted");
        message.setText("""
            Hello,

            Your FinVerse account is now inactive, because someone who entered its password chose to delete it. It will be deleted for good after %s (India time).

            If this was you, there is nothing more to do. If you change your mind, log in before then to keep your account:
            %s/login

            If this wasn't you, someone else knows your password. Choose a new password first, and then log in to keep your account:
            %s/forgot-password

            FinVerse
            """.formatted(TIME.format(Instant.now().plus(AccountDeletionService.GRACE_PERIOD)), siteUrl, siteUrl));

        try {
            executor.execute(() -> deliver(message, id));
        } catch (RuntimeException ex) {
            log.error("Could not send the deletion email of account {}", id, ex);
        }
    }

    private void deliver(SimpleMailMessage message, UUID id) {
        try {
            mailSender.send(message);
        } catch (RuntimeException ex) {
            log.error("Could not send the deletion email of account {}", id, ex);
        }
    }
}
