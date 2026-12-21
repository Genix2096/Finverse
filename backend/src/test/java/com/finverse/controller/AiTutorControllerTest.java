package com.finverse.controller;

import com.finverse.config.AiChatRateLimitProperties;
import com.finverse.dto.AiChatRequest;
import com.finverse.entity.User;
import com.finverse.exception.RateLimitExceededException;
import com.finverse.security.AiChatRateLimiter;
import com.finverse.service.AiTutorService;
import org.junit.jupiter.api.Test;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;

class AiTutorControllerTest {

    @Test
    void overTheLimit_theAiServiceIsNotCalled() {
        AiChatRateLimitProperties props = new AiChatRateLimitProperties();
        props.setMaxPerMinute(1);
        AiTutorService service = mock(AiTutorService.class);
        AiTutorController controller = new AiTutorController(service, new AiChatRateLimiter(props));
        User user = User.builder().email("user@example.com").build();
        user.setId(UUID.randomUUID());
        AiChatRequest request = new AiChatRequest("What is a SIP?", null);

        controller.chat(user, request);
        assertThatThrownBy(() -> controller.chat(user, request))
            .isInstanceOf(RateLimitExceededException.class);

        verify(service, times(1)).chat(request);
    }
}
