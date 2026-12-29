"use client";

import { CircleCheck, X } from "lucide-react";
import { useAuth } from "@/context/AuthContext";

/** Shown after a login that brought back an account that was going to be deleted */
export function AccountRestoredNotice() {
  const { accountRestored, dismissAccountRestored } = useAuth();
  if (!accountRestored) return null;

  return (
    <div role="status" className="mb-5 flex items-start gap-3 rounded-xl border border-primary/30 bg-primary-tint px-4 py-3 text-sm text-foreground">
      <CircleCheck size={18} aria-hidden="true" className="mt-0.5 shrink-0 text-primary" />
      <p className="flex-1">Welcome back! Your account is active again and won&apos;t be deleted.</p>
      <button
        type="button"
        onClick={dismissAccountRestored}
        aria-label="Dismiss"
        className="cursor-pointer rounded-lg p-1 text-muted-foreground hover:text-foreground"
      >
        <X size={16} />
      </button>
    </div>
  );
}
