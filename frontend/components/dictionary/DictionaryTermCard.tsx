"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import type { DictionaryTermSummary } from "@/types/dictionary";

interface DictionaryTermCardProps {
  term: DictionaryTermSummary;
  index?: number;
  onBookmarkToggle?: (id: string, isBookmarked: boolean) => void;
}

const DIFFICULTY_STYLES: Record<string, string> = {
  BEGINNER:     "text-positive bg-positive/10 border-positive/25",
  INTERMEDIATE: "text-amber-600 dark:text-amber-400 bg-amber-500/10 border-amber-500/25",
  ADVANCED:     "text-destructive bg-destructive/10 border-destructive/25",
};

const CATEGORY_ICONS: Record<string, string> = {
  "Personal Finance": "💰",
  "Banking":          "🏦",
  "Saving":           "🐷",
  "Investing":        "📈",
  "Stocks":           "📊",
  "Mutual Funds":     "🧩",
  "ETFs":             "⚡",
  "Bonds":            "📜",
  "Loans":            "🏠",
  "Insurance":        "🛡️",
  "Taxation":         "🧾",
  "Retirement":       "🌅",
  "Credit":           "💳",
  "Economics":        "🌐",
};

export function DictionaryTermCard({ term, index = 0, onBookmarkToggle }: DictionaryTermCardProps) {
  const icon = CATEGORY_ICONS[term.category] ?? "📚";

  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.04, duration: 0.25 }}
      whileHover={{ y: -2 }}
    >
      <Link
        href={`/dictionary/${term.slug}`}
        id={`dict-term-${term.slug}`}
        className="group flex items-start gap-3.5 p-4 rounded-2xl border border-border bg-card hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 block shadow-sm"
      >
        {/* Category icon */}
        <div className="w-10 h-10 rounded-xl bg-secondary border border-border flex items-center justify-center text-lg shrink-0">
          {icon}
        </div>

        {/* Content */}
        <div className="flex-1 min-w-0">
          <div className="flex items-start gap-2 justify-between mb-1">
            <div className="flex items-center gap-2 min-w-0">
              <h3 className="text-foreground font-bold text-sm group-hover:text-primary transition-colors truncate">
                {term.term}
              </h3>
              {term.abbreviation && (
                <span className="text-xs text-text-muted shrink-0 font-mono">({term.abbreviation})</span>
              )}
              {term.featured && (
                <span className="text-[10px] font-semibold px-1.5 py-0.5 rounded-md bg-primary/10 text-primary border border-primary/20 shrink-0">
                  Featured
                </span>
              )}
            </div>

            {/* Arrow */}
            <span className="text-text-muted group-hover:text-primary transition-colors shrink-0 text-xs mt-0.5">
              →
            </span>
          </div>

          <p className="text-xs text-muted-foreground line-clamp-2 leading-relaxed mb-2">
            {term.shortDefinition}
          </p>

          {/* Tags */}
          <div className="flex items-center gap-2">
            <span className="text-[10px] text-muted-foreground">{term.category}</span>
            <span className="text-text-muted">·</span>
            <span className={`text-[10px] font-bold px-1.5 py-0.5 rounded border ${DIFFICULTY_STYLES[term.difficulty]}`}>
              {term.difficulty}
            </span>
            {term.bookmarked && (
              <span className="text-[10px] text-primary">🔖 Saved</span>
            )}
          </div>
        </div>
      </Link>
    </motion.div>
  );
}
