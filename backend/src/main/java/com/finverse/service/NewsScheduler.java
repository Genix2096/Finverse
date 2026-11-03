package com.finverse.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * Scheduled synchronisation of news articles from external providers.
 *
 * <p>Runs every 30 minutes during normal operation.
 * Also performs an initial sync when the application starts.
 * All fetching happens server-side — no external calls on frontend requests.
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class NewsScheduler {

    private final NewsService newsService;

    /**
     * Initial sync on startup (after the application context is fully ready).
     * Runs in a separate thread to avoid blocking startup.
     */
    @EventListener(ApplicationReadyEvent.class)
    public void onStartup() {
        Thread.ofVirtual().name("news-startup-sync").start(() -> {
            log.info("NewsScheduler: running initial news sync and reclassification on startup…");
            try {
                int reclassified = newsService.reclassifyArticles();
                log.info("NewsScheduler: reclassified {} existing articles into specific categories", reclassified);
                int saved = newsService.syncNews();
                log.info("NewsScheduler: startup sync complete — {} new articles saved", saved);
            } catch (Exception ex) {
                log.warn("NewsScheduler: startup sync failed (non-fatal): {}", ex.getMessage());
            }
        });
    }

    /**
     * Periodic sync every 30 minutes.
     * fixedDelay ensures the next run starts 30 minutes after the previous one completes.
     */
    @Scheduled(fixedDelayString = "${finverse.news.sync-interval-ms:1800000}",
               initialDelayString = "${finverse.news.sync-initial-delay-ms:60000}")
    public void scheduledSync() {
        log.info("NewsScheduler: running scheduled news sync…");
        try {
            int saved = newsService.syncNews();
            log.info("NewsScheduler: scheduled sync complete — {} new articles saved", saved);
        } catch (Exception ex) {
            log.warn("NewsScheduler: scheduled sync failed (non-fatal): {}", ex.getMessage());
        }
    }
}
