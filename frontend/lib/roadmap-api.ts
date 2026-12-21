import { api } from "@/lib/api";
import type {
  LearningPath,
  RoadmapData,
  RoadmapNode,
  Recommendation,
  UserLearningPath,
  OnboardingRequest,
  OnboardingStatus,
  WeakTopicAnalysis,
} from "@/types/roadmap";

// ─── Learning Paths ───────────────────────────────────────────────

export async function getLearningPaths(): Promise<LearningPath[]> {
  const res = await api.get<LearningPath[]>("/learning-paths");
  return res.data;
}

export async function getLearningPath(slug: string): Promise<LearningPath> {
  const res = await api.get<LearningPath>(`/learning-paths/${slug}`);
  return res.data;
}

export async function selectLearningPath(
  pathSlug: string
): Promise<UserLearningPath> {
  const res = await api.post<UserLearningPath>("/learning-paths/select", {
    pathSlug,
  });
  return res.data;
}

// ─── Roadmap ──────────────────────────────────────────────────────

export async function getRoadmap(pathSlug?: string): Promise<RoadmapData> {
  const slug = pathSlug ?? "personal-finance-fundamentals";
  const res = await api.get<RoadmapData>(`/roadmap?path=${slug}`);
  return res.data;
}

export async function getCurrentLesson(
  pathSlug?: string
): Promise<RoadmapNode> {
  const slug = pathSlug ?? "personal-finance-fundamentals";
  const res = await api.get<RoadmapNode>(`/roadmap/current?path=${slug}`);
  return res.data;
}

/** Null when the user has no recommendation, e.g. before choosing a path. */
export async function getRecommendation(): Promise<Recommendation | null> {
  const res = await api.get<Recommendation | null>("/roadmap/recommended");
  return res.data;
}

// ─── Onboarding ───────────────────────────────────────────────────

export async function getOnboardingStatus(): Promise<OnboardingStatus> {
  const res = await api.get<OnboardingStatus>("/roadmap/onboarding/status");
  return res.data;
}

export async function submitOnboarding(
  request: OnboardingRequest
): Promise<OnboardingStatus> {
  const res = await api.post<OnboardingStatus>("/roadmap/onboarding", request);
  return res.data;
}

// ─── Weak Topics ──────────────────────────────────────────────────

export async function getWeakTopics(): Promise<WeakTopicAnalysis> {
  const res = await api.get<WeakTopicAnalysis>("/roadmap/weak-topics");
  return res.data;
}

