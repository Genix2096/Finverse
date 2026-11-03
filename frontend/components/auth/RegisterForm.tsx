"use client";

import { useState } from "react";
import { Mail, User, ArrowRight } from "lucide-react";
import Link from "next/link";
import { useAuth } from "@/context/AuthContext";
import { PasswordInput } from "./PasswordInput";
import { ApiError } from "@/lib/api";
import { Button } from "@/components/ui/Button";
import type { RegisterRequest } from "@/types/auth";

interface FormState extends RegisterRequest {
  confirmPassword: string;
}

interface FieldErrors {
  firstName?: string;
  lastName?: string;
  email?: string;
  password?: string;
  confirmPassword?: string;
  termsAccepted?: string;
  privacyAccepted?: string;
  global?: string;
}

export function RegisterForm() {
  const { register } = useAuth();

  const [form, setForm] = useState<FormState>({
    firstName: "",
    lastName: "",
    email: "",
    password: "",
    confirmPassword: "",
    termsAccepted: false,
    privacyAccepted: false,
    policyVersion: "1.0",
  });

  const [errors, setErrors] = useState<FieldErrors>({});
  const [loading, setLoading] = useState(false);

  function handleChange(e: React.ChangeEvent<HTMLInputElement>) {
    const { name, value } = e.target;
    setForm((f) => ({ ...f, [name]: value }));
    setErrors((prev) => ({ ...prev, [name]: undefined, global: undefined }));
  }

  function handleCheckboxChange(e: React.ChangeEvent<HTMLInputElement>) {
    const { name, checked } = e.target;
    setForm((f) => ({ ...f, [name]: checked }));
    setErrors((prev) => ({ ...prev, [name]: undefined, global: undefined }));
  }

  function validate(): FieldErrors {
    const errs: FieldErrors = {};
    if (!form.firstName.trim()) errs.firstName = "First name is required";
    if (!form.lastName.trim())  errs.lastName  = "Last name is required";
    if (!form.email.trim())     errs.email     = "Email is required";
    else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email))
      errs.email = "Enter a valid email address";
    if (!form.password)         errs.password  = "Password is required";
    else if (form.password.length < 8)
      errs.password = "Password must be at least 8 characters";
    if (form.password !== form.confirmPassword)
      errs.confirmPassword = "Passwords do not match";

    // Mandatory Legal Consents
    if (!form.termsAccepted) {
      errs.termsAccepted = "You must agree to the Terms and Conditions.";
    }
    if (!form.privacyAccepted) {
      errs.privacyAccepted = "You must acknowledge that you have read the Privacy Policy.";
    }

    return errs;
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    const errs = validate();
    if (Object.keys(errs).length > 0) {
      setErrors(errs);
      return;
    }

    setLoading(true);
    try {
      const { confirmPassword: _, ...payload } = form;
      await register(payload);
    } catch (err) {
      if (err instanceof ApiError) {
        setErrors({ global: err.message });
      } else {
        setErrors({ global: "An unexpected error occurred. Please try again." });
      }
      setLoading(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-4" noValidate>
      {/* Name row */}
      <div className="grid grid-cols-2 gap-3">
        <div className="space-y-1.5">
          <label htmlFor="reg-firstName" className="block text-xs font-medium text-foreground">
            First name
          </label>
          <div className="relative">
            <User className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground pointer-events-none" />
            <input
              id="reg-firstName"
              name="firstName"
              type="text"
              value={form.firstName}
              onChange={handleChange}
              placeholder="Jane"
              autoComplete="given-name"
              required
              disabled={loading}
              className={`w-full rounded-lg border border-input bg-background pl-9 pr-3 py-2 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:ring-2 focus:ring-ring disabled:opacity-50 ${
                errors.firstName ? "border-destructive focus:ring-destructive" : ""
              }`}
            />
          </div>
          {errors.firstName && (
            <p className="text-xs text-destructive">{errors.firstName}</p>
          )}
        </div>
        <div className="space-y-1.5">
          <label htmlFor="reg-lastName" className="block text-xs font-medium text-foreground">
            Last name
          </label>
          <div className="relative">
            <User className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground pointer-events-none" />
            <input
              id="reg-lastName"
              name="lastName"
              type="text"
              value={form.lastName}
              onChange={handleChange}
              placeholder="Doe"
              autoComplete="family-name"
              required
              disabled={loading}
              className={`w-full rounded-lg border border-input bg-background pl-9 pr-3 py-2 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:ring-2 focus:ring-ring disabled:opacity-50 ${
                errors.lastName ? "border-destructive focus:ring-destructive" : ""
              }`}
            />
          </div>
          {errors.lastName && (
            <p className="text-xs text-destructive">{errors.lastName}</p>
          )}
        </div>
      </div>

      {/* Email */}
      <div className="space-y-1.5">
        <label htmlFor="reg-email" className="block text-xs font-medium text-foreground">
          Email address
        </label>
        <div className="relative">
          <Mail className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground pointer-events-none" />
          <input
            id="reg-email"
            name="email"
            type="email"
            value={form.email}
            onChange={handleChange}
            placeholder="you@example.com"
            autoComplete="email"
            required
            disabled={loading}
            className={`w-full rounded-lg border border-input bg-background pl-9 pr-3 py-2 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:ring-2 focus:ring-ring disabled:opacity-50 ${
              errors.email ? "border-destructive focus:ring-destructive" : ""
            }`}
          />
        </div>
        {errors.email && <p className="text-xs text-destructive">{errors.email}</p>}
      </div>

      {/* Password */}
      <PasswordInput
        id="reg-password"
        name="password"
        value={form.password}
        onChange={handleChange}
        placeholder="Min. 8 characters"
        autoComplete="new-password"
        required
        disabled={loading}
        label="Password"
        error={errors.password}
      />

      {/* Confirm password */}
      <PasswordInput
        id="reg-confirmPassword"
        name="confirmPassword"
        value={form.confirmPassword}
        onChange={handleChange}
        placeholder="Repeat your password"
        autoComplete="new-password"
        required
        disabled={loading}
        label="Confirm password"
        error={errors.confirmPassword}
      />

      {/* Global API error */}
      {errors.global && (
        <p className="text-xs text-destructive bg-destructive/10 border border-destructive/20 rounded-lg p-2.5">
          {errors.global}
        </p>
      )}

      {/* Mandatory Legal Consents */}
      <div className="space-y-3 pt-1">
        {/* Checkbox 1: Terms */}
        <div className="space-y-1">
          <label
            htmlFor="reg-terms"
            className="flex items-start gap-2.5 cursor-pointer text-xs text-foreground select-none"
          >
            <input
              id="reg-terms"
              name="termsAccepted"
              type="checkbox"
              checked={form.termsAccepted}
              onChange={handleCheckboxChange}
              disabled={loading}
              className="mt-0.5 h-4 w-4 rounded border-input text-primary focus:ring-2 focus:ring-ring focus:ring-offset-background cursor-pointer accent-[#FF6B35]"
              required
            />
            <span className="leading-tight">
              I agree to the{" "}
              <Link
                href="/terms"
                target="_blank"
                rel="noopener noreferrer"
                className="font-semibold text-primary underline underline-offset-2 hover:text-primary/80 focus:outline-none focus:ring-1 focus:ring-ring rounded-sm"
              >
                Terms and Conditions
              </Link>
              .
            </span>
          </label>
          {errors.termsAccepted && (
            <p className="text-xs text-destructive pl-6.5">{errors.termsAccepted}</p>
          )}
        </div>

        {/* Checkbox 2: Privacy */}
        <div className="space-y-1">
          <label
            htmlFor="reg-privacy"
            className="flex items-start gap-2.5 cursor-pointer text-xs text-foreground select-none"
          >
            <input
              id="reg-privacy"
              name="privacyAccepted"
              type="checkbox"
              checked={form.privacyAccepted}
              onChange={handleCheckboxChange}
              disabled={loading}
              className="mt-0.5 h-4 w-4 rounded border-input text-primary focus:ring-2 focus:ring-ring focus:ring-offset-background cursor-pointer accent-[#FF6B35]"
              required
            />
            <span className="leading-tight">
              I acknowledge that I have read the{" "}
              <Link
                href="/privacy"
                target="_blank"
                rel="noopener noreferrer"
                className="font-semibold text-primary underline underline-offset-2 hover:text-primary/80 focus:outline-none focus:ring-1 focus:ring-ring rounded-sm"
              >
                Privacy Policy
              </Link>
              .
            </span>
          </label>
          {errors.privacyAccepted && (
            <p className="text-xs text-destructive pl-6.5">{errors.privacyAccepted}</p>
          )}
        </div>
      </div>

      {/* Submit */}
      <Button
        id="register-submit-btn"
        type="submit"
        disabled={loading}
        className="w-full mt-2"
        isLoading={loading}
        rightIcon={!loading ? <ArrowRight size={16} /> : undefined}
      >
        Create account
      </Button>
    </form>
  );
}
