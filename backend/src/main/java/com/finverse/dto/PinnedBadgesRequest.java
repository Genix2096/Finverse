package com.finverse.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.util.List;
import java.util.UUID;

/** PUT /users/me/pinned-badges. Replaces all pins; an empty list removes them. */
@Data
public class PinnedBadgesRequest {

    public static final int MAX_PINS = 3;

    /** In the order in which they are shown. */
    @NotNull(message = "Badges are required")
    @Size(max = MAX_PINS, message = "You can pin up to 3 badges")
    private List<@NotNull(message = "Badge is required") UUID> badgeIds;
}
