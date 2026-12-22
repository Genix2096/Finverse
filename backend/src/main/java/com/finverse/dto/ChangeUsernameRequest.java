package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/** PUT /users/me/username. The rules are in UsernameService. */
@Data
public class ChangeUsernameRequest {

    @NotBlank(message = "Username is required")
    private String username;
}
