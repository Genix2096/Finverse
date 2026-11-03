package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoadmapStatsDto {

    private int    totalNodes;
    private int    completedNodes;
    private int    remainingNodes;
    private int    progressPercentage;
    private int    estimatedHoursLeft;
    private int    estimatedMinutesLeft;
}
