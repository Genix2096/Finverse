"use client";

import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import { Pin, PinOff } from "lucide-react";
import { Button } from "@/components/ui/Button";
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from "@/components/ui/Dialog";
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

/** A small card with the pinned badges, and a pop-up with all of them */
export function BadgeShelf({ badges, onChange }: BadgeShelfProps) {
  const [open, setOpen] = useState(false);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState<{ text: string; error?: boolean } | null>(null);
  const pressed = useRef<HTMLButtonElement | null>(null);
  const viewAll = useRef<HTMLButtonElement>(null);

  const pinned = badges.filter((b) => b.pinnedPosition !== null);
  const full = pinned.length >= MAX_PINS;

  // A badge that moves to its new place would otherwise lose the keyboard focus.
  // One that was unpinned on the small card is gone from it.
  useEffect(() => {
    if (!pressed.current) return;
    (pressed.current.isConnected ? pressed.current : viewAll.current)?.focus({ preventScroll: true });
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

  function show(isOpen: boolean) {
    setMessage(null);
    setOpen(isOpen);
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

  const status = (
    <p role="status" className={cn("text-sm", message && "mt-3", message?.error ? "text-destructive" : "text-muted-foreground")}>
      {message?.text}
    </p>
  );

  return (
    <ProfileSection id="badges-heading" title="Badges" description={`Pin up to ${MAX_PINS} to show at the top of your profile.`}>
      {pinned.length > 0 ? (
        <ul className="grid grid-cols-2 gap-3 sm:grid-cols-3 xl:grid-cols-2">
          {pinned.map((badge) => <BadgeTile key={badge.id} badge={badge} small onToggle={toggle} />)}
        </ul>
      ) : (
        <NothingYet>You haven&apos;t pinned any badges yet.</NothingYet>
      )}
      {!open && status}
      <Button ref={viewAll} variant="outline" size="sm" className="mt-4" aria-haspopup="dialog" onClick={() => show(true)}>
        View all badges ({badges.length})
      </Button>

      <Dialog open={open} onOpenChange={show}>
        <DialogContent onClose={() => show(false)} aria-labelledby="all-badges-title">
          <DialogHeader className="pr-8">
            <DialogTitle id="all-badges-title">Your badges</DialogTitle>
            <DialogDescription>
              Pin up to {MAX_PINS} to show at the top of your profile. {pinned.length} of {MAX_PINS} pinned.
            </DialogDescription>
          </DialogHeader>
          <ul className="grid grid-cols-1 gap-3 min-[420px]:grid-cols-2 sm:grid-cols-3">
            {badges.map((badge) => <BadgeTile key={badge.id} badge={badge} onToggle={toggle} />)}
          </ul>
          {/* Stays in view, so the answer to a click is visible in a long list */}
          <div className="sticky bottom-0 -mx-6 -mb-6 mt-3 rounded-b-2xl bg-card px-6 pb-6">
            {status}
            <p className="mt-3 text-sm text-muted-foreground">
              Want more?{" "}
              <Link href="/achievements" className="font-medium text-primary underline">See how to earn other badges</Link>
            </p>
          </div>
        </DialogContent>
      </Dialog>
    </ProfileSection>
  );
}

interface BadgeTileProps {
  badge: EarnedBadge;
  small?: boolean;
  onToggle: (badge: EarnedBadge, button: HTMLButtonElement) => void;
}

function BadgeTile({ badge, small, onToggle }: BadgeTileProps) {
  const isPinned = badge.pinnedPosition !== null;
  return (
    <li
      className={cn(
        "relative min-w-0 rounded-xl border text-center [overflow-wrap:anywhere]",
        small ? "px-2 py-3" : "p-4",
        isPinned ? "border-reward bg-reward-tint" : "border-border"
      )}
    >
      <span aria-hidden="true" className={cn("block", small ? "text-2xl" : "text-3xl")}>{badge.icon}</span>
      <p className={cn("text-sm font-semibold text-foreground", small ? "mt-1" : "mt-2")}>{badge.name}</p>
      <p className="mt-0.5 text-xs text-muted-foreground">{badge.description}</p>
      <button
        type="button"
        aria-pressed={isPinned}
        aria-label={`Pin ${badge.name}`}
        title={isPinned ? "Unpin" : "Pin to the top"}
        onClick={(e) => onToggle(badge, e.currentTarget)}
        className={cn(
          "absolute flex h-8 w-8 cursor-pointer items-center justify-center rounded-lg",
          small ? "right-0.5 top-0.5" : "right-2 top-2",
          isPinned ? "text-reward-tint-foreground" : "text-muted-foreground hover:bg-secondary hover:text-foreground"
        )}
      >
        {isPinned ? <PinOff size={small ? 14 : 16} /> : <Pin size={16} />}
      </button>
    </li>
  );
}
