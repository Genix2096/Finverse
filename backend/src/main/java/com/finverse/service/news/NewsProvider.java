package com.finverse.service.news;

import com.finverse.entity.NewsArticle;

import java.util.List;

/**
 * Provider abstraction for fetching news articles.
 *
 * <p>Implementations may use RSS feeds, APIs, or other sources.
 * All implementations must return normalized {@link NewsArticle} objects
 * with {@code externalId} set so duplicates can be detected.
 */
public interface NewsProvider {

    /** Human-readable name of this provider (e.g. "RSS/Economic Times"). */
    String getName();

    /** Fetch the most recent articles from all configured feeds. */
    List<NewsArticle> fetchLatest();
}
