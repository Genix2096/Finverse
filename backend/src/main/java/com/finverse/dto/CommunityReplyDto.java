package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Data
@Builder
public class CommunityReplyDto {
    private UUID             id;
    private UUID             postId;
    private UUID             parentReplyId;
    private CommunityUserDto author;
    private String           content;
    private boolean          accepted;
    /** Deleted by its author, but still shown without its text because others have answered it. */
    private boolean          deleted;
    private int              likeCount;
    private boolean          likedByCurrentUser;
    private boolean          ownedByCurrentUser;
    private List<CommunityReplyDto> children;
    private LocalDateTime    createdAt;
    private LocalDateTime    updatedAt;
}
