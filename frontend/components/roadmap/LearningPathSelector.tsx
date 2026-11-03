"use client";

import { motion } from "framer-motion";
import { Check } from "lucide-react";
import type { LearningPath } from "@/types/roadmap";

interface LearningPathSelectorProps {
  paths: LearningPath[];
  activePath: string;
  onSelect: (slug: string) => void;
  isAuthenticated: boolean;
}

export function LearningPathSelector({
  paths,
  activePath,
  onSelect,
  isAuthenticated,
}: LearningPathSelectorProps) {
  return (
    <div className="w-full">
      <div className="flex items-center justify-between mb-3.5">
        <h2 className="text-base font-bold text-foreground">Learning Paths</h2>
        {!isAuthenticated && (
          <span className="text-xs text-muted-foreground bg-card border border-border px-3 py-1 rounded-full">
            Sign in to track progress
          </span>
        )}
      </div>

      {/* Horizontal scrollable track */}
      <div className="flex gap-3 overflow-x-auto pb-2 scrollbar-none snap-x snap-mandatory">
        {paths.map((path, i) => {
          const isActive = path.slug === activePath;
          return (
            <motion.button
              key={path.id}
              id={`path-selector-${path.slug}`}
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: i * 0.04 }}
              onClick={() => onSelect(path.slug)}
              whileHover={{ scale: 1.01 }}
              whileTap={{ scale: 0.99 }}
              className={`
                snap-start flex-shrink-0 flex flex-col gap-2 p-4 rounded-xl border text-left
                transition-all duration-200 cursor-pointer min-w-[190px] max-w-[230px]
                ${
                  isActive
                    ? "border-positive/50 bg-secondary shadow-sm"
                    : "border-border bg-card hover:border-border/80 hover:bg-secondary/60"
                }
              `}
            >
              {/* Icon + active check */}
              <div className="flex items-center justify-between">
                <span
                  className="text-2xl"
                  style={{ color: isActive ? path.color : undefined }}
                >
                  {iconToEmoji(path.icon)}
                </span>
                {isActive && (
                  <span className="flex items-center justify-center w-5 h-5 rounded-full bg-positive">
                    <Check className="w-3 h-3 text-positive-foreground" strokeWidth={3} />
                  </span>
                )}
              </div>

              {/* Title */}
              <p
                className={`text-sm leading-tight ${
                  isActive ? "text-foreground font-semibold" : "text-muted-foreground"
                }`}
              >
                {path.title}
              </p>

              {/* Meta */}
              <div className="flex items-center gap-2 text-xs text-text-muted">
                <span>{path.nodeCount} lessons</span>
                <span>·</span>
                <span>
                  {Math.ceil(path.estimatedTotalMinutes / 60)}h
                </span>
              </div>
            </motion.button>
          );
        })}
      </div>
    </div>
  );
}

function iconToEmoji(icon: string): string {
  const map: Record<string, string> = {
    Wallet: "💰",
    TrendingUp: "📈",
    BarChart3: "📊",
    PieChart: "🥧",
    Sunset: "🌅",
    FileText: "📄",
    Shield: "🛡️",
    BookOpen: "📚",
    PiggyBank: "🐷",
    Building2: "🏦",
    Activity: "⚡",
    ShieldCheck: "✅",
    Star: "⭐",
    Umbrella: "☂️",
    CreditCard: "💳",
  };
  return map[icon] ?? "📖";
}
