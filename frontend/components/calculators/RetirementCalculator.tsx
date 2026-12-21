"use client";

import { useState, useMemo } from "react";
import { Sunset } from "lucide-react";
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

function SliderField({ label, value, min, max, step, display, onChange, color = "#F59E0B" }: SliderFieldProps) {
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

export function RetirementCalculator() {
  const [currentAge, setCurrentAge] = useState(28);
  const [retirementAge, setRetirementAge] = useState(60);
  const [monthlySavings, setMonthlySavings] = useState(10000);
  const [expectedReturn, setExpectedReturn] = useState(12);

  const { corpus, totalInvested, totalReturns, growth, yearsToRetire } = useMemo(() => {
    const years = retirementAge - currentAge;
    if (years <= 0) {
      return { corpus: 0, totalInvested: 0, totalReturns: 0, growth: [], yearsToRetire: 0 };
    }

    const n = years * 12;
    const r = expectedReturn / 100 / 12;
    const corpus = r === 0
      ? monthlySavings * n
      : monthlySavings * ((Math.pow(1 + r, n) - 1) / r) * (1 + r);

    const totalInvested = monthlySavings * n;
    const totalReturns = corpus - totalInvested;

    // Show every 5 years (or fewer milestones for short periods)
    const step = Math.max(1, Math.floor(years / 8));
    const growth = [];
    for (let y = step; y <= years; y += step) {
      const ny = y * 12;
      const val = r === 0 ? monthlySavings * ny : monthlySavings * ((Math.pow(1 + r, ny) - 1) / r) * (1 + r);
      growth.push({ year: currentAge + y, value: Math.round(val) });
    }

    return {
      corpus: Math.round(corpus),
      totalInvested: Math.round(totalInvested),
      totalReturns: Math.round(totalReturns),
      growth,
      yearsToRetire: years,
    };
  }, [currentAge, retirementAge, monthlySavings, expectedReturn]);

  return (
    <div className="grid lg:grid-cols-[1fr_340px] gap-6">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-sm">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <Sunset className="w-4 h-4 text-[#F59E0B]" />
          Retirement Parameters
        </h3>
        <SliderField label="Current Age" value={currentAge} min={18} max={60} step={1}
          display={`${currentAge} yrs`} onChange={setCurrentAge} color="#F59E0B" />
        <SliderField label="Retirement Age" value={retirementAge} min={40} max={80} step={1}
          display={`${retirementAge} yrs`} onChange={(v) => setRetirementAge(Math.max(v, currentAge + 1))} color="#F87171" />
        <SliderField label="Monthly Savings" value={monthlySavings} min={1000} max={200000} step={1000}
          display={`₹${formatNumber(monthlySavings)}`} onChange={setMonthlySavings} color="#10B981" />
        <SliderField label="Expected Annual Return" value={expectedReturn} min={1} max={25} step={0.5}
          display={`${expectedReturn}%`} onChange={setExpectedReturn} color="#6366F1" />

        {/* Years summary */}
        <div className="p-3 rounded-xl bg-[#F59E0B]/10 border border-[#F59E0B]/20">
          <p className="text-sm text-amber-800 dark:text-[#F59E0B] font-medium">
            {yearsToRetire > 0
              ? `${yearsToRetire} years left to build your retirement corpus`
              : "Please increase your retirement age."}
          </p>
        </div>
      </div>

      <div className="space-y-4">
        {/* Corpus highlight */}
        <div className="p-6 rounded-2xl bg-gradient-to-br from-[#F59E0B]/15 to-[#F59E0B]/5 border border-[#F59E0B]/25 text-center shadow-sm">
          <p className="text-xs text-text-muted uppercase tracking-wider mb-1 font-mono">Retirement Corpus</p>
          <p className="text-4xl font-extrabold text-amber-800 dark:text-[#F59E0B] tabular-nums">{fmt(corpus)}</p>
          <p className="text-xs text-text-muted mt-1">at age {retirementAge}</p>
        </div>

        <div className="p-6 rounded-2xl bg-card border border-border shadow-sm space-y-4">
          {[
            { label: "Total Invested", value: fmt(totalInvested), color: "#10B981" },
            { label: "Wealth Gained", value: fmt(totalReturns), color: "#6366F1" },
          ].map((s) => (
            <div key={s.label} className="flex items-center justify-between">
              <span className="text-sm text-muted-foreground">{s.label}</span>
              <span className="font-bold tabular-nums text-base" style={{ color: readableColor(s.color) }}>{s.value}</span>
            </div>
          ))}
        </div>

        <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Invested vs Returns</p>
          <DonutChart invested={totalInvested} returns={totalReturns} colors={["#10B981", "#F59E0B"]} />
          <div className="flex justify-center gap-6 mt-2 text-xs">
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#10B981] inline-block" />Invested</span>
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#F59E0B] inline-block" />Returns</span>
          </div>
        </div>

        {growth.length > 0 && (
          <div className="p-4 rounded-2xl bg-card border border-border shadow-sm">
            <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Corpus Growth by Age</p>
            <GrowthChart data={growth} color="#F59E0B" />
          </div>
        )}
      </div>
    </div>
  );
}
