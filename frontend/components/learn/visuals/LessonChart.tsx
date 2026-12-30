"use client";

import {
  Bar,
  BarChart,
  CartesianGrid,
  Line,
  LineChart,
  ReferenceLine,
  ResponsiveContainer,
  Text,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { axisDomain, formatAxis, formatValue, type ChartVisual } from "@/lib/lesson-visuals";

export const CHART_COLORS = ["var(--chart-1)", "var(--chart-2)", "var(--chart-3)"];

const TICK = { fill: "var(--muted-foreground)", fontSize: 12 };
const TOOLTIP_STYLE = {
  background: "var(--popover)",
  border: "1px solid var(--border)",
  borderRadius: 12,
  color: "var(--popover-foreground)",
  fontSize: 13,
};

interface TickProps {
  x?: number | string;
  y?: number | string;
  width?: number | string;
  visibleTicksCount?: number;
  payload?: { value: string };
}

/** A label under a bar, wrapped so that it stays inside its own share of the axis */
function BarLabel({ x, y, width, visibleTicksCount = 1, payload }: TickProps) {
  return (
    <Text
      x={x}
      y={y}
      width={Number(width) / visibleTicksCount - 4}
      textAnchor="middle"
      verticalAnchor="start"
      fill={TICK.fill}
      fontSize={visibleTicksCount > 5 ? 10 : TICK.fontSize}
    >
      {payload?.value}
    </Text>
  );
}

type Props = Pick<ChartVisual, "type" | "unit" | "x" | "xLabel" | "series">;

/** Colour names, shown only when there is more than one thing to tell apart */
export function ChartLegend({ names }: { names: string[] }) {
  if (names.length < 2) return null;
  return (
    <ul className="mb-3 flex flex-wrap gap-x-5 gap-y-1.5 text-sm text-foreground">
      {names.map((name, i) => (
        <li key={name} className="flex items-center gap-2">
          <span
            aria-hidden="true"
            className="h-2.5 w-2.5 shrink-0 rounded-full"
            style={{ background: CHART_COLORS[i] }}
          />
          {name}
        </li>
      ))}
    </ul>
  );
}

export default function LessonChart({ type, unit, x, xLabel, series }: Props) {
  const data = x.map((label, i) => ({
    label,
    ...Object.fromEntries(series.map((s, n) => [`s${n}`, s.values[i]])),
  }));
  const values = series.flatMap((s) => s.values);
  const min = Math.min(...values);
  const max = Math.max(...values);

  // Function calls, not components: recharts looks for its own elements as direct children
  const shared = [
    <CartesianGrid key="grid" stroke="var(--border)" vertical={false} />,
    <XAxis
      key="x"
      dataKey="label"
      tick={type === "bar" ? <BarLabel /> : TICK}
      height={type === "bar" && x.length <= 5 ? 48 : 30}
      tickLine={false}
      axisLine={{ stroke: "var(--border)" }}
      interval={type === "bar" && x.length <= 8 ? 0 : "equidistantPreserveStart"}
      minTickGap={16}
    />,
    <YAxis
      key="y"
      tick={TICK}
      tickLine={false}
      axisLine={false}
      width={unit === "inr" ? 56 : 44}
      domain={axisDomain(type, min, max)}
      tickFormatter={(v: number) => formatAxis(v, unit)}
    />,
    <Tooltip
      key="tip"
      cursor={type === "bar" ? { fill: "var(--secondary)" } : { stroke: "var(--border-strong)" }}
      contentStyle={TOOLTIP_STYLE}
      itemStyle={{ color: "var(--popover-foreground)" }}
      labelFormatter={(label) => (xLabel ? `${xLabel} ${label}` : label)}
      formatter={(v) => (typeof v === "number" ? formatValue(v, unit) : String(v))}
    />,
    min < 0 && <ReferenceLine key="zero" y={0} stroke="var(--border-strong)" />,
  ];
  const margin = { top: 8, right: 12, left: 0, bottom: 0 };

  return (
    <>
      <ChartLegend names={series.map((s) => s.name)} />
      <div className="h-64" aria-hidden="true">
        <ResponsiveContainer width="100%" height="100%">
          {type === "line" ? (
            <LineChart data={data} margin={margin} accessibilityLayer={false}>
              {shared}
              {series.map((s, i) => (
                <Line
                  key={s.name}
                  type="monotone"
                  dataKey={`s${i}`}
                  name={s.name}
                  stroke={CHART_COLORS[i]}
                  strokeWidth={2}
                  dot={false}
                  activeDot={{ r: 5, stroke: "var(--card)", strokeWidth: 2 }}
                  isAnimationActive={false}
                />
              ))}
            </LineChart>
          ) : (
            <BarChart data={data} margin={margin} barGap={2} barSize={x.length * series.length <= 4 ? 40 : undefined} maxBarSize={48} accessibilityLayer={false}>
              {shared}
              {series.map((s, i) => (
                <Bar
                  key={s.name}
                  dataKey={`s${i}`}
                  name={s.name}
                  fill={CHART_COLORS[i]}
                  radius={[4, 4, 0, 0]}
                  isAnimationActive={false}
                />
              ))}
            </BarChart>
          )}
        </ResponsiveContainer>
      </div>
      {xLabel && <p className="mt-1 text-center text-xs text-muted-foreground">{xLabel}</p>}
    </>
  );
}
