package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RecommendationDto {

    private LessonSummaryDto  nextLesson;
    private String            pathTitle;
    private String            pathSlug;
    private int               estimatedStudyMinutes;
    private int               progressPercentage;
    private int               completedNodes;
    private int               totalNodes;
}
