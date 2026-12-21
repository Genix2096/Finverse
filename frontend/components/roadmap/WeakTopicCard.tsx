"use client";

import { CategoryIcon } from "@/components/ui/CategoryIcon";

import { motion } from "framer-motion";
import Link from "next/link";
import type { WeakTopic } from "@/types/roadmap";

interface WeakTopicCardProps {
  topic: WeakTopic;
  index?: number;
}

export function WeakTopicCard({ topic, index = 0 }: WeakTopicCardProps) {
  const pct = Math.round(topic.avgScore);
  const isVeryWeak = pct < 40;
  const isWeak = pct < 55;

  const scoreColor = isVeryWeak
    ? "text-destructive"
    : isWeak
    ? "text-amber-600 dark:text-amber-400"
    : "text-primary";

  const barColor = isVeryWeak
    ? "bg-destructive"
    : isWeak
    ? "bg-amber-500"
    : "bg-primary";

  const borderColor = isVeryWeak
    ? "border-destructive/25 bg-destructive/5"
    : isWeak
    ? "border-amber-500/25 bg-amber-500/5"
    : "border-primary/25 bg-primary/5";

  return (
    <motion.div
      initial={{ opacity: 0, x: -12 }}
      animate={{ opacity: 1, x: 0 }}
      transition={{ delay: index * 0.07 }}
      className={`p-4 rounded-xl border ${borderColor}`}
    >
      {/* Header */}
      <div className="flex items-start justify-between gap-2 mb-3">
        <div className="flex items-center gap-2 min-w-0">
          <span className="shrink-0 text-muted-foreground"><CategoryIcon name={topic.categoryIcon} size={18} /></span>
          <div className="min-w-0">
            <p className="text-sm font-bold text-foreground truncate">{topic.categoryName}</p>
            <p className="text-xs text-muted-foreground">{topic.attemptCount} quiz attempt{topic.attemptCount > 1 ? "s" : ""}</p>
          </div>
        </div>
        <span className={`text-xl font-black shrink-0 ${scoreColor}`}>{pct}%</span>
      </div>

      {/* Score bar */}
      <div className="h-1.5 bg-secondary rounded-full overflow-hidden mb-3">
        <motion.div
          className={`h-full rounded-full ${barColor}`}
          initial={{ width: 0 }}
          animate={{ width: `${pct}%` }}
          transition={{ duration: 0.8, delay: index * 0.07 + 0.2, ease: "easeOut" }}
        />
      </div>

      {/* Recommendation text */}
      <p className="text-xs text-muted-foreground mb-3">{topic.recommendation}</p>

      {/* CTA buttons */}
      <div className="flex items-center gap-2">
        <Link
          href={`/learn/${topic.categorySlug}/${topic.reviewLessonSlug}`}
          className="flex-1 text-center text-xs font-semibold py-1.5 px-3 rounded-lg bg-secondary border border-border text-foreground hover:bg-accent transition-colors"
        >
          📖 Review Lesson
        </Link>
        <Link
          href={`/quizzes/${topic.reviewLessonSlug}`}
          className="flex-1 text-center text-xs font-semibold py-1.5 px-3 rounded-lg bg-primary/10 border border-primary/25 text-primary hover:bg-primary/20 transition-colors"
        >
          🎯 Retake Quiz
        </Link>
      </div>
    </motion.div>
  );
}
