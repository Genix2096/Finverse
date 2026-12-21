package com.finverse.controller;

import com.finverse.dto.*;
import com.finverse.entity.User;
import com.finverse.service.DictionaryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/dictionary")
@RequiredArgsConstructor
@Tag(name = "Dictionary", description = "Finance dictionary — browse, search, and bookmark terms")
public class DictionaryController {

    private final DictionaryService dictionaryService;

    // ─── Public endpoints ─────────────────────────────────────────

    @GetMapping
    @Operation(summary = "Browse dictionary terms",
               description = "Paginated list with optional category, difficulty, sort, and letter filters.")
    public ResponseEntity<ApiResponse<Page<DictionaryTermSummaryDto>>> browse(
            @AuthenticationPrincipal User user,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String difficulty,
            @RequestParam(defaultValue = "0")  @Min(0) @Max(100_000) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(1_000) int size,
            @RequestParam(defaultValue = "order") String sort) {
        return ResponseEntity.ok(ApiResponse.success(
                dictionaryService.browse(category, difficulty, page, size, sort, user)));
    }

    @GetMapping("/search")
    @Operation(summary = "Search dictionary terms",
               description = "Full-text case-insensitive search across term, abbreviation, and definitions.")
    public ResponseEntity<ApiResponse<DictionarySearchResponseDto>> search(
            @AuthenticationPrincipal User user,
            @RequestParam String q) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.search(q, user)));
    }

    @GetMapping("/featured")
    @Operation(summary = "Get featured terms")
    public ResponseEntity<ApiResponse<List<DictionaryTermSummaryDto>>> getFeatured(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getFeatured(user)));
    }

    @GetMapping("/categories")
    @Operation(summary = "Get all categories with term counts")
    public ResponseEntity<ApiResponse<List<DictionaryCategoryDto>>> getCategories() {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getCategories()));
    }

    @GetMapping("/letters")
    @Operation(summary = "Get letters that have at least one published term")
    public ResponseEntity<ApiResponse<List<String>>> getUsedLetters() {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getUsedLetters()));
    }

    @GetMapping("/letter/{letter}")
    @Operation(summary = "Browse terms starting with a specific letter")
    public ResponseEntity<ApiResponse<List<DictionaryTermSummaryDto>>> getByLetter(
            @AuthenticationPrincipal User user,
            @PathVariable String letter) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getByLetter(letter, user)));
    }

    @GetMapping("/recent")
    @Operation(summary = "Get recently added terms")
    public ResponseEntity<ApiResponse<List<DictionaryTermSummaryDto>>> getRecent(
            @AuthenticationPrincipal User user,
            @RequestParam(defaultValue = "8") @Min(1) @Max(1_000) int limit) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getRecentlyAdded(limit, user)));
    }

    @GetMapping("/{slug}")
    @Operation(summary = "Get full term detail by slug")
    public ResponseEntity<ApiResponse<DictionaryTermDetailDto>> getDetail(
            @AuthenticationPrincipal User user,
            @PathVariable String slug) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getDetail(slug, user)));
    }

    // ─── Authenticated bookmark endpoints ─────────────────────────

    @GetMapping("/bookmarks")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Get all dictionary bookmarks for the authenticated user")
    public ResponseEntity<ApiResponse<List<DictionaryBookmarkDto>>> getBookmarks(
            @AuthenticationPrincipal User user) {
        return ResponseEntity.ok(ApiResponse.success(dictionaryService.getUserBookmarks(user)));
    }

    @PostMapping("/bookmarks/{termId}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Bookmark a dictionary term")
    public ResponseEntity<ApiResponse<DictionaryBookmarkDto>> addBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID termId) {
        return ResponseEntity.ok(ApiResponse.success("Term bookmarked", dictionaryService.addBookmark(user, termId)));
    }

    @DeleteMapping("/bookmarks/{termId}")
    @PreAuthorize("isAuthenticated()")
    @SecurityRequirement(name = "bearerAuth")
    @Operation(summary = "Remove a dictionary bookmark")
    public ResponseEntity<ApiResponse<Void>> removeBookmark(
            @AuthenticationPrincipal User user,
            @PathVariable UUID termId) {
        dictionaryService.removeBookmark(user, termId);
        return ResponseEntity.ok(ApiResponse.success("Bookmark removed", null));
    }
}
