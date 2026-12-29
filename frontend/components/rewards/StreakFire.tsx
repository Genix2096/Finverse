"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import { BIG_STREAKS, streakLabel } from "@/lib/rewards";
import { centreOf } from "./fly";
import { Sparks } from "./Sparks";

const FLAME =
  "M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z";

/** Seconds in the middle of the screen, then seconds in the air */
const SHOW = 0.95;
const FLY = 0.7;
/** Embers that follow the flame, each a little later and smaller */
const EMBERS = [0.05, 0.1, 0.15, 0.2];

interface StreakFireProps {
  days: number;
  onLanded: () => void;
}

/** A flame that lights up in the middle of the screen and flies to the streak in the top bar */
export function StreakFire({ days, onLanded }: StreakFireProps) {
  const big = BIG_STREAKS.includes(days);
  const size = big ? 168 : 112;
  const [path] = useState(() => {
    const target = centreOf("streak");
    return { x: target.x - window.innerWidth / 2, y: target.y - window.innerHeight / 2 };
  });
  // Moving sideways first and up later bends the path into a curve
  const flight = (delay: number) => ({
    x: { delay, duration: FLY, ease: "easeInOut" as const },
    y: { delay, duration: FLY, ease: "easeIn" as const },
  });

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-50 flex items-center justify-center">
      {EMBERS.map((lag, i) => (
        <motion.span
          key={lag}
          className="absolute rounded-full bg-reward"
          style={{ width: 14 - i * 2, height: 14 - i * 2 }}
          initial={{ x: 0, y: 0, opacity: 0 }}
          animate={{ ...path, opacity: [0, 0.8, 0] }}
          transition={{ ...flight(SHOW + lag), opacity: { delay: SHOW + lag, duration: FLY } }}
        />
      ))}
      <motion.div
        className="relative"
        initial={{ x: 0, y: 0, scale: 0 }}
        animate={{ ...path, scale: [0, 1.15, 1, 1, 24 / size] }}
        transition={{
          ...flight(SHOW),
          scale: { duration: SHOW + FLY, times: [0, 0.2, 0.3, SHOW / (SHOW + FLY), 1], ease: "easeInOut" },
        }}
        onAnimationComplete={onLanded}
      >
        <Sparks count={big ? 16 : 10} reach={big ? 170 : 110} delay={0.2} />
        <motion.svg
          viewBox="0 0 24 24"
          width={size}
          height={size}
          className="relative origin-bottom"
          animate={{ scaleY: [1, 1.08, 0.97, 1.05, 1], skewX: [0, 3, -3, 2, 0] }}
          transition={{ duration: 0.5, repeat: Infinity }}
        >
          <path d={FLAME} fill="var(--reward)" />
          <path
            d={FLAME}
            fill="color-mix(in srgb, var(--reward) 45%, white)"
            transform="translate(6 10.6) scale(0.5)"
          />
        </motion.svg>
        <motion.p
          className="absolute left-1/2 top-full mt-2 -translate-x-1/2 whitespace-nowrap rounded-full bg-reward-tint px-4 py-1.5 text-lg font-semibold text-reward-tint-foreground"
          initial={{ opacity: 0 }}
          animate={{ opacity: [0, 1, 1, 0] }}
          transition={{ duration: SHOW, times: [0, 0.3, 0.8, 1] }}
        >
          {streakLabel(days)}!
        </motion.p>
      </motion.div>
    </div>
  );
}
