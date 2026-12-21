"use client";

import { useState } from "react";
import Link from "next/link";
import { Mail, ArrowRight } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { PasswordInput } from "./PasswordInput";
import { ApiError } from "@/lib/api";
import { Button } from "@/components/ui/Button";
import type { LoginRequest } from "@/types/auth";

export function LoginForm() {
  const { login } = useAuth();
  const [form, setForm] = useState<LoginRequest>({ email: "", password: "" });
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  function handleChange(e: React.ChangeEvent<HTMLInputElement>) {
    setForm((f) => ({ ...f, [e.target.name]: e.target.value }));
    setError(null);
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setLoading(true);
    setError(null);
    try {
      await login(form);
    } catch (err) {
      if (err instanceof ApiError) {
        setError(err.message);
      } else {
        setError("An unexpected error occurred. Please try again.");
      }
      setLoading(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-4" noValidate>
      {/* Email */}
      <div className="space-y-1.5">
        <label htmlFor="login-email" className="block text-xs font-medium text-foreground">
          Email address
        </label>
        <div className="relative">
          <Mail className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground pointer-events-none" />
          <input
            id="login-email"
            name="email"
            type="email"
            value={form.email}
            onChange={handleChange}
            placeholder="you@example.com"
            autoComplete="email"
            required
            disabled={loading}
            className={`w-full rounded-lg border border-input bg-background pl-9 pr-3 py-2 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:ring-2 focus:ring-ring disabled:opacity-50 ${
              error ? "border-destructive focus:ring-destructive" : ""
            }`}
          />
        </div>
      </div>

      {/* Password */}
      <PasswordInput
        id="login-password"
        name="password"
        value={form.password}
        onChange={handleChange}
        placeholder="••••••••"
        autoComplete="current-password"
        required
        disabled={loading}
        label="Password"
        error={error ?? undefined}
      />
      <p className="text-right text-xs">
        <Link href="/forgot-password" className="text-primary font-medium hover:underline">
          Forgot your password?
        </Link>
      </p>

      {/* Global error */}
      {error && !form.password && (
        <p className="text-xs text-destructive bg-destructive/10 border border-destructive/20 rounded-lg p-2.5">
          {error}
        </p>
      )}

      {/* Submit */}
      <Button
        id="login-submit-btn"
        type="submit"
        disabled={loading || !form.email || !form.password}
        className="w-full mt-2"
        isLoading={loading}
        rightIcon={!loading ? <ArrowRight size={16} /> : undefined}
      >
        Sign in
      </Button>
    </form>
  );
}
