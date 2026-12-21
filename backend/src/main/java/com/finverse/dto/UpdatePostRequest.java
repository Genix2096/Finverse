package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class UpdatePostRequest {

    @NotBlank(message = "Title is required")
    @Size(min = 5, max = 300, message = "Title must be between 5 and 300 characters")
    private String title;

    @NotBlank(message = "Content is required")
    @Size(min = 10, max = 10_000, message = "Content must be between {min} and {max} characters")
    private String content;
}
