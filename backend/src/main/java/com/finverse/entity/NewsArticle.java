package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.Instant;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * A news article fetched from an external provider (e.g. RSS feed).
 *
 * <p>The {@code externalId} is used to prevent duplicates across syncs.
 * Articles should never be deleted — set {@code published=false} instead.
 */
@Entity
@Table(
    name = "news_articles",
    indexes = {
        @Index(name = "idx_news_slug",         columnList = "slug",         unique = true),
        @Index(name = "idx_news_published_at", columnList = "published_at"),
        @Index(name = "idx_news_category",     columnList = "category"),
        @Index(name = "idx_news_featured",     columnList = "featured"),
        @Index(name = "idx_news_external_id",  columnList = "external_id",  unique = true)
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsArticle {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @Column(name = "title", nullable = false, columnDefinition = "TEXT")
    private String title;

    @Column(name = "slug", nullable = false, unique = true, length = 400)
    private String slug;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    /** Excerpt / available feed content — NOT the full article (copyright). */
    @Column(name = "content", columnDefinition = "TEXT")
    private String content;

    @Column(name = "source_name", nullable = false, length = 200)
    private String sourceName;

    @Column(name = "source_url", nullable = false, columnDefinition = "TEXT")
    private String sourceUrl;

    @Column(name = "image_url", columnDefinition = "TEXT")
    private String imageUrl;

    @Column(name = "author", length = 300)
    private String author;

    @Enumerated(EnumType.STRING)
    @Column(name = "category", nullable = false, length = 50)
    @Builder.Default
    private NewsCategory category = NewsCategory.ECONOMY;

    @Enumerated(EnumType.STRING)
    @Column(name = "impact", nullable = false, length = 20)
    @Builder.Default
    private NewsImpact impact = NewsImpact.UNKNOWN;

    @Column(name = "published", nullable = false)
    @Builder.Default
    private boolean published = true;

    @Column(name = "featured", nullable = false)
    @Builder.Default
    private boolean featured = false;

    /** Unique identifier from the source feed — prevents re-ingestion. */
    @Column(name = "external_id", unique = true, length = 500)
    private String externalId;

    @Column(name = "published_at")
    private Instant publishedAt;

    @Column(name = "fetched_at")
    private Instant fetchedAt;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;
}
