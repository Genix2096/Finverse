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
public class BadgeDto {
    private UUID id;
    private String code;
    private String name;
    private String description;
    private String icon;
    private String color;
    private LocalDateTime earnedAt; // null if not yet earned
    private boolean earned;
    /** 1 to 3 if pinned to the top of the profile; only filled in on the profile page. */
    private Integer pinnedPosition;
}
