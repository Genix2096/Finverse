import { Progress } from "@/components/ui/Progress";
import type { DashboardStats } from "@/types/dashboard";
import { cn, formatNumber } from "@/lib/utils";

interface KpiCardProps {
  label: string;
  value: string;
  caption: string;
  progress: number;
  valueClassName?: string;
  /** Orange is only for rewards, here the streak */
  reward?: boolean;
}

function KpiCard({ label, value, caption, progress, valueClassName, reward = false }: KpiCardProps) {
  return (
    <div className="rounded-2xl border border-border bg-card p-5">
      <p className="text-sm text-muted-foreground">{label}</p>
      <p className={cn("mt-2 font-mono text-3xl font-medium text-foreground", valueClassName)}>{value}</p>
      <Progress
        value={progress}
        aria-label={label}
        className={cn("mt-4 h-1.5", reward ? "bg-reward-tint" : "bg-primary-tint")}
        indicatorClassName={cn("rounded-full", reward ? "bg-reward" : "bg-primary")}
      />
      <p className="mt-3 text-sm text-muted-foreground">{caption}</p>
    </div>
  );
}

const plural = (count: number, one: string, many = `${one}s`) =>
  `${formatNumber(count)} ${count === 1 ? one : many}`;

export default function ExecutiveKpiBar({ stats }: { stats: DashboardStats }) {
  const { xpSummary, streak } = stats;
  const xpToNextLevel = Math.max(xpSummary.xpNeededForNextLevel - xpSummary.xpProgressInLevel, 0);
  const share = (part: number, whole: number) => (whole > 0 ? (part / whole) * 100 : 0);

  return (
    <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
      <KpiCard
        label="Total XP"
        value={formatNumber(xpSummary.totalXp)}
        progress={xpSummary.progressPercent}
        caption={`Level ${xpSummary.level}, ${formatNumber(xpToNextLevel)} XP to the next level`}
      />
      <KpiCard
        label="Lessons completed"
        value={`${stats.lessonsCompleted} / ${stats.totalLessons}`}
        progress={share(stats.lessonsCompleted, stats.totalLessons)}
        caption={`${stats.lessonsInProgress} in progress`}
      />
      <KpiCard
        label="Average quiz score"
        value={stats.totalQuizAttempts > 0 ? `${stats.avgQuizScore}%` : "No quizzes yet"}
        valueClassName={stats.totalQuizAttempts > 0 ? "text-positive" : "text-xl leading-9"}
        progress={stats.avgQuizScore}
        caption={`${plural(stats.totalQuizAttempts, "quiz", "quizzes")} taken, ${stats.quizzesPassed} passed`}
      />
      <KpiCard
        reward
        label="Consistency streak"
        value={plural(streak.currentStreak, "day")}
        progress={share(streak.currentStreak, streak.longestStreak)}
        caption={`Your record is ${plural(streak.longestStreak, "day")}`}
      />
    </div>
  );
}
