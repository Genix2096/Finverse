import { ScrollRow } from "@/components/ui/ScrollRow";
import { cn, formatDate } from "@/lib/utils";
import type { Activity } from "@/types/profile";
import { ProfileSection } from "./ProfileSection";

const DAY_MS = 86_400_000;

/** Days are counted in UTC, where every day has 24 hours */
const toTime = (day: string) => Date.parse(`${day}T00:00:00Z`);
const toDay = (time: number) => new Date(time).toISOString().slice(0, 10);
const monthName = (day: string, month: "short" | "long") =>
  new Date(toTime(day)).toLocaleDateString("en-IN", { month, timeZone: "UTC" });

/** All days from `from` to `to`, with their place in a grid of weeks that start on Monday */
export function calendarDays({ from, to }: Pick<Activity, "from" | "to">) {
  const start = toTime(from);
  const offset = (new Date(start).getUTCDay() + 6) % 7;
  const count = Math.round((toTime(to) - start) / DAY_MS) + 1;
  return Array.from({ length: count }, (_, i) => ({
    day: toDay(start + i * DAY_MS),
    week: Math.floor((i + offset) / 7),
    weekday: (i + offset) % 7,
  }));
}

export function ActivityCalendar({ activity }: { activity: Activity }) {
  const active = new Set(activity.activeDays);
  const days = calendarDays(activity);
  const weeks = days[days.length - 1].week + 1;
  const months = days.filter(({ day }) => day.endsWith("-01"));
  const total = active.size;
  const summary = total === 0
    ? "Finish a lesson or a quiz to fill in your first day."
    : `You learned on ${total} ${total === 1 ? "day" : "days"} in the last 12 months.`;

  return (
    <ProfileSection id="calendar-heading" title="Streak calendar" description={summary}>
      <div className="[--background:var(--card)]">
        <ScrollRow startAtEnd>
          <div
            aria-hidden="true"
            className="grid w-full gap-[3px]"
            style={{ gridTemplateColumns: `2rem repeat(${weeks}, minmax(9px, 1fr))` }}
          >
            {months.map(({ day, week }) => (
              <span
                key={day}
                className="whitespace-nowrap text-xs text-muted-foreground"
                // Kept inside the grid when the month began this week
                style={{ gridRow: 1, gridColumn: `${Math.min(week, weeks - 2) + 2} / span 2` }}
              >
                {monthName(day, "short")}
              </span>
            ))}
            {["Mon", "Wed", "Fri", "Sun"].map((label, i) => (
              <span key={label} className="self-center text-xs leading-none text-muted-foreground" style={{ gridRow: i * 2 + 2, gridColumn: 1 }}>
                {label}
              </span>
            ))}
            {days.map(({ day, week, weekday }) => (
              <span
                key={day}
                title={`${formatDate(day)}: ${active.has(day) ? "active" : "not active"}`}
                data-active={active.has(day)}
                className={cn(
                  "aspect-square rounded-[3px] border",
                  active.has(day) ? "border-reward bg-reward" : "border-border bg-secondary",
                  day === activity.to && "outline-2 outline-offset-1 outline-foreground"
                )}
                style={{ gridRow: weekday + 2, gridColumn: week + 2 }}
              />
            ))}
          </div>
        </ScrollRow>
      </div>

      <div aria-hidden="true" className="mt-4 flex flex-wrap items-center gap-x-5 gap-y-2 text-xs text-muted-foreground">
        <span className="flex items-center gap-2"><span className="h-3 w-3 rounded-[3px] bg-reward" />Active</span>
        <span className="flex items-center gap-2"><span className="h-3 w-3 rounded-[3px] border border-border bg-secondary" />Not active</span>
        <span className="flex items-center gap-2"><span className="h-3 w-3 rounded-[3px] outline-2 outline-foreground" />Today</span>
      </div>

      {/* The same information in words */}
      {total > 0 && (
        <ul className="sr-only">
          {monthTotals(activity.activeDays).map(([month, count]) => (
            <li key={month}>{`${monthName(`${month}-01`, "long")} ${month.slice(0, 4)}: ${count} active`}</li>
          ))}
        </ul>
      )}
    </ProfileSection>
  );
}

function monthTotals(activeDays: string[]) {
  const totals = new Map<string, number>();
  for (const day of activeDays) totals.set(day.slice(0, 7), (totals.get(day.slice(0, 7)) ?? 0) + 1);
  return [...totals];
}
