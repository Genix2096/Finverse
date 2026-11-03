package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO returned by POST /auth/register and POST /auth/login.
 *
 * <pre>
 * {
 *   "token": "eyJ...",
 *   "user": { ... }
 * }
 * </pre>
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AuthResponse {

    /** JWT access token to be included as Bearer in subsequent requests. */
    private String token;

    /** Authenticated user's public profile. */
    private UserDto user;
}
