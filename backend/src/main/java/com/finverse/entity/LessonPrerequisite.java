package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(
    name = "lesson_prerequisites",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_lesson_prerequisites_pair", columnNames = {"lesson_id", "required_lesson_id"})
    },
    indexes = {
        @Index(name = "idx_lesson_prerequisites_lesson_id",   columnList = "lesson_id"),
        @Index(name = "idx_lesson_prerequisites_required_id", columnList = "required_lesson_id")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LessonPrerequisite {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "lesson_id", nullable = false)
    private Lesson lesson;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "required_lesson_id", nullable = false)
    private Lesson requiredLesson;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;
}
