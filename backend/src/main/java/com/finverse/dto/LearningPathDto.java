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
public class LearningPathDto {

    private UUID   id;
    private String title;
    private String slug;
    private String description;
    private String icon;
    private String color;
    private int    nodeCount;
    private int    estimatedTotalMinutes;
}
