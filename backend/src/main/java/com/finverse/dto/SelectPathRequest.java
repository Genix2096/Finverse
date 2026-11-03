package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SelectPathRequest {

    @NotBlank(message = "Path slug is required")
    private String pathSlug;
}
