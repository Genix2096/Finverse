package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "learning_paths",
    indexes = {
        @Index(name = "idx_learning_paths_slug",      columnList = "slug",      unique = true),
        @Index(name = "idx_learning_paths_published", columnList = "published")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningPath extends BaseEntity {

    @Column(name = "title", nullable = false, length = 200)
    private String title;

    @Column(name = "slug", nullable = false, unique = true, length = 200)
    private String slug;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Column(name = "icon", length = 50)
    private String icon;

    @Column(name = "color", length = 20)
    private String color;

    @Column(name = "published", nullable = false)
    @Builder.Default
    private boolean published = true;
}
