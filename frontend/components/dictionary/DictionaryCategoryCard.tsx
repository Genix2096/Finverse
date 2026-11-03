"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import type { DictionaryCategoryDto } from "@/types/dictionary";

interface DictionaryCategoryCardProps {
  category: DictionaryCategoryDto;
  isActive?: boolean;
  onClick?: () => void;
  index?: number;
}

export function DictionaryCategoryCard({ category, isActive = false, onClick, index = 0 }: DictionaryCategoryCardProps) {
  return (
    <motion.button
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      transition={{ delay: index * 0.04 }}
      whileHover={{ scale: 1.03 }}
      whileTap={{ scale: 0.97 }}
      onClick={onClick}
      id={`dict-category-${category.name.replace(/\s+/g, "-").toLowerCase()}`}
      className={`w-full text-left p-4 rounded-2xl border transition-all duration-200 cursor-pointer ${
        isActive
          ? "border-primary/50 bg-primary/10 shadow-sm"
          : "border-border bg-card hover:border-border-strong hover:bg-secondary/40"
      }`}
    >
      <div className="flex items-center gap-3">
        <span className="text-2xl">{category.icon}</span>
        <div className="min-w-0">
          <p className={`font-bold text-sm truncate ${isActive ? "text-primary" : "text-foreground"}`}>
            {category.name}
          </p>
          <p className="text-xs text-muted-foreground mt-0.5">
            {category.termCount} term{category.termCount !== 1 ? "s" : ""}
          </p>
        </div>
      </div>
    </motion.button>
  );
}
