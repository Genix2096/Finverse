package com.finverse.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.util.UUID;
import java.util.concurrent.TimeUnit;

/** Erases accounts whose 15 days are over: every hour, and shortly after the application starts. */
@Slf4j
@Component
@RequiredArgsConstructor
public class AccountDeletionScheduler {

    private final AccountDeletionService accountDeletionService;

    @Scheduled(initialDelay = 1, fixedDelay = 60, timeUnit = TimeUnit.MINUTES)
    public void eraseDueAccounts() {
        for (UUID id : accountDeletionService.findDue()) {
            try {
                accountDeletionService.erase(id);
            } catch (RuntimeException ex) {
                // Don't let one account hold up the others; the next run tries again
                log.error("Could not erase account {}", id, ex);
            }
        }
    }
}
