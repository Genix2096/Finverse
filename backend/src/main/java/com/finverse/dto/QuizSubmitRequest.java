package com.finverse.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizSubmitRequest {

    @NotBlank(message = "Lesson slug is required")
    private String lessonSlug;

    @NotEmpty(message = "At least one answer is required")
    @Valid
    private List<QuizAnswerDto> answers;
}
