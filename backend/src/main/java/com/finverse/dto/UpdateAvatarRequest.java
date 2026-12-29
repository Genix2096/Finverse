package com.finverse.dto;

import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/** PUT /users/me/avatar */
@Data
public class UpdateAvatarRequest {

    @NotNull(message = "Avatar is required")
    @Min(value = 1, message = "Avatar must be between 1 and 10")
    @Max(value = 10, message = "Avatar must be between 1 and 10")
    private Integer avatarId;

    @NotNull(message = "Background colour is required")
    private AvatarBackground avatarBg;

    /** Null for no frame. */
    private AvatarFrame selectedFrame;
}
