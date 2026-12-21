"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import { ChevronRight, BookOpen, Clock } from "lucide-react";
import type { RoadmapNode } from "@/types/roadmap";

interface CurrentLessonCardProps {
  node: RoadmapNode;
  pathTitle?: string;
}

const DIFFICULTY_COLORS = {
  BEGINNER: "text-emerald-800 dark:text-emerald-400 bg-emerald-500/10 border-emerald-500/20",
  INTERMEDIATE: "text-amber-800 dark:text-amber-400 bg-amber-500/10 border-amber-500/20",
  ADVANCED: "text-destructive bg-destructive/10 border-destructive/20",
} as const;

export function CurrentLessonCard({ node, pathTitle }: CurrentLessonCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: 0.15 }}
      className="relative overflow-hidden p-5 rounded-2xl bg-card border border-primary/30 shadow-sm"
    >
      {/* Animated ring */}
      <motion.div
        className="absolute inset-0 rounded-2xl ring-1 ring-primary/20"
        animate={{ opacity: [0.4, 0.9, 0.4] }}
        transition={{ repeat: Infinity, duration: 2.5, ease: "easeInOut" }}
      />

      {/* Label */}
      <div className="flex items-center gap-2 mb-3">
        <motion.div
          className="w-2 h-2 rounded-full bg-primary"
          animate={{ scale: [1, 1.4, 1] }}
          transition={{ repeat: Infinity, duration: 1.6 }}
        />
        <span className="text-xs font-bold text-primary uppercase tracking-wider">
          Current Lesson
        </span>
      </div>

      {/* Lesson info */}
      <h3 className="text-foreground font-bold text-base leading-snug mb-1.5">
        {node.nodeTitle || node.lessonTitle}
      </h3>

      {pathTitle && (
        <p className="text-xs text-muted-foreground mb-3">📚 {pathTitle}</p>
      )}

      <div className="flex items-center gap-3 text-xs text-muted-foreground mb-4">
        <span className={`flex items-center gap-1 px-2 py-0.5 rounded-full border text-xs font-medium ${DIFFICULTY_COLORS[node.difficulty]}`}>
          {node.difficulty}
        </span>
        <span className="flex items-center gap-1">
          <Clock className="w-3 h-3" />
          {node.estimatedCompletionTime} min
        </span>
        <span className="flex items-center gap-1">
          <BookOpen className="w-3 h-3" />
          {node.categoryName}
        </span>
      </div>

      {/* CTA */}
      <Link
        href={`/learn/${node.categorySlug}/${node.lessonSlug}`}
        id={`current-lesson-cta-${node.lessonSlug}`}
        className="flex items-center justify-between gap-2 px-4 py-2.5 rounded-xl bg-primary text-primary-foreground text-sm font-bold hover:bg-primary/90 transition-all shadow-sm group"
      >
        <span>Continue Learning</span>
        <ChevronRight className="w-4 h-4 group-hover:translate-x-0.5 transition-transform" />
      </Link>
    </motion.div>
  );
}
