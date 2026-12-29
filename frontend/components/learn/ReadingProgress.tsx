"use client";

import { useEffect, useState, useRef, useCallback } from "react";
import { upsertProgress } from "@/lib/learn-api";
import { getStoredUser } from "@/lib/auth";
import { ApiError } from "@/lib/api";
import { announceRewards } from "@/lib/rewards";

interface ReadingProgressProps {
  lessonId: string;
  onComplete?: () => void;
}

export function ReadingProgress({ lessonId, onComplete }: ReadingProgressProps) {
  const [progress, setProgress] = useState(0);
  const completedRef = useRef(false);
  const lastSavedRef = useRef(0);
  const saveTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  const saveProgress = useCallback(
    async (pct: number) => {
      if (!getStoredUser()) return; // guests: no save
      const completed = pct >= 95;
      try {
        const saved = await upsertProgress({
          lessonId,
          progressPercentage: Math.round(pct),
          completed,
          lastReadPosition: Math.round(pct),
        });
        announceRewards({ streak: saved.newStreak, badges: saved.newBadgesUnlocked });
        if (completed && !completedRef.current) {
          completedRef.current = true;
          onComplete?.();
        }
      } catch (err) {
        // Silently ignore auth errors — user may not be logged in
        if (!(err instanceof ApiError && err.status === 401)) {
          console.warn("Progress save failed:", err);
        }
      }
    },
    [lessonId, onComplete]
  );

  useEffect(() => {
    const handleScroll = () => {
      const scrollTop = window.scrollY;
      const docHeight =
        document.documentElement.scrollHeight -
        document.documentElement.clientHeight;
      const rawPct = docHeight > 0 ? (scrollTop / docHeight) * 100 : 0;
      const pct = Math.min(100, Math.max(0, rawPct));
      setProgress(pct);

      // Debounced save every 5s worth of scrolling or >5% change
      if (Math.abs(pct - lastSavedRef.current) >= 5) {
        lastSavedRef.current = pct;
        if (saveTimerRef.current) clearTimeout(saveTimerRef.current);
        saveTimerRef.current = setTimeout(() => saveProgress(pct), 1500);
      }
    };

    window.addEventListener("scroll", handleScroll, { passive: true });
    return () => {
      window.removeEventListener("scroll", handleScroll);
      if (saveTimerRef.current) clearTimeout(saveTimerRef.current);
    };
  }, [saveProgress]);

  return (
    <div className="fixed top-0 left-0 right-0 h-[3px] bg-border/30 z-50">
      <div
        className="h-full bg-primary transition-[width] duration-150"
        style={{ width: `${progress}%` }}
      />
    </div>
  );
}
