package com.finverse.security;

import com.finverse.entity.User;
import com.finverse.service.JwtService;
import com.finverse.service.SessionService;
import io.jsonwebtoken.JwtException;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Slf4j
@Component
@RequiredArgsConstructor
public class JwtAuthFilter extends OncePerRequestFilter {

    private final JwtService           jwtService;
    private final SessionService       sessionService;
    private final SessionCookie        sessionCookie;
    private final UserDetailsService   userDetailsService;
    private final SecurityErrorHandler securityErrorHandler;

    @Override
    protected void doFilterInternal(
        @NonNull HttpServletRequest request,
        @NonNull HttpServletResponse response,
        @NonNull FilterChain filterChain
    ) throws ServletException, IOException {

        final String token = sessionCookie.read(request);

        if (token != null && SecurityContextHolder.getContext().getAuthentication() == null) {
            User user;
            try {
                user = findSignedInUser(token);
            } catch (RuntimeException ex) {
                // Not the login's fault, so keep the cookie and report a server error
                securityErrorHandler.handleUnexpected(request, response, ex);
                return;
            }

            if (user != null) {
                UsernamePasswordAuthenticationToken authToken =
                    new UsernamePasswordAuthenticationToken(user, null, user.getAuthorities());
                authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                SecurityContextHolder.getContext().setAuthentication(authToken);
            } else {
                // Scripts cannot remove this cookie, so a login that ended must be cleared here
                sessionCookie.clear(response);
            }
        }

        filterChain.doFilter(request, response);
    }

    /** @return the user, or null if the token is invalid, expired or logged out */
    private User findSignedInUser(String token) {
        try {
            User user = (User) userDetailsService.loadUserByUsername(jwtService.extractUsername(token));
            // Only logging in brings back an account that is being deleted
            return !user.isDeletionRequested()
                && jwtService.isTokenValid(token, user) && sessionService.isActive(token, user) ? user : null;
        } catch (JwtException | IllegalArgumentException | UsernameNotFoundException ex) {
            log.debug("Login token rejected: {}", ex.getMessage());
            return null;
        }
    }
}
