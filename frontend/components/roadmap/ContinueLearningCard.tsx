"use client";

import { motion } from "framer-motion";
import { Play, Clock, ChevronRight } from "lucide-react";
import Link from "next/link";
import type { UserLearningPath } from "@/types/roadmap";

interface ContinueLearningCardProps {
  enrollment: UserLearningPath;
  /** Category of the current lesson, which lesson URLs are nested under. */
  categorySlug?: string;
}

export function ContinueLearningCard({
  enrollment,
  categorySlug,
}: ContinueLearningCardProps) {
  const hasCurrentLesson =
    enrollment.currentLessonSlug && enrollment.currentLessonTitle;

  return (
    <motion.div
      initial={{ opacity: 0, x: 20 }}
      animate={{ opacity: 1, x: 0 }}
      transition={{ duration: 0.5 }}
      className="rounded-2xl border border-border bg-card p-5 shadow-sm"
    >
      <div className="flex items-start gap-4">
        {/* Play icon */}
        <motion.div
          animate={{ scale: [1, 1.05, 1] }}
          transition={{ repeat: Infinity, duration: 2.5, ease: "easeInOut" }}
          className="flex-shrink-0 flex items-center justify-center w-11 h-11 rounded-xl bg-secondary border border-border"
        >
          <Play className="w-4 h-4 text-positive fill-positive" />
        </motion.div>

        <div className="flex-1 min-w-0">
          <p className="text-xs font-semibold text-positive uppercase tracking-wider mb-0.5">
            Continue Learning
          </p>
          <p className="text-sm font-semibold text-foreground truncate">
            {hasCurrentLesson
              ? enrollment.currentLessonTitle
              : "Start Your Journey"}
          </p>
          <div className="flex items-center gap-2 mt-2">
            <div className="h-1.5 flex-1 rounded-full bg-secondary overflow-hidden">
              <motion.div
                className="h-full rounded-full bg-positive"
                initial={{ width: 0 }}
                animate={{ width: `${enrollment.progressPercentage}%` }}
                transition={{ duration: 0.8, ease: "easeOut" }}
              />
            </div>
            <span className="text-xs font-mono text-muted-foreground whitespace-nowrap">
              {enrollment.progressPercentage}%
            </span>
          </div>
        </div>

        {/* Arrow button */}
        {hasCurrentLesson && (
          <Link
            href={categorySlug ? `/learn/${categorySlug}/${enrollment.currentLessonSlug}` : "/learn"}
            id="continue-learning-btn"
            className="pressable flex-shrink-0 flex items-center justify-center w-9 h-9 rounded-xl bg-secondary hover:bg-accent border border-border text-foreground transition-all group"
          >
            <ChevronRight className="w-4 h-4 group-hover:translate-x-0.5 transition-transform" />
          </Link>
        )}
      </div>

      {/* Estimated time */}
      {enrollment.learningPath.estimatedTotalMinutes > 0 && (
        <div className="mt-4 pt-4 border-t border-border flex items-center gap-1.5 text-xs text-muted-foreground">
          <Clock className="w-3 h-3" />
          <span>
            ~
            {Math.ceil(
              (enrollment.learningPath.estimatedTotalMinutes *
                (100 - enrollment.progressPercentage)) /
                100 /
                60
            )}
            h remaining in this path
          </span>
        </div>
      )}
    </motion.div>
  );
}
