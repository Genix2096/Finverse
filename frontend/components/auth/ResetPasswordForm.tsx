"use client";

import { useState } from "react";
import Link from "next/link";
import { Button } from "@/components/ui/Button";
import { api, ApiError } from "@/lib/api";
import { endLogin } from "@/lib/auth";
import { PasswordInput } from "./PasswordInput";

export function ResetPasswordForm() {
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [done, setDone] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    if (password.length < 8) return setError("Password must be at least 8 characters");
    if (password !== confirmPassword) return setError("Passwords do not match");

    // The link carries the token after the #, which browsers never send to a server
    const token = new URLSearchParams(window.location.hash.slice(1)).get("token");
    if (!token) return setError("This link is incomplete. Please request a new one.");

    setLoading(true);
    setError(null);
    try {
      await api.post("/auth/reset-password", { token, password });
      endLogin();
      setDone(true);
    } catch (err) {
      setError(err instanceof ApiError ? err.message : "An unexpected error occurred. Please try again.");
    } finally {
      setLoading(false);
    }
  }

  if (done) {
    return (
      <p role="status" className="text-sm text-muted-foreground bg-secondary/50 border border-border rounded-lg p-3">
        Your password has been changed.{" "}
        <Link href="/login" className="text-primary font-medium underline">
          Sign in with your new password
        </Link>
      </p>
    );
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-4" noValidate>
      <PasswordInput
        id="reset-password"
        name="password"
        label="New password"
        value={password}
        onChange={(e) => setPassword(e.target.value)}
        placeholder="At least 8 characters"
        autoComplete="new-password"
        required
        disabled={loading}
      />
      <PasswordInput
        id="reset-confirm-password"
        name="confirmPassword"
        label="Confirm new password"
        value={confirmPassword}
        onChange={(e) => setConfirmPassword(e.target.value)}
        placeholder="Repeat your password"
        autoComplete="new-password"
        required
        disabled={loading}
      />
      {error && <p role="alert" className="text-xs text-destructive">{error}</p>}
      <Button type="submit" disabled={loading || !password || !confirmPassword} isLoading={loading} className="w-full">
        Change password
      </Button>
    </form>
  );
}
