"use client";

import { useTheme } from "next-themes";
import {
  PieChart,
  Pie,
  Cell,
  Tooltip,
  ResponsiveContainer,
  BarChart,
  Bar,
  XAxis,
  YAxis,
  CartesianGrid,
} from "recharts";

// ─── Donut Chart ─────────────────────────────────────────────────

interface DonutChartProps {
  invested: number;
  returns: number;
  colors?: [string, string];
}

export function DonutChart({
  invested,
  returns,
  colors = ["#FF6B35", "#6366F1"],
}: DonutChartProps) {
  const { resolvedTheme } = useTheme();
  const isDark = resolvedTheme !== "light";

  const data = [
    { name: "Invested", value: invested },
    { name: "Returns", value: returns },
  ];

  const fmt = (v: number) =>
    v >= 100000
      ? `₹${(v / 100000).toFixed(2)}L`
      : v >= 1000
      ? `₹${(v / 1000).toFixed(1)}K`
      : `₹${v.toFixed(0)}`;

  return (
    <ResponsiveContainer width="100%" height={200}>
      <PieChart>
        <Pie
          data={data}
          cx="50%"
          cy="50%"
          innerRadius={60}
          outerRadius={90}
          paddingAngle={3}
          dataKey="value"
          stroke="none"
        >
          {data.map((_, index) => (
            <Cell key={index} fill={colors[index]} opacity={0.9} />
          ))}
        </Pie>
        <Tooltip
          formatter={(v) => [typeof v === "number" ? fmt(v) : v]}
          contentStyle={{
            background: isDark ? "#161616" : "#FFFFFF",
            border: isDark ? "1px solid rgba(255,255,255,0.12)" : "1px solid rgba(24,24,27,0.12)",
            borderRadius: 12,
            color: isDark ? "#FAFAFA" : "#18181B",
            fontSize: 12,
            boxShadow: isDark ? "0 4px 12px rgba(0,0,0,0.5)" : "0 4px 12px rgba(0,0,0,0.08)",
          }}
        />
      </PieChart>
    </ResponsiveContainer>
  );
}

// ─── Growth Bar Chart ─────────────────────────────────────────────

interface GrowthPoint {
  year: number;
  value: number;
}

interface GrowthChartProps {
  data: GrowthPoint[];
  color?: string;
}

export function GrowthChart({ data, color = "#FF6B35" }: GrowthChartProps) {
  const { resolvedTheme } = useTheme();
  const isDark = resolvedTheme !== "light";

  const gridStroke = isDark ? "rgba(255,255,255,0.06)" : "rgba(24,24,27,0.08)";
  const tickFill = isDark ? "rgba(255,255,255,0.4)" : "#626270";

  const fmt = (v: number) =>
    v >= 100000
      ? `${(v / 100000).toFixed(1)}L`
      : v >= 1000
      ? `${(v / 1000).toFixed(0)}K`
      : `${v.toFixed(0)}`;

  return (
    <ResponsiveContainer width="100%" height={180}>
      <BarChart data={data} barSize={12} margin={{ top: 4, right: 4, left: -20, bottom: 0 }}>
        <CartesianGrid strokeDasharray="3 3" stroke={gridStroke} vertical={false} />
        <XAxis
          dataKey="year"
          tick={{ fill: tickFill, fontSize: 10 }}
          tickLine={false}
          axisLine={false}
          interval="preserveStartEnd"
          tickFormatter={(v) => `Yr ${v}`}
        />
        <YAxis
          tick={{ fill: tickFill, fontSize: 10 }}
          tickLine={false}
          axisLine={false}
          tickFormatter={fmt}
        />
        <Tooltip
          cursor={{ fill: isDark ? "rgba(255,255,255,0.04)" : "rgba(24,24,27,0.04)" }}
          formatter={(v) => [typeof v === "number" ? `₹${fmt(v)}` : String(v), "Value"]}
          contentStyle={{
            background: isDark ? "#161616" : "#FFFFFF",
            border: isDark ? "1px solid rgba(255,255,255,0.12)" : "1px solid rgba(24,24,27,0.12)",
            borderRadius: 12,
            color: isDark ? "#FAFAFA" : "#18181B",
            fontSize: 12,
            boxShadow: isDark ? "0 4px 12px rgba(0,0,0,0.5)" : "0 4px 12px rgba(0,0,0,0.08)",
          }}
        />
        <Bar dataKey="value" fill={color} radius={[4, 4, 0, 0]} opacity={0.85} />
      </BarChart>
    </ResponsiveContainer>
  );
}
