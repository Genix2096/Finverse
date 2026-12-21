package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.util.UUID;

@Data
public class CreateReplyRequest {

    @NotBlank(message = "Content is required")
    @Size(min = 2, max = 5_000, message = "Reply must be between {min} and {max} characters")
    private String content;

    /** Optional — null means top-level reply. */
    private UUID parentReplyId;
}
