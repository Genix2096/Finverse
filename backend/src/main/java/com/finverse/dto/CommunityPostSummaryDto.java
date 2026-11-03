package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.UUID;

/** Lightweight DTO for feed cards and list views. */
@Data
@Builder
public class CommunityPostSummaryDto {
    private UUID                id;
    private String              title;
    private String              slug;
    private String              contentPreview;
    private CommunityUserDto    author;
    private CommunityCategoryDto category;
    private String              relatedLessonTitle;
    private String              relatedLessonSlug;
    private boolean             solved;
    private boolean             pinned;
    private boolean             locked;
    private int                 viewCount;
    private int                 likeCount;
    private int                 replyCount;
    private boolean             likedByCurrentUser;
    private boolean             bookmarkedByCurrentUser;
    private LocalDateTime       createdAt;
    private LocalDateTime       updatedAt;
}
