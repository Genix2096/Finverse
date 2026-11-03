package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserLearningPathDto {

    private UUID            id;
    private LearningPathDto learningPath;
    private LocalDateTime   startedAt;
    private LocalDateTime   completedAt;
    private String          currentLessonSlug;
    private String          currentLessonTitle;
    private int             progressPercentage;
    private boolean         completed;
}
