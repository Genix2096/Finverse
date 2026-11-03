"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import type { LearningPath } from "@/types/roadmap";

interface LearningPathCardProps {
  path: LearningPath;
  isActive?: boolean;
  isEnrolled?: boolean;
  onSelect?: (slug: string) => void;
  delay?: number;
}

export function LearningPathCard({
  path,
  isActive = false,
  isEnrolled = false,
  onSelect,
  delay = 0,
}: LearningPathCardProps) {
  const hours = Math.ceil(path.estimatedTotalMinutes / 60);

  return (
    <motion.button
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay, duration: 0.3 }}
      whileHover={{ scale: 1.02, y: -2 }}
      whileTap={{ scale: 0.98 }}
      onClick={() => onSelect?.(path.slug)}
      className={`w-full text-left p-5 rounded-2xl border transition-all duration-200 ${
        isActive
          ? "border-primary/50 bg-primary/10 shadow-sm"
          : "border-border bg-card hover:border-border/80 hover:bg-secondary/60"
      }`}
    >
      {/* Header */}
      <div className="flex items-start justify-between gap-3 mb-3">
        <div
          className="flex items-center justify-center w-10 h-10 rounded-xl text-xl shrink-0"
          style={{ backgroundColor: path.color + "20", border: `1px solid ${path.color}40` }}
        >
          <span>📚</span>
        </div>
        <div className="flex gap-2 shrink-0">
          {isActive && (
            <span className="text-xs font-bold px-2 py-0.5 rounded-full bg-primary/20 text-primary border border-primary/30">
              Active
            </span>
          )}
          {isEnrolled && !isActive && (
            <span className="text-xs font-bold px-2 py-0.5 rounded-full bg-positive/20 text-positive border border-positive/30">
              Enrolled
            </span>
          )}
        </div>
      </div>

      {/* Title */}
      <h3
        className={`font-bold text-sm mb-1.5 leading-snug ${
          isActive ? "text-foreground" : "text-muted-foreground"
        }`}
      >
        {path.title}
      </h3>

      {/* Description */}
      <p className="text-xs text-muted-foreground line-clamp-2 mb-3 leading-relaxed">
        {path.description}
      </p>

      {/* Stats */}
      <div className="flex items-center gap-3 text-xs text-text-muted">
        <span>📖 {path.nodeCount} lessons</span>
        <span>⏱ ~{hours}h</span>
      </div>

      {/* Active indicator bar */}
      {isActive && (
        <motion.div
          className="mt-3 h-0.5 rounded-full"
          style={{ backgroundColor: path.color }}
          initial={{ scaleX: 0 }}
          animate={{ scaleX: 1 }}
          transition={{ duration: 0.4 }}
        />
      )}
    </motion.button>
  );
}
