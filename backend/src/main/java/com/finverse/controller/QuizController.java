package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.service.QuizService;
import io.swagger.v3.oas.annotations.Operation;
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
@RequestMapping("/quizzes")
@RequiredArgsConstructor
@Tag(name = "Quizzes", description = "Quiz system endpoints")
public class QuizController {

    private final QuizService quizService;

    @GetMapping
    @Operation(summary = "List all lessons with quizzes")
    public ResponseEntity<ApiResponse<List<LessonSummaryWithQuizDto>>> getAllQuizzes() {
        return ResponseEntity.ok(ApiResponse.success(quizService.getAllQuizSummaries()));
    }

    @GetMapping("/{lessonSlug}")
    @Operation(summary = "Get quiz questions for a lesson")
    public ResponseEntity<ApiResponse<QuizDto>> getQuiz(
            @PathVariable String lessonSlug) {
        return ResponseEntity.ok(ApiResponse.success(quizService.getQuizForLesson(lessonSlug)));
    }

    @PostMapping("/submit")
    @Operation(summary = "Submit quiz answers and get results with XP/badges")
    public ResponseEntity<ApiResponse<QuizAttemptResultDto>> submitQuiz(
            @AuthenticationPrincipal User user,
            @Valid @RequestBody QuizSubmitRequest request) {
        UUID userId = user.getId();
        return ResponseEntity.ok(ApiResponse.success(
            "Quiz submitted successfully",
            quizService.submitQuiz(userId, request)
        ));
    }

    @GetMapping("/results")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get quiz history for authenticated user")
    public ResponseEntity<ApiResponse<List<QuizAttemptSummaryDto>>> getResults(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(quizService.getQuizHistory(user.getId())));
    }
}
