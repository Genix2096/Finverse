"use client";

import type { NewsImpact } from "@/types/news";

const IMPACT_CONFIG: Record<
  NewsImpact,
  { label: string; emoji: string; bg: string; text: string; border: string }
> = {
  POSITIVE: {
    label: "Positive",
    emoji: "↑",
    bg: "bg-positive/10",
    text: "text-positive",
    border: "border-positive/25",
  },
  NEGATIVE: {
    label: "Negative",
    emoji: "↓",
    bg: "bg-destructive/10",
    text: "text-destructive",
    border: "border-destructive/25",
  },
  MIXED: {
    label: "Mixed",
    emoji: "~",
    bg: "bg-warning/10",
    text: "text-warning",
    border: "border-warning/25",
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
    bg: "bg-secondary",
    text: "text-muted-foreground",
    border: "border-border",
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
      className={`inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-xs font-semibold border ${cfg.bg} ${cfg.text} ${cfg.border} ${className}`}
    >
      <span>{cfg.emoji}</span>
      {showLabel && cfg.label}
    </span>
  );
}
