package com.finverse.service;

import com.finverse.config.JwtConfig;
import com.finverse.entity.User;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.MalformedJwtException;
import io.jsonwebtoken.security.SignatureException;
import org.junit.jupiter.api.Test;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class JwtServiceTest {

    private final User       user = User.builder().email("user@example.com").build();
    private final JwtService jwt  = new JwtService(config());

    private static JwtConfig config() {
        JwtConfig config = new JwtConfig();
        config.setSecret("only-for-this-test-".repeat(3));
        config.setExpirationMs(60_000);
        return config;
    }

    @Test
    void ourOwnTokens_areAccepted() {
        String token = jwt.generateAccessToken(user, UUID.randomUUID());
        assertThat(jwt.isTokenValid(token, user)).isTrue();
    }

    /** CVE-2026-142242: unpacking a small encrypted token can use up the server's memory. */
    @Test
    void encryptedTokens_areRefusedBeforeTheLibraryReadsThem() {
        String encrypted = Jwts.builder().subject("user@example.com").compressWith(Jwts.ZIP.DEF)
            .encryptWith(Jwts.ENC.A256GCM.key().build(), Jwts.ENC.A256GCM).compact();

        assertThatThrownBy(() -> jwt.extractUsername(encrypted))
            .isInstanceOf(MalformedJwtException.class).hasMessage("Not a signed token");
    }

    @Test
    void aCompressedTokenSignedBySomeoneElse_isRefusedForItsSignature() {
        String foreign = Jwts.builder().subject("user@example.com").compressWith(Jwts.ZIP.DEF)
            .signWith(Jwts.SIG.HS256.key().build()).compact();

        assertThatThrownBy(() -> jwt.extractUsername(foreign)).isInstanceOf(SignatureException.class);
    }
}
