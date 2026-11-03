package com.finverse.service;

import com.finverse.dto.BookmarkDto;
import com.finverse.entity.Bookmark;
import com.finverse.entity.Lesson;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.BookmarkRepository;
import com.finverse.repository.LessonRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class BookmarkService {

    private final BookmarkRepository bookmarkRepository;
    private final LessonRepository   lessonRepository;
    private final LessonService      lessonService;

    // ─── Queries ──────────────────────────────────────────────────

    public List<BookmarkDto> getBookmarksForUser(UUID userId) {
        return bookmarkRepository.findByUserIdWithLesson(userId).stream()
                .map(this::toDto)
                .toList();
    }

    public boolean isBookmarked(UUID userId, UUID lessonId) {
        return bookmarkRepository.existsByUserIdAndLessonId(userId, lessonId);
    }

    // ─── Mutations ────────────────────────────────────────────────

    @Transactional
    public BookmarkDto addBookmark(User user, UUID lessonId) {
        if (bookmarkRepository.existsByUserIdAndLessonId(user.getId(), lessonId)) {
            throw new FinVerseException("Lesson is already bookmarked.", HttpStatus.CONFLICT);
        }
        Lesson lesson = lessonRepository.findById(lessonId)
                .filter(Lesson::isPublished)
                .orElseThrow(() -> FinVerseException.notFound("Lesson"));

        Bookmark bookmark = Bookmark.builder()
                .user(user)
                .lesson(lesson)
                .build();

        return toDto(bookmarkRepository.save(bookmark));
    }

    @Transactional
    public void removeBookmark(UUID userId, UUID lessonId) {
        if (!bookmarkRepository.existsByUserIdAndLessonId(userId, lessonId)) {
            throw new FinVerseException("Bookmark not found.", HttpStatus.NOT_FOUND);
        }
        bookmarkRepository.deleteByUserIdAndLessonId(userId, lessonId);
    }

    // ─── Mapping ──────────────────────────────────────────────────

    private BookmarkDto toDto(Bookmark bookmark) {
        return BookmarkDto.builder()
                .id(bookmark.getId())
                .lesson(lessonService.toSummaryDto(bookmark.getLesson()))
                .createdAt(bookmark.getCreatedAt())
                .build();
    }
}
