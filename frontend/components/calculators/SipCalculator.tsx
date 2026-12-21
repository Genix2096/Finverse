"use client";

import { useState, useMemo } from "react";
import { motion } from "framer-motion";
import { TrendingUp } from "lucide-react";
import { DonutChart, GrowthChart } from "./CalculatorChart";
import { formatNumber, readableColor } from "@/lib/utils";

// ─── Helpers ─────────────────────────────────────────────────────

function fmt(v: number) {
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
  color?: string;
}

function SliderField({ label, value, min, max, step, display, onChange, color = "#FF6B35" }: SliderFieldProps) {
  const pct = ((value - min) / (max - min)) * 100;
  return (
    <div className="space-y-2">
      <div className="flex items-center justify-between text-sm">
        <span className="text-muted-foreground">{label}</span>
        <span className="font-semibold text-foreground">{display}</span>
      </div>
      <div className="relative h-2">
        <div className="absolute inset-y-0 left-0 right-0 rounded-full bg-secondary" />
        <div
          className="absolute inset-y-0 left-0 rounded-full transition-all duration-100"
          style={{ width: `${pct}%`, background: color }}
        />
        <input
          type="range"
          aria-label={label}
          aria-valuetext={display}
          min={min}
          max={max}
          step={step}
          value={value}
          onChange={(e) => onChange(Number(e.target.value))}
          className="absolute inset-0 w-full h-full opacity-0 cursor-pointer"
        />
      </div>
      <div className="flex justify-between text-[10px] text-text-muted">
        <span>{formatNumber(min)}</span>
        <span>{formatNumber(max)}</span>
      </div>
    </div>
  );
}

// ─── SIP Calculator ──────────────────────────────────────────────

export function SipCalculator() {
  const [monthly, setMonthly] = useState(5000);
  const [rate, setRate] = useState(12);
  const [years, setYears] = useState(10);

  const { invested, total, returns, growth } = useMemo(() => {
    const n = years * 12;
    const r = rate / 100 / 12;
    const total = r === 0 ? monthly * n : monthly * ((Math.pow(1 + r, n) - 1) / r) * (1 + r);
    const invested = monthly * n;
    const returns = total - invested;

    const growth = Array.from({ length: years }, (_, i) => {
      const ni = (i + 1) * 12;
      const val = r === 0 ? monthly * ni : monthly * ((Math.pow(1 + r, ni) - 1) / r) * (1 + r);
      return { year: i + 1, value: Math.round(val) };
    });

    return {
      invested: Math.round(invested),
      total: Math.round(total),
      returns: Math.round(returns),
      growth,
    };
  }, [monthly, rate, years]);

  return (
    <div className="grid lg:grid-cols-[1fr_340px] gap-6">
      {/* Inputs */}
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-sm">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <TrendingUp className="w-4 h-4 text-primary" />
          SIP Parameters
        </h3>
        <SliderField label="Monthly Investment" value={monthly} min={500} max={100000} step={500}
          display={`₹${formatNumber(monthly)}`} onChange={setMonthly} />
        <SliderField label="Expected Annual Return" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} color="#6366F1" />
        <SliderField label="Time Period" value={years} min={1} max={40} step={1}
          display={`${years} yr`} onChange={setYears} color="#10B981" />
      </div>

      {/* Results */}
      <div className="space-y-4">
        {/* Stats */}
        <div className="p-6 rounded-2xl bg-card border border-border shadow-sm space-y-4">
          {[
            { label: "Total Invested", value: fmt(invested), color: "#FF6B35" },
            { label: "Total Returns", value: fmt(returns), color: "#6366F1" },
            { label: "Future Value", value: fmt(total), color: "#10B981", large: true },
          ].map((s) => (
            <div key={s.label} className="flex items-center justify-between">
              <span className="text-sm text-muted-foreground">{s.label}</span>
              <span className={`font-bold tabular-nums ${s.large ? "text-xl" : "text-base"}`} style={{ color: readableColor(s.color) }}>
                {s.value}
              </span>
            </div>
          ))}
        </div>

        {/* Chart */}
        <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Breakdown</p>
          <DonutChart invested={invested} returns={returns} />
          <div className="flex justify-center gap-6 mt-2 text-xs">
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#FF6B35] inline-block" />Invested</span>
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#6366F1] inline-block" />Returns</span>
          </div>
        </div>

        {/* Growth chart */}
        <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Year-by-year Growth</p>
          <GrowthChart data={growth} color="#FF6B35" />
        </div>
      </div>
    </div>
  );
}
