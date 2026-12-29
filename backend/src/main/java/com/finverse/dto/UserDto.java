package com.finverse.dto;

import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.User.Role;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * The signed-in user's own account — never exposes the password hash.
 * The date of birth is left out on purpose; see {@code ProfileDto}.
 *
 * <pre>
 * {
 *   "id":        "uuid",
 *   "firstName": "Jane",
 *   "lastName":  "Doe",
 *   "email":     "jane@example.com",
 *   "xp":        0,
 *   "level":     1,
 *   "role":      "USER"
 * }
 * </pre>
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserDto {

    private UUID id;
    private String firstName;
    private String lastName;
    private String email;
    private String username;
    private int avatarId;
    private AvatarBackground avatarBg;
    private AvatarFrame selectedFrame;
    private int xp;
    private int level;
    private Role role;
    private LocalDateTime createdAt;
    private Boolean termsAccepted;
    private Boolean privacyAccepted;
    private java.time.Instant consentTimestamp;
    private String policyVersion;
}
