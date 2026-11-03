package com.finverse.service;

import com.finverse.entity.Lesson;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.LessonRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

/**
 * Service responsible for loading lesson Markdown content.
 * <p>
 * Content is stored in the {@code markdown_content} column of the {@code lessons} table.
 * This service provides a clean abstraction layer so LessonService remains
 * decoupled from content-loading concerns.
 * </p>
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class LessonContentService {

    private final LessonRepository lessonRepository;

    /**
     * Returns the full Markdown content for a published lesson identified by slug.
     * Throws 404 if the lesson does not exist or is not published.
     * Throws 503 if the content column is null or blank.
     *
     * @param slug the URL-safe lesson identifier
     * @return Markdown content string
     */
    public String getMarkdownBySlug(String slug) {
        Lesson lesson = lessonRepository.findBySlugAndPublishedTrue(slug)
                .orElseThrow(() -> FinVerseException.notFound("Lesson"));

        return resolveContent(lesson);
    }

    /**
     * Returns the full Markdown content for a given {@link Lesson} entity.
     * Throws 503 if the content is missing.
     *
     * @param lesson the lesson entity
     * @return Markdown content string
     */
    public String getMarkdownForLesson(Lesson lesson) {
        return resolveContent(lesson);
    }

    // ─── Private Helpers ──────────────────────────────────────────

    private String resolveContent(Lesson lesson) {
        String content = lesson.getMarkdownContent();

        if (content == null || content.isBlank()) {
            log.error("Markdown content is missing for lesson slug='{}' id='{}'",
                    lesson.getSlug(), lesson.getId());
            throw new FinVerseException(
                    "Content for lesson '" + lesson.getSlug() + "' is not available.",
                    HttpStatus.SERVICE_UNAVAILABLE);
        }

        return content.strip();
    }
}
