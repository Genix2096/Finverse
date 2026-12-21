package com.finverse.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/** Binds finverse.ai.chat-rate-limit.* from application.yml. */
@Getter
@Setter
@Configuration
@ConfigurationProperties(prefix = "finverse.ai.chat-rate-limit")
public class AiChatRateLimitProperties {

    private int maxPerMinute = 10;
    private int maxPerDay    = 100;
}
