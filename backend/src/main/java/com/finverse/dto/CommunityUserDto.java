package com.finverse.dto;

import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import lombok.Builder;
import lombok.Data;

/**
 * Everything the forum shows about the author of a post or reply. Forum pages
 * are public, so nothing private may be added here: no id, real name, email,
 * date of birth or XP.
 */
@Data
@Builder
public class CommunityUserDto {

    private String           username;
    /** Null for a deleted account. */
    private Integer          avatarId;
    private AvatarBackground avatarBg;
    private AvatarFrame      selectedFrame;
    private int              level;
}
