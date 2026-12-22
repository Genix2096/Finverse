"use client";

import { motion } from "framer-motion";

interface QuizProgressProps {
  current: number; // 1-indexed current question
  total: number;
  score: number;
  maxScore: number;
}

export default function QuizProgress({
  current,
  total,
  score,
  maxScore,
}: QuizProgressProps) {
  const pct = total > 0 ? ((current - 1) / total) * 100 : 0;

  return (
    <div className="space-y-3">
      {/* Header row */}
      <div className="flex items-center justify-between text-sm">
        <span className="text-muted-foreground font-medium">
          Question{" "}
          <span className="text-foreground font-semibold">{current}</span>
          <span className="text-muted-foreground"> / {total}</span>
        </span>
        <span className="text-primary font-medium font-mono">
          {score} / {maxScore} pts
        </span>
      </div>

      {/* Progress bar */}
      <div className="h-2 bg-secondary rounded-full overflow-hidden">
        <motion.div
          className="h-full bg-primary rounded-full"
          initial={{ width: 0 }}
          animate={{ width: `${pct}%` }}
          transition={{ duration: 0.4, ease: "easeOut" }}
        />
      </div>

      {/* Dot indicators */}
      <div className="flex gap-1.5 flex-wrap">
        {Array.from({ length: total }).map((_, i) => (
          <div
            key={i}
            className={`h-1.5 flex-1 min-w-[8px] rounded-full transition-colors duration-300 ${
              i < current - 1
                ? "bg-primary"
                : i === current - 1
                ? "bg-primary/80 animate-pulse"
                : "bg-secondary"
            }`}
          />
        ))}
      </div>
    </div>
  );
}
