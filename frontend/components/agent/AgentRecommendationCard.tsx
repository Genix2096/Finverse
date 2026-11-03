"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { useRouter } from "next/navigation";
import { Clock, ChevronRight, X, Check, ChevronDown, Sparkles } from "lucide-react";
import {
  AgentRecommendation,
  RECOMMENDATION_TYPE_META,
  getRecommendationUrl,
} from "@/types/agent";
import AgentPriorityBadge from "./AgentPriorityBadge";
import { acceptRecommendation, dismissRecommendation } from "@/lib/agent-api";

interface Props {
  recommendation: AgentRecommendation;
  onUpdate: (rec: AgentRecommendation) => void;
  compact?: boolean;
  featured?: boolean;
}

const HUMAN_FACTOR_LABELS: Record<string, string> = {
  weak_topic_severity: "Topic Mastery Gap",
  goal_alignment: "Goal Alignment",
  roadmap_impact: "Roadmap Impact",
  attempt_confidence: "Quiz Assessment Depth",
  quiz_failure_urgency: "Quiz Mastery Recovery",
  roadmap_blocker: "Unlocks Next Module",
  borderline_quiz_score: "Retention Reinforcement",
  retention_boost: "Long-Term Memory Boost",
  prerequisite_gap: "Foundational Prerequisite",
  foundation_priority: "Core Concept Sequence",
  roadmap_progression: "Curriculum Progression",
  momentum_bonus: "Learning Momentum & Streak",
  time_budget_fit: "Fits Daily Study Commitment",
  onboarding_start: "Recommended Starting Path",
  roadmap_continuation: "Active Path Continuation",
  completion_proximity: "Milestone Proximity",
  vocabulary_reinforcement: "Terminology Mastery",
  quick_win_bonus: "5-Minute Quick Win",
  bookmark_review: "Saved Bookmark Review",
  market_awareness: "Real-World Market Context",
  goal_relevance: "Goal-Matched Finance News",
  milestone_bonus: "Achievement Milestone",
  streak_bonus: "Consistency Streak",
};

export default function AgentRecommendationCard({
  recommendation: rec,
  onUpdate,
  compact = false,
  featured = false,
}: Props) {
  const router = useRouter();
  const [expanded, setExpanded] = useState(!compact);
  const [showReasoning, setShowReasoning] = useState(featured);
  const [acting, setActing] = useState(false);

  const meta = RECOMMENDATION_TYPE_META[rec.recommendationType] ?? {
    label: rec.recommendationType,
    category: "Action",
    icon: "🤖",
    color: "text-muted-foreground",
    bgBadge: "bg-secondary border-border text-foreground",
  };

  const targetUrl = getRecommendationUrl(rec);

  let parsedFactors: { key: string; label: string; points: number }[] = [];
  if (rec.metadata) {
    try {
      const obj = JSON.parse(rec.metadata) as Record<string, number>;
      parsedFactors = Object.entries(obj).map(([k, v]) => ({
        key: k,
        label: HUMAN_FACTOR_LABELS[k] ?? k.replace(/_/g, " "),
        points: Math.round(Number(v) * 10) / 10,
      }));
    } catch {
      parsedFactors = [];
    }
  }

  async function handleAccept() {
    setActing(true);
    try {
      const updated = await acceptRecommendation(rec.id);
      onUpdate(updated);
      router.push(targetUrl);
    } catch {
      setActing(false);
    }
  }

  async function handleDismiss() {
    setActing(true);
    try {
      const updated = await dismissRecommendation(rec.id);
      onUpdate(updated);
    } catch {
      setActing(false);
    }
  }

  return (
    <motion.div
      layout
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -8, scale: 0.98 }}
      className={`relative rounded-2xl border transition-all duration-200 overflow-hidden ${
        featured
          ? "border-border-strong bg-card shadow-sm"
          : "border-border bg-card hover:border-border-strong hover:bg-secondary/40"
      }`}
    >
      {/* Score bar indicator on left edge */}
      <div
        className="absolute left-0 top-0 bottom-0 w-1"
        style={{
          background: `linear-gradient(to bottom,
            ${
              rec.priority === "CRITICAL"
                ? "#ef4444"
                : rec.priority === "HIGH"
                ? "#FF6B35"
                : rec.priority === "MEDIUM"
                ? "var(--positive)"
                : "var(--text-muted)"
            },
            transparent)`,
        }}
      />

      <div className="p-5 pl-6">
        {/* Header row */}
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-start gap-3.5 flex-1 min-w-0">
            <div className="w-10 h-10 rounded-xl bg-secondary border border-border flex items-center justify-center text-xl shrink-0 mt-0.5">
              {meta.icon}
            </div>
            <div className="flex-1 min-w-0">
              <div className="flex flex-wrap items-center gap-2 mb-1.5">
                <AgentPriorityBadge priority={rec.priority} score={rec.priorityScore} />
                <span
                  className="inline-flex items-center px-2 py-0.5 rounded-md text-[11px] font-medium border border-border bg-secondary text-muted-foreground"
                >
                  {meta.category} · {meta.label}
                </span>
                <span className="flex items-center gap-1 text-xs text-muted-foreground">
                  <Clock className="w-3 h-3 text-positive" />
                  ~{rec.estimatedMinutes} min
                </span>
              </div>
              <h3 className={`font-bold text-foreground leading-snug ${featured ? "text-base sm:text-lg" : "text-sm sm:text-base"}`}>
                {rec.title}
              </h3>
              {rec.description && (
                <p className="text-xs sm:text-sm text-muted-foreground mt-1 leading-relaxed">
                  {rec.description}
                </p>
              )}
            </div>
          </div>

          {compact && (
            <button
              onClick={() => setExpanded(!expanded)}
              className="shrink-0 p-1.5 rounded-lg hover:bg-accent text-muted-foreground hover:text-foreground transition-colors"
              aria-label="Toggle recommendation details"
            >
              <ChevronDown
                className={`w-4 h-4 transition-transform ${expanded ? "rotate-180" : ""}`}
              />
            </button>
          )}
        </div>

        {/* Body: Why recommended + Agent Reasoning factors */}
        <AnimatePresence initial={false}>
          {expanded && (rec.reason || parsedFactors.length > 0) && (
            <motion.div
              key="body"
              initial={{ height: 0, opacity: 0 }}
              animate={{ height: "auto", opacity: 1 }}
              exit={{ height: 0, opacity: 0 }}
              transition={{ duration: 0.2 }}
              className="overflow-hidden"
            >
              {rec.reason && (
                <div className="mt-3.5 ml-0 sm:ml-13 p-3.5 rounded-xl bg-secondary/50 border border-border">
                  <div className="flex items-center justify-between gap-2 mb-1">
                    <span className="inline-flex items-center gap-1.5 text-[11px] font-semibold uppercase tracking-wider text-positive">
                      <Sparkles className="w-3 h-3" />
                      Recommendation Rationale
                    </span>
                    {parsedFactors.length > 0 && (
                      <button
                        type="button"
                        onClick={() => setShowReasoning(!showReasoning)}
                        className="text-[11px] text-muted-foreground hover:text-foreground underline underline-offset-2 transition-colors cursor-pointer"
                      >
                        {showReasoning ? "Hide scoring factors" : "View scoring factors"}
                      </button>
                    )}
                  </div>
                  <p className="text-xs sm:text-sm text-foreground leading-relaxed">{rec.reason}</p>

                  {showReasoning && parsedFactors.length > 0 && (
                    <div className="mt-3 pt-3 border-t border-border flex flex-wrap gap-2">
                      {parsedFactors.map((f) => (
                        <span
                          key={f.key}
                          className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-card border border-border text-xs text-muted-foreground"
                        >
                          <span>{f.label}:</span>
                          <span className="font-semibold text-positive">+{f.points} pts</span>
                        </span>
                      ))}
                    </div>
                  )}
                </div>
              )}
            </motion.div>
          )}
        </AnimatePresence>

        {/* Actions */}
        {(rec.status === "PENDING" || rec.status === "VIEWED") && (
          <div className="flex flex-wrap items-center justify-between gap-2 mt-4 sm:pl-13">
            <div className="flex items-center gap-2">
              <button
                onClick={handleAccept}
                disabled={acting}
                className="flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs sm:text-sm font-semibold
                  bg-primary hover:bg-primary/90 text-primary-foreground transition-all
                  disabled:opacity-50 disabled:cursor-not-allowed shadow-sm cursor-pointer"
              >
                <Check className="w-3.5 h-3.5" />
                <span>Accept &amp; Start</span>
                <ChevronRight className="w-3.5 h-3.5" />
              </button>
              <button
                onClick={handleDismiss}
                disabled={acting}
                className="flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs text-muted-foreground
                  hover:text-foreground hover:bg-accent transition-colors disabled:opacity-50 cursor-pointer"
              >
                <X className="w-3.5 h-3.5" />
                <span>Dismiss</span>
              </button>
            </div>
            <span className="text-[11px] text-text-muted font-mono">
              Target: {targetUrl}
            </span>
          </div>
        )}

        {/* Accepted/Completed state */}
        {(rec.status === "ACCEPTED" || rec.status === "COMPLETED") && (
          <div className="flex items-center gap-1.5 mt-4 sm:pl-13 text-positive text-xs font-medium">
            <Check className="w-3.5 h-3.5" />
            <span>{rec.status === "COMPLETED" ? "Completed" : "Accepted — in progress"}</span>
          </div>
        )}
      </div>
    </motion.div>
  );
}
