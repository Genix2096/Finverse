package com.finverse.security;

import com.finverse.config.AuthCookieProperties;
import com.finverse.config.JwtConfig;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.stereotype.Component;
import org.springframework.web.util.WebUtils;

import java.time.Duration;

/** The cookie that carries the login token. Scripts on the page cannot read it. */
@Component
@RequiredArgsConstructor
public class SessionCookie {

    /** Also used by frontend/middleware.ts. */
    public static final String NAME = "finverse_session";

    private final AuthCookieProperties props;
    private final JwtConfig            jwtConfig;

    public String read(HttpServletRequest request) {
        Cookie cookie = WebUtils.getCookie(request, NAME);
        return cookie == null || cookie.getValue().isBlank() ? null : cookie.getValue();
    }

    public void write(HttpServletResponse response, String token) {
        set(response, token, Duration.ofMillis(jwtConfig.getExpirationMs()));
    }

    public void clear(HttpServletResponse response) {
        set(response, "", Duration.ZERO);
    }

    private void set(HttpServletResponse response, String value, Duration maxAge) {
        ResponseCookie cookie = ResponseCookie.from(NAME, value)
            .httpOnly(true)
            .secure(props.isSecure())
            .sameSite("Lax")
            .path("/")
            .maxAge(maxAge)
            .build();
        response.addHeader(HttpHeaders.SET_COOKIE, cookie.toString());
    }
}
