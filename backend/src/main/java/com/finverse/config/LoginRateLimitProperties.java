package com.finverse.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

import java.time.Duration;

/** Binds finverse.security.login-rate-limit.* from application.yml. */
@Getter
@Setter
@Configuration
@ConfigurationProperties(prefix = "finverse.security.login-rate-limit")
public class LoginRateLimitProperties {

    private int      maxFailuresPerAccount = 10;
    private int      maxFailuresPerIp      = 30;
    private Duration window                = Duration.ofMinutes(15);
}
