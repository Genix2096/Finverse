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
  { label: string; category: string; icon: string; color: string; bgBadge: string }
> = {
  NEXT_LESSON:             { label: "Next Lesson",        category: "Learning",   icon: "🎓", color: "text-blue-400",   bgBadge: "bg-blue-500/10 border-blue-500/20 text-blue-300" },
  REVIEW_WEAK_TOPIC:       { label: "Review Weak Topic",  category: "Revision",   icon: "📖", color: "text-orange-400", bgBadge: "bg-orange-500/10 border-orange-500/20 text-orange-300" },
  RETAKE_QUIZ:             { label: "Retake Quiz",        category: "Quiz",       icon: "📝", color: "text-red-400",    bgBadge: "bg-red-500/10 border-red-500/20 text-red-300" },
  LEARN_DICTIONARY_TERM:   { label: "Learn a Term",       category: "Dictionary", icon: "📚", color: "text-purple-400", bgBadge: "bg-purple-500/10 border-purple-500/20 text-purple-300" },
  READ_RELEVANT_NEWS:      { label: "Finance News",       category: "News",       icon: "📰", color: "text-cyan-400",   bgBadge: "bg-cyan-500/10 border-cyan-500/20 text-cyan-300" },
  CONTINUE_ROADMAP:        { label: "Continue Roadmap",   category: "Learning",   icon: "🗺️", color: "text-emerald-400",bgBadge: "bg-emerald-500/10 border-emerald-500/20 text-emerald-300" },
  REVISE_BEFORE_ADVANCING: { label: "Revise First",       category: "Revision",   icon: "🔄", color: "text-yellow-400", bgBadge: "bg-yellow-500/10 border-yellow-500/20 text-yellow-300" },
  CELEBRATE_PROGRESS:      { label: "Milestone",          category: "Milestone",  icon: "🎉", color: "text-pink-400",   bgBadge: "bg-pink-500/10 border-pink-500/20 text-pink-300" },
};

export function getRecommendationUrl(rec: AgentRecommendation): string {
  if (rec.targetResourceUrl) return rec.targetResourceUrl;
  if (rec.targetLessonSlug) return `/learn/${rec.targetLessonSlug}`;
  return "/dashboard";
}

export function scoreToPriorityLabel(score: number): AgentPriority {
  if (score >= 80) return "CRITICAL";
  if (score >= 60) return "HIGH";
  if (score >= 40) return "MEDIUM";
  return "LOW";
}
