package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class CommunityStatsDto {
    private long totalPosts;
    private long totalReplies;
    private long solvedPosts;
    private long totalMembers;
}
