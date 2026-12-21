package com.finverse.config;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.NullSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.boot.env.YamlPropertySourceLoader;
import org.springframework.core.io.ClassPathResource;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class JwtConfigTest {

    private static JwtConfig withSecret(String secret) {
        JwtConfig config = new JwtConfig();
        config.setSecret(secret);
        return config;
    }

    @ParameterizedTest
    @NullSource
    @ValueSource(strings = {
        "",
        "   ",
        "too-short",
        "finverse-super-secret-jwt-key-must-be-at-least-256-bits-long-change-in-production",
        "your-super-secret-key-minimum-256-bits-replace-in-production"
    })
    void rejectsMissingShortOrSampleSecrets(String secret) {
        assertThatThrownBy(() -> withSecret(secret).validateSecret())
            .isInstanceOf(IllegalStateException.class)
            .hasMessageContaining("JWT_SECRET");
    }

    @Test
    void acceptsALongPrivateSecret() {
        assertThatCode(() -> withSecret("0123456789abcdef0123456789abcdef").validateSecret())
            .doesNotThrowAnyException();
    }

    @Test
    void applicationYmlHasNoFallbackSecret() throws Exception {
        var yml = new YamlPropertySourceLoader()
            .load("application", new ClassPathResource("application.yml")).getFirst();
        assertThat(yml.getProperty("finverse.jwt.secret")).hasToString("${JWT_SECRET:}");
    }
}
