"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { motion } from "framer-motion";
import { Flame } from "lucide-react";
import { Sparks } from "@/components/rewards/Sparks";
import { useAuth } from "@/context/AuthContext";
import { gamificationApi } from "@/lib/quiz-api";
import { FLY_TO, onStreakLanded, streakLabel } from "@/lib/rewards";
import { cn } from "@/lib/utils";

interface Shown {
  days: number;
  activeToday: boolean;
}

/** The streak in the top bar: grey until the user has studied today. Links to the profile's streak calendar. */
export function HeaderStreak() {
  const userId = useAuth().user?.id;
  return userId ? <Counter key={userId} /> : null;
}

function Counter() {
  const [shown, setShown] = useState<Shown | null>(null);
  /** Goes up each time the fire arrives, which restarts the flare */
  const [flares, setFlares] = useState(0);

  useEffect(() => {
    let latest = 0;

    async function load() {
      const request = ++latest;
      try {
        const streak = await gamificationApi.getStreak();
        if (request === latest) setShown({ days: streak.currentStreak, activeToday: streak.activeToday });
      } catch {
        // Keep what is shown; without a number the counter stays hidden
      }
    }
    // A tab that was left open overnight would still say "studied today"
    const onVisible = () => {
      if (document.visibilityState === "visible") void load();
    };

    void load();
    document.addEventListener("visibilitychange", onVisible);
    const stopListening = onStreakLanded((days) => {
      latest++; // an answer that is still on its way is older than this
      setShown({ days, activeToday: true });
      setFlares((n) => n + 1);
    });
    return () => {
      latest++;
      document.removeEventListener("visibilitychange", onVisible);
      stopListening();
    };
  }, []);

  return (
    <Link
      {...FLY_TO.streak}
      href="/profile"
      aria-label={shown ? `${streakLabel(shown.days)}. Open your profile` : undefined}
      title={shown && !shown.activeToday ? "Finish a lesson or a quiz today to keep your streak going" : undefined}
      className={cn(
        "relative flex h-9 shrink-0 items-center gap-1 rounded-lg px-2 font-mono text-sm font-medium sm:h-10 sm:gap-1.5 sm:px-3",
        shown?.activeToday
          ? "bg-reward-tint text-reward-tint-foreground"
          : "bg-secondary text-muted-foreground hover:text-foreground",
        // Keeps its place while loading, so that the search box doesn't jump
        !shown && "invisible"
      )}
    >
      {flares > 0 && <Sparks key={`sparks-${flares}`} count={8} reach={34} />}
      <motion.span
        key={`flame-${flares}`}
        initial={flares > 0 ? { scale: 1.7, opacity: 0.4 } : false}
        animate={{ scale: 1, opacity: 1 }}
        transition={{ type: "spring", stiffness: 300, damping: 10, opacity: { duration: 0.2 } }}
      >
        <Flame size={16} aria-hidden="true" className={cn(shown?.activeToday && "fill-reward text-reward")} />
      </motion.span>
      <motion.span
        key={`days-${shown?.days}`}
        initial={flares > 0 ? { y: 10, opacity: 0 } : false}
        animate={{ y: 0, opacity: 1 }}
      >
        {shown?.days ?? 0}
      </motion.span>
    </Link>
  );
}
