"use client";

import { motion } from "framer-motion";
import type { RoadmapStats } from "@/types/roadmap";

interface EstimatedCompletionCardProps {
  stats: RoadmapStats;
  dailyStudyMinutes?: number;
}

export function EstimatedCompletionCard({
  stats,
  dailyStudyMinutes = 30,
}: EstimatedCompletionCardProps) {
  const daysLeft = stats.estimatedMinutesLeft > 0
    ? Math.ceil(stats.estimatedMinutesLeft / dailyStudyMinutes)
    : 0;

  const hoursLeft = stats.estimatedHoursLeft;
  const minsLeft = stats.estimatedMinutesLeft % 60;

  return (
    <motion.div
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: 0.35 }}
      className="p-5 rounded-2xl bg-card border border-border space-y-4 shadow-sm"
    >
      <h3 className="text-xs font-semibold text-muted-foreground uppercase tracking-wider">
        Estimated Completion
      </h3>

      {/* Time remaining */}
      <div className="flex items-end gap-1">
        {hoursLeft > 0 && (
          <>
            <span className="text-3xl font-extrabold text-foreground font-mono">{hoursLeft}</span>
            <span className="text-muted-foreground text-sm mb-1 font-mono">h</span>
          </>
        )}
        {minsLeft > 0 && (
          <>
            <span className="text-3xl font-extrabold text-foreground font-mono ml-1">{minsLeft}</span>
            <span className="text-muted-foreground text-sm mb-1 font-mono">min</span>
          </>
        )}
        {stats.estimatedMinutesLeft === 0 && (
          <span className="text-2xl font-bold text-positive">🎉 Done!</span>
        )}
      </div>

      <p className="text-xs text-muted-foreground">
        {daysLeft > 0
          ? `~${daysLeft} day${daysLeft > 1 ? "s" : ""} at ${dailyStudyMinutes} min/day`
          : "Path completed!"}
      </p>

      {/* Nodes */}
      <div className="grid grid-cols-3 gap-2 pt-1 border-t border-border">
        {[
          { label: "Done", value: stats.completedNodes, color: "text-positive" },
          { label: "Left", value: stats.remainingNodes, color: "text-amber-500 dark:text-amber-400" },
          { label: "Total", value: stats.totalNodes, color: "text-foreground" },
        ].map((s) => (
          <div key={s.label} className="text-center">
            <p className={`text-lg font-bold font-mono ${s.color}`}>{s.value}</p>
            <p className="text-[10px] text-text-muted uppercase tracking-wider">{s.label}</p>
          </div>
        ))}
      </div>
    </motion.div>
  );
}
