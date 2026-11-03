package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LessonSummaryWithQuizDto {
    private String lessonSlug;
    private String lessonTitle;
    private String difficulty;
    private String categoryName;
    private int questionCount;
}
