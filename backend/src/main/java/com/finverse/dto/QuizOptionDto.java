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
public class QuizOptionDto {
    private UUID id;
    private String optionText;
    private int displayOrder;
    // is_correct intentionally omitted — only revealed in results
}
