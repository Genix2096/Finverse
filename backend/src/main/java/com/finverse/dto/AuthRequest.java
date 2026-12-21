package com.finverse.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

/**
 * Request DTOs for authentication endpoints.
 */
public class AuthRequest {

    /**
     * POST /auth/register
     */
    @Data
    public static class Register {

        @NotBlank(message = "First name is required")
        @Size(max = 100, message = "First name must be at most 100 characters")
        private String firstName;

        @NotBlank(message = "Last name is required")
        @Size(max = 100, message = "Last name must be at most 100 characters")
        private String lastName;

        @NotBlank(message = "Email is required")
        @Email(message = "Email must be a valid address")
        private String email;

        @NotBlank(message = "Password is required")
        @Size(min = 8, message = "Password must be at least 8 characters")
        private String password;

        @jakarta.validation.constraints.AssertTrue(message = "You must agree to the Terms and Conditions.")
        private boolean termsAccepted;

        @jakarta.validation.constraints.AssertTrue(message = "You must acknowledge that you have read the Privacy Policy.")
        private boolean privacyAccepted;

        private String policyVersion = "1.0";
    }

    /**
     * POST /auth/forgot-password
     */
    @Data
    public static class ForgotPassword {

        @NotBlank(message = "Email is required")
        @Email(message = "Email must be a valid address")
        private String email;
    }

    /**
     * POST /auth/reset-password
     */
    @Data
    public static class ResetPassword {

        @NotBlank(message = "This link is incomplete. Please request a new one.")
        private String token;

        @NotBlank(message = "Password is required")
        @Size(min = 8, message = "Password must be at least 8 characters")
        private String password;
    }

    /**
     * POST /auth/login
     */
    @Data
    public static class Login {

        @NotBlank(message = "Email is required")
        @Email(message = "Email must be a valid address")
        private String email;

        @NotBlank(message = "Password is required")
        private String password;
    }
}
