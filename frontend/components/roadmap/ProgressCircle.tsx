"use client";

import { useEffect, useRef } from "react";
import { motion, useInView, useMotionValue, useSpring } from "framer-motion";
import type { RoadmapStats } from "@/types/roadmap";

interface ProgressCircleProps {
  stats: RoadmapStats;
}

function AnimatedCounter({ value }: { value: number }) {
  const ref = useRef<HTMLSpanElement>(null);
  const motionVal = useMotionValue(0);
  const spring = useSpring(motionVal, { stiffness: 60, damping: 18 });

  useEffect(() => {
    motionVal.set(value);
  }, [value, motionVal]);

  useEffect(() => {
    return spring.on("change", (v) => {
      if (ref.current) ref.current.textContent = Math.round(v).toString();
    });
  }, [spring]);

  return <span ref={ref}>0</span>;
}

export function ProgressCircle({ stats }: ProgressCircleProps) {
  const ref = useRef<HTMLDivElement>(null);
  const isInView = useInView(ref, { once: true });

  const radius = 54;
  const circumference = 2 * Math.PI * radius;
  const pct = stats.progressPercentage;

  return (
    <motion.div
      ref={ref}
      initial={{ opacity: 0, scale: 0.9 }}
      animate={isInView ? { opacity: 1, scale: 1 } : {}}
      transition={{ duration: 0.6, ease: "easeOut" }}
      className="flex flex-col items-center gap-6"
    >
      {/* SVG circle */}
      <div className="relative w-40 h-40">
        <svg className="w-full h-full -rotate-90" viewBox="0 0 128 128">
          {/* Track */}
          <circle
            cx="64"
            cy="64"
            r={radius}
            fill="none"
            stroke="currentColor"
            className="text-secondary"
            strokeWidth="10"
          />
          {/* Progress arc */}
          <motion.circle
            cx="64"
            cy="64"
            r={radius}
            fill="none"
            stroke="url(#progressGrad)"
            strokeWidth="10"
            strokeLinecap="round"
            strokeDasharray={circumference}
            initial={{ strokeDashoffset: circumference }}
            animate={
              isInView
                ? { strokeDashoffset: circumference * (1 - pct / 100) }
                : {}
            }
            transition={{ duration: 1.2, ease: "easeOut", delay: 0.2 }}
          />
          <defs>
            <linearGradient id="progressGrad" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%" stopColor="#55D98A" />
              <stop offset="100%" stopColor="#34D399" />
            </linearGradient>
          </defs>
        </svg>
        {/* Center text */}
        <div className="absolute inset-0 flex flex-col items-center justify-center">
          <span className="text-3xl font-bold text-foreground tabular-nums">
            {isInView ? <AnimatedCounter value={pct} /> : 0}
            <span className="text-lg text-muted-foreground">%</span>
          </span>
          <span className="text-xs text-muted-foreground mt-0.5">complete</span>
        </div>
      </div>

      {/* Stats grid */}
      <div className="grid grid-cols-3 gap-4 w-full">
        {[
          { label: "Completed", value: stats.completedNodes, color: "text-positive" },
          { label: "Remaining", value: stats.remainingNodes, color: "text-amber-500 dark:text-amber-400" },
          { label: "Total", value: stats.totalNodes, color: "text-foreground" },
        ].map((s) => (
          <div key={s.label} className="flex flex-col items-center gap-1">
            <span className={`text-2xl font-bold tabular-nums ${s.color}`}>
              {s.value}
            </span>
            <span className="text-xs text-muted-foreground">{s.label}</span>
          </div>
        ))}
      </div>

      {/* Hours remaining */}
      {stats.estimatedMinutesLeft > 0 && (
        <div className="text-center">
          <p className="text-sm text-muted-foreground">
            <span className="text-foreground font-semibold">
              {stats.estimatedHoursLeft > 0
                ? `~${stats.estimatedHoursLeft}h ${stats.estimatedMinutesLeft % 60}m`
                : `~${stats.estimatedMinutesLeft}m`}
            </span>{" "}
            of learning left
          </p>
        </div>
      )}
    </motion.div>
  );
}
