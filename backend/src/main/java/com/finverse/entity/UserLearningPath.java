package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(
    name = "user_learning_paths",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_user_learning_paths_user_path", columnNames = {"user_id", "learning_path_id"})
    },
    indexes = {
        @Index(name = "idx_ulp_user_id",   columnList = "user_id"),
        @Index(name = "idx_ulp_path_id",   columnList = "learning_path_id"),
        @Index(name = "idx_ulp_user_path", columnList = "user_id, learning_path_id")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserLearningPath extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "learning_path_id", nullable = false)
    private LearningPath learningPath;

    @Column(name = "started_at", nullable = false)
    @Builder.Default
    private LocalDateTime startedAt = LocalDateTime.now();

    @Column(name = "completed_at")
    private LocalDateTime completedAt;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "current_lesson_id")
    private Lesson currentLesson;

    @Column(name = "progress_percentage", nullable = false)
    @Builder.Default
    private int progressPercentage = 0;
}
