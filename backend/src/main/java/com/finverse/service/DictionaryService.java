package com.finverse.service;

import com.finverse.dto.*;
import com.finverse.entity.DictionaryBookmark;
import com.finverse.entity.DictionaryTerm;
import com.finverse.entity.Lesson;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.DictionaryBookmarkRepository;
import com.finverse.repository.DictionaryTermRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Core service for the Finance Dictionary feature.
 *
 * <p>Handles browsing, search, term details, categories, and bookmarks.
 */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class DictionaryService {

    private final DictionaryTermRepository     termRepository;
    private final DictionaryBookmarkRepository bookmarkRepository;

    // ── Category icon map ──────────────────────────────────────────
    private static final Map<String, String> CATEGORY_ICONS = Map.ofEntries(
        Map.entry("Personal Finance", "💰"),
        Map.entry("Banking",          "🏦"),
        Map.entry("Saving",           "🐷"),
        Map.entry("Investing",        "📈"),
        Map.entry("Stocks",           "📊"),
        Map.entry("Mutual Funds",     "🧩"),
        Map.entry("ETFs",             "⚡"),
        Map.entry("Bonds",            "📜"),
        Map.entry("Loans",            "🏠"),
        Map.entry("Insurance",        "🛡️"),
        Map.entry("Taxation",         "🧾"),
        Map.entry("Retirement",       "🌅"),
        Map.entry("Credit",           "💳"),
        Map.entry("Economics",        "🌐")
    );

    // ─── Browse ───────────────────────────────────────────────────

    public Page<DictionaryTermSummaryDto> browse(
            String category, String difficulty, int page, int size,
            String sort, User user
    ) {
        Sort sortOrder = resolveSort(sort);
        Pageable pageable = PageRequest.of(page, size, sortOrder);

        boolean hasCategory   = StringUtils.hasText(category);
        boolean hasDifficulty = StringUtils.hasText(difficulty);

        Page<DictionaryTerm> terms;
        if (hasCategory && hasDifficulty) {
            terms = termRepository.findByCategoryAndDifficultyAndPublishedTrue(category, difficulty, pageable);
        } else if (hasCategory) {
            terms = termRepository.findByCategoryAndPublishedTrue(category, pageable);
        } else if (hasDifficulty) {
            terms = termRepository.findByDifficultyAndPublishedTrue(difficulty, pageable);
        } else {
            terms = termRepository.findByPublishedTrue(pageable);
        }

        Set<UUID> bookmarkedIds = resolveBookmarkedIds(user);
        return terms.map(t -> toSummary(t, bookmarkedIds));
    }

    // ─── Search ───────────────────────────────────────────────────

    public DictionarySearchResponseDto search(String q, User user) {
        if (!StringUtils.hasText(q) || q.trim().length() < 1) {
            return DictionarySearchResponseDto.builder()
                    .query(q)
                    .resultCount(0)
                    .results(List.of())
                    .build();
        }

        List<DictionaryTerm> raw    = termRepository.search(q.trim());
        Set<UUID> bookmarkedIds     = resolveBookmarkedIds(user);
        List<DictionaryTermSummaryDto> results = raw.stream()
                .map(t -> toSummary(t, bookmarkedIds))
                .collect(Collectors.toList());

        return DictionarySearchResponseDto.builder()
                .query(q.trim())
                .resultCount(results.size())
                .results(results)
                .build();
    }

    // ─── Detail ───────────────────────────────────────────────────

    public DictionaryTermDetailDto getDetail(String slug, User user) {
        DictionaryTerm term = termRepository.findBySlugAndPublishedTrue(slug)
                .orElseThrow(() -> FinVerseException.notFound("Dictionary term '" + slug + "'"));

        boolean bookmarked = user != null &&
                bookmarkRepository.existsByUserIdAndTermId(user.getId(), term.getId());

        List<DictionaryTermSummaryDto> related = resolveRelatedTerms(term, user);
        DictionaryTermDetailDto.RelatedLessonDto lessonDto = resolveRelatedLesson(term);

        return DictionaryTermDetailDto.builder()
                .id(term.getId())
                .term(term.getTerm())
                .slug(term.getSlug())
                .shortDefinition(term.getShortDefinition())
                .fullDefinition(term.getFullDefinition())
                .category(term.getCategory())
                .difficulty(term.getDifficulty())
                .example(term.getExample())
                .whyItMatters(term.getWhyItMatters())
                .pronunciation(term.getPronunciation())
                .abbreviation(term.getAbbreviation())
                .featured(term.isFeatured())
                .bookmarked(bookmarked)
                .relatedTerms(related)
                .relatedLesson(lessonDto)
                .build();
    }

    // ─── Letter browsing ──────────────────────────────────────────

    public List<DictionaryTermSummaryDto> getByLetter(String letter, User user) {
        if (!StringUtils.hasText(letter) || letter.length() != 1) {
            throw new FinVerseException("Letter must be a single character", org.springframework.http.HttpStatus.BAD_REQUEST);
        }
        List<DictionaryTerm> terms = termRepository.findByTermStartingWithIgnoreCase(letter.toUpperCase());
        Set<UUID> bookmarkedIds    = resolveBookmarkedIds(user);
        return terms.stream().map(t -> toSummary(t, bookmarkedIds)).collect(Collectors.toList());
    }

    public List<String> getUsedLetters() {
        return termRepository.findUsedLetters();
    }

    // ─── Featured ────────────────────────────────────────────────

    public List<DictionaryTermSummaryDto> getFeatured(User user) {
        List<DictionaryTerm> terms = termRepository.findByFeaturedTrueAndPublishedTrueOrderByDisplayOrderAsc();
        Set<UUID> bookmarkedIds    = resolveBookmarkedIds(user);
        return terms.stream().map(t -> toSummary(t, bookmarkedIds)).collect(Collectors.toList());
    }

    // ─── Categories ───────────────────────────────────────────────

    public List<DictionaryCategoryDto> getCategories() {
        return termRepository.countByCategory().stream()
                .map(row -> DictionaryCategoryDto.builder()
                        .name((String) row[0])
                        .termCount((long) row[1])
                        .icon(CATEGORY_ICONS.getOrDefault((String) row[0], "📚"))
                        .build())
                .collect(Collectors.toList());
    }

    // ─── Recently added ───────────────────────────────────────────

    public List<DictionaryTermSummaryDto> getRecentlyAdded(int limit, User user) {
        List<DictionaryTerm> terms = termRepository.findRecentlyAdded(PageRequest.of(0, limit));
        Set<UUID> bookmarkedIds    = resolveBookmarkedIds(user);
        return terms.stream().map(t -> toSummary(t, bookmarkedIds)).collect(Collectors.toList());
    }

    // ─── Bookmarks ────────────────────────────────────────────────

    @Transactional
    public DictionaryBookmarkDto addBookmark(User user, UUID termId) {
        DictionaryTerm term = termRepository.findById(termId)
                .filter(DictionaryTerm::isPublished)
                .orElseThrow(() -> FinVerseException.notFound("Dictionary term"));

        if (bookmarkRepository.existsByUserIdAndTermId(user.getId(), termId)) {
            throw FinVerseException.conflict("Term already bookmarked");
        }

        DictionaryBookmark bm = bookmarkRepository.save(
                DictionaryBookmark.builder().user(user).term(term).build());

        return toBookmarkDto(bm);
    }

    @Transactional
    public void removeBookmark(User user, UUID termId) {
        if (!bookmarkRepository.existsByUserIdAndTermId(user.getId(), termId)) {
            throw FinVerseException.notFound("Bookmark");
        }
        bookmarkRepository.deleteByUserIdAndTermId(user.getId(), termId);
    }

    public List<DictionaryBookmarkDto> getUserBookmarks(User user) {
        return bookmarkRepository.findByUserIdWithTerm(user.getId())
                .stream().map(this::toBookmarkDto).collect(Collectors.toList());
    }

    // ─── Private helpers ─────────────────────────────────────────

    private Set<UUID> resolveBookmarkedIds(User user) {
        if (user == null) return Set.of();
        return bookmarkRepository.findBookmarkedTermIdsByUserId(user.getId());
    }

    private List<DictionaryTermSummaryDto> resolveRelatedTerms(DictionaryTerm term, User user) {
        if (!StringUtils.hasText(term.getRelatedTerms())) return List.of();

        List<String> slugs = Arrays.stream(term.getRelatedTerms().split(","))
                .map(String::trim)
                .filter(StringUtils::hasText)
                .collect(Collectors.toList());

        if (slugs.isEmpty()) return List.of();

        Set<UUID> bookmarkedIds = resolveBookmarkedIds(user);
        return termRepository.findBySlugs(slugs).stream()
                .map(t -> toSummary(t, bookmarkedIds))
                .collect(Collectors.toList());
    }

    private DictionaryTermDetailDto.RelatedLessonDto resolveRelatedLesson(DictionaryTerm term) {
        Lesson lesson = term.getRelatedLesson();
        if (lesson == null) return null;

        return DictionaryTermDetailDto.RelatedLessonDto.builder()
                .id(lesson.getId())
                .title(lesson.getTitle())
                .slug(lesson.getSlug())
                .categorySlug(lesson.getCategory().getSlug())
                .categoryName(lesson.getCategory().getName())
                .build();
    }

    private DictionaryTermSummaryDto toSummary(DictionaryTerm term, Set<UUID> bookmarkedIds) {
        return DictionaryTermSummaryDto.builder()
                .id(term.getId())
                .term(term.getTerm())
                .slug(term.getSlug())
                .shortDefinition(term.getShortDefinition())
                .category(term.getCategory())
                .difficulty(term.getDifficulty())
                .abbreviation(term.getAbbreviation())
                .featured(term.isFeatured())
                .bookmarked(bookmarkedIds.contains(term.getId()))
                .build();
    }

    private DictionaryBookmarkDto toBookmarkDto(DictionaryBookmark bm) {
        DictionaryTerm t = bm.getTerm();
        return DictionaryBookmarkDto.builder()
                .id(bm.getId())
                .termId(t.getId())
                .termSlug(t.getSlug())
                .termName(t.getTerm())
                .termShortDefinition(t.getShortDefinition())
                .category(t.getCategory())
                .difficulty(t.getDifficulty())
                .bookmarkedAt(bm.getCreatedAt())
                .build();
    }

    private Sort resolveSort(String sort) {
        return switch (sort == null ? "order" : sort) {
            case "az"       -> Sort.by("term").ascending();
            case "za"       -> Sort.by("term").descending();
            case "newest"   -> Sort.by("createdAt").descending();
            default         -> Sort.by("displayOrder").ascending();
        };
    }
}
