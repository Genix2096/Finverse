package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

/**
 * A Finance Dictionary term.
 *
 * <p>Stores the term, its definitions, metadata, and relationships.
 * {@code relatedTerms} is stored as a comma-separated string of term slugs.
 * The {@code category} and {@code difficulty} fields use string constants
 * aligned with the database CHECK constraints defined in V16.
 */
@Entity
@Table(
    name = "dictionary_terms",
    indexes = {
        @Index(name = "idx_dict_slug",       columnList = "slug",       unique = true),
        @Index(name = "idx_dict_category",   columnList = "category"),
        @Index(name = "idx_dict_difficulty", columnList = "difficulty"),
        @Index(name = "idx_dict_featured",   columnList = "featured"),
        @Index(name = "idx_dict_published",  columnList = "published"),
        @Index(name = "idx_dict_order",      columnList = "display_order")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryTerm extends BaseEntity {

    @Column(name = "term", nullable = false, unique = true, length = 200)
    private String term;

    @Column(name = "slug", nullable = false, unique = true, length = 200)
    private String slug;

    @Column(name = "short_definition", nullable = false, columnDefinition = "TEXT")
    private String shortDefinition;

    @Column(name = "full_definition", nullable = false, columnDefinition = "TEXT")
    private String fullDefinition;

    /** One of: Personal Finance, Banking, Saving, Investing, Stocks, Mutual Funds,
     *  ETFs, Bonds, Loans, Insurance, Taxation, Retirement, Credit, Economics */
    @Column(name = "category", nullable = false, length = 50)
    private String category;

    /** One of: BEGINNER, INTERMEDIATE, ADVANCED */
    @Column(name = "difficulty", nullable = false, length = 20)
    @Builder.Default
    private String difficulty = "BEGINNER";

    @Column(name = "example", columnDefinition = "TEXT")
    private String example;

    @Column(name = "why_it_matters", columnDefinition = "TEXT")
    private String whyItMatters;

    @Column(name = "pronunciation", length = 200)
    private String pronunciation;

    @Column(name = "abbreviation", length = 50)
    private String abbreviation;

    /** Comma-separated slugs of related terms. */
    @Column(name = "related_terms", columnDefinition = "TEXT")
    private String relatedTerms;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "related_lesson_id")
    private Lesson relatedLesson;

    @Column(name = "featured", nullable = false)
    @Builder.Default
    private boolean featured = false;

    @Column(name = "published", nullable = false)
    @Builder.Default
    private boolean published = true;

    @Column(name = "display_order", nullable = false)
    @Builder.Default
    private int displayOrder = 0;
}
