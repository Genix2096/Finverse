"use client";

import { motion } from "framer-motion";

const LEGEND_ITEMS = [
  {
    state: "COMPLETED",
    label: "Completed",
    color: "bg-[#55D98A]",
    ring: "ring-[#55D98A]/30",
    description: "You've finished this lesson",
  },
  {
    state: "CURRENT",
    label: "Current",
    color: "bg-[#FF6B35]",
    ring: "ring-[#FF6B35]/30",
    description: "Your active lesson",
  },
  {
    state: "UNLOCKED",
    label: "Unlocked",
    color: "bg-amber-400",
    ring: "ring-amber-400/30",
    description: "Ready to start",
  },
  {
    state: "LOCKED",
    label: "Locked",
    color: "bg-zinc-600",
    ring: "ring-zinc-600/30",
    description: "Complete prerequisites first",
  },
] as const;

export function RoadmapLegend() {
  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: 0.2 }}
      className="flex flex-wrap items-center gap-4 px-4 py-3 rounded-xl bg-card border border-border"
    >
      <span className="text-xs font-semibold text-text-muted uppercase tracking-wider mr-2">
        Legend
      </span>
      {LEGEND_ITEMS.map((item) => (
        <div key={item.state} className="flex items-center gap-2 group">
          <div
            className={`w-2.5 h-2.5 rounded-full ${item.color} ring-2 ${item.ring} ring-offset-1 ring-offset-transparent`}
          />
          <span className="text-xs text-muted-foreground group-hover:text-foreground transition-colors">
            {item.label}
          </span>
        </div>
      ))}
    </motion.div>
  );
}
