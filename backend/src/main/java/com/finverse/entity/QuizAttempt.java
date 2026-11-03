package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(
    name = "quiz_attempts",
    indexes = {
        @Index(name = "idx_quiz_attempts_user_id",    columnList = "user_id"),
        @Index(name = "idx_quiz_attempts_lesson_id",  columnList = "lesson_id"),
        @Index(name = "idx_quiz_attempts_user_lesson",columnList = "user_id, lesson_id")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizAttempt {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "lesson_id", nullable = false)
    private Lesson lesson;

    @Column(name = "score", nullable = false)
    @Builder.Default
    private int score = 0;

    @Column(name = "max_score", nullable = false)
    @Builder.Default
    private int maxScore = 0;

    @Column(name = "correct_count", nullable = false)
    @Builder.Default
    private int correctCount = 0;

    @Column(name = "total_questions", nullable = false)
    @Builder.Default
    private int totalQuestions = 0;

    @Column(name = "xp_awarded", nullable = false)
    @Builder.Default
    private int xpAwarded = 0;

    @Column(name = "passed", nullable = false)
    @Builder.Default
    private boolean passed = false;

    @Column(name = "perfect_score", nullable = false)
    @Builder.Default
    private boolean perfectScore = false;

    @Column(name = "completed_at", nullable = false)
    @Builder.Default
    private LocalDateTime completedAt = LocalDateTime.now();

    @Column(name = "created_at", nullable = false, updatable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
}
