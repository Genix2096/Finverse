import type { XpSummary, StreakDto, Badge, Achievement } from "@/types/quiz";
import type { LessonProgress, Bookmark } from "@/types/learn";
import type { QuizAttemptSummary } from "@/types/quiz";

// ─── Weekly Activity ─────────────────────────────────────────────

export interface WeeklyActivity {
  date: string;        // "yyyy-MM-dd"
  xpEarned: number;
  lessonsRead: number;
  quizzesCompleted: number;
}

// ─── AI Recommendation ───────────────────────────────────────────

export interface Recommendation {
  nextLesson: {
    id: string;
    slug: string;
    title: string;
    description: string;
    difficulty: "BEGINNER" | "INTERMEDIATE" | "ADVANCED";
    estimatedReadingTime: number;
    categoryName: string;
    categorySlug: string;
    categoryColor: string;
    categoryIcon: string;
  };
  pathTitle: string;
  pathSlug: string;
  estimatedStudyMinutes: number;
  progressPercentage: number;
  completedNodes: number;
  totalNodes: number;
}

// ─── Dashboard Stats ─────────────────────────────────────────────

export interface DashboardStats {
  // Identity
  user: {
    id: string;
    firstName: string;
    lastName: string;
    email: string;
    xp: number;
    level: number;
    role: string;
    createdAt: string;
  };

  // XP & Level
  xpSummary: XpSummary;

  // Streak
  streak: StreakDto;

  // Lesson Stats
  lessonsCompleted: number;
  lessonsInProgress: number;
  totalLessons: number;

  // Quiz Stats
  totalQuizAttempts: number;
  quizzesPassed: number;
  perfectScores: number;
  avgQuizScore: number;

  // Gamification
  badgesEarned: number;
  totalBadges: number;
  achievementsUnlocked: number;
  totalAchievements: number;

  // Recent activity
  recentProgress: LessonProgress[];
  recentQuizzes: QuizAttemptSummary[];
  earnedBadges: Badge[];
  unlockedAchievements: Achievement[];
  bookmarks: Bookmark[];

  // Chart
  weeklyActivity: WeeklyActivity[];

  // AI
  recommendation: Recommendation | null;
}
