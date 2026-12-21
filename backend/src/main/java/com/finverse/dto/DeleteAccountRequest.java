package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/** POST /users/me/delete */
@Data
public class DeleteAccountRequest {

    @NotBlank(message = "Password is required")
    private String password;
}
