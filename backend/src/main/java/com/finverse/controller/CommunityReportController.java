package com.finverse.controller;

import com.finverse.dto.ApiResponse;
import com.finverse.dto.CommunityReportRequest;
import com.finverse.entity.User;
import com.finverse.service.CommunityReportService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/community")
@RequiredArgsConstructor
@Tag(name = "Community Reports", description = "Report inappropriate content")
public class CommunityReportController {

    private final CommunityReportService reportService;

    @PostMapping("/posts/{postId}/report")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Report a community post")
    public ResponseEntity<ApiResponse<Void>> reportPost(
            @AuthenticationPrincipal User user,
            @PathVariable UUID postId,
            @Valid @RequestBody CommunityReportRequest request) {
        reportService.reportPost(postId, request, user);
        return ResponseEntity.ok(ApiResponse.success("Post reported. Our team will review it.", null));
    }

    @PostMapping("/replies/{replyId}/report")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Report a community reply")
    public ResponseEntity<ApiResponse<Void>> reportReply(
            @AuthenticationPrincipal User user,
            @PathVariable UUID replyId,
            @Valid @RequestBody CommunityReportRequest request) {
        reportService.reportReply(replyId, request, user);
        return ResponseEntity.ok(ApiResponse.success("Reply reported. Our team will review it.", null));
    }
}
