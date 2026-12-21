package com.finverse.security;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/**
 * Finds the visitor's IP address. Requests arrive through the website, so the
 * connection itself comes from the website's server. The address the website
 * reports is trusted only if it also sends the shared secret.
 */
@Component
public class ClientIpResolver {

    static final String IP_HEADER     = "X-Client-IP";
    static final String SECRET_HEADER = "X-Proxy-Secret";

    private final byte[] secret;

    public ClientIpResolver(@Value("${finverse.security.proxy-secret:}") String secret) {
        this.secret = secret.trim().getBytes(StandardCharsets.UTF_8);
    }

    public String resolve(HttpServletRequest request) {
        String ip   = request.getHeader(IP_HEADER);
        String sent = request.getHeader(SECRET_HEADER);
        boolean trusted = secret.length > 0 && sent != null
            && MessageDigest.isEqual(secret, sent.getBytes(StandardCharsets.UTF_8));
        return trusted && ip != null && !ip.isBlank() ? ip.trim() : request.getRemoteAddr();
    }
}
