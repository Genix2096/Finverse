"use client";

import { useState, useMemo } from "react";
import { CreditCard } from "lucide-react";
import { DonutChart } from "./CalculatorChart";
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

function SliderField({ label, value, min, max, step, display, onChange, color = "#8B5CF6" }: SliderFieldProps) {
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

export function EmiCalculator() {
  const [loanAmount, setLoanAmount] = useState(1000000);
  const [rate, setRate] = useState(10);
  const [tenureYears, setTenureYears] = useState(10);

  const { emi, totalPayment, totalInterest } = useMemo(() => {
    const p = loanAmount;
    const r = rate / 100 / 12;
    const n = tenureYears * 12;

    const emi = r === 0 ? p / n : (p * r * Math.pow(1 + r, n)) / (Math.pow(1 + r, n) - 1);
    const totalPayment = emi * n;
    const totalInterest = totalPayment - p;

    return {
      emi: Math.round(emi),
      totalPayment: Math.round(totalPayment),
      totalInterest: Math.round(totalInterest),
    };
  }, [loanAmount, rate, tenureYears]);

  return (
    <div className="grid lg:grid-cols-[1fr_340px] gap-6">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-sm">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <CreditCard className="w-4 h-4 text-[#8B5CF6]" />
          EMI Parameters
        </h3>
        <SliderField label="Loan Amount" value={loanAmount} min={10000} max={10000000} step={10000}
          display={fmt(loanAmount)} onChange={setLoanAmount} color="#8B5CF6" />
        <SliderField label="Annual Interest Rate" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} color="#F87171" />
        <SliderField label="Loan Tenure" value={tenureYears} min={1} max={30} step={1}
          display={`${tenureYears} yr`} onChange={setTenureYears} color="#FBBF24" />
      </div>

      <div className="space-y-4">
        {/* Monthly EMI highlight */}
        <div className="p-6 rounded-2xl bg-gradient-to-br from-[#8B5CF6]/15 to-[#6366F1]/5 border border-[#8B5CF6]/25 text-center shadow-sm">
          <p className="text-xs text-text-muted uppercase tracking-wider mb-1 font-mono">Monthly EMI</p>
          <p className="text-4xl font-extrabold text-violet-700 dark:text-violet-400 tabular-nums">{fmt(emi)}</p>
        </div>

        <div className="p-6 rounded-2xl bg-card border border-border shadow-sm space-y-4">
          {[
            { label: "Principal Amount", value: fmt(loanAmount), color: "#8B5CF6" },
            { label: "Total Interest", value: fmt(totalInterest), color: "#F87171" },
            { label: "Total Payment", value: fmt(totalPayment), color: "#FBBF24", large: true },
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
          <p className="text-xs text-text-muted mb-3 uppercase tracking-wider font-mono">Principal vs Interest</p>
          <DonutChart invested={loanAmount} returns={totalInterest} colors={["#8B5CF6", "#F87171"]} />
          <div className="flex justify-center gap-6 mt-2 text-xs">
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#8B5CF6] inline-block" />Principal</span>
            <span className="flex items-center gap-1.5 text-muted-foreground"><span className="w-2.5 h-2.5 rounded-full bg-[#F87171] inline-block" />Interest</span>
          </div>
        </div>
      </div>
    </div>
  );
}
