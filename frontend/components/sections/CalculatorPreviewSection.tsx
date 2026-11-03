"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import {
  TrendingUp,
  BarChart3,
  CreditCard,
  Sunset,
  ChevronRight,
  ArrowUpRight,
  IndianRupee,
} from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { Button } from "@/components/ui/Button";
import { calculatorPreviews } from "@/lib/constants";

const iconMap: Record<string, React.ElementType> = {
  TrendingUp,
  BarChart3,
  CreditCard,
  Sunset,
};

// Static demo chart bars for the SIP visualizer
const sipChartBars = [
  { month: "Jan", invested: 5000, returns: 5200 },
  { month: "Feb", invested: 10000, returns: 10600 },
  { month: "Mar", invested: 15000, returns: 16200 },
  { month: "Apr", invested: 20000, returns: 22100 },
  { month: "May", invested: 25000, returns: 28400 },
  { month: "Jun", invested: 30000, returns: 35200 },
];

const maxValue = 35200;

export function CalculatorPreviewSection() {
  return (
    <SectionWrapper id="calculators" className="bg-secondary/30 border-y border-border/60" withGrid>
      <SectionHeader
        badge="Smart Calculators"
        title="Plan your financial"
        titleHighlight="future today"
        description="Interactive calculators to help you make confident financial decisions — from SIP planning to retirement corpus."
      />

      <div className="grid grid-cols-1 gap-8 lg:grid-cols-2 items-start">
        {/* Left — SIP Calculator Mockup */}
        <motion.div
          initial={{ opacity: 0, y: 30 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, ease: "easeOut" }}
          className="relative"
        >
          {/* Glow */}
          <div className="pointer-events-none absolute -inset-4 rounded-3xl bg-[radial-gradient(ellipse_60%_50%_at_50%_50%,rgba(59,130,246,0.1)_0%,transparent_70%)]" />

          <div className="relative rounded-2xl border border-border bg-card shadow-lg dark:border-[rgba(59,130,246,0.2)] dark:bg-[#0D0D0D] dark:shadow-[0_8px_48px_rgba(0,0,0,0.6)] overflow-hidden">
            {/* Header */}
            <div className="flex items-center justify-between border-b border-border px-5 py-4">
              <div className="flex items-center gap-2.5">
                <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-blue-500/15 border border-blue-500/25">
                  <TrendingUp size={16} className="text-blue-600 dark:text-blue-400" />
                </div>
                <div>
                  <p className="text-sm font-semibold text-foreground">SIP Calculator</p>
                  <p className="text-xs text-muted-foreground">Systematic Investment Plan</p>
                </div>
              </div>
              <span className="rounded-full bg-blue-500/10 border border-blue-500/20 px-2.5 py-1 text-[10px] font-semibold text-blue-600 dark:text-blue-400">
                INTERACTIVE
              </span>
            </div>

            <div className="p-5">
              {/* Result Banner */}
              <div className="mb-5 rounded-xl border border-emerald-500/20 bg-emerald-500/10 p-4">
                <p className="text-xs text-muted-foreground mb-1">Estimated Corpus at 60 months</p>
                <div className="flex items-baseline gap-2">
                  <IndianRupee size={20} className="text-emerald-600 dark:text-emerald-400 mb-0.5" />
                  <p className="text-3xl font-extrabold text-emerald-600 dark:text-emerald-400">2,14,500</p>
                  <div className="flex items-center gap-1 text-emerald-600 dark:text-emerald-400 text-xs font-medium">
                    <ArrowUpRight size={14} />
                    +43%
                  </div>
                </div>
                <p className="text-xs text-muted-foreground mt-1">
                  Invested: ₹1,50,000 · Returns: ₹64,500
                </p>
              </div>

              {/* Input Sliders (static) */}
              {[
                { label: "Monthly Investment", value: "₹5,000", percent: 25 },
                { label: "Expected Rate (p.a.)", value: "12%", percent: 60 },
                { label: "Time Period", value: "5 Years", percent: 50 },
              ].map((field) => (
                <div key={field.label} className="mb-4">
                  <div className="mb-2 flex justify-between text-xs">
                    <span className="text-muted-foreground">{field.label}</span>
                    <span className="font-semibold text-foreground">{field.value}</span>
                  </div>
                  <div className="h-1.5 w-full rounded-full bg-secondary dark:bg-white/10">
                    <div
                      className="h-full rounded-full bg-gradient-to-r from-blue-500 to-blue-400"
                      style={{ width: `${field.percent}%` }}
                    />
                  </div>
                </div>
              ))}

              {/* Mini Bar Chart */}
              <div className="mt-5">
                <p className="mb-3 text-xs font-medium text-muted-foreground">Growth over time</p>
                <div className="flex items-end justify-between gap-1.5 h-20">
                  {sipChartBars.map((bar) => (
                    <div key={bar.month} className="flex flex-col items-center gap-1 flex-1">
                      <div className="relative w-full flex flex-col items-center gap-0.5">
                        <div
                          className="w-full rounded-t-sm bg-blue-500/25"
                          style={{ height: `${(bar.invested / maxValue) * 64}px` }}
                        />
                        <div
                          className="w-full rounded-t-sm bg-blue-500 dark:bg-blue-400"
                          style={{ height: `${((bar.returns - bar.invested) / maxValue) * 64}px` }}
                        />
                      </div>
                      <span className="text-[9px] text-muted-foreground">{bar.month}</span>
                    </div>
                  ))}
                </div>
                <div className="mt-2 flex items-center gap-4 text-[10px] text-muted-foreground">
                  <span className="flex items-center gap-1.5">
                    <span className="h-2 w-2 rounded-sm bg-blue-500/30" />
                    Invested
                  </span>
                  <span className="flex items-center gap-1.5">
                    <span className="h-2 w-2 rounded-sm bg-blue-500 dark:bg-blue-400" />
                    Returns
                  </span>
                </div>
              </div>
            </div>
          </div>
        </motion.div>

        {/* Right — Calculator Grid */}
        <div className="flex flex-col gap-5">
          <motion.div
            initial={{ opacity: 0, x: 30 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, ease: "easeOut" }}
          >
            <p className="text-sm font-medium text-muted-foreground uppercase tracking-widest mb-4">
              More Calculators
            </p>
            <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
              {calculatorPreviews.slice(1).map((calc, idx) => {
                const Icon = iconMap[calc.icon] ?? BarChart3;
                return (
                  <motion.div
                    key={calc.id}
                    initial={{ opacity: 0, y: 16 }}
                    whileInView={{ opacity: 1, y: 0 }}
                    viewport={{ once: true }}
                    transition={{ duration: 0.4, delay: idx * 0.08 }}
                  >
                    <Link href="/calculators" style={{ textDecoration: "none", color: "inherit" }}>
                      <div className="group flex cursor-pointer items-start gap-4 rounded-xl border border-border bg-card p-4 shadow-sm transition-all duration-200 hover:bg-secondary/40 hover:border-border-strong hover:-translate-y-0.5 dark:border-[rgba(255,255,255,0.06)] dark:bg-[rgba(255,255,255,0.02)] dark:hover:bg-[rgba(255,255,255,0.05)]">
                        <div
                          className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl transition-transform group-hover:scale-110"
                          style={{
                            background: `${calc.color}18`,
                            border: `1px solid ${calc.color}30`,
                          }}
                        >
                          <Icon size={18} style={{ color: calc.color }} />
                        </div>
                        <div className="min-w-0">
                          <p className="text-sm font-semibold text-foreground mb-0.5">
                            {calc.title}
                          </p>
                          <p className="text-xs text-muted-foreground leading-relaxed">
                            {calc.description}
                          </p>
                        </div>
                      </div>
                    </Link>
                  </motion.div>
                );
              })}
            </div>
          </motion.div>

          {/* Feature Highlights */}
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, delay: 0.2 }}
            className="rounded-xl border border-primary/20 bg-primary/5 p-5"
          >
            <p className="mb-3 text-sm font-semibold text-foreground">
              Why use FinVerse calculators?
            </p>
            <ul className="flex flex-col gap-2">
              {[
                "Visual charts with real-time updates",
                "Indian market calibrated (INR, tax laws)",
                "Export results to PDF or share",
                "Integrated with your learning journey",
              ].map((point) => (
                <li key={point} className="flex items-center gap-2.5 text-xs text-muted-foreground">
                  <span className="h-1.5 w-1.5 shrink-0 rounded-full bg-[#FF6B35]" />
                  {point}
                </li>
              ))}
            </ul>
          </motion.div>

          <Link href="/calculators">
            <Button
              variant="primary"
              size="lg"
              rightIcon={<ChevronRight size={16} />}
              className="w-full sm:w-auto"
            >
              Explore All Calculators
            </Button>
          </Link>
        </div>
      </div>
    </SectionWrapper>
  );
}
