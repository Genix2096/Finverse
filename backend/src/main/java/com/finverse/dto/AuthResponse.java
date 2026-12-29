package com.finverse.dto;

import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

/**
 * Response DTO returned by POST /auth/register and POST /auth/login.
 *
 * <pre>
 * {
 *   "user": { ... },
 *   "accountRestored": false
 * }
 * </pre>
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AuthResponse {

    /** Login token. Sent only as an HttpOnly cookie, never in the response body. */
    @JsonIgnore
    @ToString.Exclude
    private String token;

    /** Authenticated user's public profile. */
    private UserDto user;

    /** Whether this login brought back an account that was going to be deleted. */
    private boolean accountRestored;
}
