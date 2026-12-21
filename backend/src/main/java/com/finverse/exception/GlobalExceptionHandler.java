package com.finverse.exception;

import com.finverse.dto.ApiResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.AuthenticationTrustResolverImpl;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.csrf.CsrfException;
import org.springframework.validation.FieldError;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.method.annotation.HandlerMethodValidationException;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;

import java.util.stream.Collectors;

@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    // ─── Domain exceptions ────────────────────────────────────────

    @ExceptionHandler(FinVerseException.class)
    public ResponseEntity<ApiResponse<Void>> handleFinVerseException(FinVerseException ex) {
        log.warn("Domain exception [{}]: {}", ex.getStatus(), ex.getMessage());
        return ResponseEntity
            .status(ex.getStatus())
            .body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(RateLimitExceededException.class)
    public ResponseEntity<ApiResponse<Void>> handleRateLimit(RateLimitExceededException ex) {
        return ResponseEntity
            .status(ex.getStatus())
            .header(HttpHeaders.RETRY_AFTER, String.valueOf(ex.getRetryAfterSeconds()))
            .body(ApiResponse.error(ex.getMessage()));
    }

    // ─── Validation ────────────────────────────────────────────────

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiResponse<Void>> handleValidation(
        MethodArgumentNotValidException ex
    ) {
        String message = ex.getBindingResult().getAllErrors().stream()
            .map(err -> {
                if (err instanceof FieldError fe) {
                    return fe.getField() + ": " + fe.getDefaultMessage();
                }
                return err.getDefaultMessage();
            })
            .collect(Collectors.joining(", "));

        return ResponseEntity
            .status(HttpStatus.BAD_REQUEST)
            .body(ApiResponse.error(message));
    }

    /** A query or path parameter breaks a rule, such as a negative page number. */
    @ExceptionHandler(HandlerMethodValidationException.class)
    public ResponseEntity<ApiResponse<Void>> handleParameterValidation(HandlerMethodValidationException ex) {
        String message = ex.getParameterValidationResults().stream()
            .flatMap(result -> result.getResolvableErrors().stream()
                .map(err -> result.getMethodParameter().getParameterName() + ": " + err.getDefaultMessage()))
            .collect(Collectors.joining(", "));
        return badRequest(message);
    }

    /** A query or path parameter has the wrong type, such as an invalid user ID. */
    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public ResponseEntity<ApiResponse<Void>> handleTypeMismatch(MethodArgumentTypeMismatchException ex) {
        return badRequest(ex.getName() + ": invalid value");
    }

    /** The request body is missing or is not valid JSON. */
    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ApiResponse<Void>> handleUnreadableBody(HttpMessageNotReadableException ex) {
        return badRequest("The request body is missing or invalid.");
    }

    private static ResponseEntity<ApiResponse<Void>> badRequest(String message) {
        return ResponseEntity
            .status(HttpStatus.BAD_REQUEST)
            .body(ApiResponse.error(message));
    }

    // ─── Authentication & Authorization ───────────────────────────

    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ApiResponse<Void>> handleBadCredentials(BadCredentialsException ex) {
        return ResponseEntity
            .status(HttpStatus.UNAUTHORIZED)
            .body(ApiResponse.error("Invalid email or password."));
    }

    /** 401: the request has no login, or its token is invalid or expired. */
    @ExceptionHandler(AuthenticationException.class)
    public ResponseEntity<ApiResponse<Void>> handleUnauthenticated(AuthenticationException ex) {
        return unauthenticated();
    }

    /** 403: the user is signed in but not allowed to do this. */
    @ExceptionHandler(CsrfException.class)
    public ResponseEntity<ApiResponse<Void>> handleCsrf(CsrfException ex) {
        // Not 401: the login itself may be fine, so the user must not be signed out
        return ResponseEntity
            .status(HttpStatus.FORBIDDEN)
            .body(ApiResponse.error("This request could not be verified. Please refresh the page and try again."));
    }

    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ApiResponse<Void>> handleAccessDenied(AccessDeniedException ex) {
        // @PreAuthorize raises this for signed-out callers too
        var auth = SecurityContextHolder.getContext().getAuthentication();
        if (!new AuthenticationTrustResolverImpl().isAuthenticated(auth)) {
            return unauthenticated();
        }
        return ResponseEntity
            .status(HttpStatus.FORBIDDEN)
            .body(ApiResponse.error("Access denied."));
    }

    private static ResponseEntity<ApiResponse<Void>> unauthenticated() {
        return ResponseEntity
            .status(HttpStatus.UNAUTHORIZED)
            .header(HttpHeaders.WWW_AUTHENTICATE, "Bearer")
            .body(ApiResponse.error("Please log in to continue."));
    }

    // ─── Fallback ─────────────────────────────────────────────────

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiResponse<Void>> handleGenericException(Exception ex) {
        // Spring's own request errors know their status: unknown URL, wrong method, missing parameter...
        if (ex instanceof ErrorResponse error && error.getStatusCode().is4xxClientError()) {
            String message = error.getStatusCode().isSameCodeAs(HttpStatus.NOT_FOUND)
                ? "Not found."
                : error.getBody().getDetail();
            return ResponseEntity
                .status(error.getStatusCode())
                .headers(error.getHeaders())
                .body(ApiResponse.error(message));
        }

        log.error("Unexpected error: ", ex);
        return ResponseEntity
            .status(HttpStatus.INTERNAL_SERVER_ERROR)
            .body(ApiResponse.error("An unexpected error occurred. Please try again."));
    }
}
