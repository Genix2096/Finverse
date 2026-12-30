"use client";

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

// The theme variables switch with light and dark on their own
const TOOLTIP_STYLE = {
  background: "var(--popover)",
  border: "1px solid var(--border)",
  borderRadius: 12,
  color: "var(--popover-foreground)",
  fontSize: 12,
};

const DONUT_COLORS = ["var(--info)", "var(--primary)"];

// ─── Donut Chart ─────────────────────────────────────────────────

interface DonutChartProps {
  invested: number;
  returns: number;
}

export function DonutChart({ invested, returns }: DonutChartProps) {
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
            <Cell key={index} fill={DONUT_COLORS[index]} />
          ))}
        </Pie>
        <Tooltip
          formatter={(v) => [typeof v === "number" ? fmt(v) : v]}
          contentStyle={TOOLTIP_STYLE}
          itemStyle={{ color: "var(--popover-foreground)" }}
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
}

export function GrowthChart({ data }: GrowthChartProps) {
  const fmt = (v: number) =>
    v >= 100000
      ? `${(v / 100000).toFixed(1)}L`
      : v >= 1000
      ? `${(v / 1000).toFixed(0)}K`
      : `${v.toFixed(0)}`;

  return (
    <ResponsiveContainer width="100%" height={180}>
      <BarChart data={data} barSize={12} margin={{ top: 4, right: 4, left: 0, bottom: 0 }}>
        <CartesianGrid strokeDasharray="3 3" stroke="var(--border)" vertical={false} />
        <XAxis
          dataKey="year"
          tick={{ fill: "var(--muted-foreground)", fontSize: 11, fontFamily: "var(--font-mono)" }}
          tickLine={false}
          axisLine={false}
          interval="preserveStartEnd"
          minTickGap={12}
        />
        <YAxis
          width="auto"
          tick={{ fill: "var(--muted-foreground)", fontSize: 11, fontFamily: "var(--font-mono)" }}
          tickLine={false}
          axisLine={false}
          tickFormatter={fmt}
        />
        <Tooltip
          cursor={{ fill: "var(--secondary)" }}
          formatter={(v) => [typeof v === "number" ? `₹${fmt(v)}` : String(v), "Value"]}
          contentStyle={TOOLTIP_STYLE}
          itemStyle={{ color: "var(--popover-foreground)" }}
        />
        <Bar dataKey="value" fill="var(--primary)" radius={[4, 4, 0, 0]} />
      </BarChart>
    </ResponsiveContainer>
  );
}
