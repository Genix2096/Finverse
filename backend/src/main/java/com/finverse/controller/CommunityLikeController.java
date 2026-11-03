package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.entity.User;
import com.finverse.service.CommunityLikeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/community")
@RequiredArgsConstructor
@Tag(name = "Community Likes", description = "Like/unlike posts and replies")
public class CommunityLikeController {

    private final CommunityLikeService likeService;

    @PostMapping("/posts/{postId}/like")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Like a post (toggles)")
    public ResponseEntity<ApiResponse<Map<String, Boolean>>> likePost(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId) {
        boolean liked = likeService.togglePostLike(postId, user);
        return ResponseEntity.ok(ApiResponse.success(Map.of("liked", liked)));
    }

    @DeleteMapping("/posts/{postId}/like")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Unlike a post")
    public ResponseEntity<ApiResponse<Void>> unlikePost(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId) {
        likeService.unlikePost(postId, user);
        return ResponseEntity.ok(ApiResponse.success("Post unliked", null));
    }

    @PostMapping("/replies/{replyId}/like")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Like a reply (toggles)")
    public ResponseEntity<ApiResponse<Map<String, Boolean>>> likeReply(
            @AuthenticationPrincipal User user,
            @PathVariable UUID replyId) {
        boolean liked = likeService.toggleReplyLike(replyId, user);
        return ResponseEntity.ok(ApiResponse.success(Map.of("liked", liked)));
    }

    @DeleteMapping("/replies/{replyId}/like")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Unlike a reply")
    public ResponseEntity<ApiResponse<Void>> unlikeReply(
            @AuthenticationPrincipal User user,
            @PathVariable UUID replyId) {
        likeService.unlikeReply(replyId, user);
        return ResponseEntity.ok(ApiResponse.success("Reply unliked", null));
    }
}
