package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "lessons",
    indexes = {
        @Index(name = "idx_lessons_slug",        columnList = "slug",        unique = true),
        @Index(name = "idx_lessons_category_id", columnList = "category_id"),
        @Index(name = "idx_lessons_published",   columnList = "published"),
        @Index(name = "idx_lessons_difficulty",  columnList = "difficulty"),
        @Index(name = "idx_lessons_cat_order",   columnList = "category_id, display_order")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Lesson extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "category_id", nullable = false)
    private Category category;

    @Column(name = "title", nullable = false, length = 200)
    private String title;

    @Column(name = "slug", nullable = false, unique = true, length = 200)
    private String slug;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Column(name = "markdown_content", columnDefinition = "TEXT")
    private String markdownContent;

    @Enumerated(EnumType.STRING)
    @Column(name = "difficulty", nullable = false, length = 20)
    @Builder.Default
    private Difficulty difficulty = Difficulty.BEGINNER;

    @Column(name = "estimated_reading_time", nullable = false)
    @Builder.Default
    private int estimatedReadingTime = 5;

    @Column(name = "thumbnail", length = 500)
    private String thumbnail;

    @Column(name = "published", nullable = false)
    @Builder.Default
    private boolean published = true;

    @Column(name = "display_order", nullable = false)
    @Builder.Default
    private int displayOrder = 0;

    // ─── Nested Enum ──────────────────────────────────────────────

    public enum Difficulty {
        BEGINNER,
        INTERMEDIATE,
        ADVANCED
    }
}
