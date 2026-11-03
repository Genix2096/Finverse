import { Metadata } from "next";
import { notFound } from "next/navigation";
import { quizApi } from "@/lib/quiz-api";
import QuizPlayer from "@/components/quiz/QuizPlayer";

interface Params { params: Promise<{ slug: string }> }

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  try {
    const { slug } = await params;
    const quiz = await quizApi.getQuiz(slug);
    return {
      title: `Quiz: ${quiz.lessonTitle} — FinVerse`,
      description: `Test your knowledge on ${quiz.lessonTitle} with ${quiz.totalQuestions} questions.`,
    };
  } catch {
    return { title: "Quiz — FinVerse" };
  }
}

export default async function QuizPage({ params }: Params) {
  let quiz;
  try {
    const { slug } = await params;
    quiz = await quizApi.getQuiz(slug);
  } catch {
    notFound();
  }

  return (
    <div className="max-w-3xl mx-auto py-6 sm:py-8 space-y-6">
      {/* Quiz header */}
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-sm">
        <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-positive/10 text-positive border border-positive/20 mb-3 font-mono">
          Interactive Assessment
        </span>
        <h1 className="text-2xl sm:text-3xl font-extrabold text-foreground leading-tight">
          {quiz.lessonTitle}
        </h1>
        <p className="text-xs sm:text-sm text-muted-foreground mt-2">
          {quiz.totalQuestions} questions · {quiz.totalPoints} points · Pass threshold 60%
        </p>
      </div>

      {/* The interactive quiz player */}
      <QuizPlayer quiz={quiz} isAuthenticated={false} />
    </div>
  );
}
