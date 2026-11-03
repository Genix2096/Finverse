"use client";

import { motion } from "framer-motion";
import { AgentPriority } from "@/types/agent";

interface Props {
  priority: AgentPriority;
  score?: number;
  className?: string;
}

const PRIORITY_CONFIG: Record<
  AgentPriority,
  { label: string; bg: string; text: string; ring: string }
> = {
  CRITICAL: {
    label: "Critical",
    bg: "bg-red-500/10",
    text: "text-red-600 dark:text-red-300",
    ring: "ring-red-500/30",
  },
  HIGH: {
    label: "High",
    bg: "bg-orange-500/10",
    text: "text-orange-600 dark:text-orange-300",
    ring: "ring-orange-500/30",
  },
  MEDIUM: {
    label: "Medium",
    bg: "bg-amber-500/10",
    text: "text-amber-600 dark:text-yellow-300",
    ring: "ring-amber-500/30",
  },
  LOW: {
    label: "Low",
    bg: "bg-secondary",
    text: "text-muted-foreground",
    ring: "ring-border",
  },
};

export default function AgentPriorityBadge({ priority, score, className = "" }: Props) {
  const config = PRIORITY_CONFIG[priority] ?? PRIORITY_CONFIG.LOW;

  return (
    <motion.span
      initial={{ scale: 0.9, opacity: 0 }}
      animate={{ scale: 1, opacity: 1 }}
      className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-xs font-semibold
        ring-1 ${config.bg} ${config.text} ${config.ring} ${className}`}
    >
      <span className="w-1.5 h-1.5 rounded-full bg-current animate-pulse" />
      {config.label}
      {score !== undefined && (
        <span className="opacity-60 font-normal">· {Math.round(score)}</span>
      )}
    </motion.span>
  );
}
