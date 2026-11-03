package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class UpdateReplyRequest {

    @NotBlank(message = "Content is required")
    @Size(min = 2, message = "Reply must be at least 2 characters")
    private String content;
}
