"use client";

import { useState } from "react";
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
import { api, ApiError } from "@/lib/api";
import { endLogin } from "@/lib/auth";

interface DeleteAccountProps {
  /** Called once the account is gone. Reloads the site at the home page by default. */
  onDeleted?: () => void;
}

export function DeleteAccount({ onDeleted = () => window.location.replace("/") }: DeleteAccountProps) {
  const [open, setOpen] = useState(false);
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  function close() {
    if (loading) return;
    setOpen(false);
    setPassword("");
    setError(null);
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setLoading(true);
    setError(null);
    try {
      await api.post("/users/me/delete", { password });
      endLogin();
      onDeleted();
    } catch (err) {
      setError(err instanceof ApiError ? err.message : "An unexpected error occurred. Please try again.");
      setLoading(false);
    }
  }

  return (
    <section aria-labelledby="delete-heading" className="rounded-xl border border-destructive/40 bg-card p-5 space-y-3">
      <h2 id="delete-heading" className="text-base font-semibold text-foreground">Delete account</h2>
      <p className="text-sm text-muted-foreground">
        This permanently deletes your name, email address, password, progress, XP, achievements and bookmarks.
        Your community posts and replies stay, shown as written by &quot;Deleted user&quot;. To remove any of them,
        delete them before you delete your account.
      </p>
      <Button variant="destructive" onClick={() => setOpen(true)}>Delete my account</Button>

      <Dialog open={open} onOpenChange={close}>
        <DialogContent onClose={close} aria-labelledby="delete-dialog-title">
          <form onSubmit={handleSubmit}>
            <DialogHeader>
              <DialogTitle id="delete-dialog-title">Delete your account?</DialogTitle>
              <DialogDescription>This can&apos;t be undone. Enter your password to confirm.</DialogDescription>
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
              <Button type="submit" variant="destructive" disabled={loading || !password} isLoading={loading}>
                Delete permanently
              </Button>
            </DialogFooter>
          </form>
        </DialogContent>
      </Dialog>
    </section>
  );
}
