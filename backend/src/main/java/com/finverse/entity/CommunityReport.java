package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(
    name = "community_reports",
    indexes = {
        @Index(name = "idx_comm_report_status",   columnList = "status"),
        @Index(name = "idx_comm_report_reporter", columnList = "reporter_id"),
        @Index(name = "idx_comm_report_post",     columnList = "post_id"),
        @Index(name = "idx_comm_report_reply",    columnList = "reply_id")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CommunityReport {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "reporter_id", nullable = false)
    private User reporter;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "post_id")
    private CommunityPost post;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "reply_id")
    private CommunityReply reply;

    @Enumerated(EnumType.STRING)
    @Column(name = "reason", nullable = false, length = 50)
    private Reason reason;

    @Column(name = "details", columnDefinition = "TEXT")
    private String details;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 20)
    @Builder.Default
    private Status status = Status.PENDING;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    // ── Enums ──────────────────────────────────────────────────────

    public enum Reason {
        SPAM,
        MISINFORMATION,
        HARASSMENT,
        OFF_TOPIC,
        FINANCIAL_SCAM,
        INAPPROPRIATE_CONTENT,
        OTHER
    }

    public enum Status {
        PENDING,
        REVIEWED,
        RESOLVED,
        DISMISSED
    }
}
