package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AchievementDto {
    private UUID id;
    private String code;
    private String name;
    private String description;
    private String icon;
    private int xpReward;
    private boolean unlocked;
    private LocalDateTime unlockedAt; // null if not unlocked
}
