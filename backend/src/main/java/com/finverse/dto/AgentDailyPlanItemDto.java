package com.finverse.dto;

import lombok.*;

/** One item in today's adaptive daily learning plan. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentDailyPlanItemDto {

    /** REVIEW | LEARN | QUIZ | READ */
    private String itemType;
    private String title;
    private String description;
    private String reason;
    private String priority;
    private String targetSlug;
    private String targetUrl;
    private int    estimatedMinutes;
    /** Whether the user has completed this item today. */
    private boolean completed;
    /** Icon emoji for the item type. */
    private String icon;
}
