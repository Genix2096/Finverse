"use client";

import { useState, useMemo } from "react";
import { Sunset } from "lucide-react";
import { DonutChart, GrowthChart } from "./CalculatorChart";
import { ChartCard, DonutLegend, ResultRows, SliderField, formatRupees } from "./CalculatorParts";
import { formatNumber } from "@/lib/utils";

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
    <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-[minmax(0,1fr)_340px]">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-panel">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <Sunset className="w-4 h-4 text-primary" />
          Retirement Parameters
        </h3>
        <SliderField label="Current Age" value={currentAge} min={18} max={60} step={1}
          display={`${currentAge} yrs`} onChange={setCurrentAge} />
        <SliderField label="Retirement Age" value={retirementAge} min={40} max={80} step={1}
          display={`${retirementAge} yrs`} onChange={(v) => setRetirementAge(Math.max(v, currentAge + 1))} />
        <SliderField label="Monthly Savings" value={monthlySavings} min={1000} max={200000} step={1000}
          display={`₹${formatNumber(monthlySavings)}`} onChange={setMonthlySavings} />
        <SliderField label="Expected Annual Return" value={expectedReturn} min={1} max={25} step={0.5}
          display={`${expectedReturn}%`} onChange={setExpectedReturn} />

        {/* Years summary */}
        <div className="p-3 rounded-xl bg-secondary border border-border">
          <p className="text-sm text-foreground font-medium">
            {yearsToRetire > 0
              ? `${yearsToRetire} years left to build your retirement corpus`
              : "Please increase your retirement age."}
          </p>
        </div>
      </div>

      <div className="space-y-4">
        {/* Corpus highlight */}
        <div className="p-6 rounded-2xl bg-primary-tint border border-primary/25 text-center">
          <p className="text-sm text-primary-tint-foreground mb-1">Retirement Corpus</p>
          <p className="text-4xl font-mono font-medium text-primary-tint-foreground">{formatRupees(corpus)}</p>
          <p className="text-xs text-primary-tint-foreground mt-1">at age {retirementAge}</p>
        </div>

        <ResultRows
          rows={[
            { label: "Total Invested", value: formatRupees(totalInvested) },
            { label: "Wealth Gained", value: formatRupees(totalReturns), gain: true },
          ]}
        />

        <ChartCard title="Invested vs Returns">
          <DonutChart invested={totalInvested} returns={totalReturns} />
          <DonutLegend labels={["Invested", "Returns"]} />
        </ChartCard>

        {growth.length > 0 && (
          <ChartCard title="Corpus Growth by Age">
            <GrowthChart data={growth} />
          </ChartCard>
        )}
      </div>
    </div>
  );
}
