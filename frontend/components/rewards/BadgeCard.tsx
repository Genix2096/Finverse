"use client";

import { useRef, useState } from "react";
import { motion } from "framer-motion";
import { Check, Pin } from "lucide-react";
import { Button } from "@/components/ui/Button";
import { Dialog, DialogContent, DialogTitle } from "@/components/ui/Dialog";
import { MAX_PINS } from "@/components/profile/BadgeShelf";
import { ApiError } from "@/lib/api";
import { getProfileProgress, pinBadges } from "@/lib/profile-api";
import { cn } from "@/lib/utils";
import type { Badge } from "@/types/quiz";
import { middle, type Point } from "./fly";
import { Sparks } from "./Sparks";

export interface FlyingBadge {
  id: string;
  icon: string;
  from: Point;
}

interface BadgeCardProps {
  badges: Badge[];
  /** Tells where each badge was on the screen, so that it can fly on from there */
  onClose: (flying: FlyingBadge[]) => void;
}

/** Shows badges that were just earned, and lets the user pin them */
export function BadgeCard({ badges, onClose }: BadgeCardProps) {
  const icons = useRef(new Map<string, HTMLElement>());
  const [pinned, setPinned] = useState<string[]>([]);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState<{ text: string; error?: boolean } | null>(null);
  const several = badges.length > 1;

  function close() {
    onClose(
      badges.flatMap(({ id, icon }) => {
        const element = icons.current.get(id);
        return element ? [{ id, icon, from: middle(element) }] : [];
      })
    );
  }

  async function pin(badge: Badge) {
    if (saving) return;
    setSaving(true);
    try {
      const current = (await getProfileProgress()).badges.filter((b) => b.pinnedPosition !== null).map((b) => b.id);
      if (current.length >= MAX_PINS && !current.includes(badge.id)) {
        setMessage({ text: `You already have ${MAX_PINS} pinned badges. You can swap them on your profile.` });
        return;
      }
      if (!current.includes(badge.id)) await pinBadges([...current, badge.id]);
      setPinned((ids) => [...ids, badge.id]);
      setMessage({ text: `${badge.name} is pinned to your profile.` });
    } catch (err) {
      setMessage({ text: err instanceof ApiError ? err.message : "That wasn't saved. Please try again.", error: true });
    } finally {
      setSaving(false);
    }
  }

  return (
    <Dialog open onOpenChange={close}>
      <DialogContent onClose={close} aria-labelledby="new-badge-title" className="overflow-hidden text-center">
        {/* Takes the focus first, so that a key pressed while reading doesn't press a button */}
        <DialogTitle id="new-badge-title" tabIndex={0} className="px-8 text-xl outline-none">
          {several ? `You earned ${badges.length} new badges!` : "You earned a new badge!"}
        </DialogTitle>
        <ul className={cn("mt-6 grid gap-4", several && "min-[420px]:grid-cols-2")}>
          {badges.map((badge, i) => {
            const isPinned = pinned.includes(badge.id);
            const delay = 0.15 + i * 0.15;
            return (
              <li key={badge.id} className="flex min-w-0 flex-col items-center [overflow-wrap:anywhere]">
                <div className="relative">
                  <Sparks count={12} reach={several ? 70 : 100} delay={delay + 0.3} />
                  <motion.div
                    ref={(element) => {
                      if (element) icons.current.set(badge.id, element);
                      else icons.current.delete(badge.id);
                    }}
                    aria-hidden="true"
                    className={cn(
                      "relative flex items-center justify-center rounded-full border-2 border-reward bg-reward-tint",
                      several ? "h-20 w-20 text-4xl" : "h-28 w-28 text-6xl"
                    )}
                    initial={{ rotateY: 180, scale: 0.4, opacity: 0 }}
                    animate={{ rotateY: 0, scale: 1, opacity: 1 }}
                    transition={{ type: "spring", stiffness: 140, damping: 13, delay, opacity: { duration: 0.2, delay } }}
                  >
                    {badge.icon}
                  </motion.div>
                </div>
                <p className={cn("mt-4 font-semibold text-foreground", !several && "text-lg")}>{badge.name}</p>
                <p className="mb-3 mt-1 text-sm text-muted-foreground">{badge.description}</p>
                <Button
                  variant="outline"
                  size="sm"
                  className="mt-auto"
                  aria-label={isPinned ? `${badge.name} is pinned` : `Pin ${badge.name} to profile`}
                  aria-disabled={isPinned || saving}
                  onClick={() => !isPinned && pin(badge)}
                >
                  {isPinned ? <Check size={14} aria-hidden="true" /> : <Pin size={14} aria-hidden="true" />}
                  {isPinned ? "Pinned" : "Pin to profile"}
                </Button>
              </li>
            );
          })}
        </ul>
        <p role="status" className={cn("mt-4 text-sm", message?.error ? "text-destructive" : "text-muted-foreground")}>
          {message?.text}
        </p>
        <Button className="mt-4 w-full" onClick={close}>Continue</Button>
      </DialogContent>
    </Dialog>
  );
}
