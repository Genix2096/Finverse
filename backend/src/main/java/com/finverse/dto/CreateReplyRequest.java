package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.util.UUID;

@Data
public class CreateReplyRequest {

    @NotBlank(message = "Content is required")
    @Size(min = 2, message = "Reply must be at least 2 characters")
    private String content;

    /** Optional — null means top-level reply. */
    private UUID parentReplyId;
}
