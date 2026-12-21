"use client";

import { CheckCircle2 } from "lucide-react";
import { cn } from "@/lib/utils";

interface SolvedBadgeProps {
  size?: "sm" | "md";
  className?: string;
}

export default function SolvedBadge({ size = "md", className }: SolvedBadgeProps) {
  const isSm = size === "sm";
  return (
    <span
      className={cn(
        "flex items-center gap-1 rounded-md font-semibold uppercase tracking-wide",
        "bg-[rgba(16,185,129,0.12)] border border-[rgba(16,185,129,0.25)] text-emerald-800 dark:text-emerald-400",
        isSm ? "px-2 py-0.5 text-[10px]" : "px-2.5 py-1 text-xs",
        className
      )}
      role="status"
      aria-label="Discussion solved"
    >
      <CheckCircle2 size={isSm ? 10 : 12} />
      Solved
    </span>
  );
}
