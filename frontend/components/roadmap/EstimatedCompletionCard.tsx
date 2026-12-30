"use client";

import { motion } from "framer-motion";
import { plural } from "@/lib/utils";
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
      className="p-5 rounded-2xl bg-card border border-border space-y-4"
    >
      <h3 className="text-xs font-semibold text-muted-foreground">
        Estimated Completion
      </h3>

      {/* Time remaining */}
      <div className="flex items-end gap-1">
        {hoursLeft > 0 && (
          <>
            <span className="text-3xl font-medium text-foreground font-mono">{hoursLeft}</span>
            <span className="text-muted-foreground text-sm mb-1">h</span>
          </>
        )}
        {minsLeft > 0 && (
          <>
            <span className="text-3xl font-medium text-foreground font-mono ml-1">{minsLeft}</span>
            <span className="text-muted-foreground text-sm mb-1">min</span>
          </>
        )}
        {stats.estimatedMinutesLeft === 0 && (
          <span className="text-2xl font-semibold text-positive">🎉 Done!</span>
        )}
      </div>

      <p className="text-xs text-muted-foreground">
        {daysLeft > 0
          ? `~${plural(daysLeft, "day")} at ${dailyStudyMinutes} min/day`
          : "Path completed!"}
      </p>

      {/* Nodes */}
      <div className="grid grid-cols-3 gap-2 pt-1 border-t border-border">
        {[
          { label: "Done", value: stats.completedNodes, color: "text-positive" },
          { label: "Left", value: stats.remainingNodes, color: "text-warning" },
          { label: "Total", value: stats.totalNodes, color: "text-foreground" },
        ].map((s) => (
          <div key={s.label} className="text-center">
            <p className={`text-lg font-medium font-mono ${s.color}`}>{s.value}</p>
            <p className="text-xs text-muted-foreground">{s.label}</p>
          </div>
        ))}
      </div>
    </motion.div>
  );
}
