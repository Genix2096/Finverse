// Types for Phase 11: Personal Finance Intelligence Agent

export type AgentRecommendationType =
  | "NEXT_LESSON"
  | "REVIEW_WEAK_TOPIC"
  | "RETAKE_QUIZ"
  | "LEARN_DICTIONARY_TERM"
  | "READ_RELEVANT_NEWS"
  | "CONTINUE_ROADMAP"
  | "REVISE_BEFORE_ADVANCING"
  | "CELEBRATE_PROGRESS";

export type AgentRecommendationStatus =
  | "PENDING"
  | "VIEWED"
  | "ACCEPTED"
  | "COMPLETED"
  | "DISMISSED"
  | "EXPIRED";

export type AgentPriority = "CRITICAL" | "HIGH" | "MEDIUM" | "LOW";

export interface AgentRecommendation {
  id: string;
  recommendationType: AgentRecommendationType;
  status: AgentRecommendationStatus;
  title: string;
  description?: string | null;
  reason: string | null;
  priorityScore: number;
  priority: AgentPriority;
  estimatedMinutes: number;
  targetLessonId: string | null;
  targetCategoryId: string | null;
  targetNewsArticleId: string | null;
  targetDictionaryTermId: string | null;
  targetLessonSlug: string | null;
  targetResourceUrl: string | null;
  metadata: string | null; // JSON score breakdown
  createdAt: string;
  actedAt: string | null;
  expiresAt?: string | null;
}

export interface AgentRunResult {
  newRecommendations: number;
  recommendations: AgentRecommendation[];
  topRecommendation: AgentRecommendation | null;
  aiEnhanced: boolean;
  agentSummary: string;
  // User context overview
  knowledgeLevel?: string;
  learningGoal?: string;
  dailyStudyMinutes?: number;
  completedLessonsCount?: number;
  inProgressLessonsCount?: number;
  totalLessonsCount?: number;
  currentFocus?: string;
  roadmapProgressPercent?: number;
  overallAvgQuizScore?: number;
  currentStreakDays?: number;
  weakTopics?: string[];
}

export type AgentDailyPlanItemType = "REVIEW" | "LEARN" | "QUIZ" | "READ";

export interface AgentDailyPlanItem {
  itemType: AgentDailyPlanItemType;
  title: string;
  description: string;
  reason?: string | null;
  priority?: AgentPriority;
  targetSlug: string | null;
  targetUrl: string | null;
  estimatedMinutes: number;
  completed: boolean;
  icon: string;
}

export interface AgentDailyPlan {
  id: string;
  planDate: string;
  items: AgentDailyPlanItem[];
  totalMinutes: number;
  budgetMinutes: number;
  completedMinutes: number;
  progressPercent: number;
}

export interface AgentHistory {
  id: string;
  recommendationType: AgentRecommendationType;
  status: AgentRecommendationStatus;
  title: string;
  description?: string | null;
  reason: string | null;
  priorityScore: number;
  createdAt: string;
  actedAt: string | null;
  expiresAt?: string | null;
}

// ── Helpers ─────────────────────────────────────────────────────────────────

export const RECOMMENDATION_TYPE_META: Record<
  AgentRecommendationType,
  { label: string; category: string; icon: string; }
> = {
  NEXT_LESSON:             { label: "Next Lesson",        category: "Learning",   icon: "🎓" },
  REVIEW_WEAK_TOPIC:       { label: "Review Weak Topic",  category: "Revision",   icon: "📖" },
  RETAKE_QUIZ:             { label: "Retake Quiz",        category: "Quiz",       icon: "📝" },
  LEARN_DICTIONARY_TERM:   { label: "Learn a Term",       category: "Dictionary", icon: "📚" },
  READ_RELEVANT_NEWS:      { label: "Finance News",       category: "News",       icon: "📰" },
  CONTINUE_ROADMAP:        { label: "Continue Roadmap",   category: "Learning",   icon: "🗺️" },
  REVISE_BEFORE_ADVANCING: { label: "Revise First",       category: "Revision",   icon: "🔄" },
  CELEBRATE_PROGRESS:      { label: "Milestone",          category: "Milestone",  icon: "🎉" },
};

export function getRecommendationUrl(rec: AgentRecommendation): string {
  if (rec.targetResourceUrl) return rec.targetResourceUrl;
  if (rec.targetLessonSlug) return "/learn";
  return "/dashboard";
}

export function scoreToPriorityLabel(score: number): AgentPriority {
  if (score >= 80) return "CRITICAL";
  if (score >= 60) return "HIGH";
  if (score >= 40) return "MEDIUM";
  return "LOW";
}
