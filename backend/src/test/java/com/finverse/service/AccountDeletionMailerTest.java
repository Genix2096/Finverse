package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.util.IndiaTime;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.core.task.SyncTaskExecutor;
import org.springframework.core.task.TaskExecutor;
import org.springframework.core.task.TaskRejectedException;
import org.springframework.mail.MailSendException;
import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;

import java.time.format.DateTimeFormatter;
import java.util.Locale;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;

class AccountDeletionMailerTest {

    private final MailSender mail = mock(MailSender.class);
    private final User       user = User.builder().email("user@example.com").build();

    private AccountDeletionMailer mailer(String host, TaskExecutor executor) {
        return new AccountDeletionMailer(mail, executor, host, "no-reply@example.com", "https://site.example/");
    }

    @Test
    void theEmail_saysUntilWhenTheAccountCanBeKept_andHow() {
        mailer("smtp.example.com", new SyncTaskExecutor()).send(user);

        ArgumentCaptor<SimpleMailMessage> message = ArgumentCaptor.forClass(SimpleMailMessage.class);
        verify(mail).send(message.capture());
        assertThat(message.getValue().getTo()).containsExactly("user@example.com");
        assertThat(message.getValue().getText())
            .contains(DateTimeFormatter.ofPattern("d MMMM yyyy", Locale.ENGLISH).format(IndiaTime.today().plusDays(15)))
            .contains("https://site.example/login\n")
            .contains("https://site.example/forgot-password\n");
    }

    @Test
    void mailProblems_neverReachTheUser() {
        doThrow(new MailSendException("down")).when(mail).send(any(SimpleMailMessage.class));
        TaskExecutor full = task -> { throw new TaskRejectedException("full"); };

        assertThatCode(() -> mailer("smtp.example.com", new SyncTaskExecutor()).send(user)).doesNotThrowAnyException();
        assertThatCode(() -> mailer("smtp.example.com", full).send(user)).doesNotThrowAnyException();
    }

    @Test
    void withoutMailSettings_nothingIsSent() {
        mailer("", new SyncTaskExecutor()).send(user);
        verifyNoInteractions(mail);
    }
}
