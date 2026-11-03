"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { TrendingUp, BarChart3, CreditCard, Sunset, Calculator } from "lucide-react";
import { SipCalculator } from "@/components/calculators/SipCalculator";
import { CompoundCalculator } from "@/components/calculators/CompoundCalculator";
import { EmiCalculator } from "@/components/calculators/EmiCalculator";
import { RetirementCalculator } from "@/components/calculators/RetirementCalculator";

// ─── Calculator Tab Definitions ───────────────────────────────────

const CALCULATORS = [
  {
    id: "sip",
    label: "SIP",
    fullLabel: "Systematic Investment Plan (SIP)",
    description: "Calculate compounded returns on monthly wealth investments",
    icon: TrendingUp,
    color: "#55D98A",
    Component: SipCalculator,
  },
  {
    id: "compound",
    label: "Compound Interest",
    fullLabel: "Compound Interest Growth",
    description: "Simulate exponential lump-sum asset trajectory over time",
    icon: BarChart3,
    color: "#38BDF8",
    Component: CompoundCalculator,
  },
  {
    id: "emi",
    label: "Loan EMI",
    fullLabel: "EMI & Debt Amortization",
    description: "Structure loan repayments and visualize interest principal splits",
    icon: CreditCard,
    color: "#A78BFA",
    Component: EmiCalculator,
  },
  {
    id: "retirement",
    label: "Retirement",
    fullLabel: "Retirement Corpus Planner",
    description: "Forecast target nest-egg goals with inflation adjustment",
    icon: Sunset,
    color: "#FBBF24",
    Component: RetirementCalculator,
  },
];

export default function CalculatorsPage() {
  const [activeId, setActiveId] = useState("sip");

  const active = CALCULATORS.find((c) => c.id === activeId)!;
  const { Component } = active;

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* ── Header Banner ─────────────────────────────────────── */}
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-sm">
        <div className="space-y-2 max-w-2xl">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-secondary border border-border text-positive text-xs font-semibold">
            <Calculator size={13} />
            <span className="uppercase tracking-wider font-mono text-[10px]">Financial Modeling</span>
          </div>
          <h1 className="text-2xl sm:text-3xl lg:text-4xl font-extrabold text-foreground tracking-tight">
            Financial Calculators
          </h1>
          <p className="text-xs sm:text-sm text-muted-foreground leading-relaxed pt-1">
            Simulations for wealth accumulation, compounding schedules, and debt amortization.
          </p>
        </div>
      </div>

      {/* ── Calculator Selector Grid ───────────────────────────── */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
        {CALCULATORS.map((calc) => {
          const isActive = calc.id === activeId;
          const Icon = calc.icon;
          return (
            <button
              key={calc.id}
              id={`calc-tab-${calc.id}`}
              onClick={() => setActiveId(calc.id)}
              className={`flex flex-col items-start gap-2.5 p-4 sm:p-5 rounded-2xl border text-left transition-all duration-200 cursor-pointer ${
                isActive
                  ? "bg-secondary border-border-strong shadow-sm"
                  : "bg-card border-border hover:border-border-strong hover:bg-secondary/40"
              }`}
            >
              <div
                className="flex items-center justify-center w-9 h-9 rounded-xl border border-border bg-secondary transition-colors"
                style={{
                  color: calc.color,
                }}
              >
                <Icon size={17} />
              </div>
              <div>
                <p className={`text-sm font-bold ${isActive ? "text-foreground" : "text-muted-foreground"}`}>
                  {calc.label}
                </p>
                <p className="text-xs text-text-muted line-clamp-2 mt-1 leading-relaxed hidden sm:block">
                  {calc.description}
                </p>
              </div>
            </button>
          );
        })}
      </div>

      {/* ── Active Calculator Canvas ─────────────────────────────── */}
      <AnimatePresence mode="wait">
        <motion.div
          key={activeId}
          initial={{ opacity: 0, y: 8 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: -6 }}
          transition={{ duration: 0.2 }}
          className="rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-sm"
        >
          <div className="flex items-center gap-3 mb-6 pb-4 border-b border-border">
            <div
              className="flex items-center justify-center w-9 h-9 rounded-xl bg-secondary border border-border"
              style={{ color: active.color }}
            >
              <active.icon size={18} />
            </div>
            <div>
              <h2 className="text-base sm:text-lg font-bold text-foreground tracking-tight">{active.fullLabel}</h2>
              <p className="text-xs text-muted-foreground">{active.description}</p>
            </div>
          </div>

          <Component />
        </motion.div>
      </AnimatePresence>
    </div>
  );
}
