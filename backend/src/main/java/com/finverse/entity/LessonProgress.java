package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(
    name = "lesson_progress",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_lesson_progress_user_lesson", columnNames = {"user_id", "lesson_id"})
    },
    indexes = {
        @Index(name = "idx_lesson_progress_user_id",   columnList = "user_id"),
        @Index(name = "idx_lesson_progress_lesson_id", columnList = "lesson_id"),
        @Index(name = "idx_lesson_progress_completed", columnList = "completed")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LessonProgress extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "lesson_id", nullable = false)
    private Lesson lesson;

    @Column(name = "progress_percentage", nullable = false)
    @Builder.Default
    private int progressPercentage = 0;

    @Column(name = "completed", nullable = false)
    @Builder.Default
    private boolean completed = false;

    @Column(name = "last_read_position", nullable = false)
    @Builder.Default
    private int lastReadPosition = 0;

    @Column(name = "last_opened", nullable = false)
    @Builder.Default
    private LocalDateTime lastOpened = LocalDateTime.now();
}
