package com.finverse.dto;

import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/**
 * The signed-in user's own profile. The only response that contains the date
 * of birth; never return it to anyone else.
 */
@Data
@Builder
public class ProfileDto {

    private String           firstName;
    private String           lastName;
    private String           username;
    /** Null if the username may be changed now. */
    private Instant          usernameChangeAllowedAt;
    private LocalDate        dateOfBirth;
    private LocalDateTime    memberSince;

    private int              avatarId;
    private AvatarBackground avatarBg;
    private AvatarFrame      selectedFrame;
    /** Every frame, including the locked ones. */
    private List<Frame>      frames;

    private XpSummaryDto     xp;
    private StreakDto        streak;

    public record Frame(AvatarFrame key, String name, String requirement, boolean unlocked) {}
}
