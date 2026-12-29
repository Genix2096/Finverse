"use client";

import { useEffect, useState } from "react";
import { motion, useReducedMotion } from "framer-motion";
import { Portal } from "@/components/ui/Portal";
import { onRewards, streakLabel, streakLanded } from "@/lib/rewards";
import type { Badge } from "@/types/quiz";
import { BadgeCard, type FlyingBadge } from "./BadgeCard";
import { centreOf, flyTarget } from "./fly";
import { StreakFire } from "./StreakFire";

type Step =
  | { kind: "streak"; days: number }
  | { kind: "badges"; badges: Badge[] }
  | { kind: "flight"; flying: FlyingBadge[] };

/** Plays the rewards of a finished lesson or quiz one after another: first the streak, then the badges */
export function RewardsOverlay() {
  const reduceMotion = useReducedMotion();
  const [steps, setSteps] = useState<Step[]>([]);
  const [announcement, setAnnouncement] = useState("");
  const step = steps[0];

  useEffect(
    () =>
      onRewards(({ streak, badges }) => {
        const added: Step[] = [];
        if (streak) {
          added.push({ kind: "streak", days: streak });
          setAnnouncement(`${streakLabel(streak)}!`);
        }
        if (badges?.length) added.push({ kind: "badges", badges });
        setSteps((waiting) => [...waiting, ...added]);
      }),
    []
  );

  const next = (...first: Step[]) => setSteps((waiting) => [...first, ...waiting.slice(1)]);

  function landStreak(days: number) {
    streakLanded(days);
    next();
  }

  return (
    <>
      <span role="status" className="sr-only">{announcement}</span>
      {step?.kind === "streak" && (
        <Portal>
          {reduceMotion ? (
            <StillStreak onDone={() => landStreak(step.days)} />
          ) : (
            <StreakFire days={step.days} onLanded={() => landStreak(step.days)} />
          )}
        </Portal>
      )}
      {step?.kind === "badges" && (
        <BadgeCard
          badges={step.badges}
          onClose={(flying) => (reduceMotion || flying.length === 0 ? next() : next({ kind: "flight", flying }))}
        />
      )}
      {step?.kind === "flight" && (
        <Portal>
          <BadgeFlight flying={step.flying} onLanded={next} />
        </Portal>
      )}
    </>
  );
}

/** For people who ask for less motion: only the counter changes, with a fade */
function StillStreak({ onDone }: { onDone: () => void }) {
  return (
    <motion.span aria-hidden="true" initial={{ opacity: 0 }} animate={{ opacity: 1 }} transition={{ duration: 0.1 }} onAnimationComplete={onDone} />
  );
}

/** The badges shrink into the user's picture in the top bar */
function BadgeFlight({ flying, onLanded }: { flying: FlyingBadge[]; onLanded: () => void }) {
  const [target] = useState(() => centreOf("avatar"));

  function land() {
    flyTarget("avatar")?.animate?.([{ scale: 1 }, { scale: 1.25 }, { scale: 1 }], { duration: 350, easing: "ease-out" });
    onLanded();
  }

  return flying.map(({ id, icon, from }, i) => (
    <motion.span
      key={id}
      aria-hidden="true"
      className="pointer-events-none fixed z-50 -ml-10 -mt-10 flex h-20 w-20 items-center justify-center rounded-full border-2 border-reward bg-reward-tint text-4xl"
      style={{ left: from.x, top: from.y }}
      initial={{ x: 0, y: 0, scale: 1 }}
      animate={{ x: target.x - from.x, y: target.y - from.y, scale: 0.25 }}
      transition={{ duration: 0.6, delay: i * 0.08, x: { duration: 0.6, delay: i * 0.08, ease: "easeInOut" }, y: { duration: 0.6, delay: i * 0.08, ease: "easeIn" } }}
      onAnimationComplete={i === flying.length - 1 ? land : undefined}
    >
      {icon}
    </motion.span>
  ));
}
