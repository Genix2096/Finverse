"use client";

import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import { Pin, PinOff } from "lucide-react";
import { ApiError } from "@/lib/api";
import { pinBadges } from "@/lib/profile-api";
import { cn } from "@/lib/utils";
import type { EarnedBadge } from "@/types/profile";
import { NothingYet, ProfileSection } from "./ProfileSection";

export const MAX_PINS = 3;

interface BadgeShelfProps {
  /** Pinned ones first, as the backend sends them */
  badges: EarnedBadge[];
  onChange: (badges: EarnedBadge[]) => void;
}

export function BadgeShelf({ badges, onChange }: BadgeShelfProps) {
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState<{ text: string; error?: boolean } | null>(null);
  const pressed = useRef<HTMLButtonElement | null>(null);

  const pinned = badges.filter((b) => b.pinnedPosition !== null);
  const full = pinned.length >= MAX_PINS;

  // A badge that moves to its new place would otherwise lose the keyboard focus
  useEffect(() => {
    pressed.current?.focus({ preventScroll: true });
    pressed.current = null;
  }, [badges]);

  async function toggle(badge: EarnedBadge, button: HTMLButtonElement) {
    if (saving) return;
    const isPinned = badge.pinnedPosition !== null;
    if (!isPinned && full) {
      setMessage({ text: `You can pin ${MAX_PINS} badges. Unpin one first.` });
      return;
    }
    const others = pinned.filter((b) => b.id !== badge.id).map((b) => b.id);
    setSaving(true);
    try {
      const updated = await pinBadges(isPinned ? others : [...others, badge.id]);
      pressed.current = button;
      onChange(updated);
      setMessage({ text: isPinned ? `${badge.name} is no longer pinned.` : `${badge.name} is pinned to the top.` });
    } catch (err) {
      setMessage({ text: err instanceof ApiError ? err.message : "That wasn't saved. Please try again.", error: true });
    } finally {
      setSaving(false);
    }
  }

  if (badges.length === 0) {
    return (
      <ProfileSection id="badges-heading" title="Badges">
        <NothingYet>
          No badges yet. Finish your first lesson to earn one, or{" "}
          <Link href="/achievements" className="font-medium text-primary underline">see all badges</Link>.
        </NothingYet>
      </ProfileSection>
    );
  }

  return (
    <ProfileSection id="badges-heading" title="Badges" description={`Pin up to ${MAX_PINS} to show at the top of your profile.`}>
      <ul className="grid grid-cols-1 gap-3 min-[420px]:grid-cols-2 md:grid-cols-3 2xl:grid-cols-4">
        {badges.map((badge) => {
          const isPinned = badge.pinnedPosition !== null;
          return (
            <li
              key={badge.id}
              className={cn("relative rounded-xl border p-4 text-center", isPinned ? "border-reward bg-reward-tint" : "border-border")}
            >
              <span aria-hidden="true" className="block text-3xl">{badge.icon}</span>
              <p className="mt-2 text-sm font-semibold text-foreground">{badge.name}</p>
              <p className="mt-0.5 text-xs text-muted-foreground">{badge.description}</p>
              <button
                type="button"
                aria-pressed={isPinned}
                aria-label={`Pin ${badge.name}`}
                title={isPinned ? "Unpin" : "Pin to the top"}
                onClick={(e) => toggle(badge, e.currentTarget)}
                className={cn(
                  "absolute right-2 top-2 flex h-8 w-8 cursor-pointer items-center justify-center rounded-lg",
                  isPinned ? "text-reward-tint-foreground" : "text-muted-foreground hover:bg-secondary hover:text-foreground"
                )}
              >
                {isPinned ? <PinOff size={16} /> : <Pin size={16} />}
              </button>
            </li>
          );
        })}
      </ul>
      <p role="status" className={cn("text-sm", message && "mt-3", message?.error ? "text-destructive" : "text-muted-foreground")}>
        {message?.text}
      </p>
    </ProfileSection>
  );
}
