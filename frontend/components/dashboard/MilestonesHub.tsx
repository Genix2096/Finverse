"use client";

import Link from "next/link";
import { Award, Trophy, ArrowRight, CheckCircle2 } from "lucide-react";
import type { Badge, Achievement } from "@/types/quiz";

interface MilestonesHubProps {
  badges: Badge[];
  totalBadges: number;
  achievements: Achievement[];
  totalAchievements: number;
}

export default function MilestonesHub({
  badges,
  totalBadges,
  achievements,
  totalAchievements,
}: MilestonesHubProps) {
  const displayedBadges = badges.slice(0, 6);
  const remainingBadges = Math.max(0, badges.length - displayedBadges.length);
  const recentAchievements = achievements.slice(0, 3);

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 pb-5 border-b border-border mb-5">
        <div className="flex items-center gap-3">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground">
            <Award size={16} />
          </div>
          <div>
            <h3 className="text-base font-bold text-foreground tracking-tight">
              Recognition & Milestones
            </h3>
            <p className="text-xs text-muted-foreground mt-0.5 font-medium">
              {badges.length} of {totalBadges} badges · {achievements.length} of {totalAchievements} milestones unlocked
            </p>
          </div>
        </div>
        <Link
          href="/achievements"
          className="text-xs font-semibold text-muted-foreground hover:text-foreground transition-colors flex items-center gap-1.5 self-start sm:self-auto group"
        >
          <span>Full Gallery</span>
          <ArrowRight size={13} className="transition-transform group-hover:translate-x-0.5" />
        </Link>
      </div>

      {/* Two-Column Split (Badges & Milestones) */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
        {/* Left: Badges */}
        <div className="lg:col-span-5 space-y-3">
          <span className="text-xs font-semibold text-muted-foreground uppercase tracking-wider block">
            Earned Badges ({badges.length})
          </span>

          {badges.length === 0 ? (
            <div className="py-8 text-center rounded-xl bg-secondary/35 border border-border/80 p-4">
              <Award size={20} className="mx-auto text-muted-foreground mb-2" />
              <p className="text-xs text-muted-foreground font-medium">
                Complete curriculum lessons and quizzes to unlock your first achievement badge.
              </p>
            </div>
          ) : (
            <div className="space-y-2.5">
              <div className="grid grid-cols-3 sm:grid-cols-6 lg:grid-cols-3 gap-2.5">
                {displayedBadges.map((badge) => (
                  <div
                    key={badge.id}
                    title={`${badge.name}: ${badge.description}`}
                    className="flex flex-col items-center justify-center p-3 rounded-xl border border-border/80 bg-secondary/35 text-center hover:bg-secondary/60 hover:border-border-strong transition-all"
                  >
                    <span className="text-2xl mb-1.5 select-none">{badge.icon}</span>
                    <span className="text-[11px] font-semibold text-foreground truncate w-full">
                      {badge.name}
                    </span>
                  </div>
                ))}
              </div>
              {remainingBadges > 0 && (
                <p className="text-xs text-muted-foreground text-center font-medium pt-1">
                  +{remainingBadges} more badge{remainingBadges > 1 ? "s" : ""} in your gallery
                </p>
              )}
            </div>
          )}
        </div>

        {/* Right: Milestone Unlocks */}
        <div className="lg:col-span-7 space-y-3">
          <span className="text-xs font-semibold text-muted-foreground uppercase tracking-wider block">
            Recent Milestones
          </span>

          {achievements.length === 0 ? (
            <div className="py-8 text-center rounded-xl bg-secondary/35 border border-border/80 p-4">
              <Trophy size={20} className="mx-auto text-muted-foreground mb-2" />
              <p className="text-xs text-muted-foreground font-medium">
                Maintain consistency streaks and complete study sessions to unlock milestones.
              </p>
            </div>
          ) : (
            <div className="space-y-2.5">
              {recentAchievements.map((ach) => (
                <div
                  key={ach.id}
                  className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-border/80 bg-secondary/35"
                >
                  <div className="flex items-center gap-3 min-w-0">
                    <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-secondary text-primary">
                      <CheckCircle2 size={16} />
                    </div>
                    <div className="min-w-0">
                      <p className="text-xs font-bold text-foreground truncate">
                        {ach.name}
                      </p>
                      <p className="text-[11px] text-muted-foreground truncate">
                        {ach.description}
                      </p>
                    </div>
                  </div>

                  <span className="font-mono text-xs font-bold text-primary px-2.5 py-1 rounded-md bg-primary/10 border border-primary/20 shrink-0">
                    +{ach.xpReward} XP
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
