"use client";

import { useState, useCallback, useEffect, useEffectEvent } from "react";
import { AnimatePresence } from "framer-motion";
import Link from "next/link";
import { useRouter } from "next/navigation";
import type { QuizDto, QuizAttemptResult } from "@/types/quiz";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";
import { ApiError } from "@/lib/api";
import { quizApi } from "@/lib/quiz-api";
import { announceRewards } from "@/lib/rewards";
import QuestionCard from "./QuestionCard";
import QuizProgress from "./QuizProgress";
import ScoreCard from "./ScoreCard";
import XPAnimation from "./XPAnimation";

interface QuizPlayerProps {
  quiz: QuizDto;
}

/** How long the XP is shown, before the streak and the badges get their turn */
const XP_SHOWN_MS = 1500;

type Phase = "quiz" | "review" | "result";

export default function QuizPlayer({ quiz }: QuizPlayerProps) {
  const router = useRouter();
  const loginHref = useLoginHref();
  const { isAuthenticated, isLoading: authLoading } = useAuth();
  const [currentIndex, setCurrentIndex] = useState(0);
  const [answers, setAnswers] = useState<Record<string, string | null>>({});
  const [phase, setPhase] = useState<Phase>("quiz");
  const [result, setResult] = useState<QuizAttemptResult | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState<string | null>(null);
  const [showXp, setShowXp] = useState(false);
  const [score, setScore] = useState(0);
  const [hasMoved, setHasMoved] = useState(false);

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
      setHasMoved(true);
      setCurrentIndex((i) => i + 1);
    }
  };

  const handlePrev = () => {
    if (currentIndex > 0) {
      setHasMoved(true);
      setCurrentIndex((i) => i - 1);
    }
  };

  const handleSubmit = async () => {
    if (!isAuthenticated) {
      router.push(loginHref);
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
      }
      setTimeout(() => {
        setShowXp(false);
        announceRewards({ streak: res.newStreak, badges: res.newBadgesUnlocked });
      }, res.totalXpGained > 0 ? XP_SHOWN_MS : 0);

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

  // 1–4 pick an option; Enter continues, and submits on the last question
  const onKeyDown = useEffectEvent((event: KeyboardEvent) => {
    if (phase !== "quiz" || !currentQuestion || event.repeat) return;
    if (event.ctrlKey || event.metaKey || event.altKey) return;
    const target = event.target as HTMLElement;
    if (target.closest("input, textarea, select, [role='menu'], [role='dialog']")) return;

    if (/^[1-9]$/.test(event.key)) {
      const option = currentQuestion.options[Number(event.key) - 1];
      if (option) handleSelect(option.id);
      return;
    }
    if (event.key !== "Enter" || !selectedOption) return;
    // Enter on any other control, or on an option not picked yet, presses that control
    if (target.closest("a, button") && !target.closest("[data-option][aria-pressed='true']")) return;
    event.preventDefault();
    if (!isLastQuestion) handleNext();
    else if (!authLoading && !submitting) handleSubmit();
  });

  useEffect(() => {
    document.addEventListener("keydown", onKeyDown);
    return () => document.removeEventListener("keydown", onKeyDown);
  }, []);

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
          <Link href={loginHref} className="font-semibold text-primary underline underline-offset-2">
            log in
          </Link>{" "}
          to submit this quiz. Log in before you start, because your answers aren&apos;t kept.
        </p>
      )}

      {/* Progress */}
      <div className="p-5 rounded-2xl bg-card border border-border">
        <QuizProgress
          current={currentIndex + 1}
          total={quiz.questions.length}
          score={score}
          maxScore={quiz.totalPoints}
        />
      </div>

      {/* Question */}
      <div className="p-6 sm:p-8 rounded-2xl bg-card border border-border min-h-[400px] flex flex-col">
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
              takesFocus={hasMoved}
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
      <div className="flex items-center justify-between gap-2 sm:gap-4">
        <button
          onClick={handlePrev}
          disabled={currentIndex === 0}
          className="whitespace-nowrap px-4 py-2.5 sm:px-5 rounded-xl border border-border text-muted-foreground hover:text-foreground hover:bg-secondary disabled:opacity-30 disabled:cursor-not-allowed transition-all text-sm font-medium cursor-pointer"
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
            className="whitespace-nowrap px-4 py-2.5 sm:px-6 rounded-xl bg-primary hover:bg-primary-hover text-primary-foreground font-semibold text-sm disabled:opacity-50 disabled:cursor-not-allowed transition-all cursor-pointer"
          >
            {submitting ? "Submitting…" : "Submit Quiz →"}
          </button>
        ) : (
          <button
            onClick={handleNext}
            disabled={!selectedOption}
            className="whitespace-nowrap px-4 py-2.5 sm:px-5 rounded-xl bg-primary hover:bg-primary-hover text-primary-foreground font-semibold text-sm disabled:opacity-40 disabled:cursor-not-allowed transition-all cursor-pointer"
          >
            Next →
          </button>
        )}
      </div>

      <p className="hidden text-center text-xs text-muted-foreground sm:block">
        Keyboard: arrow keys or 1–{currentQuestion?.options.length ?? 4} to pick, Enter to {isLastQuestion ? "submit" : "continue"}
      </p>
    </div>
  );
}
