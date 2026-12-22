"use client";

import Link from "next/link";
import { useUser } from "@/context/AuthContext";
import { AppearanceSettings } from "./AppearanceSettings";
import { DeleteAccount } from "./DeleteAccount";

export function AccountSettings() {
  const user = useUser();

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold text-foreground">Settings</h1>

      <section aria-labelledby="account-heading" className="rounded-2xl border border-border bg-card p-5 space-y-4">
        <h2 id="account-heading" className="text-base font-semibold text-foreground">Account</h2>
        <dl className="grid grid-cols-1 gap-3 text-sm sm:grid-cols-[8rem_1fr]">
          <dt className="text-muted-foreground">Name</dt>
          <dd className="text-foreground">{user ? `${user.firstName} ${user.lastName}` : "…"}</dd>
          <dt className="text-muted-foreground">Email</dt>
          <dd className="text-foreground break-all">{user?.email ?? "…"}</dd>
          <dt className="text-muted-foreground">Password</dt>
          <dd>
            <Link href="/forgot-password" className="text-primary font-medium underline">
              Change it with an emailed link
            </Link>
          </dd>
        </dl>
      </section>

      <AppearanceSettings />

      <DeleteAccount />
    </div>
  );
}
