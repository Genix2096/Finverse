"use client";

import { motion } from "framer-motion";
import { Clock, ArrowRight, BookOpen, Zap } from "lucide-react";
import Link from "next/link";
import type { Recommendation } from "@/types/roadmap";

interface RecommendationCardProps {
  recommendation: Recommendation;
}

const DIFFICULTY_LABELS = {
  BEGINNER: { label: "Beginner", color: "text-emerald-600 dark:text-emerald-400 bg-emerald-500/10" },
  INTERMEDIATE: { label: "Intermediate", color: "text-amber-600 dark:text-amber-400 bg-amber-500/10" },
  ADVANCED: { label: "Advanced", color: "text-rose-600 dark:text-rose-400 bg-rose-500/10" },
} as const;

export function RecommendationCard({ recommendation }: RecommendationCardProps) {
  const { nextLesson, pathTitle, estimatedStudyMinutes, progressPercentage, completedNodes, totalNodes } =
    recommendation;

  const diff = nextLesson.difficulty as keyof typeof DIFFICULTY_LABELS;
  const diffConfig = DIFFICULTY_LABELS[diff] ?? DIFFICULTY_LABELS.BEGINNER;

  return (
    <motion.div
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.4, delay: 0.2 }}
      className="relative rounded-2xl border border-border bg-card shadow-sm overflow-hidden"
    >
      <div className="p-6">
        {/* Header */}
        <div className="flex items-center gap-2.5 mb-4">
          <div className="flex items-center justify-center w-8 h-8 rounded-lg bg-secondary border border-border">
            <Zap className="w-4 h-4 text-primary" />
          </div>
          <div>
            <p className="text-xs font-semibold text-primary uppercase tracking-wider">
              Up Next
            </p>
            <p className="text-xs text-muted-foreground">{pathTitle}</p>
          </div>
          <div className="ml-auto text-right">
            <p className="text-xs text-text-muted">Progress</p>
            <p className="text-sm font-bold text-foreground font-mono">
              {completedNodes}/{totalNodes}
            </p>
          </div>
        </div>

        {/* Lesson info */}
        <div className="mb-5">
          <h3 className="text-base sm:text-lg font-bold text-foreground leading-tight mb-2">
            {nextLesson.title}
          </h3>
          <p className="text-xs sm:text-sm text-muted-foreground line-clamp-2 mb-3">
            {nextLesson.description}
          </p>
          <div className="flex items-center gap-3">
            <span
              className={`inline-flex items-center gap-1 text-xs font-medium px-2.5 py-1 rounded-full ${diffConfig.color}`}
            >
              {diffConfig.label}
            </span>
            <span className="flex items-center gap-1 text-xs text-muted-foreground">
              <Clock className="w-3 h-3 text-positive" />
              {estimatedStudyMinutes} min
            </span>
            <span className="flex items-center gap-1 text-xs text-muted-foreground">
              <BookOpen className="w-3 h-3 text-muted-foreground" />
              {nextLesson.categoryName}
            </span>
          </div>
        </div>

        {/* Progress bar */}
        <div className="mb-5">
          <div className="flex justify-between text-xs text-muted-foreground mb-1.5 font-mono">
            <span>Path Progress</span>
            <span>{progressPercentage}%</span>
          </div>
          <div className="h-1.5 rounded-full bg-secondary overflow-hidden">
            <motion.div
              className="h-full rounded-full bg-positive"
              initial={{ width: 0 }}
              animate={{ width: `${progressPercentage}%` }}
              transition={{ duration: 0.8, ease: "easeOut", delay: 0.3 }}
            />
          </div>
        </div>

        {/* CTA */}
        <Link
          href={`/learn/${nextLesson.categorySlug}/${nextLesson.slug}`}
          id="recommendation-start-btn"
          className="group flex items-center justify-center gap-2 w-full py-2.5 px-4 rounded-xl font-semibold text-xs sm:text-sm text-primary-foreground bg-primary hover:bg-primary/90 transition-all shadow-sm"
        >
          <span>Start Learning</span>
          <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
        </Link>
      </div>
    </motion.div>
  );
}
