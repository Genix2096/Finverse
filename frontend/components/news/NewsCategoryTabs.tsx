"use client";

import type { NewsCategory } from "@/types/news";
import { NEWS_CATEGORIES } from "@/types/news";
import { motion } from "framer-motion";
import { ScrollRow } from "@/components/ui/ScrollRow";
import { cn } from "@/lib/utils";

interface NewsCategoryTabsProps {
  active: NewsCategory | null;
  onChange: (cat: NewsCategory | null) => void;
  className?: string;
}

export function NewsCategoryTabs({
  active,
  onChange,
  className = "",
}: NewsCategoryTabsProps) {
  return (
    <ScrollRow
      className={cn("items-center gap-2 pb-1", className)}
      role="tablist"
      aria-label="News categories"
    >
      {/* All tab */}
      <button
        role="tab"
        aria-selected={active === null}
        onClick={() => onChange(null)}
        className={`shrink-0 flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-sm font-semibold
                    border transition-all duration-200 
                    cursor-pointer
                    ${
                      active === null
                        ? "bg-primary/15 border-primary/30 text-primary"
                        : "bg-secondary border-border text-muted-foreground hover:text-foreground hover:border-border-strong"
                    }`}
      >
        🌐 All
      </button>

      {NEWS_CATEGORIES.map((cat) => (
        <button
          key={cat.value}
          role="tab"
          aria-selected={active === cat.value}
          onClick={() => onChange(active === cat.value ? null : cat.value)}
          className={`shrink-0 flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-sm font-semibold
                      border transition-all duration-200 whitespace-nowrap cursor-pointer
                      
                      ${
                        active === cat.value
                          ? "bg-primary-tint text-primary-tint-foreground border-primary/40"
                          : "bg-secondary border-border text-muted-foreground hover:text-foreground hover:border-border-strong"
                      }`}
        >
          <motion.span
            animate={{ scale: active === cat.value ? 1.1 : 1 }}
            transition={{ type: "spring", stiffness: 400 }}
          >
            {cat.emoji}
          </motion.span>
          {cat.label}
        </button>
      ))}
    </ScrollRow>
  );
}
