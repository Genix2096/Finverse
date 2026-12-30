package com.finverse.service;

import com.finverse.dto.*;
import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.NewsArticleRepository;
import com.finverse.repository.NewsBookmarkRepository;
import com.finverse.service.news.NewsCategoryClassifier;
import com.finverse.service.news.NewsProvider;
import com.finverse.service.news.NewsText;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Core news service: sync, retrieve, search, bookmark, and AI-analyse articles.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class NewsService {

    private static final int MAX_FEATURED        = 6;
    private static final int MAX_RELATED         = 5;

    private final List<NewsProvider>      newsProviders;
    private final NewsArticleRepository   articleRepo;
    private final NewsBookmarkRepository  bookmarkRepo;
    private final NewsCategoryClassifier  classifier;

    // Grok settings (reusing existing pattern from AiTutorService)
    @Value("${finverse.ai.grok-api-key:}")
    private String grokApiKey;

    @Value("${finverse.ai.grok-base-url:https://api.x.ai/v1}")
    private String grokBaseUrl;

    @Value("${finverse.ai.model:grok-3-mini}")
    private String model;

    // ── Sync & Classification ────────────────────────────────────────────────

    /**
     * Reclassifies existing articles in the database based on intelligent rules.
     * Helps migrate any previously misclassified articles into appropriate categories.
     */
    @Transactional
    public int reclassifyArticles() {
        List<NewsArticle> articles = articleRepo.findAll();
        int updated = 0;
        for (NewsArticle article : articles) {
            NewsCategory newCat = classifier.classify(
                article.getTitle(),
                article.getDescription(),
                article.getSourceUrl(),
                article.getCategory()
            );
            if (newCat != article.getCategory()) {
                article.setCategory(newCat);
                articleRepo.save(article);
                updated++;
            }
        }
        log.info("NewsService: reclassified {} articles into specific categories", updated);
        return updated;
    }

    /**
     * Fetches news from all registered providers and persists new articles.
     * Idempotent — skips or updates categories for articles with an existing {@code externalId}.
     */
    @Transactional
    public int syncNews() {
        int saved = 0;
        int updated = 0;
        for (NewsProvider provider : newsProviders) {
            try {
                List<NewsArticle> articles = provider.fetchLatest();
                for (NewsArticle article : articles) {
                    if (article.getExternalId() != null) {
                        Optional<NewsArticle> existingOpt = articleRepo.findByExternalId(article.getExternalId());
                        if (existingOpt.isPresent()) {
                            NewsArticle existing = existingOpt.get();
                            // Re-evaluate category if existing had a generic category
                            NewsCategory betterCat = classifier.classify(
                                existing.getTitle(),
                                existing.getDescription(),
                                existing.getSourceUrl(),
                                article.getCategory()
                            );
                            if (betterCat != existing.getCategory()) {
                                existing.setCategory(betterCat);
                                articleRepo.save(existing);
                                updated++;
                            }
                            continue;
                        }
                    }
                    articleRepo.save(article);
                    saved++;
                }
                log.info("NewsSync [{}]: saved {} new articles, updated {} categories",
                        provider.getName(), saved, updated);
            } catch (Exception ex) {
                log.error("NewsSync failed for provider {}: {}", provider.getName(), ex.getMessage());
            }
        }
        return saved;
    }

    // ── Read ──────────────────────────────────────────────────────────────────

    @Transactional(readOnly = true)
    public NewsPageDto getLatest(int page, int size, User currentUser) {
        Pageable pageable = PageRequest.of(page, Math.min(size, 50));
        Page<NewsArticle> result = articleRepo.findByPublishedTrueOrderByPublishedAtDesc(pageable);
        Set<UUID> bookmarkedIds = bookmarkedIds(currentUser, result.getContent());
        return toPage(result, bookmarkedIds);
    }

    @Transactional(readOnly = true)
    public NewsPageDto getByCategory(String categoryStr, int page, int size, User currentUser) {
        NewsCategory category = parseCategory(categoryStr);
        Pageable pageable = PageRequest.of(page, Math.min(size, 50));
        Page<NewsArticle> result = articleRepo
            .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(category, pageable);

        // Fallback: if category has 0 articles (e.g. before full sync), query matching keywords
        if (result.isEmpty() && page == 0) {
            String fallbackKeyword = getFallbackKeywordForCategory(category);
            if (fallbackKeyword != null) {
                result = articleRepo.searchPublished(fallbackKeyword, pageable);
            }
        }

        Set<UUID> bookmarkedIds = bookmarkedIds(currentUser, result.getContent());
        return toPage(result, bookmarkedIds);
    }

    @Transactional(readOnly = true)
    public List<NewsArticleSummaryDto> getFeatured(User currentUser) {
        List<NewsArticle> articles = articleRepo.findByFeaturedTrueAndPublishedTrueOrderByPublishedAtDesc(
            PageRequest.of(0, MAX_FEATURED));
        if (articles.isEmpty()) {
            // Fall back to most recent
            articles = articleRepo.findByPublishedTrueOrderByPublishedAtDesc(
                PageRequest.of(0, MAX_FEATURED)).getContent();
        }
        Set<UUID> bookmarkedIds = bookmarkedIds(currentUser, articles);
        return articles.stream().map(a -> toSummary(a, bookmarkedIds)).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public NewsArticleDto getBySlug(String slug, User currentUser) {
        NewsArticle article = articleRepo.findBySlugAndPublishedTrue(slug)
            .orElseThrow(() -> new FinVerseException("Article not found", HttpStatus.NOT_FOUND));

        boolean bookmarked = currentUser != null
            && bookmarkRepo.existsByUserAndArticleId(currentUser, article.getId());

        List<NewsArticle> related = articleRepo.findRelated(
            article.getCategory(), article.getId(), PageRequest.of(0, MAX_RELATED));

        Set<UUID> relatedBookmarks = bookmarkedIds(currentUser, related);

        return NewsArticleDto.builder()
            .id(article.getId())
            // Also cleaned here, for articles saved before the feed reader did it
            .title(NewsText.plain(article.getTitle()))
            .slug(article.getSlug())
            .description(NewsText.plain(article.getDescription()))
            .content(article.getContent())
            .sourceName(article.getSourceName())
            .sourceUrl(article.getSourceUrl())
            .imageUrl(article.getImageUrl())
            .author(article.getAuthor())
            .category(article.getCategory().name())
            .impact(article.getImpact().name())
            .featured(article.isFeatured())
            .bookmarked(bookmarked)
            .publishedAt(article.getPublishedAt())
            .fetchedAt(article.getFetchedAt())
            .related(related.stream()
                .map(r -> toSummary(r, relatedBookmarks))
                .collect(Collectors.toList()))
            .build();
    }

    @Transactional(readOnly = true)
    public NewsPageDto search(String query, int page, int size, User currentUser) {
        if (query == null || query.isBlank()) {
            return getLatest(page, size, currentUser);
        }
        Pageable pageable = PageRequest.of(page, Math.min(size, 50));
        Page<NewsArticle> result = articleRepo.searchPublished(query.trim(), pageable);
        Set<UUID> bookmarkedIds = bookmarkedIds(currentUser, result.getContent());
        return toPage(result, bookmarkedIds);
    }

    // ── Bookmarks ─────────────────────────────────────────────────────────────

    @Transactional(readOnly = true)
    public List<NewsBookmarkDto> getBookmarks(User user) {
        return bookmarkRepo.findByUserWithArticle(user).stream()
            .map(b -> NewsBookmarkDto.builder()
                .id(b.getId())
                .articleId(b.getArticle().getId())
                .articleTitle(NewsText.plain(b.getArticle().getTitle()))
                .articleSlug(b.getArticle().getSlug())
                .sourceName(b.getArticle().getSourceName())
                .imageUrl(b.getArticle().getImageUrl())
                .category(b.getArticle().getCategory().name())
                .createdAt(b.getCreatedAt())
                .build())
            .collect(Collectors.toList());
    }

    @Transactional
    public void addBookmark(User user, UUID articleId) {
        NewsArticle article = articleRepo.findById(articleId)
            .orElseThrow(() -> new FinVerseException("Article not found", HttpStatus.NOT_FOUND));

        if (bookmarkRepo.existsByUserAndArticleId(user, articleId)) return;
        bookmarkRepo.save(NewsBookmark.builder()
            .user(user)
            .article(article)
            .build());
    }

    @Transactional
    public void removeBookmark(User user, UUID articleId) {
        bookmarkRepo.findByUserAndArticleId(user, articleId).ifPresent(bookmarkRepo::delete);
    }

    // ── AI Analysis ───────────────────────────────────────────────────────────

    /**
     * Generates an educational AI analysis of a news article using the existing Grok integration.
     *
     * <p>The system prompt explicitly forbids financial advice, guaranteed returns,
     * buy/sell recommendations, and invented data.
     */
    @Transactional(readOnly = true)
    public NewsAnalysisDto analyzeWithAi(String slug) {
        if (grokApiKey == null || grokApiKey.isBlank()) {
            throw new FinVerseException(
                "AI analysis is temporarily unavailable.", HttpStatus.SERVICE_UNAVAILABLE);
        }

        NewsArticle article = articleRepo.findBySlugAndPublishedTrue(slug)
            .orElseThrow(() -> new FinVerseException("Article not found", HttpStatus.NOT_FOUND));

        String prompt = buildAnalysisPrompt(article);
        String rawAnalysis = callGrok(prompt);

        return NewsAnalysisDto.builder()
            .articleSlug(article.getSlug())
            .articleTitle(article.getTitle())
            .rawAnalysis(rawAnalysis)
            .build();
    }

    // ── Market context ────────────────────────────────────────────────────────

    @Transactional(readOnly = true)
    public List<NewsArticleSummaryDto> getMarketNews(User currentUser) {
        // Return a mix of India markets + global markets + economy news
        List<NewsArticle> indiaMarkets = articleRepo
            .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(
                NewsCategory.INDIA_MARKETS, PageRequest.of(0, 5)).getContent();
        List<NewsArticle> globalMarkets = articleRepo
            .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(
                NewsCategory.GLOBAL_MARKETS, PageRequest.of(0, 5)).getContent();
        List<NewsArticle> economy = articleRepo
            .findByCategoryAndPublishedTrueOrderByPublishedAtDesc(
                NewsCategory.ECONOMY, PageRequest.of(0, 5)).getContent();

        List<NewsArticle> combined = new ArrayList<>();
        combined.addAll(indiaMarkets);
        combined.addAll(globalMarkets);
        combined.addAll(economy);
        combined.sort(Comparator.comparing(NewsArticle::getPublishedAt,
            Comparator.nullsLast(Comparator.reverseOrder())));

        Set<UUID> bookmarkedIds = bookmarkedIds(currentUser, combined);
        return combined.stream().map(a -> toSummary(a, bookmarkedIds)).collect(Collectors.toList());
    }

    // ── Private helpers ───────────────────────────────────────────────────────

    private NewsPageDto toPage(Page<NewsArticle> page, Set<UUID> bookmarkedIds) {
        List<NewsArticleSummaryDto> dtos = page.getContent().stream()
            .map(a -> toSummary(a, bookmarkedIds))
            .collect(Collectors.toList());

        return NewsPageDto.builder()
            .articles(dtos)
            .page(page.getNumber())
            .size(page.getSize())
            .totalElements(page.getTotalElements())
            .totalPages(page.getTotalPages())
            .first(page.isFirst())
            .last(page.isLast())
            .build();
    }

    private NewsArticleSummaryDto toSummary(NewsArticle a, Set<UUID> bookmarkedIds) {
        return NewsArticleSummaryDto.builder()
            .id(a.getId())
            .title(NewsText.plain(a.getTitle()))
            .slug(a.getSlug())
            .description(NewsText.plain(a.getDescription()))
            .sourceName(a.getSourceName())
            .sourceUrl(a.getSourceUrl())
            .imageUrl(a.getImageUrl())
            .author(a.getAuthor())
            .category(a.getCategory().name())
            .impact(a.getImpact().name())
            .featured(a.isFeatured())
            .publishedAt(a.getPublishedAt())
            .bookmarked(bookmarkedIds.contains(a.getId()))
            .build();
    }

    private Set<UUID> bookmarkedIds(User user, List<NewsArticle> articles) {
        if (user == null || articles.isEmpty()) return Set.of();
        return articles.stream()
            .map(NewsArticle::getId)
            .filter(id -> bookmarkRepo.existsByUserAndArticleId(user, id))
            .collect(Collectors.toSet());
    }

    private NewsCategory parseCategory(String categoryStr) {
        if (categoryStr == null || categoryStr.isBlank()) {
            throw new FinVerseException("Category parameter cannot be empty", HttpStatus.BAD_REQUEST);
        }
        String normalized = categoryStr.trim().replace("-", "_").toUpperCase(Locale.ENGLISH);
        try {
            return NewsCategory.valueOf(normalized);
        } catch (IllegalArgumentException ex) {
            throw new FinVerseException(
                "Invalid category: " + categoryStr, HttpStatus.BAD_REQUEST);
        }
    }

    private String getFallbackKeywordForCategory(NewsCategory category) {
        return switch (category) {
            case IPO -> "IPO";
            case TAX -> "tax";
            case MUTUAL_FUNDS -> "mutual fund";
            case BANKING -> "bank";
            case COMMODITIES -> "gold";
            case GLOBAL_MARKETS -> "global";
            case FINTECH -> "UPI";
            case PERSONAL_FINANCE -> "salary";
            case STOCKS -> "shares";
            case INDIA_MARKETS -> "nifty";
            case ECONOMY -> "GDP";
        };
    }

    private String buildAnalysisPrompt(NewsArticle article) {
        return """
            You are FinVerse AI, an educational finance assistant for Indian investors.
            
            Analyse the following news article and provide a structured educational response.
            
            IMPORTANT RULES:
            - Do NOT give personalised investment advice.
            - Do NOT recommend buying or selling any specific security.
            - Do NOT guarantee returns or predict exact market movements.
            - Do NOT present speculation as fact.
            - Clearly distinguish FACT from POSSIBLE REASON.
            - Say "uncertain" or "unclear" when information is not available.
            - Keep the tone educational and beginner-friendly.
            
            Article Title: %s
            
            Article Description: %s
            
            Source: %s
            
            Please provide:
            
            1. SIMPLE EXPLANATION: What happened? (2-3 sentences, plain language)
            
            2. WHY IT MATTERS: Why is this significant economically? (2-3 sentences)
            
            3. IMPACT ON INDIAN INVESTORS: How might this affect Indian investors?
               (Educational context only — not advice. Use hedging language like "could", "may", "might".)
            
            4. KEY CONCEPTS TO UNDERSTAND: List 3-5 finance concepts relevant to this news
               (e.g., interest rates, NAV, CIBIL score, SIP, etc.)
            
            5. BEGINNER TAKEAWAY: One sentence summary for a complete finance beginner.
            
            6. RELATED FINVERSE TOPICS: Suggest 2-3 topics from this list that are relevant:
               budgeting, saving, investing, mutual-funds, stock-market, sip, insurance,
               tax-planning, banking, loans, real-estate, retirement, emergency-fund
            
            Format your response clearly with these section headings.
            """.formatted(
                article.getTitle(),
                article.getDescription() != null ? article.getDescription() : "N/A",
                article.getSourceName()
            );
    }

    private String resolveBaseUrl() {
        if (grokApiKey != null && grokApiKey.startsWith("gsk_") && grokBaseUrl.contains("api.x.ai")) {
            return "https://api.groq.com/openai/v1";
        }
        return grokBaseUrl;
    }

    private String resolveModel() {
        if (grokApiKey != null && grokApiKey.startsWith("gsk_") && ("grok-3-mini".equalsIgnoreCase(model) || "grok-beta".equalsIgnoreCase(model))) {
            return "qwen/qwen3.8-27b";
        }
        return model;
    }

    private String callGrok(String userMessage) {
        record GrokMessage(String role, String content) {}
        record GrokRequest(String model, List<GrokMessage> messages, boolean stream) {}
        record GrokChoice(GrokMessage message) {}
        record GrokResponse(List<GrokChoice> choices) {}

        var messages = List.of(
            new GrokMessage("system",
                "You are FinVerse AI, an educational finance assistant for Indian investors. " +
                "Always be factual, educational, and clearly disclaim that this is not financial advice."),
            new GrokMessage("user", userMessage)
        );

        String effectiveBaseUrl = resolveBaseUrl();
        String effectiveModel = resolveModel();
        var body = new GrokRequest(effectiveModel, messages, false);

        try {
            RestClient client = RestClient.create();
            GrokResponse response = client.post()
                .uri(effectiveBaseUrl + "/chat/completions")
                .header("Authorization", "Bearer " + grokApiKey)
                .contentType(MediaType.APPLICATION_JSON)
                .body(body)
                .retrieve()
                .body(GrokResponse.class);

            if (response == null || response.choices() == null || response.choices().isEmpty()) {
                throw new FinVerseException("Empty AI response", HttpStatus.BAD_GATEWAY);
            }
            return response.choices().get(0).message().content();

        } catch (RestClientException ex) {
            log.error("Grok API call failed: {}", ex.getMessage());
            throw new FinVerseException(
                "AI analysis is temporarily unavailable. Please try again later.",
                HttpStatus.BAD_GATEWAY);
        }
    }
}
