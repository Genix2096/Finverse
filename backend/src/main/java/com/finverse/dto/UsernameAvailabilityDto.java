package com.finverse.dto;

/** GET /users/me/username-availability */
public record UsernameAvailabilityDto(Status status, String message) {

    public enum Status {
        AVAILABLE,
        TAKEN,
        INVALID
    }
}
