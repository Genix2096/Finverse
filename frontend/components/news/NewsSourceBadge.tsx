"use client";

import { getCategoryMeta } from "@/types/news";
import type { NewsCategory } from "@/types/news";
import { readableColor } from "@/lib/utils";

interface NewsSourceBadgeProps {
  source: string;
  className?: string;
}

export function NewsSourceBadge({ source, className = "" }: NewsSourceBadgeProps) {
  return (
    <span
      className={`inline-flex items-center gap-1 text-xs font-medium text-muted-foreground ${className}`}
    >
      <span className="w-1.5 h-1.5 rounded-full bg-muted-foreground shrink-0" />
      {source}
    </span>
  );
}

interface NewsCategoryBadgeProps {
  category: NewsCategory;
  className?: string;
}

export function NewsCategoryBadge({ category, className = "" }: NewsCategoryBadgeProps) {
  const meta = getCategoryMeta(category);
  return (
    <span
      className={`inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-xs font-bold border ${className}`}
      style={{
        background: `${meta.color}18`,
        borderColor: `${meta.color}40`,
        color: readableColor(meta.color),
      }}
    >
      <span>{meta.emoji}</span>
      {meta.label}
    </span>
  );
}
