package com.finverse.entity;

import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(
    name = "roadmap_nodes",
    indexes = {
        @Index(name = "idx_roadmap_nodes_path_id",   columnList = "learning_path_id"),
        @Index(name = "idx_roadmap_nodes_lesson_id", columnList = "lesson_id"),
        @Index(name = "idx_roadmap_nodes_order",     columnList = "learning_path_id, display_order")
    }
)
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoadmapNode {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "learning_path_id", nullable = false)
    private LearningPath learningPath;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "lesson_id", nullable = false)
    private Lesson lesson;

    @Column(name = "display_order", nullable = false)
    @Builder.Default
    private int displayOrder = 0;

    @Column(name = "node_title", length = 200)
    private String nodeTitle;

    @Column(name = "node_description", columnDefinition = "TEXT")
    private String nodeDescription;

    @Column(name = "estimated_completion_time", nullable = false)
    @Builder.Default
    private int estimatedCompletionTime = 5;

    @Column(name = "required", nullable = false)
    @Builder.Default
    private boolean required = true;

    @CreatedDate
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;
}
