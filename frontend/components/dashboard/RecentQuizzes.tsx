import Link from "next/link";
import type { QuizAttemptSummary } from "@/types/quiz";
import { cn } from "@/lib/utils";
import { CardLink, DashboardCard } from "./DashboardCard";

export default function RecentQuizzes({ quizzes }: { quizzes: QuizAttemptSummary[] }) {
  return (
    <DashboardCard title="Recent quizzes" aside={<CardLink href="/quizzes">All quizzes</CardLink>}>
      {quizzes.length === 0 ? (
        <p className="text-muted-foreground">
          You haven&apos;t taken a quiz yet. Each one you finish earns XP and shows up here.
        </p>
      ) : (
        <ul className="divide-y divide-border">
          {quizzes.map((quiz) => (
            <li key={quiz.attemptId}>
              <Link
                href={`/quizzes/${quiz.lessonSlug}`}
                className="pressable -mx-2 flex items-center justify-between gap-4 rounded-lg px-2 py-3 hover:bg-secondary/60"
              >
                <span className="min-w-0">
                  <span className="block truncate text-foreground">{quiz.lessonTitle}</span>
                  <span className="block text-sm text-muted-foreground">
                    {quiz.correctCount} of {quiz.totalQuestions} correct, {quiz.xpAwarded} XP
                  </span>
                </span>
                <span className={cn("shrink-0 font-mono", quiz.passed ? "text-positive" : "text-destructive")}>
                  <span aria-hidden="true" className="text-xs">{quiz.passed ? "▲" : "▼"} </span>
                  {quiz.percentage}%
                  <span className="sr-only">{quiz.passed ? ", passed" : ", not passed"}</span>
                </span>
              </Link>
            </li>
          ))}
        </ul>
      )}
    </DashboardCard>
  );
}
