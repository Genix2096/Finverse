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

    @Test
    void community_limitsPostsAndReplies() {
        CreatePostRequest post = new CreatePostRequest();
        UpdatePostRequest postEdit = new UpdatePostRequest();
        CreateReplyRequest reply = new CreateReplyRequest();
        UpdateReplyRequest replyEdit = new UpdateReplyRequest();

        post.setContent("x".repeat(10_000));
        postEdit.setContent("x".repeat(10_000));
        reply.setContent("x".repeat(5_000));
        replyEdit.setContent("x".repeat(5_000));
        for (Object request : List.of(post, postEdit, reply, replyEdit)) {
            assertThat(validator.validateProperty(request, "content")).isEmpty();
        }

        post.setContent("x".repeat(10_001));
        postEdit.setContent("x".repeat(10_001));
        reply.setContent("x".repeat(5_001));
        replyEdit.setContent("x".repeat(5_001));
        for (Object request : List.of(post, postEdit, reply, replyEdit)) {
            assertThat(validator.validateProperty(request, "content")).hasSize(1);
        }
    }

    private static AiChatRequest chatWithHistory(int length) {
        return new AiChatRequest("Hi", List.of(new MessageDto("assistant", "x".repeat(length))));
    }
}
