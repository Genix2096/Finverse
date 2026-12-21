package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.UUID;

/** Full post detail including related lesson info. */
@Data
@Builder
public class CommunityPostDetailDto {
    private UUID                id;
    private String              title;
    private String              slug;
    private String              content;
    private CommunityUserDto    author;
    private CommunityCategoryDto category;
    private String              relatedLessonId;
    private String              relatedLessonTitle;
    private String              relatedLessonSlug;
    private String              relatedLessonCategorySlug;
    private String              relatedLessonDescription;
    private boolean             solved;
    private boolean             pinned;
    private boolean             locked;
    private int                 viewCount;
    private int                 likeCount;
    private int                 replyCount;
    private boolean             likedByCurrentUser;
    private boolean             bookmarkedByCurrentUser;
    private boolean             ownedByCurrentUser;
    private LocalDateTime       createdAt;
    private LocalDateTime       updatedAt;
}
