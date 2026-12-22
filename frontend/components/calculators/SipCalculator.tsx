"use client";

import { useState, useMemo } from "react";
import { TrendingUp } from "lucide-react";
import { DonutChart, GrowthChart } from "./CalculatorChart";
import { ChartCard, DonutLegend, ResultRows, SliderField, formatRupees } from "./CalculatorParts";
import { formatNumber } from "@/lib/utils";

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
    <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-[minmax(0,1fr)_340px]">
      {/* Inputs */}
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-panel">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <TrendingUp className="w-4 h-4 text-primary" />
          SIP Parameters
        </h3>
        <SliderField label="Monthly Investment" value={monthly} min={500} max={100000} step={500}
          display={`₹${formatNumber(monthly)}`} onChange={setMonthly} />
        <SliderField label="Expected Annual Return" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} />
        <SliderField label="Time Period" value={years} min={1} max={40} step={1}
          display={`${years} yr`} onChange={setYears} />
      </div>

      {/* Results */}
      <div className="space-y-4">
        {/* Stats */}
        <ResultRows
          rows={[
            { label: "Total Invested", value: formatRupees(invested) },
            { label: "Total Returns", value: formatRupees(returns), gain: true },
            { label: "Future Value", value: formatRupees(total), large: true },
          ]}
        />

        {/* Chart */}
        <ChartCard title="Breakdown">
          <DonutChart invested={invested} returns={returns} />
          <DonutLegend labels={["Invested", "Returns"]} />
        </ChartCard>

        {/* Growth chart */}
        <ChartCard title="Year-by-year Growth">
          <GrowthChart data={growth} />
        </ChartCard>
      </div>
    </div>
  );
}
