package com.finverse.dto;

import com.finverse.entity.User.Role;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Public user profile DTO — never exposes password hash.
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
    private int xp;
    private int level;
    private Role role;
    private LocalDateTime createdAt;
    private Boolean termsAccepted;
    private Boolean privacyAccepted;
    private java.time.Instant consentTimestamp;
    private String policyVersion;
}
