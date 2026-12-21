package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.util.UUID;

@Data
public class CreatePostRequest {

    @NotBlank(message = "Title is required")
    @Size(min = 5, max = 300, message = "Title must be between 5 and 300 characters")
    private String title;

    @NotNull(message = "Category is required")
    private UUID categoryId;

    @NotBlank(message = "Content is required")
    @Size(min = 10, max = 10_000, message = "Content must be between {min} and {max} characters")
    private String content;

    /** Optional — link to an existing lesson. */
    private UUID lessonId;
}
