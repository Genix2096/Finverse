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
public class LessonDetailDto {

    private UUID         id;
    private String       slug;
    private String       title;
    private String       description;
    private String       markdownContent;
    private Difficulty   difficulty;
    private int          estimatedReadingTime;
    private String       thumbnail;
    private String       categorySlug;
    private String       categoryName;
    private String       categoryColor;
    private String       categoryIcon;
    private LocalDateTime createdAt;

    /** Lightweight reference to the previous lesson in this category. */
    private LessonNavDto previousLesson;

    /** Lightweight reference to the next lesson in this category. */
    private LessonNavDto nextLesson;

    /** Whether the signed-in user has bookmarked this lesson. Always false for guests. */
    private boolean bookmarked;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class LessonNavDto {
        private String slug;
        private String title;
    }
}
