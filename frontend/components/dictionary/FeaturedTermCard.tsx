"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import type { DictionaryTermSummary } from "@/types/dictionary";

interface FeaturedTermCardProps {
  term: DictionaryTermSummary;
  index?: number;
}

const CATEGORY_ICONS: Record<string, string> = {
  "Personal Finance": "💰", "Banking": "🏦", "Saving": "🐷",
  "Investing": "📈", "Stocks": "📊", "Mutual Funds": "🧩",
  "ETFs": "⚡", "Bonds": "📜", "Loans": "🏠",
  "Insurance": "🛡️", "Taxation": "🧾", "Retirement": "🌅",
  "Credit": "💳", "Economics": "🌐",
};

const DIFFICULTY_COLORS: Record<string, string> = {
  BEGINNER:     "text-positive border-positive/25 bg-positive/10",
  INTERMEDIATE: "text-amber-600 dark:text-amber-400 border-amber-500/25 bg-amber-500/10",
  ADVANCED:     "text-destructive border-destructive/25 bg-destructive/10",
};

export function FeaturedTermCard({ term, index = 0 }: FeaturedTermCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.07 }}
      whileHover={{ scale: 1.02, y: -2 }}
      className="h-full"
    >
      <Link
        href={`/dictionary/${term.slug}`}
        id={`featured-term-${term.slug}`}
        className="flex flex-col h-full p-5 rounded-2xl border border-border bg-card hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 shadow-sm"
      >
        {/* Header */}
        <div className="flex items-start justify-between gap-2 mb-3">
          <span className="text-2xl">{CATEGORY_ICONS[term.category] ?? "📚"}</span>
          <span className={`text-[10px] font-bold px-2 py-0.5 rounded-full border ${DIFFICULTY_COLORS[term.difficulty]}`}>
            {term.difficulty}
          </span>
        </div>

        {/* Term */}
        <h3 className="text-foreground font-bold text-sm mb-1 leading-snug group-hover:text-primary transition-colors">
          {term.term}
          {term.abbreviation && (
            <span className="text-text-muted font-normal ml-1.5 text-xs font-mono">({term.abbreviation})</span>
          )}
        </h3>

        {/* Short def */}
        <p className="text-xs text-muted-foreground flex-1 line-clamp-3 leading-relaxed">
          {term.shortDefinition}
        </p>

        {/* Category footer */}
        <div className="flex items-center justify-between mt-3 pt-3 border-t border-border">
          <span className="text-xs text-muted-foreground">{term.category}</span>
          <span className="text-xs text-primary font-semibold group-hover:translate-x-0.5 transition-transform">Learn →</span>
        </div>
      </Link>
    </motion.div>
  );
}
