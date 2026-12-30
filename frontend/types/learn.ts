import type { Badge } from "@/types/quiz";

// ─── Difficulty ──────────────────────────────────────────────────
export type Difficulty = "BEGINNER" | "INTERMEDIATE" | "ADVANCED";

// ─── Category ─────────────────────────────────────────────────────
export interface Category {
  id: string;
  name: string;
  slug: string;
  description: string;
  icon: string;
  color: string;
  displayOrder: number;
  lessonCount: number;
}

// ─── Lesson Summary ───────────────────────────────────────────────
export interface LessonSummary {
  id: string;
  slug: string;
  title: string;
  description: string;
  difficulty: Difficulty;
  estimatedReadingTime: number;
  thumbnail: string | null;
  categorySlug: string;
  categoryName: string;
  categoryColor: string;
  categoryIcon: string;
  createdAt: string;
}

// ─── Lesson Nav Reference ──────────────────────────────────────────
export interface LessonNavRef {
  slug: string;
  title: string;
}

// ─── Lesson Detail ────────────────────────────────────────────────
export interface LessonDetail extends LessonSummary {
  markdownContent: string;
  previousLesson: LessonNavRef | null;
  nextLesson: LessonNavRef | null;
  /** Whether the signed-in user has bookmarked this lesson */
  bookmarked: boolean;
}

// ─── Lesson Progress ──────────────────────────────────────────────
export interface LessonProgress {
  lessonId: string;
  lesson: LessonSummary;
  progressPercentage: number;
  completed: boolean;
  lastReadPosition: number;
  lastOpened: string;
  /** Streak length, only set when finishing this lesson made it go up */
  newStreak: number | null;
  newBadgesUnlocked: Badge[];
}

// ─── Progress Request (to POST /progress) ────────────────────────
export interface ProgressRequest {
  lessonId: string;
  progressPercentage: number;
  completed: boolean;
  lastReadPosition: number;
}

// ─── Bookmark ────────────────────────────────────────────────────
export interface Bookmark {
  id: string;
  lesson: LessonSummary;
  createdAt: string;
}
