package com.finverse.dto;

import com.finverse.entity.Lesson.Difficulty;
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
public class LessonSummaryDto {

    private UUID         id;
    private String       slug;
    private String       title;
    private String       description;
    private Difficulty   difficulty;
    private int          estimatedReadingTime;
    private String       thumbnail;
    private String       categorySlug;
    private String       categoryName;
    private String       categoryColor;
    private String       categoryIcon;
    private LocalDateTime createdAt;
}
