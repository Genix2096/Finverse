package com.finverse.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import java.util.List;

@Configuration
@EnableConfigurationProperties(CorsConfig.CorsProperties.class)
public class CorsConfig {

    /**
     * Binds finverse.cors.* from application.yml.
     *
     * Using @ConfigurationProperties (not @Value) correctly handles:
     *  - YAML lists  (allowed-methods, allowed-headers)
     *  - Scalar strings that may be env-var resolved (allowed-origins)
     *  - Boolean values (allow-credentials)
     *
     * Spring Boot converts a scalar string for a List<String> binding
     * automatically via its ConversionService (comma-separated or single value).
     */
    @ConfigurationProperties(prefix = "finverse.cors")
    public static class CorsProperties {

        private List<String> allowedOrigins = List.of("http://localhost:3000");
        private List<String> allowedMethods = List.of("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS");
        private List<String> allowedHeaders = List.of("*");
        private boolean allowCredentials = true;

        public List<String> getAllowedOrigins()       { return allowedOrigins; }
        public void setAllowedOrigins(List<String> v) { this.allowedOrigins = v; }

        public List<String> getAllowedMethods()       { return allowedMethods; }
        public void setAllowedMethods(List<String> v) { this.allowedMethods = v; }

        public List<String> getAllowedHeaders()       { return allowedHeaders; }
        public void setAllowedHeaders(List<String> v) { this.allowedHeaders = v; }

        public boolean isAllowCredentials()           { return allowCredentials; }
        public void setAllowCredentials(boolean v)    { this.allowCredentials = v; }
    }

    @Bean
    public CorsConfigurationSource corsConfigurationSource(CorsProperties props) {
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowedOrigins(props.getAllowedOrigins());
        config.setAllowedMethods(props.getAllowedMethods());
        config.setAllowedHeaders(props.getAllowedHeaders());
        config.setAllowCredentials(props.isAllowCredentials());
        config.setMaxAge(3600L);

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return source;
    }
}
