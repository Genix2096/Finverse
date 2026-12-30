import { api } from "@/lib/api";
import type {
  LearningPath,
  RoadmapData,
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

export async function selectLearningPath(
  pathSlug: string
): Promise<UserLearningPath> {
  const res = await api.post<UserLearningPath>("/learning-paths/select", {
    pathSlug,
  });
  return res.data;
}

// ─── Roadmap ──────────────────────────────────────────────────────

/** Without a slug: the path the user chose last, or the default path for guests. */
export async function getRoadmap(pathSlug?: string): Promise<RoadmapData> {
  const res = await api.get<RoadmapData>(pathSlug ? `/roadmap?path=${pathSlug}` : "/roadmap");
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

