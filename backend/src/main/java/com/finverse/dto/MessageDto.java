package com.finverse.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class MessageDto {

    /** Room for a long AI reply; the frontend shortens anything above this. */
    public static final int MAX_CONTENT_LENGTH = 8000;

    /** Either "user" or "assistant". */
    @NotBlank
    @Pattern(regexp = "^(user|assistant)$", message = "Role must be 'user' or 'assistant'")
    private String role;

    @NotBlank
    @Size(max = MAX_CONTENT_LENGTH, message = "Earlier messages must not exceed {max} characters")
    private String content;
}
