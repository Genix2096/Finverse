"use client";

import Link from "next/link";
import { Bot, Sparkles, ArrowRight, Compass, RefreshCw, ChevronRight } from "lucide-react";
import type { AgentRunResult } from "@/types/agent";
import { getRecommendationUrl } from "@/types/agent";
import type { Recommendation } from "@/types/dashboard";
import { Button } from "@/components/ui/Button";

interface AgentSpotlightConsoleProps {
  agentOverview: AgentRunResult | null;
  recommendation: Recommendation | null;
  onRunAgent?: () => Promise<void>;
  running?: boolean;
}

export default function AgentSpotlightConsole({
  agentOverview,
  recommendation,
  onRunAgent,
  running = false,
}: AgentSpotlightConsoleProps) {
  const topRec = agentOverview?.topRecommendation;
  const currentFocus =
    agentOverview?.currentFocus ??
    recommendation?.pathTitle ??
    "Financial Foundations & Investment Principles";
  const dailyStudyMinutes = agentOverview?.dailyStudyMinutes ?? 30;

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all">
      {/* Console Header Bar */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 pb-5 border-b border-border">
        <div className="flex items-center gap-3.5">
          <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-primary/10 border border-primary/20 text-primary shadow-xs">
            <Bot size={22} />
          </div>
          <div>
            <div className="flex items-center gap-2.5">
              <h2 className="text-base sm:text-lg font-bold text-foreground tracking-tight">
                Finance Intelligence Agent
              </h2>
              <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[10px] font-mono font-semibold bg-positive/10 border border-positive/20 text-positive uppercase tracking-wider">
                <span className="h-1.5 w-1.5 rounded-full bg-positive animate-pulse" />
                Active
              </span>
            </div>
            <p className="text-xs text-muted-foreground mt-0.5">
              Curriculum targeting, recommendations, and adaptive study plans
            </p>
          </div>
        </div>

        <div className="flex items-center gap-2.5 self-start sm:self-auto shrink-0">
          {onRunAgent && (
            <Button
              variant="outline"
              size="sm"
              onClick={onRunAgent}
              disabled={running}
              isLoading={running}
            >
              <RefreshCw size={13} className={running ? "animate-spin" : ""} />
              <span>{running ? "Evaluating…" : "Run Diagnostic"}</span>
            </Button>
          )}

          <Link href="/agent">
            <Button variant="secondary" size="sm" rightIcon={<ArrowRight size={13} />}>
              Agent Hub
            </Button>
          </Link>
        </div>
      </div>

      {/* Analytical Split (Left: Top Recommendation, Right: Active Roadmap Track) */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-stretch mt-5">
        {/* Left: Top High-Impact Recommendation */}
        <div className="lg:col-span-7 flex flex-col justify-between p-4 sm:p-5 rounded-xl bg-secondary/35 border border-border/80">
          <div>
            <div className="flex items-center justify-between gap-2 mb-3">
              <span className="text-xs font-semibold text-foreground flex items-center gap-1.5">
                <Sparkles size={14} className="text-primary" />
                Next Recommendation
              </span>
              {topRec?.priority ? (
                <span className="rounded-md bg-secondary border border-border/60 px-2 py-0.5 text-[10px] font-mono font-semibold text-foreground uppercase tracking-wider">
                  {topRec.priority} Priority
                </span>
              ) : (
                <span className="rounded-md bg-secondary border border-border/60 px-2 py-0.5 text-[10px] font-mono font-semibold text-muted-foreground uppercase tracking-wider">
                  High Priority
                </span>
              )}
            </div>

            {topRec ? (
              <div className="space-y-2">
                <h3 className="text-base font-bold text-foreground tracking-tight">
                  {topRec.title}
                </h3>
                {topRec.description && (
                  <p className="text-xs text-muted-foreground leading-relaxed">
                    {topRec.description}
                  </p>
                )}
                {topRec.reason && (
                  <div className="p-2.5 rounded-lg bg-secondary/50 border-l-2 border-primary text-xs text-muted-foreground leading-relaxed mt-2 font-normal">
                    <span className="text-foreground font-semibold">Rationale: </span>
                    {topRec.reason}
                  </div>
                )}
              </div>
            ) : recommendation?.nextLesson ? (
              <div className="space-y-2">
                <h3 className="text-base font-bold text-foreground tracking-tight">
                  {recommendation.nextLesson.title}
                </h3>
                <p className="text-xs text-muted-foreground leading-relaxed">
                  {recommendation.nextLesson.description ||
                    "Advance your financial literacy with the next recommended curriculum module."}
                </p>
              </div>
            ) : (
              <div className="py-2 space-y-1">
                <p className="text-sm font-semibold text-foreground">Your study queue is up to date.</p>
                <p className="text-xs text-muted-foreground leading-relaxed">
                  Run a diagnostic check or browse the curriculum catalog to begin your next module.
                </p>
              </div>
            )}
          </div>

          <div className="mt-5 pt-3.5 border-t border-border flex items-center justify-between gap-3">
            {topRec ? (
              <Link href={getRecommendationUrl(topRec)}>
                <Button size="sm" rightIcon={<ChevronRight size={14} />}>
                  Start Now
                </Button>
              </Link>
            ) : recommendation?.nextLesson ? (
              <Link
                href={`/learn/${recommendation.nextLesson.categorySlug}/${recommendation.nextLesson.slug}`}
              >
                <Button size="sm" rightIcon={<ChevronRight size={14} />}>
                  Start Lesson
                </Button>
              </Link>
            ) : (
              <Link href="/learn">
                <Button variant="secondary" size="sm" rightIcon={<ChevronRight size={14} />}>
                  Browse Catalog
                </Button>
              </Link>
            )}

            <span className="text-xs text-muted-foreground font-mono">
              Target: <strong className="text-foreground font-semibold">{dailyStudyMinutes}m/day</strong>
            </span>
          </div>
        </div>

        {/* Right: Active Learning Track */}
        <div className="lg:col-span-5 flex flex-col justify-between p-4 sm:p-5 rounded-xl bg-secondary/35 border border-border/80">
          <div>
            <div className="flex items-center justify-between gap-2 mb-3">
              <span className="text-xs font-semibold text-muted-foreground uppercase tracking-wider">
                Current Track
              </span>
              <Compass size={15} className="text-muted-foreground" />
            </div>

            <h4 className="text-sm font-bold text-foreground line-clamp-1 mb-2">
              {currentFocus}
            </h4>

            {recommendation ? (
              <div className="space-y-2.5 mt-3">
                <div className="flex items-center justify-between text-xs text-muted-foreground">
                  <span>Track Progression</span>
                  <span className="font-mono text-foreground font-semibold">
                    {recommendation.completedNodes}/{recommendation.totalNodes} ({recommendation.progressPercentage}%)
                  </span>
                </div>
                <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
                  <div
                    className="h-full rounded-full bg-primary transition-all duration-500"
                    style={{ width: `${recommendation.progressPercentage}%` }}
                  />
                </div>
              </div>
            ) : (
              <p className="text-xs text-muted-foreground leading-relaxed mt-1">
                Structured path customized according to your level, goal, and analytical diagnosis.
              </p>
            )}
          </div>

          <div className="mt-5 pt-3.5 border-t border-border">
            <Link
              href="/roadmap"
              className="text-xs font-semibold text-primary hover:text-primary/90 transition-colors flex items-center gap-1.5 group"
            >
              <span>View Full Learning Roadmap</span>
              <ArrowRight size={13} className="transition-transform group-hover:translate-x-0.5" />
            </Link>
          </div>
        </div>
      </div>
    </div>
  );
}
