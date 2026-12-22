"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import type { DictionaryTermSummary } from "@/types/dictionary";
import { sentenceCase } from "@/lib/utils";

interface DictionaryTermCardProps {
  term: DictionaryTermSummary;
  index?: number;
}

const DIFFICULTY_STYLES: Record<string, string> = {
  BEGINNER:     "text-positive bg-positive/10 border-positive/25",
  INTERMEDIATE: "text-warning bg-warning/10 border-warning/25",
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

export function DictionaryTermCard({ term, index = 0 }: DictionaryTermCardProps) {
  const icon = CATEGORY_ICONS[term.category] ?? "📚";

  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.04, duration: 0.25 }}
    >
      <Link
        href={`/dictionary/${term.slug}`}
        id={`dict-term-${term.slug}`}
        className="pressable group flex items-start gap-3.5 p-4 rounded-2xl border border-border bg-card hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 block"
      >
        {/* Category icon */}
        <div className="w-10 h-10 rounded-xl bg-secondary border border-border flex items-center justify-center text-lg shrink-0">
          {icon}
        </div>

        {/* Content */}
        <div className="flex-1 min-w-0">
          <div className="flex items-start gap-2 justify-between mb-1">
            <div className="flex items-center gap-2 min-w-0">
              <h3 className="text-foreground font-semibold text-sm group-hover:text-primary transition-colors truncate">
                {term.term}
              </h3>
              {term.abbreviation && (
                <span className="text-xs text-muted-foreground shrink-0">({term.abbreviation})</span>
              )}
              {term.featured && (
                <span className="text-xs font-semibold px-1.5 py-0.5 rounded-md bg-primary/10 text-primary border border-primary/20 shrink-0">
                  Featured
                </span>
              )}
            </div>

            {/* Arrow */}
            <span className="text-muted-foreground group-hover:text-primary transition-colors shrink-0 text-xs mt-0.5">
              →
            </span>
          </div>

          <p className="text-xs text-muted-foreground line-clamp-2 leading-relaxed mb-2">
            {term.shortDefinition}
          </p>

          {/* Tags */}
          <div className="flex items-center gap-2">
            <span className="text-xs text-muted-foreground">{term.category}</span>
            <span className="text-muted-foreground">·</span>
            <span className={`text-xs font-semibold px-1.5 py-0.5 rounded border ${DIFFICULTY_STYLES[term.difficulty]}`}>
              {sentenceCase(term.difficulty)}
            </span>
            {term.bookmarked && (
              <span className="text-xs text-primary">🔖 Saved</span>
            )}
          </div>
        </div>
      </Link>
    </motion.div>
  );
}
