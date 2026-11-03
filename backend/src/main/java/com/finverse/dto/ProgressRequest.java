package com.finverse.dto;

import jakarta.validation.constraints.*;
import lombok.Data;

import java.util.UUID;

@Data
public class ProgressRequest {

    @NotNull(message = "Lesson ID is required")
    private UUID lessonId;

    @Min(value = 0, message = "Progress must be 0 or greater")
    @Max(value = 100, message = "Progress must be 100 or less")
    private int progressPercentage;

    private boolean completed;

    @Min(value = 0, message = "Last read position must be non-negative")
    private int lastReadPosition;
}
