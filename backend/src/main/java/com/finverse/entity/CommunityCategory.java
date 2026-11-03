package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "community_categories",
    indexes = {
        @Index(name = "idx_comm_cat_active", columnList = "active, display_order")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CommunityCategory extends BaseEntity {

    @Column(name = "name", nullable = false, length = 100)
    private String name;

    @Column(name = "slug", nullable = false, unique = true, length = 100)
    private String slug;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Column(name = "icon", nullable = false, length = 20)
    @Builder.Default
    private String icon = "💬";

    @Column(name = "color", nullable = false, length = 20)
    @Builder.Default
    private String color = "#FF6B35";

    @Column(name = "active", nullable = false)
    @Builder.Default
    private boolean active = true;

    @Column(name = "display_order", nullable = false)
    @Builder.Default
    private int displayOrder = 0;
}
