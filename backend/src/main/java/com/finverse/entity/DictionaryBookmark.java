package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Represents a user's bookmark of a dictionary term.
 * Separate from the lesson {@link Bookmark} to preserve existing functionality.
 */
@Entity
@Table(
    name = "dictionary_bookmarks",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_dict_bookmark_user_term", columnNames = {"user_id", "term_id"})
    },
    indexes = {
        @Index(name = "idx_dict_bm_user_id", columnList = "user_id"),
        @Index(name = "idx_dict_bm_term_id", columnList = "term_id")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryBookmark {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "term_id", nullable = false)
    private DictionaryTerm term;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;
}
