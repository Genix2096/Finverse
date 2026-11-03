package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "community_replies",
    indexes = {
        @Index(name = "idx_comm_reply_post_id", columnList = "post_id, created_at"),
        @Index(name = "idx_comm_reply_user_id", columnList = "user_id"),
        @Index(name = "idx_comm_reply_parent",  columnList = "parent_reply_id"),
        @Index(name = "idx_comm_reply_created", columnList = "created_at")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CommunityReply extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "post_id", nullable = false)
    private CommunityPost post;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    /** Nullable — supports one level of nested replies (depth = 2 max). */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_reply_id")
    private CommunityReply parentReply;

    @Column(name = "content", columnDefinition = "TEXT", nullable = false)
    private String content;

    /** True if the post author marked this as the accepted answer. */
    @Column(name = "accepted", nullable = false)
    @Builder.Default
    private boolean accepted = false;

    @Column(name = "deleted", nullable = false)
    @Builder.Default
    private boolean deleted = false;

    @Column(name = "like_count", nullable = false)
    @Builder.Default
    private int likeCount = 0;
}
