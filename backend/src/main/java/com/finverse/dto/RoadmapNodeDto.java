package com.finverse.dto;

import com.finverse.entity.Lesson.Difficulty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoadmapNodeDto {

    private UUID        id;
    private int         displayOrder;
    private String      nodeTitle;
    private String      nodeDescription;
    private boolean     required;
    private int         estimatedCompletionTime;

    // Lesson details
    private UUID        lessonId;
    private String      lessonSlug;
    private String      lessonTitle;
    private Difficulty  difficulty;
    private String      categorySlug;
    private String      categoryName;
    private String      categoryColor;
    private String      categoryIcon;

    // Computed by RoadmapService
    private NodeState   state;

    public enum NodeState {
        COMPLETED,
        CURRENT,
        RECOMMENDED,
        UNLOCKED,
        LOCKED
    }
}
