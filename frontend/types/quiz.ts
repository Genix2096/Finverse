// ─── Quiz Types ──────────────────────────────────────────────────

export interface QuizOption {
  id: string;
  optionText: string;
  displayOrder: number;
}

export interface QuizQuestion {
  id: string;
  questionText: string;
  difficulty: "BEGINNER" | "INTERMEDIATE" | "ADVANCED";
  points: number;
  displayOrder: number;
  options: QuizOption[];
}

export interface QuizDto {
  lessonSlug: string;
  lessonTitle: string;
  totalQuestions: number;
  totalPoints: number;
  questions: QuizQuestion[];
}

export interface LessonSummaryWithQuiz {
  lessonSlug: string;
  lessonTitle: string;
  difficulty: "BEGINNER" | "INTERMEDIATE" | "ADVANCED";
  categoryName: string;
  questionCount: number;
}

// ─── Submission ──────────────────────────────────────────────────

export interface QuizAnswer {
  questionId: string;
  selectedOptionId: string | null;
}

export interface QuizSubmitRequest {
  lessonSlug: string;
  answers: QuizAnswer[];
}

// ─── Results ─────────────────────────────────────────────────────

export interface QuizResultItem {
  questionId: string;
  questionText: string;
  explanation: string;
  selectedOptionId: string | null;
  selectedOptionText: string | null;
  correctOptionId: string;
  correctOptionText: string;
  correct: boolean;
  points: number;
}

export interface QuizAttemptResult {
  attemptId: string;
  lessonSlug: string;
  lessonTitle: string;
  score: number;
  maxScore: number;
  correctCount: number;
  totalQuestions: number;
  /** XP from the quiz itself. */
  xpAwarded: number;
  /** All XP gained, including achievements and the daily streak. */
  totalXpGained: number;
  passed: boolean;
  perfectScore: boolean;
  percentage: number;
  completedAt: string;
  results: QuizResultItem[];
  /** Streak length, only set when this quiz made it go up */
  newStreak: number | null;
  newBadgesUnlocked: Badge[];
  newAchievementsUnlocked: Achievement[];
}

export interface QuizAttemptSummary {
  attemptId: string;
  lessonSlug: string;
  lessonTitle: string;
  score: number;
  maxScore: number;
  correctCount: number;
  totalQuestions: number;
  percentage: number;
  passed: boolean;
  perfectScore: boolean;
  xpAwarded: number;
  completedAt: string;
}

// ─── Gamification Types ──────────────────────────────────────────

export interface Badge {
  id: string;
  code: string;
  name: string;
  description: string;
  icon: string;
  color: string;
  earned: boolean;
  earnedAt: string | null;
}

export interface Achievement {
  id: string;
  code: string;
  name: string;
  description: string;
  icon: string;
  xpReward: number;
  unlocked: boolean;
  unlockedAt: string | null;
}

export interface StreakDto {
  currentStreak: number;
  longestStreak: number;
  lastActivityDate: string | null;
  activeToday: boolean;
}

export interface XpSummary {
  totalXp: number;
  level: number;
  xpForCurrentLevel: number;
  xpForNextLevel: number;
  xpProgressInLevel: number;
  xpNeededForNextLevel: number;
  progressPercent: number;
  levelTitle: string;
}
