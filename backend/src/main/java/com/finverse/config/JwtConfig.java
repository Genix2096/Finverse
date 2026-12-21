package com.finverse.config;

import jakarta.annotation.PostConstruct;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

import java.nio.charset.StandardCharsets;
import java.util.Set;

@Configuration
@ConfigurationProperties(prefix = "finverse.jwt")
public class JwtConfig {

    private static final int MIN_SECRET_BYTES = 32; // HS256 needs 256 bits

    /** Sample values published in this repository, so never safe to sign with. */
    private static final Set<String> SAMPLE_SECRETS = Set.of(
        "finverse-super-secret-jwt-key-must-be-at-least-256-bits-long-change-in-production",
        "your-super-secret-key-minimum-256-bits-replace-in-production"
    );

    private String secret;
    private long expirationMs;
    private long refreshExpirationMs;

    /** Stops the application from starting without a usable signing secret. */
    @PostConstruct
    void validateSecret() {
        if (secret == null || secret.isBlank()) {
            throw new IllegalStateException("JWT_SECRET is not set.");
        }
        if (SAMPLE_SECRETS.contains(secret.trim())) {
            throw new IllegalStateException("JWT_SECRET is a sample value. Generate a new random secret.");
        }
        if (secret.getBytes(StandardCharsets.UTF_8).length < MIN_SECRET_BYTES) {
            throw new IllegalStateException(
                "JWT_SECRET is too short. Use at least " + MIN_SECRET_BYTES + " characters.");
        }
    }

    public String getSecret() {
        return secret;
    }

    public void setSecret(String secret) {
        this.secret = secret;
    }

    public long getExpirationMs() {
        return expirationMs;
    }

    public void setExpirationMs(long expirationMs) {
        this.expirationMs = expirationMs;
    }

    public long getRefreshExpirationMs() {
        return refreshExpirationMs;
    }

    public void setRefreshExpirationMs(long refreshExpirationMs) {
        this.refreshExpirationMs = refreshExpirationMs;
    }
}
