package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * A user's bookmark of a news article.
 * Separate from lesson bookmarks and dictionary bookmarks.
 */
@Entity
@Table(
    name = "news_bookmarks",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_news_bookmark_user_article",
                          columnNames = {"user_id", "article_id"})
    },
    indexes = {
        @Index(name = "idx_news_bm_user_id",    columnList = "user_id"),
        @Index(name = "idx_news_bm_article_id", columnList = "article_id")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsBookmark {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "article_id", nullable = false)
    private NewsArticle article;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;
}
