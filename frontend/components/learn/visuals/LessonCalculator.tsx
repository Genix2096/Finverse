"use client";

import { useState } from "react";
import { SliderField } from "@/components/calculators/CalculatorParts";
import {
  afterTax,
  lumpSum,
  monthlyForGoal,
  monthlySavings,
  realReturn,
  simpleInterest,
} from "@/lib/finance-math";
import { formatValue, type CalculatorName, type ChartVisual } from "@/lib/lesson-visuals";
import LessonChart from "./LessonChart";

interface Input {
  label: string;
  start: number;
  min: number;
  max: number;
  step: number;
  show: (v: number) => string;
}

interface Outcome {
  /** One sentence saying what the numbers mean */
  summary: string;
  chart: Pick<ChartVisual, "type" | "unit" | "x" | "xLabel" | "series">;
}

interface Calculator {
  inputs: Input[];
  work: (...values: number[]) => Outcome;
}

const inr = (v: number) => formatValue(Math.round(v), "inr");
const pct = (v: number) => formatValue(Math.round(v * 100) / 100, "percent");
const years = (v: number) => `${v} ${v === 1 ? "year" : "years"}`;
const months = (v: number) => `${v} months`;

const RETIRE_AT = 60;

const calculators: Record<CalculatorName, Calculator> = {
  compounding: {
    inputs: [
      { label: "Amount you start with", start: 100000, min: 10000, max: 1000000, step: 10000, show: inr },
      { label: "Yearly return", start: 7, min: 1, max: 15, step: 0.5, show: pct },
      { label: "Time", start: 20, min: 2, max: 40, step: 1, show: years },
    ],
    work: (amount, rate, time) => {
      const x = Array.from({ length: time + 1 }, (_, y) => y);
      const compound = lumpSum(amount, rate, time);
      const simple = simpleInterest(amount, rate, time);
      return {
        summary: `${inr(amount)} becomes ${inr(compound)}. Without interest on interest it would be ${inr(simple)}, so compounding added ${inr(compound - simple)}.`,
        chart: {
          type: "line",
          unit: "inr",
          x: x.map(String),
          xLabel: "Year",
          series: [
            { name: "With compounding", values: x.map((y) => Math.round(lumpSum(amount, rate, y))) },
            { name: "Without compounding", values: x.map((y) => Math.round(simpleInterest(amount, rate, y))) },
          ],
        },
      };
    },
  },

  delay: {
    inputs: [
      { label: "Saved every month", start: 5000, min: 500, max: 50000, step: 500, show: inr },
      { label: "Your age now", start: 25, min: 18, max: 45, step: 1, show: String },
      { label: "Years you wait", start: 5, min: 1, max: 14, step: 1, show: years },
      { label: "Yearly return", start: 10, min: 4, max: 12, step: 0.5, show: pct },
    ],
    work: (monthly, age, wait, rate) => {
      const all = (RETIRE_AT - age) * 12;
      const now = monthlySavings(monthly, rate, all);
      const later = monthlySavings(monthly, rate, all - wait * 12);
      return {
        summary: `Waiting ${years(wait)} saves you ${inr(monthly * wait * 12)} in deposits, but leaves you with ${inr(now - later)} less at ${RETIRE_AT}.`,
        chart: {
          type: "bar",
          unit: "inr",
          x: ["Start now", `Wait ${years(wait)}`],
          series: [{ name: `Amount at ${RETIRE_AT}`, values: [Math.round(now), Math.round(later)] }],
        },
      };
    },
  },

  goal: {
    inputs: [
      { label: "Cost of the goal", start: 60000, min: 5000, max: 1000000, step: 5000, show: inr },
      { label: "Months until you need it", start: 12, min: 3, max: 60, step: 1, show: months },
      { label: "Interest you earn", start: 6.5, min: 0, max: 8, step: 0.5, show: pct },
    ],
    work: (goal, time, rate) => {
      const monthly = monthlyForGoal(goal, rate, time);
      const steps = 6;
      const at = Array.from({ length: steps + 1 }, (_, i) => Math.round((time * i) / steps));
      const points = [...new Set(at)];
      return {
        summary: `Set aside ${inr(monthly)} a month for ${months(time)}. Interest adds ${inr(goal - monthly * time)} of the ${inr(goal)}.`,
        chart: {
          type: "line",
          unit: "inr",
          x: points.map(String),
          xLabel: "Month",
          series: [{ name: "Saved so far", values: points.map((m) => Math.round(monthlySavings(monthly, rate, m))) }],
        },
      };
    },
  },

  "real-return": {
    inputs: [
      { label: "Interest rate", start: 6.5, min: 2, max: 9, step: 0.1, show: pct },
      { label: "Tax on the interest", start: 20.8, min: 0, max: 31.2, step: 5.2, show: pct },
      { label: "Inflation", start: 6, min: 2, max: 10, step: 0.5, show: pct },
    ],
    work: (rate, tax, inflation) => {
      const net = afterTax(rate, tax);
      const real = realReturn(net, inflation);
      const change = pct(Math.abs(real));
      return {
        summary:
          real >= 0
            ? `After tax you earn ${pct(net)}. Your money buys about ${change} more each year.`
            : `After tax you earn ${pct(net)}. Your money buys about ${change} less each year, even though the balance grows.`,
        chart: {
          type: "bar",
          unit: "percent",
          x: ["Advertised", "After tax", "After tax and inflation"],
          series: [{ name: "Yearly return", values: [rate, net, real].map((v) => Math.round(v * 100) / 100) }],
        },
      };
    },
  },
};

export default function LessonCalculator({ name }: { name: CalculatorName }) {
  const { inputs, work } = calculators[name];
  const [values, setValues] = useState(() => inputs.map((i) => i.start));
  const { summary, chart } = work(...values);

  return (
    <div className="space-y-6">
      <div className="space-y-4">
        {inputs.map((input, i) => (
          <SliderField
            key={input.label}
            label={input.label}
            value={values[i]}
            min={input.min}
            max={input.max}
            step={input.step}
            display={input.show(values[i])}
            onChange={(v) => setValues((old) => old.map((o, n) => (n === i ? v : o)))}
          />
        ))}
      </div>
      <p aria-live="polite" className="rounded-xl bg-primary-tint p-4 text-sm font-medium leading-relaxed text-primary-tint-foreground">
        {summary}
      </p>
      <LessonChart {...chart} />
    </div>
  );
}
