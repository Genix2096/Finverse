import { api } from "@/lib/api";
import type {
  QuizDto,
  LessonSummaryWithQuiz,
  QuizSubmitRequest,
  QuizAttemptResult,
  QuizAttemptSummary,
  Badge,
  Achievement,
  StreakDto,
  XpSummary,
} from "@/types/quiz";

// ─── Quiz Endpoints ──────────────────────────────────────────────

export const quizApi = {
  /** List all lessons that have quizzes */
  listAll: () =>
    api.get<LessonSummaryWithQuiz[]>("/quizzes").then((r) => r.data!),

  /** Get quiz questions for a lesson (no auth required) */
  getQuiz: (lessonSlug: string) =>
    api.get<QuizDto>(`/quizzes/${lessonSlug}`).then((r) => r.data!),

  /** Submit answers (auth required) */
  submit: (request: QuizSubmitRequest) =>
    api.post<QuizAttemptResult>("/quizzes/submit", request).then((r) => r.data!),

  /** Get quiz history for logged-in user */
  getHistory: () =>
    api.get<QuizAttemptSummary[]>("/quizzes/results").then((r) => r.data!),
};

// ─── Gamification Endpoints ──────────────────────────────────────

export const gamificationApi = {
  getBadges: () => api.get<Badge[]>("/badges").then((r) => r.data!),

  getAchievements: () =>
    api.get<Achievement[]>("/achievements").then((r) => r.data!),

  getStreak: () => api.get<StreakDto>("/streak").then((r) => r.data!),

  getXpSummary: () => api.get<XpSummary>("/xp").then((r) => r.data!),
};
