package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizDto {
    private String lessonSlug;
    private String lessonTitle;
    private int totalQuestions;
    private int totalPoints;
    private List<QuizQuestionDto> questions;
}
