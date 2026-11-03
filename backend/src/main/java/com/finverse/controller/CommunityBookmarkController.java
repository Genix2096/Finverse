package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.CommunityPostSummaryDto;
import com.finverse.entity.User;
import com.finverse.service.CommunityBookmarkService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/community")
@RequiredArgsConstructor
@Tag(name = "Community Bookmarks", description = "Bookmark community posts")
public class CommunityBookmarkController {

    private final CommunityBookmarkService bookmarkService;

    @GetMapping("/bookmarks")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Get all bookmarked community posts for the current user")
    public ResponseEntity<ApiResponse<List<CommunityPostSummaryDto>>> getBookmarks(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(bookmarkService.getUserBookmarks(user)));
    }

    @PostMapping("/posts/{postId}/bookmark")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Bookmark a post")
    public ResponseEntity<ApiResponse<Void>> addBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId) {
        bookmarkService.addBookmark(postId, user);
        return ResponseEntity.ok(ApiResponse.success("Post bookmarked", null));
    }

    @DeleteMapping("/posts/{postId}/bookmark")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Remove a post bookmark")
    public ResponseEntity<ApiResponse<Void>> removeBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId) {
        bookmarkService.removeBookmark(postId, user);
        return ResponseEntity.ok(ApiResponse.success("Bookmark removed", null));
    }
}
