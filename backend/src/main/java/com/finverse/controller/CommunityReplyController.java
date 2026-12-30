package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.CommunityReplyDto;
import com.finverse.dto.CreateReplyRequest;
import com.finverse.dto.UpdateReplyRequest;
import com.finverse.entity.User;
import com.finverse.security.CommunityRateLimiter;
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
@Tag(name = "Community Replies", description = "Community discussion replies")
public class CommunityReplyController {

    private final CommunityReplyService replyService;
    private final CommunityRateLimiter rateLimiter;

    @GetMapping("/posts/{postId}/replies")
    @Operation(summary = "Get replies for a post")
    public ResponseEntity<ApiResponse<Page<CommunityReplyDto>>> getReplies(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size) {
        return ResponseEntity.ok(ApiResponse.success(replyService.getReplies(postId, page, size, user)));
    }

    @PostMapping("/posts/{postId}/replies")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Reply to a discussion post",
               description = "Returns 429 with a Retry-After header at the daily limit.")
    public ResponseEntity<ApiResponse<CommunityReplyDto>> create(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId,
            @Valid @RequestBody CreateReplyRequest request) {
        rateLimiter.acquireReply(user.getId());
        return ResponseEntity.ok(ApiResponse.success("Reply posted",
                replyService.create(postId, request, user)));
    }

    @PutMapping("/replies/{id}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Update own reply")
    public ResponseEntity<ApiResponse<CommunityReplyDto>> update(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id,
            @Valid @RequestBody UpdateReplyRequest request) {
        return ResponseEntity.ok(ApiResponse.success(replyService.update(id, request, user)));
    }

    @DeleteMapping("/replies/{id}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Soft-delete own reply", description = "Takes the XP for the reply back.")
    public ResponseEntity<ApiResponse<Void>> delete(
            @AuthenticationPrincipal User user,
            @PathVariable UUID id) {
        replyService.delete(id, user);
        return ResponseEntity.ok(ApiResponse.success("Reply deleted", null));
    }
}
