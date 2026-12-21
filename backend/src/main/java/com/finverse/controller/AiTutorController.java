package com.finverse.controller;

import com.finverse.dto.AiChatRequest;
import com.finverse.dto.AiChatResponse;
import com.finverse.dto.ApiResponse;
import com.finverse.entity.User;
import com.finverse.security.AiChatRateLimiter;
import com.finverse.service.AiTutorService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/ai-tutor")
@RequiredArgsConstructor
@Tag(name = "AI Tutor", description = "AI-powered personal finance tutor")
public class AiTutorController {

    private final AiTutorService aiTutorService;
    private final AiChatRateLimiter rateLimiter;

    @PostMapping("/chat")
    @Operation(
        summary = "Send a message to the AI Finance Tutor",
        description = "Authenticated endpoint. Accepts a user message and optional conversation history. "
                    + "Returns the AI-generated reply, or 429 with a Retry-After header "
                    + "when the user has reached a message limit."
    )
    public ResponseEntity<ApiResponse<AiChatResponse>> chat(
            @AuthenticationPrincipal User user,
            @Valid @RequestBody AiChatRequest request) {

        rateLimiter.acquire(user.getId());
        AiChatResponse response = aiTutorService.chat(request);
        return ResponseEntity.ok(ApiResponse.success(response));
    }
}
