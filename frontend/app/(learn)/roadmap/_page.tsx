"use client";

import { useState, useEffect, useCallback, useRef } from "react";
import { motion } from "framer-motion";
import { Map, Sparkles, LogIn, AlertTriangle, ChevronDown, ChevronUp } from "lucide-react";
import Link from "next/link";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";
import {
  getLearningPaths,
  getRoadmap,
  selectLearningPath,
  getRecommendation,
  getOnboardingStatus,
  getWeakTopics,
} from "@/lib/roadmap-api";
import { RoadmapGraph } from "@/components/roadmap/RoadmapGraph";
import { LearningPathSelector } from "@/components/roadmap/LearningPathSelector";
import { ProgressCircle } from "@/components/roadmap/ProgressCircle";
import { RecommendationCard } from "@/components/roadmap/RecommendationCard";
import { ContinueLearningCard } from "@/components/roadmap/ContinueLearningCard";
import { RoadmapLegend } from "@/components/roadmap/RoadmapLegend";
import { OnboardingModal } from "@/components/roadmap/OnboardingModal";
import { WeakTopicCard } from "@/components/roadmap/WeakTopicCard";
import { EstimatedCompletionCard } from "@/components/roadmap/EstimatedCompletionCard";
import { PathProgress } from "@/components/roadmap/PathProgress";
import type {
  LearningPath,
  RoadmapData,
  Recommendation,
  OnboardingStatus,
  WeakTopicAnalysis,
} from "@/types/roadmap";
import { LearningPathsSkeleton, RoadmapSkeleton } from "@/components/ui/PageSkeletons";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";

/** Keeps the id of the user who closed the setup questions, so that they open by themselves only once */
const SETUP_CLOSED_KEY = "finverse_roadmap_setup";

export default function RoadmapPage() {
  const { user, isLoading: authLoading } = useAuth();
  const loginHref = useLoginHref();
  const isAuthenticated = !!user;
  const userId = user?.id;

  const [paths, setPaths] = useState<LearningPath[] | null>(null);
  const [activePath, setActivePath] = useState<string | null>(null);
  const [roadmap, setRoadmap] = useState<RoadmapData | null>(null);
  const [recommendation, setRecommendation] = useState<Recommendation | null>(null);
  const [loading, setLoading] = useState(true);
  const [switchingPath, setSwitchingPath] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Onboarding
  const [showOnboarding, setShowOnboarding] = useState(false);
  const [onboarding, setOnboarding] = useState<OnboardingStatus | null>(null);

  // Weak topics
  const [weakTopicData, setWeakTopicData] = useState<WeakTopicAnalysis | null>(null);
  const [showAllWeakTopics, setShowAllWeakTopics] = useState(false);

  // ─── Load learning paths on mount ──────────────────────────────
  useEffect(() => {
    getLearningPaths()
      .then(setPaths)
      .catch(() => setError("Failed to load learning paths"));
  }, []);

  // ─── Load roadmap ───────────────────────────────────────────────
  const latestRequest = useRef(0);

  /** Without a slug, the backend picks the user's own path. */
  const loadRoadmap = useCallback(async (slug?: string) => {
    const request = ++latestRequest.current;
    if (slug) setActivePath(slug);
    setLoading(true);
    setError(null);
    try {
      const data = await getRoadmap(slug);
      if (request !== latestRequest.current) return; // another path was chosen meanwhile
      setRoadmap(data);
      setActivePath(data.path.slug);
    } catch {
      if (request === latestRequest.current) setError("Failed to load roadmap");
    } finally {
      if (request === latestRequest.current) setLoading(false);
    }
  }, []);

  useEffect(() => {
    loadRoadmap();
  }, [loadRoadmap]);

  // ─── Load recommendation + onboarding + weak topics ────────────
  useEffect(() => {
    if (!userId) {
      setRecommendation(null);
      setOnboarding(null);
      setWeakTopicData(null);
      return;
    }

    getRecommendation()
      .then(setRecommendation)
      .catch(() => {});

    getOnboardingStatus()
      .then((status) => {
        setOnboarding(status);
        if (!status.completed && localStorage.getItem(SETUP_CLOSED_KEY) !== userId) setShowOnboarding(true);
      })
      .catch(() => {});

    getWeakTopics()
      .then(setWeakTopicData)
      .catch(() => {});
  }, [userId]);

  // ─── Path selection ─────────────────────────────────────────────
  const handlePathSelect = async (slug: string) => {
    if (slug === activePath) return;
    loadRoadmap(slug);

    if (isAuthenticated) {
      setSwitchingPath(true);
      try {
        await selectLearningPath(slug);
      } catch {
        // Non-fatal
      } finally {
        setSwitchingPath(false);
      }
    }
  };

  const handleOnboardingDismiss = () => {
    if (userId) localStorage.setItem(SETUP_CLOSED_KEY, userId);
    setShowOnboarding(false);
  };

  const handleOnboardingComplete = (status: OnboardingStatus) => {
    setOnboarding(status);
    setShowOnboarding(false);
    if (status.recommendedPathSlug) loadRoadmap(status.recommendedPathSlug);
  };

  const weakTopics = weakTopicData?.weakTopics ?? [];
  const shownWeakTopics = showAllWeakTopics ? weakTopics : weakTopics.slice(0, 2);

  return (
    <div className="space-y-8">
      {/* ── Onboarding Modal ─────────────────────────────────────────── */}
      {showOnboarding && isAuthenticated && (
        <OnboardingModal
          onComplete={handleOnboardingComplete}
          onDismiss={handleOnboardingDismiss}
        />
      )}

      <div>
        {/* ── Hero ───────────────────────────────────────────────────── */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="mb-10"
        >
          <div className="flex items-center gap-3.5 mb-3">
            <div className="flex items-center justify-center w-11 h-11 rounded-xl bg-primary/10 border border-primary/20">
              <Map className="w-5 h-5 text-primary" />
            </div>
            <div>
              <h1 className="text-3xl sm:text-4xl font-semibold text-foreground">
                Learning Roadmap
              </h1>
              <p className="text-sm sm:text-base text-muted-foreground mt-1 leading-relaxed">
                Your personalized path to structured financial mastery
              </p>
            </div>
          </div>

          {/* Onboarding trigger for authenticated users who haven't completed it */}
          {isAuthenticated && onboarding && !onboarding.completed && (
            <motion.div
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="mt-4 flex items-center gap-3 px-4 py-3 rounded-xl bg-primary/8 border border-primary/20"
            >
              <Sparkles className="w-4 h-4 text-primary flex-shrink-0" />
              <p className="text-sm text-muted-foreground flex-1">
                <span className="text-primary font-semibold">Personalise your roadmap</span> — tell us your goals and we'll recommend the perfect learning path.
              </p>
              <button
                type="button"
                onClick={() => setShowOnboarding(true)}
                className="text-xs font-semibold text-primary px-3 py-1.5 rounded-lg bg-primary/10 border border-primary/20 hover:bg-primary/20 transition-colors shrink-0 cursor-pointer"
              >
                Start →
              </button>
            </motion.div>
          )}

          {/* Auth prompt for guests */}
          {!isAuthenticated && !authLoading && (
            <motion.div
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="mt-4 flex items-center gap-3 px-4 py-3 rounded-xl bg-card border border-border"
            >
              <Sparkles className="w-4 h-4 text-primary flex-shrink-0" />
              <p className="text-sm text-muted-foreground">
                <Link href={loginHref} className="text-primary font-semibold hover:underline">
                  Sign in
                </Link>{" "}
                to track progress, unlock AI recommendations, and get a personalised roadmap.
              </p>
              <Link
                href={loginHref}
                id="roadmap-signin-btn"
                className="ml-auto flex-shrink-0 flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-primary/10 hover:bg-primary/20 border border-primary/20 text-primary text-xs font-semibold transition-all"
              >
                <LogIn className="w-3.5 h-3.5" />
                Sign In
              </Link>
            </motion.div>
          )}
        </motion.div>

        {/* ── Path Selector ───────────────────────────────────────────── */}
        <SkeletonSwap loading={paths === null && !error} skeleton={<LearningPathsSkeleton />}>
          {() => paths && paths.length > 0 && (
            <div className="mb-8">
              <LearningPathSelector
                paths={paths}
                activePath={activePath}
                onSelect={handlePathSelect}
                isAuthenticated={isAuthenticated}
              />
            </div>
          )}
        </SkeletonSwap>

        {/* ── Error State ─────────────────────────────────────────────── */}
        {error && (
          <div className="text-center py-16">
            <p className="text-muted-foreground text-sm">{error}</p>
          </div>
        )}

        {!error && (
          <SkeletonSwap loading={loading} skeleton={<RoadmapSkeleton />}>
            {() => roadmap && (
              <div className="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_340px] gap-8 items-start">

                {/* ── Left: Roadmap Graph ─────────────────────────── */}
                <div className="space-y-6">
                  {/* Legend */}
                  <RoadmapLegend />

                  {/* Path header + progress */}
                  <div className="space-y-3">
                    <div className="flex items-center justify-between">
                      <div>
                        <h2 className="text-xl font-semibold text-foreground">
                          {roadmap.path.title}
                        </h2>
                        <p className="text-sm text-muted-foreground mt-0.5 max-w-md">
                          {roadmap.path.description}
                        </p>
                      </div>
                      {switchingPath && (
                        <span className="text-xs text-primary">
                          Saving…
                        </span>
                      )}
                    </div>

                    {/* Inline progress bar */}
                    {roadmap.stats.completedNodes > 0 && (
                      <PathProgress
                        progressPercentage={roadmap.stats.progressPercentage}
                        completedNodes={roadmap.stats.completedNodes}
                        totalNodes={roadmap.stats.totalNodes}
                        pathTitle={roadmap.path.title}
                      />
                    )}
                  </div>

                  {/* Graph */}
                  <RoadmapGraph nodes={roadmap.nodes} />

                  {/* ── Weak Topics Section ──────────────────────── */}
                  {isAuthenticated && weakTopics.length > 0 && (
                    <motion.div
                      initial={{ opacity: 0, y: 16 }}
                      animate={{ opacity: 1, y: 0 }}
                      transition={{ delay: 0.4 }}
                      className="pt-4"
                    >
                      <div className="flex items-center gap-2 mb-4">
                        <AlertTriangle className="w-4 h-4 text-warning" />
                        <h3 className="text-foreground font-semibold">Weak Topics</h3>
                        <span className="text-xs font-semibold px-2 py-0.5 rounded-full bg-warning/15 text-warning border border-warning/20">
                          {weakTopics.length}
                        </span>
                        <p className="text-xs text-muted-foreground ml-1">Topics where your quiz score is below 70%</p>
                      </div>

                      <div className="space-y-3">
                        {shownWeakTopics.map((topic, i) => (
                          <WeakTopicCard key={topic.categoryId} topic={topic} index={i} />
                        ))}
                      </div>

                      {weakTopics.length > 2 && (
                        <button
                          onClick={() => setShowAllWeakTopics(!showAllWeakTopics)}
                          className="mt-3 flex items-center gap-1.5 text-xs text-muted-foreground hover:text-foreground transition-colors"
                        >
                          {showAllWeakTopics ? (
                            <><ChevronUp className="w-3.5 h-3.5" /> Show less</>
                          ) : (
                            <><ChevronDown className="w-3.5 h-3.5" /> Show {weakTopics.length - 2} more</>
                          )}
                        </button>
                      )}
                    </motion.div>
                  )}
                </div>

                {/* ── Right: Sidebar ──────────────────────────────── */}
                <div className="space-y-6 lg:sticky lg:top-6">

                  {/* Progress Circle */}
                  <motion.div
                    initial={{ opacity: 0, y: 20 }}
                    animate={{ opacity: 1, y: 0 }}
                    transition={{ delay: 0.1 }}
                    className="rounded-2xl border border-border bg-card p-6"
                  >
                    <h3 className="text-xs font-semibold text-muted-foreground mb-5">
                      Your Progress
                    </h3>
                    <ProgressCircle stats={roadmap.stats} />
                  </motion.div>

                  {/* Estimated Completion */}
                  {isAuthenticated && (
                    <EstimatedCompletionCard
                      stats={roadmap.stats}
                      // 0 until the setup questions are answered
                      dailyStudyMinutes={onboarding?.dailyStudyMinutes || undefined}
                    />
                  )}

                  {/* Continue Learning (authenticated + enrolled) */}
                  {isAuthenticated && roadmap.enrollment && (
                    <ContinueLearningCard
                      enrollment={roadmap.enrollment}
                      categorySlug={
                        roadmap.nodes.find(
                          (n) => n.lessonSlug === roadmap.enrollment?.currentLessonSlug
                        )?.categorySlug
                      }
                    />
                  )}

                  {/* Recommendation (authenticated) */}
                  {isAuthenticated && recommendation && (
                    <RecommendationCard recommendation={recommendation} />
                  )}

                  {/* Guest CTA */}
                  {!isAuthenticated && (
                    <motion.div
                      initial={{ opacity: 0, y: 10 }}
                      animate={{ opacity: 1, y: 0 }}
                      transition={{ delay: 0.3 }}
                      className="rounded-2xl border border-dashed border-border bg-card/50 p-6 text-center"
                    >
                      <div className="flex items-center justify-center w-12 h-12 rounded-xl bg-primary/10 border border-primary/20 mx-auto mb-3">
                        <Sparkles className="w-6 h-6 text-primary" />
                      </div>
                      <h3 className="font-semibold text-foreground mb-1.5">
                        Unlock Your Roadmap
                      </h3>
                      <p className="text-sm text-muted-foreground mb-4">
                        Sign in to track progress, get personalised recommendations,
                        and continue where you left off.
                      </p>
                      <Link
                        href={loginHref}
                        id="roadmap-cta-signin"
                        className="pressable inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-primary text-primary-foreground font-semibold text-sm hover:bg-primary-hover transition-all"
                      >
                        <LogIn className="w-4 h-4" />
                        Sign In Free
                      </Link>
                    </motion.div>
                  )}

                  {/* Path stats */}
                  <motion.div
                    initial={{ opacity: 0, y: 10 }}
                    animate={{ opacity: 1, y: 0 }}
                    transition={{ delay: 0.4 }}
                    className="rounded-2xl border border-border bg-card p-5 grid grid-cols-2 gap-3"
                  >
                    {[
                      {
                        label: "Total Lessons",
                        value: roadmap.path.nodeCount,
                        unit: "",
                      },
                      {
                        label: "Est. Duration",
                        value: Math.ceil(roadmap.path.estimatedTotalMinutes / 60),
                        unit: "h",
                      },
                      {
                        label: "Completed",
                        value: roadmap.stats.completedNodes,
                        unit: "",
                      },
                      {
                        label: "Remaining",
                        value: roadmap.stats.remainingNodes,
                        unit: "",
                      },
                    ].map((s) => (
                      <div key={s.label} className="text-center">
                        <p className="text-xl font-medium text-foreground tabular-nums font-mono">
                          {s.value}
                          <span className="text-xs text-muted-foreground">{s.unit}</span>
                        </p>
                        <p className="text-xs text-muted-foreground mt-0.5">{s.label}</p>
                      </div>
                    ))}
                  </motion.div>
                </div>
              </div>
            )}
          </SkeletonSwap>
        )}
      </div>
    </div>
  );
}
