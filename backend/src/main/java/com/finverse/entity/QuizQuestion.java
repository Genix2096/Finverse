package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(
    name = "quiz_questions",
    indexes = {
        @Index(name = "idx_quiz_questions_lesson_id",  columnList = "lesson_id"),
        @Index(name = "idx_quiz_questions_difficulty", columnList = "difficulty"),
        @Index(name = "idx_quiz_questions_order",      columnList = "lesson_id, display_order")
    }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizQuestion extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "lesson_id", nullable = false)
    private Lesson lesson;

    @Column(name = "question_text", nullable = false, columnDefinition = "TEXT")
    private String questionText;

    @Column(name = "explanation", columnDefinition = "TEXT")
    private String explanation;

    @Enumerated(EnumType.STRING)
    @Column(name = "difficulty", nullable = false, length = 20)
    @Builder.Default
    private Lesson.Difficulty difficulty = Lesson.Difficulty.BEGINNER;

    @Column(name = "points", nullable = false)
    @Builder.Default
    private int points = 10;

    @Column(name = "display_order", nullable = false)
    @Builder.Default
    private int displayOrder = 0;
}
