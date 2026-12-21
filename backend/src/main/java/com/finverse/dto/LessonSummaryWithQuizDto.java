package com.finverse.dto;

import com.finverse.entity.Lesson;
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

    /** Used by QuizQuestionRepository.findQuizSummaries. */
    public LessonSummaryWithQuizDto(
            String lessonSlug, String lessonTitle, Lesson.Difficulty difficulty,
            String categoryName, long questionCount) {
        this(lessonSlug, lessonTitle, difficulty.name(), categoryName, Math.toIntExact(questionCount));
    }
}
