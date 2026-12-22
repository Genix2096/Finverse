import type { WeeklyActivity } from "@/types/dashboard";
import { cn, formatNumber } from "@/lib/utils";
import { CardLink, DashboardCard } from "./DashboardCard";

/** Quiz XP per day. The API sends the last seven days, ending today */
export default function WeeklyChart({ data }: { data: WeeklyActivity[] }) {
  const total = data.reduce((sum, d) => sum + d.xpEarned, 0);
  const highest = Math.max(...data.map((d) => d.xpEarned), 1);

  return (
    <DashboardCard
      title="This week"
      aside={<span className="font-mono text-sm text-muted-foreground">{formatNumber(total)} XP</span>}
    >
      <ul className="flex min-h-44 flex-1 items-stretch gap-2 sm:gap-3" aria-label="Quiz XP on each of the last 7 days">
        {data.map((day, i) => {
          const isToday = i === data.length - 1;
          const name = new Date(`${day.date}T00:00:00`).toLocaleDateString("en", { weekday: "long" });
          return (
            <li key={day.date} className="group flex flex-1 flex-col items-center">
              <span className="sr-only">
                {isToday ? `Today, ${name}` : name}: {day.xpEarned} XP
              </span>
              <span
                aria-hidden="true"
                className={cn(
                  "h-5 font-mono text-xs text-muted-foreground",
                  // Touch screens can't hover, so there the numbers always show
                  "[@media(hover:hover)]:opacity-0 [@media(hover:hover)]:group-hover:opacity-100"
                )}
              >
                {day.xpEarned}
              </span>
              <span aria-hidden="true" className="flex w-full flex-1 items-end">
                <span
                  className={cn(
                    "w-full rounded-md",
                    day.xpEarned === 0 ? "bg-secondary" : isToday ? "bg-reward" : "bg-primary"
                  )}
                  style={{ height: day.xpEarned === 0 ? 6 : `${Math.max((day.xpEarned / highest) * 100, 6)}%` }}
                />
              </span>
              <span
                aria-hidden="true"
                className={cn("mt-2 text-sm", isToday ? "font-semibold text-reward" : "text-muted-foreground")}
              >
                {name[0]}
              </span>
            </li>
          );
        })}
      </ul>
      <p className="mt-4 text-sm text-muted-foreground">
        {total > 0 ? "XP from quizzes, last 7 days." : "No quiz XP in the last 7 days."}{" "}
        {total === 0 && <CardLink href="/quizzes">Take a quiz</CardLink>}
      </p>
    </DashboardCard>
  );
}
