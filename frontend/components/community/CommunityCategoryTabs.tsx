"use client";

import { useRef } from "react";
import { motion } from "framer-motion";
import { cn } from "@/lib/utils";
import type { CommunityCategory } from "@/types/community";

interface CommunityCategoryTabsProps {
  categories: CommunityCategory[];
  selected: string;
  onSelect: (slug: string) => void;
}

export default function CommunityCategoryTabs({
  categories,
  selected,
  onSelect,
}: CommunityCategoryTabsProps) {
  const scrollRef = useRef<HTMLDivElement>(null);

  const allCategories = [
    { id: "all", slug: "all", name: "All Topics", icon: "🌐", color: "#FF6B35" },
    ...categories,
  ];

  return (
    <div
      ref={scrollRef}
      className="flex gap-2 overflow-x-auto pb-1 scrollbar-none"
      role="tablist"
      aria-label="Community categories"
    >
      {allCategories.map((cat) => {
        const isActive = selected === cat.slug;
        return (
          <motion.button
            key={cat.slug}
            whileHover={{ scale: 1.02 }}
            whileTap={{ scale: 0.98 }}
            onClick={() => onSelect(cat.slug)}
            role="tab"
            aria-selected={isActive}
            className={cn(
              "flex shrink-0 items-center gap-2 rounded-xl px-4 py-2 text-sm font-medium transition-all duration-200 border",
              isActive
                ? "text-primary font-semibold border-primary/40 bg-primary/10"
                : "text-muted-foreground border-border bg-card hover:bg-secondary hover:text-foreground"
            )}
            style={isActive ? { boxShadow: `0 0 12px ${cat.color}30` } : undefined}
          >
            <span>{cat.icon}</span>
            <span>{cat.name}</span>
          </motion.button>
        );
      })}
    </div>
  );
}
