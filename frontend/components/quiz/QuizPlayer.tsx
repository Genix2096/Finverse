"use client";

import { useState, useCallback } from "react";
import { AnimatePresence } from "framer-motion";
import Link from "next/link";
import { useRouter } from "next/navigation";
import type { QuizDto, QuizAttemptResult } from "@/types/quiz";
import { useAuth } from "@/context/AuthContext";
import { ApiError } from "@/lib/api";
import { quizApi } from "@/lib/quiz-api";
import QuestionCard from "./QuestionCard";
import QuizProgress from "./QuizProgress";
import ScoreCard from "./ScoreCard";
import XPAnimation from "./XPAnimation";

interface QuizPlayerProps {
  quiz: QuizDto;
}

type Phase = "quiz" | "review" | "result";

export default function QuizPlayer({ quiz }: QuizPlayerProps) {
  const router = useRouter();
  const { isAuthenticated, isLoading: authLoading } = useAuth();
  const [currentIndex, setCurrentIndex] = useState(0);
  const [answers, setAnswers] = useState<Record<string, string | null>>({});
  const [phase, setPhase] = useState<Phase>("quiz");
  const [result, setResult] = useState<QuizAttemptResult | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState<string | null>(null);
  const [showXp, setShowXp] = useState(false);
  const [score, setScore] = useState(0);

  const currentQuestion = quiz.questions[currentIndex];
  const isLastQuestion   = currentIndex === quiz.questions.length - 1;
  const selectedOption   = answers[currentQuestion?.id] ?? null;

  const handleSelect = useCallback(
    (optionId: string) => {
      setAnswers((prev) => ({ ...prev, [currentQuestion.id]: optionId }));
    },
    [currentQuestion]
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
    setSubmitError(null);
    try {
      const payload = quiz.questions.map((q) => ({
        questionId: q.id,
        selectedOptionId: answers[q.id] ?? null,
      }));

      const res = await quizApi.submit({
        lessonSlug: quiz.lessonSlug,
        answers: payload,
      });

      setResult(res);
      setScore(res.score);

      if (res.totalXpGained > 0) {
        setShowXp(true);
        setTimeout(() => setShowXp(false), 3000);
      }

      setPhase("result");
    } catch (err) {
      const sessionExpired = err instanceof ApiError && err.status === 401;
      setSubmitError(
        sessionExpired
          ? "Your session has expired. Please log in again to submit this quiz."
          : "We couldn't submit your quiz. Your answers are still here, so please try again."
      );
    } finally {
      setSubmitting(false);
    }
  };

  if (phase === "result" && result) {
    return (
      <>
        {showXp && <XPAnimation xp={result.totalXpGained} />}
        <ScoreCard result={result} onRetry={() => {
          setPhase("quiz");
          setCurrentIndex(0);
          setAnswers({});
          setResult(null);
          setScore(0);
        }} />
      </>
    );
  }

  const answeredCount = Object.keys(answers).length;

  return (
    <div className="space-y-6">
      {!authLoading && !isAuthenticated && (
        <p
          role="status"
          className="p-4 rounded-xl border border-border bg-secondary text-sm text-foreground"
        >
          You can try the questions, but you need to{" "}
          <Link href="/login" className="font-semibold text-primary underline underline-offset-2">
            log in
          </Link>{" "}
          to submit this quiz. Log in before you start, because your answers aren&apos;t kept.
        </p>
      )}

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
              // Correct answers are only known after submitting; ScoreCard shows them
              revealed={false}
              correctOptionId={null}
              onSelect={handleSelect}
            />
          )}
        </AnimatePresence>
      </div>

      {submitError && (
        <p
          role="alert"
          className="p-4 rounded-xl border border-destructive/30 bg-destructive/10 text-sm text-destructive"
        >
          {submitError}
        </p>
      )}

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
            disabled={authLoading || submitting || answeredCount === 0}
            className="px-6 py-2.5 rounded-xl bg-primary hover:bg-primary/90 text-primary-foreground font-semibold text-sm disabled:opacity-50 disabled:cursor-not-allowed transition-all shadow-sm cursor-pointer"
          >
            {submitting ? "Submitting…" : "Submit Quiz →"}
          </button>
        ) : (
          <button
            onClick={handleNext}
            disabled={!selectedOption}
            className="px-5 py-2.5 rounded-xl bg-primary hover:bg-primary/90 text-primary-foreground font-semibold text-sm disabled:opacity-40 disabled:cursor-not-allowed transition-all shadow-sm cursor-pointer"
          >
            Next →
          </button>
        )}
      </div>
    </div>
  );
}
