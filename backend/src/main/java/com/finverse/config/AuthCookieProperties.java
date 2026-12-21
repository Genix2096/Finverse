package com.finverse.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/** Binds finverse.security.cookie.* from application.yml. */
@Getter
@Setter
@Configuration
@ConfigurationProperties(prefix = "finverse.security.cookie")
public class AuthCookieProperties {

    /** Send login cookies over HTTPS only. Browsers also accept them on http://localhost. */
    private boolean secure = true;
}
