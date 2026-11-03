package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizResultItemDto {
    private UUID questionId;
    private String questionText;
    private String explanation;
    private UUID selectedOptionId;
    private String selectedOptionText;
    private UUID correctOptionId;
    private String correctOptionText;
    private boolean correct;
    private int points;
}
