"use client";

import { useRef, useState } from "react";
import { PasswordInput } from "@/components/auth/PasswordInput";
import { Button } from "@/components/ui/Button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/Dialog";
import { HoldButton } from "@/components/ui/HoldButton";
import { api, ApiError } from "@/lib/api";
import { endLogin } from "@/lib/auth";

interface DeleteAccountProps {
  /** Called once the user has read that the account is inactive. Reloads the site at the home page by default. */
  onDeleted?: () => void;
}

export function DeleteAccount({ onDeleted = () => window.location.replace("/") }: DeleteAccountProps) {
  const [open, setOpen] = useState(false);
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [deleted, setDeleted] = useState(false);
  const holdButton = useRef<HTMLButtonElement>(null);

  function close() {
    if (loading) return;
    if (deleted) return onDeleted();
    setOpen(false);
    setPassword("");
    setError(null);
  }

  // Only runs once the hold is complete
  async function deleteAccount() {
    setLoading(true);
    setError(null);
    try {
      await api.post("/users/me/delete", { password });
      endLogin();
      setDeleted(true);
    } catch (err) {
      setError(err instanceof ApiError ? err.message : "An unexpected error occurred. Please try again.");
    } finally {
      setLoading(false);
    }
  }

  return (
    <section aria-labelledby="delete-heading" className="rounded-2xl border border-destructive/40 bg-card p-5 space-y-3">
      <h2 id="delete-heading" className="text-base font-semibold text-foreground">Delete account</h2>
      <p className="text-sm text-muted-foreground">
        Your account becomes inactive straight away and you are signed out on every device. Changed your mind? Log in
        within 15 days and everything is back.
      </p>
      <p className="text-sm text-muted-foreground">
        After 15 days we permanently delete your profile (name, username, date of birth and avatar), email address,
        password, progress, XP, achievements and bookmarks. Your community posts and replies stay, shown as written by
        &quot;Anonymous&quot; from the moment you delete your account. To remove any of them, delete them first.
      </p>
      <Button variant="destructive" onClick={() => setOpen(true)}>Delete my account</Button>

      <Dialog open={open} onOpenChange={close}>
        <DialogContent onClose={close} aria-labelledby="delete-dialog-title">
          {deleted ? (
            <>
              <DialogHeader>
                <DialogTitle id="delete-dialog-title">Your account is deleted</DialogTitle>
                <DialogDescription>You are signed out on every device. Changed your mind? Log in within 15 days and
                  everything is back. After that, your account is gone for good.</DialogDescription>
              </DialogHeader>
              <DialogFooter>
                <Button autoFocus onClick={close}>Go to the homepage</Button>
              </DialogFooter>
            </>
          ) : (
            <form
              onSubmit={(e) => {
                // Enter in the password field moves on to the hold button; it never deletes
                e.preventDefault();
                holdButton.current?.focus();
              }}
            >
              <DialogHeader>
                <DialogTitle id="delete-dialog-title">Delete your account?</DialogTitle>
                <DialogDescription>You can undo this by logging in within 15 days. After that, your account is gone for good. Enter your
                  password, then press and hold the red button.</DialogDescription>
              </DialogHeader>
              <PasswordInput
                id="delete-password"
                name="password"
                label="Password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                required
                disabled={loading}
                error={error ?? undefined}
              />
              <DialogFooter>
                <Button type="button" variant="secondary" onClick={close} disabled={loading}>Keep my account</Button>
                <HoldButton
                  buttonRef={holdButton}
                  label="Press and hold to delete your account"
                  onHoldComplete={deleteAccount}
                  disabled={!password}
                  isLoading={loading}
                >
                  Hold to delete
                </HoldButton>
              </DialogFooter>
            </form>
          )}
        </DialogContent>
      </Dialog>
    </section>
  );
}
