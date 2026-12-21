"use client";

import { useState, useMemo } from "react";
import { BarChart3 } from "lucide-react";
import { DonutChart, GrowthChart } from "./CalculatorChart";
import { formatNumber, readableColor } from "@/lib/utils";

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

function SliderField({ label, value, min, max, step, display, onChange, color = "#10B981" }: SliderFieldProps) {
  const pct = ((value - min) / (max - min)) * 100;
  return (
    <div className="space-y-2">
      <div className="flex items-center justify-between text-sm">
        <span className="text-muted-foreground">{label}</span>
        <span className="font-semibold text-foreground">{display}</span>
      </div>
      <div className="relative h-2">
        <div className="absolute inset-y-0 left-0 right-0 rounded-full bg-secondary" />
        <div className="absolute inset-y-0 left-0 rounded-full transition-all duration-100" style={{ width: `${pct}%`, background: color }} />
        <input type="range" aria-label={label} aria-valuetext={display} min={min} max={max} step={step} value={value}
          onChange={(e) => onChange(Number(e.target.value))}
          className="absolute inset-0 w-full h-full opacity-0 cursor-pointer" />
      </div>
      <div className="flex justify-between text-[10px] text-text-muted">
        <span>{formatNumber(min)}</span>
        <span>{formatNumber(max)}</span>
      </div>
    </div>
  );
}

const FREQ_OPTIONS = [
  { label: "Annually", times: 1 },
  { label: "Semi-annually", times: 2 },
  { label: "Quarterly", times: 4 },
  { label: "Monthly", times: 12 },
  { label: "Daily", times: 365 },
];

export function CompoundCalculator() {
  const [principal, setPrincipal] = useState(100000);
  const [rate, setRate] = useState(10);
  const [years, setYears] = useState(10);
  const [freqIdx, setFreqIdx] = useState(0); // Annually

  const { total, returns, growth } = useMemo(() => {
    const n = FREQ_OPTIONS[freqIdx].times;
    const total = principal * Math.pow(1 + rate / 100 / n, n * years);
    const returns = total - principal;

    const growth = Array.from({ length: years }, (_, i) => {
      const val = principal * Math.pow(1 + rate / 100 / n, n * (i + 1));
      return { year: i + 1, value: Math.round(val) };
    });

    return { total: Math.round(total), returns: Math.round(returns), growth };
  }, [principal, rate, years, freqIdx]);

  return (
    <div className="grid lg:grid-cols-[1fr_340px] gap-6">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-sm">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <BarChart3 className="w-4 h-4 text-[#10B981]" />
          Compound Interest Parameters
        </h3>
        <SliderField label="Principal Amount" value={principal} min={1000} max={10000000} step={1000}
          display={fmt(principal)} onChange={setPrincipal} color="#10B981" />
        <SliderField label="Annual Interest Rate" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} color="#6366F1" />
        <SliderField label="Time Period" value={years} min={1} max={40} step={1}
          display={`${years} yr`} onChange={setYears} color="#F59E0B" />

        {/* Compounding frequency */}
        <div className="space-y-2">
          <span className="text-sm text-muted-foreground">Compounding Frequency</span>
          <div className="flex flex-wrap gap-2 mt-1">
            {FREQ_OPTIONS.map((f, i) => (
              <button
                key={f.label}
                onClick={() => setFreqIdx(i)}
                className={`px-3 py-1.5 rounded-lg text-xs font-medium transition-all cursor-pointer ${
                  freqIdx === i
                    ? "bg-[#10B981]/20 border border-[#10B981]/50 text-emerald-800 dark:text-emerald-400"
                    : "bg-secondary border border-border text-muted-foreground hover:text-foreground"
                }`}
              >
                {f.label}
              </button>
            ))}
          </div>
        </div>
      </div>

      <div className="space-y-4">
        <div className="p-6 rounded-2xl bg-card border border-border shadow-sm space-y-4">
          {[
            { label: "Principal", value: fmt(principal), color: "#10B981" },
            { label: "Interest Earned", value: fmt(returns), color: "#6366F1" },
            { label: "Total Amount", value: fmt(total), color: "#F59E0B", large: true },
          ].map((s) => (
            <div key={s.label} className="flex items-center justify-between">
              <span className="text-sm text-muted-foreground">{s.label}</span>
              <span className={`font-bold tabular-nums ${s.large ? "text-xl" : "text-base"}`} style={{ color: readableColor(s.color) }}>
                {s.value}
              </span>
            </div>
          ))}
        </div>

        <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Breakdown</p>
          <DonutChart invested={principal} returns={returns} colors={["#10B981", "#6366F1"]} />
          <div className="flex justify-center gap-6 mt-2 text-xs">
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#10B981] inline-block" />Principal</span>
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#6366F1] inline-block" />Interest</span>
          </div>
        </div>

        <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Year-by-year Growth</p>
          <GrowthChart data={growth} color="#10B981" />
        </div>
      </div>
    </div>
  );
}
