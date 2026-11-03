"use client";

import { useState, useCallback } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { useRouter } from "next/navigation";
import type { QuizDto, QuizAnswer, QuizAttemptResult } from "@/types/quiz";
import { quizApi } from "@/lib/quiz-api";
import QuestionCard from "./QuestionCard";
import QuizProgress from "./QuizProgress";
import ScoreCard from "./ScoreCard";
import XPAnimation from "./XPAnimation";

interface QuizPlayerProps {
  quiz: QuizDto;
  isAuthenticated: boolean;
}

type Phase = "quiz" | "review" | "result";

export default function QuizPlayer({ quiz, isAuthenticated }: QuizPlayerProps) {
  const router = useRouter();
  const [currentIndex, setCurrentIndex] = useState(0);
  const [answers, setAnswers] = useState<Record<string, string | null>>({});
  const [revealed, setRevealed] = useState<Record<string, boolean>>({});
  const [correctMap, setCorrectMap] = useState<Record<string, string>>({});
  const [phase, setPhase] = useState<Phase>("quiz");
  const [result, setResult] = useState<QuizAttemptResult | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [showXp, setShowXp] = useState(false);
  const [score, setScore] = useState(0);

  const currentQuestion = quiz.questions[currentIndex];
  const isLastQuestion   = currentIndex === quiz.questions.length - 1;
  const selectedOption   = answers[currentQuestion?.id] ?? null;
  const isRevealed       = revealed[currentQuestion?.id] ?? false;

  const handleSelect = useCallback(
    (optionId: string) => {
      if (isRevealed) return;
      const qId = currentQuestion.id;
      setAnswers((prev) => ({ ...prev, [qId]: optionId }));

      // Find correct option and reveal
      const correct = currentQuestion.options.find((o) => {
        // We don't know correct server-side yet, so we reveal after selection
        // and wait for submit to get truth. We mark as "selected".
        return false;
      });

      setRevealed((prev) => ({ ...prev, [qId]: true }));
    },
    [currentQuestion, isRevealed]
  );

  const handleNext = () => {
    if (currentIndex < quiz.questions.length - 1) {
      setCurrentIndex((i) => i + 1);
    }
  };

  const handlePrev = () => {
    if (currentIndex > 0) {
      setCurrentIndex((i) => i - 1);
    }
  };

  const handleSubmit = async () => {
    if (!isAuthenticated) {
      router.push("/login");
      return;
    }

    setSubmitting(true);
    try {
      const payload = quiz.questions.map((q) => ({
        questionId: q.id,
        selectedOptionId: answers[q.id] ?? null,
      }));

      const res = await quizApi.submit({
        lessonSlug: quiz.lessonSlug,
        answers: payload,
      });

      // Build correct map from result
      const cm: Record<string, string> = {};
      res.results.forEach((r) => {
        cm[r.questionId] = r.correctOptionId;
      });
      setCorrectMap(cm);
      setResult(res);
      setScore(res.score);

      if (res.xpAwarded > 0) {
        setShowXp(true);
        setTimeout(() => setShowXp(false), 3000);
      }

      setPhase("result");
    } catch (err) {
      console.error(err);
    } finally {
      setSubmitting(false);
    }
  };

  if (phase === "result" && result) {
    return (
      <>
        {showXp && <XPAnimation xp={result.xpAwarded} />}
        <ScoreCard result={result} onRetry={() => {
          setPhase("quiz");
          setCurrentIndex(0);
          setAnswers({});
          setRevealed({});
          setCorrectMap({});
          setResult(null);
          setScore(0);
        }} />
      </>
    );
  }

  const answeredCount = Object.keys(answers).length;

  return (
    <div className="space-y-6">
      {/* Progress */}
      <div className="p-5 rounded-2xl bg-card border border-border shadow-sm">
        <QuizProgress
          current={currentIndex + 1}
          total={quiz.questions.length}
          score={score}
          maxScore={quiz.totalPoints}
        />
      </div>

      {/* Question */}
      <div className="p-6 sm:p-8 rounded-2xl bg-card border border-border shadow-sm min-h-[400px] flex flex-col">
        <AnimatePresence mode="wait">
          {currentQuestion && (
            <QuestionCard
              key={currentQuestion.id}
              question={currentQuestion}
              questionNumber={currentIndex + 1}
              selectedOption={selectedOption}
              revealed={isRevealed}
              correctOptionId={correctMap[currentQuestion.id] ?? null}
              onSelect={handleSelect}
            />
          )}
        </AnimatePresence>

        {/* Explanation placeholder — shown after submit reveals truth */}
        {isRevealed && correctMap[currentQuestion?.id] && (
          <motion.div
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            className="mt-6 p-4 rounded-xl bg-primary/10 border border-primary/20"
          >
            <p className="text-xs text-primary font-semibold mb-1">💡 Explanation</p>
            <p className="text-sm text-foreground">
              {result?.results.find((r) => r.questionId === currentQuestion.id)?.explanation ??
                "Submit the quiz to see explanations."}
            </p>
          </motion.div>
        )}
      </div>

      {/* Navigation */}
      <div className="flex items-center justify-between gap-4">
        <button
          onClick={handlePrev}
          disabled={currentIndex === 0}
          className="px-5 py-2.5 rounded-xl border border-border text-muted-foreground hover:text-foreground hover:bg-secondary disabled:opacity-30 disabled:cursor-not-allowed transition-all text-sm font-medium cursor-pointer"
        >
          ← Previous
        </button>

        <span className="text-sm text-muted-foreground">
          {answeredCount}/{quiz.questions.length} answered
        </span>

        {isLastQuestion ? (
          <button
            onClick={handleSubmit}
            disabled={submitting || answeredCount === 0}
            className="px-6 py-2.5 rounded-xl bg-primary hover:bg-primary/90 text-primary-foreground font-semibold text-sm disabled:opacity-50 disabled:cursor-not-allowed transition-all shadow-sm cursor-pointer"
          >
            {submitting ? "Submitting…" : "Submit Quiz →"}
          </button>
        ) : (
          <button
            onClick={handleNext}
            disabled={!selectedOption && !isRevealed}
            className="px-5 py-2.5 rounded-xl bg-primary hover:bg-primary/90 text-primary-foreground font-semibold text-sm disabled:opacity-40 disabled:cursor-not-allowed transition-all shadow-sm cursor-pointer"
          >
            Next →
          </button>
        )}
      </div>
    </div>
  );
}
