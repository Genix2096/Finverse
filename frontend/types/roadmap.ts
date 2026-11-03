import type { LessonSummary } from "@/types/learn";

// ─── Node State ───────────────────────────────────────────────────
export type NodeState = "COMPLETED" | "CURRENT" | "RECOMMENDED" | "UNLOCKED" | "LOCKED";

// ─── Learning Path ────────────────────────────────────────────────
export interface LearningPath {
  id: string;
  title: string;
  slug: string;
  description: string;
  icon: string;
  color: string;
  nodeCount: number;
  estimatedTotalMinutes: number;
}

// ─── Roadmap Node ─────────────────────────────────────────────────
export interface RoadmapNode {
  id: string;
  displayOrder: number;
  nodeTitle: string;
  nodeDescription: string;
  required: boolean;
  estimatedCompletionTime: number;

  // Lesson details
  lessonId: string;
  lessonSlug: string;
  lessonTitle: string;
  difficulty: "BEGINNER" | "INTERMEDIATE" | "ADVANCED";
  categorySlug: string;
  categoryName: string;
  categoryColor: string;
  categoryIcon: string;

  // Computed by engine
  state: NodeState;
}

// ─── User Learning Path ───────────────────────────────────────────
export interface UserLearningPath {
  id: string;
  learningPath: LearningPath;
  startedAt: string;
  completedAt: string | null;
  currentLessonSlug: string | null;
  currentLessonTitle: string | null;
  progressPercentage: number;
  completed: boolean;
}

// ─── Roadmap Stats ────────────────────────────────────────────────
export interface RoadmapStats {
  totalNodes: number;
  completedNodes: number;
  remainingNodes: number;
  progressPercentage: number;
  estimatedHoursLeft: number;
  estimatedMinutesLeft: number;
}

// ─── Full Roadmap Response ────────────────────────────────────────
export interface RoadmapData {
  path: LearningPath;
  nodes: RoadmapNode[];
  stats: RoadmapStats;
  enrollment: UserLearningPath | null;
}

// ─── Recommendation ───────────────────────────────────────────────
export interface Recommendation {
  nextLesson: LessonSummary;
  pathTitle: string;
  pathSlug: string;
  estimatedStudyMinutes: number;
  progressPercentage: number;
  completedNodes: number;
  totalNodes: number;
}

// ─── Onboarding ───────────────────────────────────────────────────
export type KnowledgeLevel = "BEGINNER" | "INTERMEDIATE" | "ADVANCED";
export type LearningGoal = "INVESTING" | "SAVING" | "BUDGETING" | "TAXATION" | "RETIREMENT" | "INSURANCE";
export type StudyTime = 15 | 30 | 60;

export interface OnboardingRequest {
  knowledgeLevel: KnowledgeLevel;
  learningGoal: LearningGoal;
  dailyStudyMinutes: StudyTime;
}

export interface OnboardingStatus {
  completed: boolean;
  knowledgeLevel?: KnowledgeLevel;
  learningGoal?: LearningGoal;
  dailyStudyMinutes?: number;
  recommendedPathSlug?: string;
  recommendedPath?: LearningPath;
}

// ─── Weak Topics ──────────────────────────────────────────────────
export interface WeakTopic {
  categoryId: string;
  categoryName: string;
  categorySlug: string;
  categoryIcon: string;
  categoryColor: string;
  avgScore: number;
  attemptCount: number;
  weak: boolean;
  recommendation: string;
  reviewLessonSlug: string;
  reviewLessonTitle: string;
}

export interface WeakTopicAnalysis {
  topics: WeakTopic[];
  weakTopics: WeakTopic[];
  totalAttempts: number;
  overallAvgScore: number;
  hasData: boolean;
}
