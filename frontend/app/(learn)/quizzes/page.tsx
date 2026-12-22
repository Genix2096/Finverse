import { Metadata } from "next";
import { quizApi } from "@/lib/quiz-api";
import QuizListClient from "./QuizListClient";
import type { LessonSummaryWithQuiz } from "@/types/quiz";

export const metadata: Metadata = {
  title: "Quizzes — FinVerse",
  description:
    "Test your financial knowledge with interactive quizzes on investing, taxes, insurance, and more.",
};

// Otherwise the list is fixed when the site is built
export const dynamic = "force-dynamic";

export default async function QuizzesPage() {
  let quizzes: LessonSummaryWithQuiz[] = [];
  try {
    quizzes = await quizApi.listAll();
  } catch {
    // Show empty state if backend is not reachable
  }

  return <QuizListClient quizzes={quizzes} />;
}
