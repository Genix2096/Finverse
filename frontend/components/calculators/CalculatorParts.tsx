import type { CSSProperties } from "react";
import { cn, formatNumber } from "@/lib/utils";

/** Rupees in short form, e.g. ₹11.6 L */
export function formatRupees(v: number) {
  if (v >= 10_000_000) return `₹${(v / 10_000_000).toFixed(2)} Cr`;
  if (v >= 100_000) return `₹${(v / 100_000).toFixed(2)} L`;
  if (v >= 1_000) return `₹${(v / 1_000).toFixed(1)}K`;
  return `₹${v.toFixed(0)}`;
}

interface SliderFieldProps {
  label: string;
  value: number;
  min: number;
  max: number;
  step: number;
  display: string;
  onChange: (v: number) => void;
}

/** A native range input, so the arrow, Page Up/Down, Home and End keys all work */
export function SliderField({ label, value, min, max, step, display, onChange }: SliderFieldProps) {
  const filled = ((value - min) / (max - min)) * 100;
  return (
    <div className="space-y-1.5">
      <div className="flex items-center justify-between text-sm">
        <span className="text-muted-foreground">{label}</span>
        <span className="font-mono font-medium text-foreground">{display}</span>
      </div>
      <input
        type="range"
        aria-label={label}
        aria-valuetext={display}
        min={min}
        max={max}
        step={step}
        value={value}
        onChange={(e) => onChange(Number(e.target.value))}
        className="slider"
        style={{ "--filled": `${filled}%` } as CSSProperties}
      />
      <div className="flex justify-between font-mono text-[11px] text-muted-foreground">
        <span>{formatNumber(min)}</span>
        <span>{formatNumber(max)}</span>
      </div>
    </div>
  );
}

interface ResultRow {
  label: string;
  value: string;
  /** Money earned: shown in the gain colour with an arrow */
  gain?: boolean;
  large?: boolean;
}

export function ResultRows({ rows }: { rows: ResultRow[] }) {
  return (
    <dl className="p-6 rounded-2xl bg-card border border-border shadow-panel space-y-4">
      {rows.map((row) => (
        <div key={row.label} className="flex items-center justify-between gap-3">
          <dt className="text-sm text-muted-foreground">{row.label}</dt>
          <dd
            className={cn(
              "font-mono font-medium",
              row.large ? "text-xl" : "text-base",
              row.gain ? "text-positive" : "text-foreground"
            )}
          >
            {row.gain && <span aria-hidden="true">▲ </span>}
            {row.value}
          </dd>
        </div>
      ))}
    </dl>
  );
}

export function ChartCard({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <div className="p-4 rounded-2xl bg-card border border-border shadow-panel">
      <p className="mb-3 text-sm font-medium text-muted-foreground">{title}</p>
      {children}
    </div>
  );
}

/** Names the two donut segments, in the order DonutChart draws them */
export function DonutLegend({ labels }: { labels: [string, string] }) {
  return (
    <div className="flex justify-center gap-6 mt-2 text-xs text-muted-foreground">
      <span className="flex items-center gap-1.5">
        <span className="w-2.5 h-2.5 rounded-full bg-info" />
        {labels[0]}
      </span>
      <span className="flex items-center gap-1.5">
        <span className="w-2.5 h-2.5 rounded-full bg-primary" />
        {labels[1]}
      </span>
    </div>
  );
}
