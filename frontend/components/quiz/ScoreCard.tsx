"use client";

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
          stroke={passed ? "#10b981" : "#f59e0b"}
          strokeWidth="10"
          strokeLinecap="round"
          strokeDasharray={c}
          initial={{ strokeDashoffset: c }}
          animate={{ strokeDashoffset: c - dash }}
          transition={{ duration: 1.2, ease: "easeOut", delay: 0.3 }}
        />
      </svg>
      <div className="absolute inset-0 flex flex-col items-center justify-center">
        <span className={`text-3xl font-black ${passed ? "text-emerald-800 dark:text-emerald-400" : "text-amber-800 dark:text-amber-400"}`}>
          {Math.round(pct)}%
        </span>
        <span className={`text-xs font-bold mt-0.5 ${passed ? "text-emerald-800 dark:text-emerald-500" : "text-amber-800 dark:text-amber-500"}`}>
          {passed ? "PASSED" : "TRY AGAIN"}
        </span>
      </div>
    </div>
  );
}

export default function ScoreCard({ result, onRetry }: ScoreCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      transition={{ duration: 0.4 }}
      className="space-y-6"
    >
      {/* Hero result card */}
      <div className="p-8 rounded-2xl bg-card border border-border shadow-sm text-center space-y-6">
        <div>
          <h2 className="text-2xl font-bold text-foreground mb-1">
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
              <p className="text-xl font-bold text-foreground">{stat.icon}</p>
              <p className="text-base font-bold text-foreground mt-1">{stat.value}</p>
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
          className="p-5 rounded-2xl bg-card border border-amber-500/30 shadow-sm"
        >
          <h3 className="text-amber-800 dark:text-amber-400 font-bold mb-3 flex items-center gap-2">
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
          className="p-5 rounded-2xl bg-card border border-primary/30 shadow-sm"
        >
          <h3 className="text-primary font-bold mb-3">🏆 Achievements Unlocked!</h3>
          <div className="space-y-2">
            {result.newAchievementsUnlocked.map((a) => (
              <div key={a.id} className="flex items-center gap-3 p-3 rounded-lg bg-secondary border border-border">
                <span className="text-2xl">{a.icon}</span>
                <div>
                  <p className="text-sm font-bold text-foreground">{a.name}</p>
                  <p className="text-xs text-muted-foreground">{a.description}</p>
                </div>
                {a.xpReward > 0 && (
                  <span className="ml-auto text-xs font-bold text-primary">+{a.xpReward} XP</span>
                )}
              </div>
            ))}
          </div>
        </motion.div>
      )}

      {/* Question-by-question review */}
      <div className="p-5 rounded-2xl bg-card border border-border shadow-sm space-y-4">
        <h3 className="font-bold text-foreground">Answer Review</h3>
        <div className="space-y-4">
          {result.results.map((r, i) => (
            <div key={r.questionId} className={`p-4 rounded-xl border ${r.correct ? "border-emerald-500/30 bg-emerald-500/5" : "border-red-500/30 bg-red-500/5"}`}>
              <div className="flex items-start gap-3">
                <span className={`mt-0.5 text-base ${r.correct ? "text-emerald-500" : "text-red-500"}`}>
                  {r.correct ? "✓" : "✗"}
                </span>
                <div className="flex-1 space-y-2">
                  <p className="text-sm font-medium text-foreground">{r.questionText}</p>
                  {!r.correct && r.selectedOptionText && (
                    <p className="text-xs text-destructive">Your answer: {r.selectedOptionText}</p>
                  )}
                  <p className={`text-xs font-semibold ${r.correct ? "text-emerald-800 dark:text-emerald-400" : "text-emerald-800 dark:text-emerald-300"}`}>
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
          className="flex-1 text-center px-5 py-3 rounded-xl bg-primary hover:bg-primary/90 text-primary-foreground font-semibold text-sm transition-all shadow-sm cursor-pointer"
        >
          Browse All Quizzes →
        </Link>
      </div>
    </motion.div>
  );
}
