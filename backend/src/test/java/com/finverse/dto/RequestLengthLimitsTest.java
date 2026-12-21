package com.finverse.dto;

import jakarta.validation.Validation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class RequestLengthLimitsTest {

    private final Validator validator = Validation.buildDefaultValidatorFactory().getValidator();

    @Test
    void aiChat_limitsEarlierMessages() {
        assertThat(validator.validate(chatWithHistory(8000))).isEmpty();
        assertThat(validator.validate(chatWithHistory(8001)))
            .singleElement()
            .satisfies(v -> assertThat(v.getMessage())
                .isEqualTo("Earlier messages must not exceed 8000 characters"));
    }

    private static AiChatRequest chatWithHistory(int length) {
        return new AiChatRequest("Hi", List.of(new MessageDto("assistant", "x".repeat(length))));
    }
}
