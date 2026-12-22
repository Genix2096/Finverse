"use client";

import { useState, useMemo } from "react";
import { CreditCard } from "lucide-react";
import { DonutChart } from "./CalculatorChart";
import { ChartCard, DonutLegend, ResultRows, SliderField, formatRupees } from "./CalculatorParts";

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
    <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-[minmax(0,1fr)_340px]">
      <div className="space-y-6 p-6 rounded-2xl bg-card border border-border shadow-panel">
        <h3 className="font-semibold text-foreground flex items-center gap-2">
          <CreditCard className="w-4 h-4 text-primary" />
          EMI Parameters
        </h3>
        <SliderField label="Loan Amount" value={loanAmount} min={10000} max={10000000} step={10000}
          display={formatRupees(loanAmount)} onChange={setLoanAmount} />
        <SliderField label="Annual Interest Rate" value={rate} min={1} max={30} step={0.5}
          display={`${rate}%`} onChange={setRate} />
        <SliderField label="Loan Tenure" value={tenureYears} min={1} max={30} step={1}
          display={`${tenureYears} yr`} onChange={setTenureYears} />
      </div>

      <div className="space-y-4">
        {/* Monthly EMI highlight */}
        <div className="p-6 rounded-2xl bg-primary-tint border border-primary/25 text-center">
          <p className="text-sm text-primary-tint-foreground mb-1">Monthly EMI</p>
          <p className="text-4xl font-mono font-medium text-primary-tint-foreground">{formatRupees(emi)}</p>
        </div>

        <ResultRows
          rows={[
            { label: "Principal Amount", value: formatRupees(loanAmount) },
            { label: "Total Interest", value: formatRupees(totalInterest) },
            { label: "Total Payment", value: formatRupees(totalPayment), large: true },
          ]}
        />

        <ChartCard title="Principal vs Interest">
          <DonutChart invested={loanAmount} returns={totalInterest} />
          <DonutLegend labels={["Principal", "Interest"]} />
        </ChartCard>
      </div>
    </div>
  );
}
