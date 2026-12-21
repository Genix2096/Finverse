package com.finverse.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/** Binds finverse.ai.rate-limit.* from application.yml. */
@Getter
@Setter
@Configuration
@ConfigurationProperties(prefix = "finverse.ai.rate-limit")
public class AiRateLimitProperties {

    private int maxPerMinute = 10;
    private int maxPerDay    = 100;
}
