import { Metadata } from "next";
import { loadPageData } from "@/lib/server-fetch";
import { plural } from "@/lib/utils";
import QuizPlayer from "@/components/quiz/QuizPlayer";
import { ButtonLink } from "@/components/ui/Button";
import { Notice } from "@/components/ui/Notice";
import type { QuizDto } from "@/types/quiz";

interface Params { params: Promise<{ slug: string }> }

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { slug } = await params;
  const quiz = await loadPageData<QuizDto>(`/quizzes/${slug}`);
  if (!quiz) return { title: "Quiz" };

  return {
    title: `Quiz: ${quiz.lessonTitle}`,
    description: `Test your knowledge on ${quiz.lessonTitle} with ${plural(quiz.totalQuestions, "question")}.`,
  };
}

export default async function QuizPage({ params }: Params) {
  const { slug } = await params;
  const quiz = await loadPageData<QuizDto>(`/quizzes/${slug}`);

  if (!quiz) {
    return (
      <Notice title="This quiz didn't load" action={<ButtonLink href="/quizzes">Back to the quizzes</ButtonLink>}>
        Please try again in a moment.
      </Notice>
    );
  }

  return (
    <div className="max-w-3xl mx-auto py-6 sm:py-8 space-y-6">
      {/* Quiz header */}
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8">
        <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-positive/10 text-positive border border-positive/20 mb-3">
          Interactive Assessment
        </span>
        <h1 className="text-2xl sm:text-3xl font-semibold text-foreground leading-tight">
          {quiz.lessonTitle}
        </h1>
        <p className="text-xs sm:text-sm text-muted-foreground mt-2">
          {plural(quiz.totalQuestions, "question")} · {plural(quiz.totalPoints, "point")} · Pass threshold 60%
        </p>
      </div>

      {/* The interactive quiz player */}
      <QuizPlayer quiz={quiz} />
    </div>
  );
}
