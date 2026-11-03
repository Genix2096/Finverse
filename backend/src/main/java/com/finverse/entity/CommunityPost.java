package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "community_posts",
    indexes = {
        @Index(name = "idx_comm_post_category",    columnList = "category_id"),
        @Index(name = "idx_comm_post_user",        columnList = "user_id"),
        @Index(name = "idx_comm_post_created",     columnList = "created_at"),
        @Index(name = "idx_comm_post_solved",      columnList = "solved"),
        @Index(name = "idx_comm_post_deleted",     columnList = "deleted"),
        @Index(name = "idx_comm_post_pinned",      columnList = "pinned"),
        @Index(name = "idx_comm_post_like_count",  columnList = "like_count"),
        @Index(name = "idx_comm_post_reply_count", columnList = "reply_count")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CommunityPost extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "category_id", nullable = false)
    private CommunityCategory category;

    /** Optional link to an existing FinVerse lesson. */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "lesson_id")
    private Lesson lesson;

    @Column(name = "title", nullable = false, length = 300)
    private String title;

    @Column(name = "content", columnDefinition = "TEXT", nullable = false)
    private String content;

    @Column(name = "slug", nullable = false, unique = true, length = 350)
    private String slug;

    @Column(name = "solved", nullable = false)
    @Builder.Default
    private boolean solved = false;

    @Column(name = "pinned", nullable = false)
    @Builder.Default
    private boolean pinned = false;

    @Column(name = "locked", nullable = false)
    @Builder.Default
    private boolean locked = false;

    @Column(name = "deleted", nullable = false)
    @Builder.Default
    private boolean deleted = false;

    @Column(name = "view_count", nullable = false)
    @Builder.Default
    private int viewCount = 0;

    @Column(name = "like_count", nullable = false)
    @Builder.Default
    private int likeCount = 0;

    @Column(name = "reply_count", nullable = false)
    @Builder.Default
    private int replyCount = 0;
}
