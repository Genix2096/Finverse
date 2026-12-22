"use client";

import { useState, useMemo } from "react";
import { BarChart3 } from "lucide-react";
import { DonutChart, GrowthChart } from "./CalculatorChart";
import { ChartCard, DonutLegend, ResultRows, SliderField, formatRupees } from "./CalculatorParts";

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
    <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-[minmax(0,1fr)_340px]">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-panel">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <BarChart3 className="w-4 h-4 text-primary" />
          Compound Interest Parameters
        </h3>
        <SliderField label="Principal Amount" value={principal} min={1000} max={10000000} step={1000}
          display={formatRupees(principal)} onChange={setPrincipal} />
        <SliderField label="Annual Interest Rate" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} />
        <SliderField label="Time Period" value={years} min={1} max={40} step={1}
          display={`${years} yr`} onChange={setYears} />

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
                    ? "bg-primary-tint border border-primary/50 text-primary-tint-foreground"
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
        <ResultRows
          rows={[
            { label: "Principal", value: formatRupees(principal) },
            { label: "Interest Earned", value: formatRupees(returns), gain: true },
            { label: "Total Amount", value: formatRupees(total), large: true },
          ]}
        />

        <ChartCard title="Breakdown">
          <DonutChart invested={principal} returns={returns} />
          <DonutLegend labels={["Principal", "Interest"]} />
        </ChartCard>

        <ChartCard title="Year-by-year Growth">
          <GrowthChart data={growth} />
        </ChartCard>
      </div>
    </div>
  );
}
