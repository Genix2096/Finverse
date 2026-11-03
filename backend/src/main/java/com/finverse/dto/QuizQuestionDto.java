package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuizQuestionDto {
    private UUID id;
    private String questionText;
    private String difficulty;
    private int points;
    private int displayOrder;
    private List<QuizOptionDto> options;
    // explanation omitted — revealed only in result
}
