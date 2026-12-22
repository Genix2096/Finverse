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
    bg: "bg-destructive/10",
    text: "text-destructive",
    ring: "ring-destructive/30",
  },
  HIGH: {
    label: "High",
    bg: "bg-primary/10",
    text: "text-primary",
    ring: "ring-primary/30",
  },
  MEDIUM: {
    label: "Medium",
    bg: "bg-warning/10",
    text: "text-warning",
    ring: "ring-warning/30",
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
        <span className="font-normal">· {Math.round(score)}</span>
      )}
    </motion.span>
  );
}
