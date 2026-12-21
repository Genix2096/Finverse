package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.security.AiRateLimiter;
import com.finverse.service.NewsService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

/**
 * REST controller for the Finance News & Market Intelligence feature.
 *
 * <p>Public endpoints: reading and searching news.
 * Authenticated endpoints: bookmarks, AI analysis.
 */
@RestController
@RequestMapping("/news")
@RequiredArgsConstructor
@Tag(name = "News", description = "Finance News & Market Intelligence")
public class NewsController {

    private final NewsService newsService;
    private final AiRateLimiter aiRateLimiter;

    // ── Public: article listing ───────────────────────────────────────────────

    @GetMapping
    @Operation(summary = "Get latest news (paginated)")
    public ResponseEntity<ApiResponse<NewsPageDto>> getLatest(
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size,
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.getLatest(page, size, user)));
    }

    @GetMapping("/featured")
    @Operation(summary = "Get featured news articles")
    public ResponseEntity<ApiResponse<List<NewsArticleSummaryDto>>> getFeatured(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.getFeatured(user)));
    }

    @GetMapping("/category/{category}")
    @Operation(summary = "Get news by category")
    public ResponseEntity<ApiResponse<NewsPageDto>> getByCategory(
            @PathVariable String category,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size,
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(
            newsService.getByCategory(category, page, size, user)));
    }

    @GetMapping("/search")
    @Operation(summary = "Search news by keyword")
    public ResponseEntity<ApiResponse<NewsPageDto>> search(
            @RequestParam(required = false) String q,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size,
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.search(q, page, size, user)));
    }

    @GetMapping("/markets")
    @Operation(summary = "Get market-focused news (India + Global + Economy)")
    public ResponseEntity<ApiResponse<List<NewsArticleSummaryDto>>> getMarketNews(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.getMarketNews(user)));
    }

    @GetMapping("/{slug}")
    @Operation(summary = "Get news article detail by slug")
    public ResponseEntity<ApiResponse<NewsArticleDto>> getBySlug(
            @PathVariable String slug,
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.getBySlug(slug, user)));
    }

    // ── Authenticated: bookmarks ──────────────────────────────────────────────

    @GetMapping("/bookmarks")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get current user's news bookmarks (auth required)")
    public ResponseEntity<ApiResponse<List<NewsBookmarkDto>>> getBookmarks(
            @AuthenticationPrincipal User user) {

        return ResponseEntity.ok(ApiResponse.success(newsService.getBookmarks(user)));
    }

    @PostMapping("/bookmarks/{articleId}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Toggle a news bookmark (auth required)")
    public ResponseEntity<ApiResponse<Boolean>> toggleBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID articleId) {

        boolean bookmarked = newsService.toggleBookmark(user, articleId);
        String message = bookmarked ? "Article bookmarked" : "Bookmark removed";
        return ResponseEntity.ok(ApiResponse.success(message, bookmarked));
    }

    @DeleteMapping("/bookmarks/{articleId}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Remove a news bookmark (auth required)")
    public ResponseEntity<ApiResponse<Boolean>> removeBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID articleId) {

        newsService.toggleBookmark(user, articleId);
        return ResponseEntity.ok(ApiResponse.success("Bookmark removed", false));
    }

    // ── Authenticated: AI analysis ────────────────────────────────────────────

    @PostMapping("/{slug}/analyze")
    @PreAuthorize("isAuthenticated()")
    @Operation(
        summary = "AI-powered educational analysis of a news article (auth required)",
        description = "Uses existing Grok AI integration. Returns educational context — NOT financial advice. "
                    + "Returns 429 with a Retry-After header at the AI usage limit."
    )
    public ResponseEntity<ApiResponse<NewsAnalysisDto>> analyze(
            @AuthenticationPrincipal User user,
            @PathVariable String slug) {

        aiRateLimiter.acquire(user.getId());
        return ResponseEntity.ok(ApiResponse.success(newsService.analyzeWithAi(slug)));
    }
}
