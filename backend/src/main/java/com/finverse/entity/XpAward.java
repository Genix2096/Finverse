package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

/** A community XP award that may only be given once per type, source and actor. */
@Entity
@Table(
    name = "xp_awards",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_xp_awards_once", columnNames = {"award_type", "source_id", "actor_id"})
    }
)
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class XpAward {

    @Id
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @Enumerated(EnumType.STRING)
    @Column(name = "award_type", nullable = false, length = 30)
    private Type type;

    /** The post or reply that was liked or accepted. */
    @Column(name = "source_id", nullable = false)
    private UUID sourceId;

    /** The user who liked or accepted it. */
    @Column(name = "actor_id", nullable = false)
    private UUID actorId;

    @Column(name = "recipient_id", nullable = false)
    private UUID recipientId;

    @Column(name = "xp", nullable = false)
    private int xp;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    public enum Type {
        REPLY_ACCEPTED,
        POST_LIKED,
        REPLY_LIKED
    }
}
