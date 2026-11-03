package com.finverse.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.UUID;

@Data
public class BookmarkRequest {

    @NotNull(message = "Lesson ID is required")
    private UUID lessonId;
}
