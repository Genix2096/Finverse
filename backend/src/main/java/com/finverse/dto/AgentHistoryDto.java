package com.finverse.dto;

import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

/** Historical agent recommendation entry (completed, dismissed, expired). */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentHistoryDto {
    private UUID          id;
    private String        recommendationType;
    private String        status;
    private String        title;
    private String        description;
    private String        reason;
    private double        priorityScore;
    private LocalDateTime createdAt;
    private LocalDateTime actedAt;
    private LocalDateTime expiresAt;
}
