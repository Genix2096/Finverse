import { Check } from "lucide-react";
import type { Achievement, Badge } from "@/types/quiz";
import { CardLink, DashboardCard } from "./DashboardCard";

interface MilestonesProps {
  completed: Achievement[];
  /** Achievements that are still locked, in the API's order */
  upcoming: Achievement[];
}

/** Completed achievements in orange, then the next locked ones with a dashed outline */
export function Milestones({ completed, upcoming }: MilestonesProps) {
  const done = completed.slice(0, 3);
  const next = upcoming.slice(0, Math.max(2, 5 - done.length));

  return (
    <DashboardCard title="Milestones" aside={<CardLink href="/achievements">All achievements</CardLink>}>
      {done.length + next.length === 0 ? (
        <p className="text-muted-foreground">Finish lessons and quizzes to reach your first milestone.</p>
      ) : (
        <ul className="space-y-4">
          {[...done, ...next].map((item) => (
            <li key={item.id} className="flex items-center gap-3">
              {item.unlocked ? (
                <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-reward text-reward-foreground">
                  <Check size={16} strokeWidth={2.5} aria-hidden="true" />
                </span>
              ) : (
                <span
                  aria-hidden="true"
                  className="h-8 w-8 shrink-0 rounded-full border-2 border-dashed border-muted-foreground"
                />
              )}
              <span className="min-w-0">
                <span className="block truncate text-foreground">{item.name}</span>
                <span className="block truncate text-sm text-muted-foreground">
                  {item.unlocked ? `Completed, ${item.xpReward} XP earned` : `Up next: ${item.description}`}
                </span>
              </span>
            </li>
          ))}
        </ul>
      )}
    </DashboardCard>
  );
}

interface EarnedBadgesProps {
  badges: Badge[];
  totalBadges: number;
}

export function EarnedBadges({ badges, totalBadges }: EarnedBadgesProps) {
  return (
    <DashboardCard
      title="Badges"
      aside={
        <span className="font-mono text-sm text-muted-foreground">
          {badges.length} / {totalBadges}
        </span>
      }
    >
      {badges.length === 0 ? (
        <p className="text-muted-foreground">Finish lessons and quizzes to earn your first badge.</p>
      ) : (
        <ul className="grid grid-cols-2 gap-3 sm:grid-cols-3">
          {badges.slice(0, 6).map((badge) => (
            <li
              key={badge.id}
              title={badge.description}
              className="flex flex-col items-center rounded-xl bg-reward-tint p-3 text-center text-reward-tint-foreground"
            >
              <span aria-hidden="true" className="text-2xl">{badge.icon}</span>
              <span className="mt-1 text-sm font-medium">{badge.name}</span>
            </li>
          ))}
        </ul>
      )}
      {badges.length > 6 && (
        <p className="mt-3 text-sm text-muted-foreground">{badges.length - 6} more on the achievements page.</p>
      )}
    </DashboardCard>
  );
}
