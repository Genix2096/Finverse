package com.finverse.config;

import com.finverse.security.JwtAuthFilter;
import com.finverse.security.SecurityErrorHandler;
import jakarta.servlet.DispatcherType;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.CorsConfigurationSource;

@Configuration
@EnableWebSecurity
@EnableMethodSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthFilter             jwtAuthFilter;
    private final SecurityErrorHandler      securityErrorHandler;
    private final UserDetailsService         userDetailsService;
    private final CorsConfigurationSource    corsConfigurationSource;

    /**
     * Publicly accessible endpoints — no authentication required.
     */
    private static final String[] PUBLIC_POST = {
        "/auth/register",
        "/auth/login",
    };

    private static final String[] PUBLIC_GET = {
        "/health",
        "/actuator/health",
        "/actuator/info",
        "/categories/**",
        "/lessons/**",
        "/learning-paths",
        "/learning-paths/**",
        "/roadmap",
        "/quizzes",
        "/quizzes/**",
        "/dictionary",
        "/dictionary/**",
        // Community — public browsing (create/like/bookmark/report still require auth)
        "/community/categories",
        "/community/posts",
        "/community/posts/**",
        "/community/stats",
        "/community/users/**",
        // News — public reading and searching (bookmarks/AI analysis require auth)
        "/news",
        "/news/featured",
        "/news/search",
        "/news/markets",
        "/news/category/**",
        "/news/related/**",
        "/news/*",
    };

    /** Public only while the API documentation is turned on. */
    private static final String[] API_DOCS = {
        "/v3/api-docs/**",
        "/swagger-ui/**",
        "/swagger-ui.html",
    };

    @Bean
    public SecurityFilterChain securityFilterChain(
        HttpSecurity http,
        @Value("${springdoc.api-docs.enabled:false}") boolean apiDocsEnabled
    ) throws Exception {
        return http
            // Off on purpose: see ADR 006 in docs/ARCHITECTURE.md. Turn it on if logins move to cookies.
            .csrf(AbstractHttpConfigurer::disable)
            .cors(cors -> cors.configurationSource(corsConfigurationSource))
            .authorizeHttpRequests(auth -> auth
                // Let the container's error page through, so a server error is not reported as 401
                .dispatcherTypeMatchers(DispatcherType.ERROR).permitAll()
                .requestMatchers(HttpMethod.POST, PUBLIC_POST).permitAll()
                .requestMatchers(HttpMethod.GET,  PUBLIC_GET).permitAll()
                .requestMatchers(HttpMethod.GET,  apiDocsEnabled ? API_DOCS : new String[0]).permitAll()
                .anyRequest().authenticated()
            )
            .exceptionHandling(errors -> errors
                .authenticationEntryPoint(securityErrorHandler)
                .accessDeniedHandler(securityErrorHandler)
            )
            .sessionManagement(session ->
                session.sessionCreationPolicy(SessionCreationPolicy.STATELESS)
            )
            .authenticationProvider(authenticationProvider())
            .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class)
            .build();
    }

    @Bean
    public AuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider(userDetailsService);
        provider.setPasswordEncoder(passwordEncoder());
        return provider;
    }

    @Bean
    public AuthenticationManager authenticationManager(
        AuthenticationConfiguration config
    ) throws Exception {
        return config.getAuthenticationManager();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
