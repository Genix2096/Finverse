package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(
    name = "user_badges",
    indexes = {
        @Index(name = "idx_user_badges_user_id",  columnList = "user_id"),
        @Index(name = "idx_user_badges_badge_id", columnList = "badge_id")
    },
    uniqueConstraints = @UniqueConstraint(
        name = "uq_user_badges_pair",
        columnNames = {"user_id", "badge_id"}
    )
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserBadge {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "badge_id", nullable = false)
    private Badge badge;

    /** 1 to 3 if the badge is at the top of the profile, otherwise null. */
    @Column(name = "pinned_position")
    private Integer pinnedPosition;

    @Column(name = "earned_at", nullable = false)
    @Builder.Default
    private LocalDateTime earnedAt = LocalDateTime.now();
}
