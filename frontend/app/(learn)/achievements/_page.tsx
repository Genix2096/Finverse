"use client";

import { useState, useEffect, useCallback } from "react";
import { motion } from "framer-motion";
import { Award, Zap, Flame } from "lucide-react";
import { gamificationApi } from "@/lib/quiz-api";
import type { Badge, Achievement, StreakDto, XpSummary } from "@/types/quiz";
import { AchievementsSkeleton } from "@/components/ui/PageSkeletons";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { Button, ButtonLink } from "@/components/ui/Button";
import { Notice } from "@/components/ui/Notice";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";
import { formatNumber, plural } from "@/lib/utils";

export default function AchievementsPage() {
  const [badges, setBadges]             = useState<Badge[]>([]);
  const [achievements, setAchievements] = useState<Achievement[]>([]);
  const [streak, setStreak]             = useState<StreakDto | null>(null);
  const [xp, setXp]                     = useState<XpSummary | null>(null);
  const [loading, setLoading]           = useState(true);
  const [failed, setFailed]             = useState(false);
  const [tab, setTab]                   = useState<"badges" | "achievements">("badges");

  const { isAuthenticated, isLoading: authLoading } = useAuth();
  const loginHref = useLoginHref();

  const load = useCallback(async () => {
    setLoading(true);
    setFailed(false);
    try {
      const [b, a, s, x] = await Promise.all([
        gamificationApi.getBadges(),
        gamificationApi.getAchievements(),
        gamificationApi.getStreak(),
        gamificationApi.getXpSummary(),
      ]);
      setBadges(b);
      setAchievements(a);
      setStreak(s);
      setXp(x);
    } catch {
      setFailed(true);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    if (isAuthenticated) void load();
  }, [isAuthenticated, load]);

  const notice = !isAuthenticated ? (
    <Notice title="Sign in to see your achievements" action={<ButtonLink href={loginHref}>Sign in</ButtonLink>}>
      Finish lessons and quizzes to earn XP and badges, and keep a daily streak.
    </Notice>
  ) : failed ? (
    <Notice title="Your achievements didn&apos;t load" action={<Button onClick={load}>Try again</Button>}>
      Please try again in a moment.
    </Notice>
  ) : null;

  const earnedBadges  = badges.filter((b) => b.earned);
  const lockedBadges  = badges.filter((b) => !b.earned);
  const unlockedAch   = achievements.filter((a) => a.unlocked);
  const lockedAch     = achievements.filter((a) => !a.unlocked);

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* Header Banner */}
      <motion.div
        initial={{ opacity: 0, y: -10 }}
        animate={{ opacity: 1, y: 0 }}
        className="rounded-2xl border border-border bg-card p-6 sm:p-8"
      >
        <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-secondary border border-border text-positive text-xs font-semibold mb-3">
          <Award size={13} />
          <span className="text-xs">Milestones &amp; Honors</span>
        </div>
        <h1 className="text-2xl sm:text-3xl lg:text-4xl font-semibold text-foreground">
          Your Achievements
        </h1>
        <p className="text-xs sm:text-sm text-muted-foreground mt-1.5 leading-relaxed">
          Badges, milestones, and XP earned through verified curriculum comprehension.
        </p>
      </motion.div>

      <SkeletonSwap loading={authLoading || (isAuthenticated && loading)} skeleton={<AchievementsSkeleton />}>
        {() => notice ?? (
          <div className="space-y-6 sm:space-y-8">
            {/* XP & Streak banner */}
            {xp && streak && (
              <motion.div
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                transition={{ delay: 0.1 }}
                className="grid grid-cols-1 sm:grid-cols-2 gap-4 sm:gap-5"
              >
                {/* XP card */}
                <div className="p-5 sm:p-6 rounded-2xl bg-card border border-border">
                  <div className="flex items-center justify-between mb-3.5">
                    <div>
                      <p className="text-primary text-xs font-medium font-mono">Level {xp.level}</p>
                      <h2 className="text-xl sm:text-2xl font-semibold text-foreground">{xp.levelTitle}</h2>
                    </div>
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary border border-border text-reward">
                      <Zap size={18} />
                    </div>
                  </div>
                  <div className="space-y-2 pt-2 border-t border-border">
                    <div className="flex justify-between text-xs font-mono">
                      <span className="text-muted-foreground">{formatNumber(xp.totalXp)} XP total</span>
                      <span className="text-positive font-semibold">{xp.xpProgressInLevel} / {xp.xpNeededForNextLevel}</span>
                    </div>
                    <div className="h-1.5 bg-secondary rounded-full overflow-hidden">
                      <motion.div
                        className="h-full bg-primary rounded-full"
                        initial={{ width: 0 }}
                        animate={{ width: `${xp.progressPercent}%` }}
                        transition={{ duration: 0.8, delay: 0.2 }}
                      />
                    </div>
                    <p className="text-xs text-muted-foreground">
                      {xp.xpNeededForNextLevel - xp.xpProgressInLevel} XP to Level {xp.level + 1}
                    </p>
                  </div>
                </div>

                {/* Streak card */}
                <div className="p-5 sm:p-6 rounded-2xl bg-card border border-border">
                  <div className="flex items-center justify-between mb-3.5">
                    <div>
                      <p className="text-reward text-xs font-semibold">Daily Streak</p>
                      <div className="flex items-end gap-1.5">
                        <span className="text-2xl sm:text-3xl font-medium text-foreground font-mono leading-none">{streak.currentStreak}</span>
                        <span className="text-xs text-muted-foreground mb-0.5">{streak.currentStreak === 1 ? "day" : "days"}</span>
                      </div>
                    </div>
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary border border-border text-reward">
                      <Flame size={18} />
                    </div>
                  </div>
                  <div className="space-y-1.5 pt-2 border-t border-border">
                    <p className="text-xs text-muted-foreground">
                      Record: <span className="text-foreground font-medium font-mono">{plural(streak.longestStreak, "day")}</span>
                    </p>
                    <p className={`text-xs font-semibold ${streak.activeToday ? "text-positive" : "text-reward"}`}>
                      {streak.activeToday ? "✓ Active today" : "Complete an assessment today to maintain streak"}
                    </p>
                  </div>
                </div>
              </motion.div>
            )}

            {/* Tabs */}
            <div className="flex gap-2">
              {(["badges", "achievements"] as const).map((t) => (
                <button
                  key={t}
                  aria-pressed={tab === t}
                  onClick={() => setTab(t)}
                  className={`whitespace-nowrap px-3 py-2 sm:px-4 rounded-xl font-semibold text-xs sm:text-sm border transition-all cursor-pointer ${
                    tab === t
                      ? "border-primary bg-primary-tint text-primary-tint-foreground"
                      : "bg-card border-border text-muted-foreground hover:text-foreground hover:bg-secondary/60"
                  }`}
                >
                  {t === "badges" ? `🏅 Badges (${earnedBadges.length}/${badges.length})` : `🏆 Achievements (${unlockedAch.length}/${achievements.length})`}
                </button>
              ))}
            </div>

            {/* Badges grid */}
            {tab === "badges" && (
              <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} className="space-y-6">
                {/* Earned */}
                {earnedBadges.length > 0 && (
                  <div>
                    <h3 className="text-foreground font-semibold text-sm mb-3.5 flex items-center gap-2">
                      <span className="text-positive">●</span> Earned ({earnedBadges.length})
                    </h3>
                    <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
                      {earnedBadges.map((badge, i) => (
                        <motion.div
                          key={badge.id}
                          initial={{ opacity: 0, scale: 0.95 }}
                          animate={{ opacity: 1, scale: 1 }}
                          transition={{ delay: i * 0.03 }}
                          className="p-4 rounded-2xl border border-border bg-card hover:border-primary/30 hover:bg-secondary text-center space-y-2 transition-all"
                        >
                          <span className="text-3xl block mb-1">{badge.icon}</span>
                          <p className="text-sm font-semibold text-foreground">{badge.name}</p>
                          <p className="text-xs text-muted-foreground leading-snug">{badge.description}</p>
                        </motion.div>
                      ))}
                    </div>
                  </div>
                )}

                {/* Locked */}
                {lockedBadges.length > 0 && (
                  <div>
                    <h3 className="text-muted-foreground font-semibold text-xs mb-3.5">
                      🔒 Locked ({lockedBadges.length})
                    </h3>
                    <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
                      {lockedBadges.map((badge) => (
                        <div
                          key={badge.id}
                          className="p-4 rounded-2xl border border-border/60 bg-secondary/30 text-center space-y-2"
                        >
                          <span className="text-3xl block mb-1 grayscale opacity-50">{badge.icon}</span>
                          <p className="text-sm font-semibold text-muted-foreground">{badge.name}</p>
                          <p className="text-xs text-muted-foreground leading-snug">{badge.description}</p>
                        </div>
                      ))}
                    </div>
                  </div>
                )}

                {badges.length === 0 && (
                  <p className="text-center text-muted-foreground py-16 text-xs">No badges available yet.</p>
                )}
              </motion.div>
            )}

            {/* Achievements list */}
            {tab === "achievements" && (
              <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} className="space-y-6">
                {/* Unlocked */}
                {unlockedAch.length > 0 && (
                  <div>
                    <h3 className="text-foreground font-semibold text-sm mb-3.5 flex items-center gap-2">
                      <span className="text-positive">●</span> Unlocked ({unlockedAch.length})
                    </h3>
                    <div className="space-y-2.5">
                      {unlockedAch.map((ach, i) => (
                        <motion.div
                          key={ach.id}
                          initial={{ opacity: 0, x: -12 }}
                          animate={{ opacity: 1, x: 0 }}
                          transition={{ delay: i * 0.03 }}
                          className="flex items-center gap-3.5 p-3.5 rounded-xl bg-card border border-border"
                        >
                          <span className="text-2xl shrink-0">{ach.icon}</span>
                          <div className="flex-1 min-w-0">
                            <p className="font-semibold text-foreground text-sm truncate">{ach.name}</p>
                            <p className="text-xs text-muted-foreground truncate">{ach.description}</p>
                          </div>
                          {ach.xpReward > 0 && (
                            <span className="font-mono text-xs font-medium text-reward-tint-foreground px-2.5 py-1 rounded-lg bg-reward-tint whitespace-nowrap">
                              +{ach.xpReward} XP
                            </span>
                          )}
                          <span className="text-positive text-sm font-semibold">✓</span>
                        </motion.div>
                      ))}
                    </div>
                  </div>
                )}

                {/* Locked */}
                {lockedAch.length > 0 && (
                  <div>
                    <h3 className="text-muted-foreground font-semibold text-xs mb-3.5">
                      🔒 Locked ({lockedAch.length})
                    </h3>
                    <div className="space-y-2.5">
                      {lockedAch.map((ach) => (
                        <div
                          key={ach.id}
                          className="flex items-center gap-3.5 p-3.5 rounded-xl bg-secondary/30 border border-border/60"
                        >
                          <span className="text-2xl grayscale opacity-50 shrink-0">{ach.icon}</span>
                          <div className="flex-1 min-w-0">
                            <p className="font-semibold text-muted-foreground text-sm truncate">{ach.name}</p>
                            <p className="text-xs text-muted-foreground truncate">{ach.description}</p>
                          </div>
                          {ach.xpReward > 0 && (
                            <span className="font-mono text-xs text-muted-foreground px-2.5 py-1 rounded-lg bg-secondary/60 border border-border whitespace-nowrap">
                              +{ach.xpReward} XP
                            </span>
                          )}
                        </div>
                      ))}
                    </div>
                  </div>
                )}

                {achievements.length === 0 && (
                  <p className="text-center text-muted-foreground py-16 text-xs">No achievements available yet.</p>
                )}
              </motion.div>
            )}
          </div>
        )}
      </SkeletonSwap>
    </div>
  );
}
