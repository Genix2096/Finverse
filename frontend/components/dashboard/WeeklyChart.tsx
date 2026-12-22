"use client";

import { useEffect, useState } from "react";
import {
  AreaChart,
  Area,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
} from "recharts";
import Link from "next/link";
import { TrendingUp, BookOpen, ArrowRight } from "lucide-react";
import { useTheme } from "next-themes";
import type { WeeklyActivity } from "@/types/dashboard";
import { Button } from "@/components/ui/Button";
import { formatNumber } from "@/lib/utils";

interface WeeklyChartProps {
  data: WeeklyActivity[];
}

interface CustomTooltipProps {
  active?: boolean;
  payload?: any[];
  label?: string;
}

const CustomTooltip = ({ active, payload, label }: CustomTooltipProps) => {
  if (active && payload && payload.length) {
    const d = payload[0].payload as WeeklyActivity;
    return (
      <div className="rounded-xl border border-border bg-popover text-popover-foreground px-3.5 py-2.5 shadow-popover space-y-1">
        <p className="text-[11px] font-semibold uppercase tracking-wider text-muted-foreground">
          {label}
        </p>
        <div className="flex items-center gap-1.5">
          <p className="font-mono text-sm font-bold text-foreground">
            {formatNumber(d.xpEarned)} <span className="text-xs font-normal text-muted-foreground">XP</span>
          </p>
        </div>
        {d.quizzesCompleted > 0 && (
          <p className="text-[11px] text-muted-foreground font-medium">
            {d.quizzesCompleted} assessment{d.quizzesCompleted > 1 ? "s" : ""} completed
          </p>
        )}
        {d.lessonsRead > 0 && (
          <p className="text-[11px] text-muted-foreground font-medium">
            {d.lessonsRead} lesson{d.lessonsRead > 1 ? "s" : ""} read
          </p>
        )}
      </div>
    );
  }
  return null;
};

export default function WeeklyChart({ data }: WeeklyChartProps) {
  const { resolvedTheme } = useTheme();
  const [mounted, setMounted] = useState(false);

  useEffect(() => {
    setMounted(true);
  }, []);

  const isDark = mounted ? resolvedTheme === "dark" : true;

  const strokeColor = isDark ? "#FF6B35" : "#E85D2A";
  const gridColor = isDark ? "rgba(255, 255, 255, 0.08)" : "rgba(20, 20, 30, 0.08)";
  const tickColor = isDark ? "#777777" : "#9292A0";

  const formatted = data.map((d) => ({
    ...d,
    day: new Date(d.date + "T00:00:00").toLocaleDateString("en", { weekday: "short" }),
  }));

  const totalWeeklyXp = data.reduce((acc, curr) => acc + curr.xpEarned, 0);
  const hasActivity = data.some((d) => d.xpEarned > 0 || d.quizzesCompleted > 0 || d.lessonsRead > 0);

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 mb-4">
        <div className="flex items-center gap-3">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-primary">
            <TrendingUp size={16} />
          </div>
          <div>
            <h3 className="text-base font-bold text-foreground tracking-tight">
              Weekly Activity
            </h3>
            <p className="text-xs text-muted-foreground mt-0.5">
              XP momentum across the last 7 days
            </p>
          </div>
        </div>

        {totalWeeklyXp > 0 && (
          <div className="flex items-center gap-1.5 px-2.5 py-1 rounded-md bg-secondary border border-border/60 text-xs font-semibold self-start sm:self-auto font-mono text-foreground">
            <span className="text-muted-foreground font-sans text-[11px]">Week:</span>
            <span>+{formatNumber(totalWeeklyXp)} XP</span>
          </div>
        )}
      </div>

      {/* Chart Canvas or Purposeful Empty State */}
      {hasActivity ? (
        <div className="h-[230px] w-full pt-3">
          <ResponsiveContainer width="100%" height="100%">
            <AreaChart data={formatted} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
              <defs>
                <linearGradient id="weeklyXpArea" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0%" stopColor={strokeColor} stopOpacity={isDark ? 0.28 : 0.2} />
                  <stop offset="100%" stopColor={strokeColor} stopOpacity={0} />
                </linearGradient>
              </defs>
              <CartesianGrid strokeDasharray="3 3" stroke={gridColor} vertical={false} />
              <XAxis
                dataKey="day"
                tick={{ fontSize: 11, fill: tickColor, fontFamily: "inherit" }}
                axisLine={false}
                tickLine={false}
                dy={8}
              />
              <YAxis
                tick={{ fontSize: 11, fill: tickColor, fontFamily: "var(--font-mono, monospace)" }}
                axisLine={false}
                tickLine={false}
                dx={-4}
              />
              <Tooltip content={<CustomTooltip />} />
              <Area
                type="monotone"
                dataKey="xpEarned"
                stroke={strokeColor}
                strokeWidth={2.5}
                fill="url(#weeklyXpArea)"
                dot={false}
                activeDot={{ r: 4, fill: strokeColor, strokeWidth: 0 }}
              />
            </AreaChart>
          </ResponsiveContainer>
        </div>
      ) : (
        <div className="flex flex-col items-center justify-center my-auto py-10 px-4 text-center rounded-xl bg-secondary/35 border border-border/80">
          <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary text-muted-foreground mb-2.5">
            <BookOpen size={18} />
          </div>
          <p className="text-sm font-semibold text-foreground">No activity logged this week</p>
          <p className="text-xs text-muted-foreground mt-1 max-w-sm leading-relaxed">
            Complete a curriculum lesson or pass an assessment to start building your weekly learning momentum.
          </p>
          <Link href="/learn" className="mt-4">
            <Button size="sm" rightIcon={<ArrowRight size={13} />}>
              Start Lesson
            </Button>
          </Link>
        </div>
      )}
    </div>
  );
}
