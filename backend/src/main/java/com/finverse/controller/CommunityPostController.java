package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.service.CommunityPostService;
import com.finverse.service.CommunityReplyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/community")
@RequiredArgsConstructor
@Tag(name = "Community Posts", description = "Community discussion posts")
public class CommunityPostController {

    private final CommunityPostService  postService;
    private final CommunityReplyService replyService;

    // ── Feed ──────────────────────────────────────────────────────

    @GetMapping("/posts")
    @Operation(summary = "Get community post feed with filters and pagination")
    public ResponseEntity<ApiResponse<Page<CommunityPostSummaryDto>>> getFeed(
            @AuthenticationPrincipal User user,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String search,
            @RequestParam(defaultValue = "latest") String sort,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size) {
        return ResponseEntity.ok(ApiResponse.success(
                postService.getFeed(category, search, sort, page, size, user)));
    }

    // ── Detail ────────────────────────────────────────────────────

    @GetMapping("/posts/{slug}")
    @Operation(summary = "Get post detail by slug")
    public ResponseEntity<ApiResponse<CommunityPostDetailDto>> getDetail(
            @AuthenticationPrincipal User user,
            @PathVariable String slug) {
        return ResponseEntity.ok(ApiResponse.success(postService.getDetail(slug, user)));
    }

    // ── Create ────────────────────────────────────────────────────

    @PostMapping("/posts")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Create a new community post")
    public ResponseEntity<ApiResponse<CommunityPostDetailDto>> create(
            @AuthenticationPrincipal User user,
            @Valid @RequestBody CreatePostRequest request) {
        return ResponseEntity.ok(ApiResponse.success("Discussion created",
                postService.create(request, user)));
    }

    // ── Update ────────────────────────────────────────────────────

    @PutMapping("/posts/{id}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Update own post")
    public ResponseEntity<ApiResponse<CommunityPostDetailDto>> update(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id,
            @Valid @RequestBody UpdatePostRequest request) {
        return ResponseEntity.ok(ApiResponse.success(postService.update(id, request, user)));
    }

    // ── Delete ────────────────────────────────────────────────────

    @DeleteMapping("/posts/{id}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Soft-delete own post")
    public ResponseEntity<ApiResponse<Void>> delete(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id) {
        postService.delete(id, user);
        return ResponseEntity.ok(ApiResponse.success("Post deleted", null));
    }

    // ── Mark Solved ───────────────────────────────────────────────

    @PostMapping("/posts/{postId}/solve")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Mark post as solved (post author only)")
    public ResponseEntity<ApiResponse<CommunityPostDetailDto>> markSolved(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId) {
        return ResponseEntity.ok(ApiResponse.success(postService.markSolved(postId, user)));
    }

    // ── Accept Reply ─────────────────────────────────────────────

    @PostMapping("/posts/{postId}/accept-reply/{replyId}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Accept a reply as the answer (post author only)")
    public ResponseEntity<ApiResponse<CommunityReplyDto>> acceptReply(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId,
            @PathVariable UUID replyId) {
        return ResponseEntity.ok(ApiResponse.success(replyService.acceptReply(postId, replyId, user)));
    }

    // ── Stats ─────────────────────────────────────────────────────

    @GetMapping("/stats")
    @Operation(summary = "Get community statistics")
    public ResponseEntity<ApiResponse<CommunityStatsDto>> getStats() {
        return ResponseEntity.ok(ApiResponse.success(postService.getStats()));
    }

    // ── User Activity ─────────────────────────────────────────────

    @GetMapping("/users/{userId}/posts")
    @Operation(summary = "Get posts by a specific user")
    public ResponseEntity<ApiResponse<Page<CommunityPostSummaryDto>>> getUserPosts(
            @AuthenticationPrincipal User currentUser,
            @PathVariable UUID userId,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size) {
        return ResponseEntity.ok(ApiResponse.success(
                postService.getUserPosts(userId, page, size, currentUser)));
    }

    @GetMapping("/users/{userId}/replies")
    @Operation(summary = "Get replies by a specific user")
    public ResponseEntity<ApiResponse<Page<CommunityReplyDto>>> getUserReplies(
            @AuthenticationPrincipal User currentUser,
            @PathVariable UUID userId,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size) {
        return ResponseEntity.ok(ApiResponse.success(
                replyService.getUserReplies(userId, page, size, currentUser)));
    }
}
