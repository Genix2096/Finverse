"use client";

import { useEffect, useRef } from "react";
import { motion } from "framer-motion";
import Link from "next/link";
import type { QuizAttemptResult } from "@/types/quiz";

interface ScoreCardProps {
  result: QuizAttemptResult;
  onRetry: () => void;
}

function ScoreCircle({ pct, passed }: { pct: number; passed: boolean }) {
  const r = 52;
  const c = 2 * Math.PI * r;
  const dash = (pct / 100) * c;

  return (
    <div className="relative w-36 h-36 mx-auto">
      <svg viewBox="0 0 120 120" className="w-full h-full -rotate-90">
        <circle cx="60" cy="60" r={r} fill="none" stroke="currentColor" className="text-secondary" strokeWidth="10" />
        <motion.circle
          cx="60" cy="60" r={r}
          fill="none"
          stroke={passed ? "var(--positive)" : "var(--warning)"}
          strokeWidth="10"
          strokeLinecap="round"
          strokeDasharray={c}
          initial={{ strokeDashoffset: c }}
          animate={{ strokeDashoffset: c - dash }}
          transition={{ duration: 1.2, ease: "easeOut", delay: 0.3 }}
        />
      </svg>
      <div className="absolute inset-0 flex flex-col items-center justify-center">
        <span className={`text-3xl font-semibold ${passed ? "text-positive" : "text-warning"}`}>
          {Math.round(pct)}%
        </span>
        <span className={`text-xs font-semibold mt-0.5 ${passed ? "text-positive" : "text-warning"}`}>
          {passed ? "Passed" : "Try again"}
        </span>
      </div>
    </div>
  );
}

export default function ScoreCard({ result, onRetry }: ScoreCardProps) {
  // The Submit button is gone, so carry on from the result
  const heading = useRef<HTMLHeadingElement>(null);
  useEffect(() => heading.current?.focus(), []);

  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      transition={{ duration: 0.4 }}
      className="space-y-6"
    >
      {/* Hero result card */}
      <div className="p-8 rounded-2xl bg-card border border-border text-center space-y-6">
        <div>
          <h2 ref={heading} tabIndex={-1} className="outline-none text-2xl font-semibold text-foreground mb-1">
            {result.perfectScore
              ? "🏆 Perfect Score!"
              : result.passed
              ? "🎉 Quiz Passed!"
              : "📚 Keep Practicing"}
          </h2>
          <p className="text-muted-foreground text-sm">{result.lessonTitle}</p>
        </div>

        <ScoreCircle pct={result.percentage} passed={result.passed} />

        {/* Stats row */}
        <div className="grid grid-cols-3 gap-4">
          {[
            { label: "Correct", value: `${result.correctCount}/${result.totalQuestions}`, icon: "✓" },
            { label: "Score", value: `${result.score}/${result.maxScore}`, icon: "⭐" },
            { label: "XP Earned", value: `+${result.totalXpGained}`, icon: "⚡" },
          ].map((stat) => (
            <div key={stat.label} className="p-3 rounded-xl bg-secondary border border-border">
              <p className="text-xl font-semibold text-foreground">{stat.icon}</p>
              <p className="text-base font-semibold text-foreground mt-1">{stat.value}</p>
              <p className="text-xs text-muted-foreground">{stat.label}</p>
            </div>
          ))}
        </div>
      </div>

      {/* New badges */}
      {result.newBadgesUnlocked.length > 0 && (
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.5 }}
          className="p-5 rounded-2xl bg-card border border-warning/30"
        >
          <h3 className="text-warning font-semibold mb-3 flex items-center gap-2">
            🏅 New Badges Unlocked!
          </h3>
          <div className="flex flex-wrap gap-3">
            {result.newBadgesUnlocked.map((b) => (
              <div key={b.id} className="flex items-center gap-2 px-3 py-2 rounded-lg bg-secondary border border-border">
                <span className="text-xl">{b.icon}</span>
                <span className="text-sm font-semibold text-foreground">{b.name}</span>
              </div>
            ))}
          </div>
        </motion.div>
      )}

      {/* New achievements */}
      {result.newAchievementsUnlocked.length > 0 && (
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.7 }}
          className="p-5 rounded-2xl bg-card border border-primary/30"
        >
          <h3 className="text-primary font-semibold mb-3">🏆 Achievements Unlocked!</h3>
          <div className="space-y-2">
            {result.newAchievementsUnlocked.map((a) => (
              <div key={a.id} className="flex items-center gap-3 p-3 rounded-lg bg-secondary border border-border">
                <span className="text-2xl">{a.icon}</span>
                <div>
                  <p className="text-sm font-semibold text-foreground">{a.name}</p>
                  <p className="text-xs text-muted-foreground">{a.description}</p>
                </div>
                {a.xpReward > 0 && (
                  <span className="ml-auto text-xs font-mono font-medium text-reward">+{a.xpReward} XP</span>
                )}
              </div>
            ))}
          </div>
        </motion.div>
      )}

      {/* Question-by-question review */}
      <div className="p-5 rounded-2xl bg-card border border-border space-y-4">
        <h3 className="font-semibold text-foreground">Answer Review</h3>
        <div className="space-y-4">
          {result.results.map((r) => (
            <div key={r.questionId} className={`p-4 rounded-xl border ${r.correct ? "border-positive/30 bg-positive/5" : "border-destructive/30 bg-destructive/5"}`}>
              <div className="flex items-start gap-3">
                <span className={`mt-0.5 text-base ${r.correct ? "text-positive" : "text-destructive"}`}>
                  {r.correct ? "✓" : "✗"}
                </span>
                <div className="flex-1 space-y-2">
                  <p className="text-sm font-medium text-foreground">{r.questionText}</p>
                  {!r.correct && r.selectedOptionText && (
                    <p className="text-xs text-destructive">Your answer: {r.selectedOptionText}</p>
                  )}
                  <p className={`text-xs font-semibold ${r.correct ? "text-positive" : "text-positive"}`}>
                    ✓ {r.correctOptionText}
                  </p>
                  <p className="text-xs text-muted-foreground border-t border-border pt-2 mt-2">
                    💡 {r.explanation}
                  </p>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Actions */}
      <div className="flex flex-col sm:flex-row gap-3">
        <button
          onClick={onRetry}
          className="flex-1 px-5 py-3 rounded-xl border border-border text-muted-foreground hover:text-foreground hover:bg-secondary transition-all text-sm font-semibold cursor-pointer"
        >
          ↺ Try Again
        </button>
        <Link
          href="/quizzes"
          className="pressable flex-1 text-center px-5 py-3 rounded-xl bg-primary hover:bg-primary-hover text-primary-foreground font-semibold text-sm transition-all cursor-pointer"
        >
          Browse All Quizzes →
        </Link>
      </div>
    </motion.div>
  );
}
