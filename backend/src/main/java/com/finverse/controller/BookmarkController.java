package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.BookmarkDto;
import com.finverse.dto.BookmarkRequest;
import com.finverse.entity.User;
import com.finverse.service.BookmarkService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/bookmarks")
@RequiredArgsConstructor
@PreAuthorize("isAuthenticated()")
@SecurityRequirement(name = "bearerAuth")
@Tag(name = "Bookmarks", description = "Saved lesson bookmarks")
public class BookmarkController {

    private final BookmarkService bookmarkService;

    @GetMapping
    @Operation(summary = "Get all bookmarks", description = "Returns all bookmarked lessons for the authenticated user.")
    public ResponseEntity<ApiResponse<List<BookmarkDto>>> getBookmarks(
            @AuthenticationPrincipal User currentUser) {
        return ResponseEntity.ok(ApiResponse.success(
                bookmarkService.getBookmarksForUser(currentUser.getId())));
    }

    @PostMapping
    @Operation(summary = "Bookmark a lesson", description = "Add a lesson to the authenticated user's bookmarks.")
    public ResponseEntity<ApiResponse<BookmarkDto>> addBookmark(
            @AuthenticationPrincipal User currentUser,
            @Valid @RequestBody BookmarkRequest request) {
        return ResponseEntity.ok(ApiResponse.success(
                "Lesson bookmarked.", bookmarkService.addBookmark(currentUser, request.getLessonId())));
    }

    @DeleteMapping("/{lessonId}")
    @Operation(summary = "Remove a bookmark", description = "Remove a lesson from the authenticated user's bookmarks.")
    public ResponseEntity<ApiResponse<Void>> removeBookmark(
            @AuthenticationPrincipal User currentUser,
            @PathVariable UUID lessonId) {
        bookmarkService.removeBookmark(currentUser.getId(), lessonId);
        return ResponseEntity.ok(ApiResponse.success("Bookmark removed.", null));
    }
}
