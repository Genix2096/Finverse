"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import { useRouter } from "next/navigation";
import { RefreshCw, CheckCircle2, Circle, Clock, ArrowUpRight } from "lucide-react";
import type { AgentDailyPlan, AgentDailyPlanItem } from "@/types/agent";
import { regenerateDailyPlan, setPlanItemCompleted } from "@/lib/agent-api";
import { sentenceCase } from "@/lib/utils";

interface Props {
  plan: AgentDailyPlan;
  onUpdate: (plan: AgentDailyPlan) => void;
}

const ITEM_TYPE_COLORS: Record<string, string> = {
  REVIEW: "text-primary",
  LEARN:  "text-positive",
  QUIZ:   "text-info",
  READ:   "text-warning",
};

const PRIORITY_BADGE_COLORS: Record<string, string> = {
  CRITICAL: "bg-destructive/10 text-destructive border-destructive/20",
  HIGH:     "bg-primary/10 text-primary border-primary/20",
  MEDIUM:   "bg-positive/10 text-positive border-positive/20",
  LOW:      "bg-secondary text-muted-foreground border-border",
};

export default function AgentDailyPlanComponent({ plan, onUpdate }: Props) {
  const router = useRouter();
  const [regenerating, setRegenerating] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function handleRegenerate() {
    setRegenerating(true);
    setError(null);
    try {
      onUpdate(await regenerateDailyPlan());
    } catch {
      setError("A new plan couldn't be made. Please try again in a moment.");
    } finally {
      setRegenerating(false);
    }
  }

  async function toggleItemCompleted(idx: number) {
    if (saving || regenerating) return;
    const updatedItems = plan.items.map((it, i) =>
      i === idx ? { ...it, completed: !it.completed } : it
    );
    const completedMinutes = updatedItems
      .filter((it) => it.completed)
      .reduce((acc, it) => acc + it.estimatedMinutes, 0);
    const progressPercent =
      plan.totalMinutes > 0
        ? Math.round((completedMinutes / plan.totalMinutes) * 1000) / 10
        : 0;
    // Shown at once, and taken back if it couldn't be saved
    onUpdate({ ...plan, items: updatedItems, completedMinutes, progressPercent });
    setSaving(true);
    setError(null);
    try {
      onUpdate(await setPlanItemCompleted(plan.id, idx, updatedItems[idx].completed));
    } catch {
      onUpdate(plan);
      setError("That couldn't be saved. Please try again in a moment.");
    } finally {
      setSaving(false);
    }
  }

  function handleItemClick(item: AgentDailyPlanItem) {
    const url = item.targetUrl || (item.targetSlug ? "/learn" : null);
    if (url) router.push(url);
  }

  const progressWidth = Math.min(100, plan.progressPercent);

  return (
    <div className="rounded-2xl border border-border bg-card overflow-hidden">
      {/* Header */}
      <div className="px-5 pt-5 pb-4 border-b border-border">
        <div className="flex items-center justify-between mb-3">
          <div>
            <h2 className="text-base sm:text-lg font-semibold text-foreground">Today&apos;s Study Plan</h2>
            <p className="text-xs text-muted-foreground mt-0.5 flex items-center gap-1.5">
              <Clock className="w-3.5 h-3.5 text-positive" />
              <span>
                <strong>{plan.totalMinutes} min</strong> planned ·{" "}
                <strong>{plan.budgetMinutes} min</strong> daily target
              </span>
            </p>
          </div>
          <button
            onClick={handleRegenerate}
            disabled={regenerating || saving}
            className="flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-secondary hover:bg-accent
              border border-border text-xs font-semibold text-foreground
              transition-colors disabled:opacity-50 cursor-pointer"
            title="Regenerate today's study plan"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${regenerating ? "animate-spin text-positive" : ""}`} />
            <span>Regenerate</span>
          </button>
        </div>

        {error && (
          <p role="alert" className="mb-3 text-xs text-destructive">
            {error}
          </p>
        )}

        {/* Progress bar */}
        <div className="space-y-1.5">
          <div className="flex justify-between text-xs text-muted-foreground">
            <span>{plan.completedMinutes} of {plan.totalMinutes} min completed</span>
            <span className="font-semibold text-positive">{Math.round(progressWidth)}%</span>
          </div>
          <div className="h-1.5 rounded-full bg-secondary overflow-hidden">
            <motion.div
              initial={{ width: 0 }}
              animate={{ width: `${progressWidth}%` }}
              transition={{ duration: 0.5, ease: "easeOut" }}
              className="h-full rounded-full bg-positive"
            />
          </div>
        </div>
      </div>

      {/* Plan items */}
      <div className="p-4 space-y-2.5">
        {plan.items.map((item, idx) => {
          const typeColor = ITEM_TYPE_COLORS[item.itemType] ?? "text-muted-foreground";
          const priorityClass =
            PRIORITY_BADGE_COLORS[item.priority ?? "MEDIUM"] ??
            PRIORITY_BADGE_COLORS.MEDIUM;
          const isClickable = !!(item.targetUrl || item.targetSlug);

          return (
            <motion.div
              key={idx}
              initial={{ opacity: 0, x: -8 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: idx * 0.05 }}
              className={`relative flex items-start gap-3 p-3.5 rounded-xl border border-border bg-secondary/50
                ${isClickable ? "hover:border-border-strong hover:bg-secondary" : ""}
                transition-all duration-150`}
            >
              <button
                type="button"
                onClick={() => toggleItemCompleted(idx)}
                className="relative z-10 mt-0.5 text-muted-foreground hover:text-positive transition-colors shrink-0 cursor-pointer"
                aria-label={item.completed ? "Mark incomplete" : "Mark completed"}
              >
                {item.completed ? (
                  <CheckCircle2 className="w-4 h-4 text-positive" />
                ) : (
                  <Circle className="w-4 h-4" />
                )}
              </button>

              <div className="flex-1 min-w-0">
                <div className="flex items-center gap-2 mb-1">
                  <span
                    className={`text-xs font-semibold px-1.5 py-0.5 rounded border ${priorityClass}`}
                  >
                    {sentenceCase(item.priority ?? "MEDIUM")}
                  </span>
                  <span className={`text-xs font-semibold ${typeColor}`}>
                    {sentenceCase(item.itemType)}
                  </span>
                  <span className="text-xs text-muted-foreground font-mono ml-auto">
                    {item.estimatedMinutes}m
                  </span>
                </div>

                <p
                  className={`text-xs sm:text-sm font-semibold leading-snug ${
                    item.completed ? "line-through text-muted-foreground" : "text-foreground"
                  }`}
                >
                  {isClickable ? (
                    // The ::after covers the card, so all of it stays clickable
                    <button
                      type="button"
                      data-press="off"
                      onClick={() => handleItemClick(item)}
                      className="cursor-pointer text-left after:absolute after:inset-0 after:rounded-xl"
                    >
                      {item.title}
                    </button>
                  ) : (
                    item.title
                  )}
                </p>
                {item.description && (
                  <p className="text-xs text-muted-foreground mt-0.5 line-clamp-1 leading-relaxed">
                    {item.description}
                  </p>
                )}
              </div>

              {isClickable && (
                <ArrowUpRight className="w-4 h-4 text-muted-foreground shrink-0 mt-0.5" />
              )}
            </motion.div>
          );
        })}
      </div>
    </div>
  );
}
