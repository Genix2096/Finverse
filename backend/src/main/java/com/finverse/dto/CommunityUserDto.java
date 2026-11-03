package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.util.UUID;

/**
 * Safe public user info for community display.
 * Never exposes email, JWT, or internal identifiers.
 */
@Data
@Builder
public class CommunityUserDto {
    private UUID   id;
    private String firstName;
    private String displayName;
    private int    level;
    private int    xp;
    private long   postCount;
}
