package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class XpSummaryDto {
    private int totalXp;
    private int level;
    private int xpForCurrentLevel;
    private int xpForNextLevel;
    private int xpProgressInLevel;
    private int xpNeededForNextLevel;
    private double progressPercent;
    private String levelTitle;
}
