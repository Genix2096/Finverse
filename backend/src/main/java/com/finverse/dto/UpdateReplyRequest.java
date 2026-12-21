package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class UpdateReplyRequest {

    @NotBlank(message = "Content is required")
    @Size(min = 2, max = 5_000, message = "Reply must be between {min} and {max} characters")
    private String content;
}
