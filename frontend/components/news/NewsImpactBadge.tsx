"use client";

import type { NewsImpact } from "@/types/news";

const IMPACT_CONFIG: Record<
  NewsImpact,
  { label: string; emoji: string; bg: string; text: string; border: string }
> = {
  POSITIVE: {
    label: "Positive",
    emoji: "↑",
    bg: "bg-emerald-500/10",
    text: "text-emerald-600 dark:text-emerald-400",
    border: "border-emerald-500/25",
  },
  NEGATIVE: {
    label: "Negative",
    emoji: "↓",
    bg: "bg-red-500/10",
    text: "text-red-600 dark:text-red-400",
    border: "border-red-500/25",
  },
  MIXED: {
    label: "Mixed",
    emoji: "~",
    bg: "bg-amber-500/10",
    text: "text-amber-600 dark:text-amber-400",
    border: "border-amber-500/25",
  },
  NEUTRAL: {
    label: "Neutral",
    emoji: "→",
    bg: "bg-secondary",
    text: "text-muted-foreground",
    border: "border-border",
  },
  UNKNOWN: {
    label: "Impact unclear",
    emoji: "?",
    bg: "bg-gray-500/8",
    text: "text-gray-500",
    border: "border-gray-700",
  },
};

interface NewsImpactBadgeProps {
  impact: NewsImpact;
  className?: string;
  showLabel?: boolean;
}

export function NewsImpactBadge({
  impact,
  className = "",
  showLabel = true,
}: NewsImpactBadgeProps) {
  if (impact === "UNKNOWN") return null;

  const cfg = IMPACT_CONFIG[impact];
  return (
    <span
      className={`inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-xs font-bold border ${cfg.bg} ${cfg.text} ${cfg.border} ${className}`}
    >
      <span>{cfg.emoji}</span>
      {showLabel && cfg.label}
    </span>
  );
}
