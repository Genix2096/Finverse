package com.finverse.dto;

import lombok.*;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

/** Today's adaptive daily learning plan for a user. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentDailyPlanDto {

    private UUID                       id;
    private LocalDate                  planDate;
    private List<AgentDailyPlanItemDto> items;
    private int                        totalMinutes;
    private int                        budgetMinutes;
    private int                        completedMinutes;
    private double                     progressPercent;
}
