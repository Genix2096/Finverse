"use client";

import { motion, type Variants } from "framer-motion";
import {
  ArrowRight,
  Play,
  TrendingUp,
  BookOpen,
  Calculator,
  Bot,
  Sparkles,
} from "lucide-react";
import Link from "next/link";
import { Button } from "@/components/ui/Button";
import { Container } from "@/components/ui/Container";
import { heroStats } from "@/lib/constants";

const floatVariants: Variants = {
  initial: { y: 0 },
  animate: {
    y: [-8, 8, -8],
    transition: { duration: 6, repeat: Infinity, ease: "easeInOut" },
  },
};

const floatVariantsDelayed: Variants = {
  initial: { y: 0 },
  animate: {
    y: [8, -8, 8],
    transition: { duration: 6, repeat: Infinity, ease: "easeInOut", delay: 2 },
  },
};

const statIconMap: Record<string, React.ElementType> = {
  "Learning Categories": BookOpen,
  "Smart Calculators": Calculator,
  "AI Finance Tutor": Bot,
  "Free Educational Access": Sparkles,
};

export function HeroSection() {
  return (
    <section
      id="hero"
      className="relative flex min-h-screen flex-col items-center justify-center overflow-hidden py-24 pt-32"
    >
      {/* Background Effects */}
      <div className="pointer-events-none absolute inset-0">
        {/* Grid pattern */}
        <div className="absolute inset-0 bg-[linear-gradient(to_right,var(--border)_1px,transparent_1px),linear-gradient(to_bottom,var(--border)_1px,transparent_1px)] opacity-60 bg-[size:48px_48px] [mask-image:radial-gradient(ellipse_80%_80%_at_50%_0%,black_40%,transparent_100%)]" />
      </div>

      <Container>
        <div className="relative flex flex-col items-center text-center">
          {/* Announcement Badge */}
          <motion.div
            initial={{ opacity: 0, y: -20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.6, ease: "easeOut" }}
            className="mb-8"
          >
            <a
              href="#features"
              className="group inline-flex items-center gap-2.5 rounded-full border border-primary/25 bg-primary-tint px-4 py-2 text-sm font-medium text-primary-tint-foreground transition-colors duration-200 hover:border-primary/50"
            >
              <span className="flex h-1.5 w-1.5 rounded-full bg-primary" />
              <span>Interactive Personal Finance Platform</span>
              <ArrowRight
                size={14}
                className="transition-transform group-hover:translate-x-0.5"
              />
            </a>
          </motion.div>

          {/* Headline */}
          <motion.h1
            initial={{ opacity: 0, y: 24 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.15, ease: "easeOut" }}
            className="max-w-5xl text-5xl font-bold leading-[1.1] tracking-tight sm:text-6xl md:text-7xl lg:text-8xl"
          >
            <span className="text-foreground">Learn Finance.</span>{" "}
            <span className="relative inline-block">
              <span className="text-primary">Build Wealth.</span>
              <svg
                className="absolute -bottom-4 left-0 w-full"
                viewBox="0 0 500 16"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
                aria-hidden="true"
              >
                <path
                  d="M4 12 Q250 4 496 10"
                  stroke="var(--primary)"
                  strokeWidth="3"
                  strokeLinecap="round"
                />
              </svg>
            </span>{" "}
            <br className="hidden sm:block" />
            <span className="text-foreground">Make Better Decisions.</span>
          </motion.h1>

          {/* Sub-headline */}
          <motion.p
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.3, ease: "easeOut" }}
            className="mt-8 max-w-2xl text-lg leading-relaxed text-muted-foreground md:text-xl"
          >
            FinVerse is your interactive platform for mastering personal finance.
            Learn budgeting, debt management, and investing through structured paths,
            smart calculators, and 24/7 AI assistance.
          </motion.p>

          {/* CTA Row */}
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.45, ease: "easeOut" }}
            className="mt-10 flex flex-col items-center gap-4 sm:flex-row"
          >
            <Link href="/learn">
              <Button
                variant="primary"
                size="xl"
                rightIcon={<ArrowRight size={18} />}
                className="min-w-[200px]"
              >
                Start Learning Free
              </Button>
            </Link>
            <Button
              variant="secondary"
              size="xl"
              leftIcon={<Play size={16} className="fill-current" />}
              className="min-w-[180px]"
              onClick={() =>
                document
                  .getElementById("features")
                  ?.scrollIntoView({ behavior: "smooth" })
              }
            >
              Explore Features
            </Button>
          </motion.div>

          {/* Stats Row */}
          <motion.div
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.6, ease: "easeOut" }}
            className="mt-16 grid grid-cols-2 gap-4 sm:grid-cols-4 w-full max-w-4xl"
          >
            {heroStats.map((stat, idx) => {
              const Icon = statIconMap[stat.label] ?? TrendingUp;
              return (
                <div
                  key={idx}
                  className="rounded-2xl border border-border bg-card p-5 text-center shadow-panel"
                >
                  <Icon
                    size={20}
                    className="mx-auto mb-2 text-primary"
                  />
                  <p className="text-2xl font-mono font-medium text-foreground sm:text-3xl">
                    {stat.prefix}
                    {stat.value}
                    {stat.suffix}
                  </p>
                  <p className="mt-1 text-xs text-muted-foreground">{stat.label}</p>
                </div>
              );
            })}
          </motion.div>
        </div>
      </Container>

      {/* Floating Feature Cards */}
      <div className="pointer-events-none absolute inset-0 overflow-hidden hidden lg:block">
        <motion.div
          variants={floatVariants}
          initial="initial"
          animate="animate"
          className="absolute left-[4%] top-[32%] rounded-2xl border border-border bg-card p-4 shadow-panel"
          style={{ width: 190 }}
        >
          <div className="flex items-center gap-2 mb-2">
            <div className="h-7 w-7 rounded-lg bg-primary-tint flex items-center justify-center">
              <Calculator size={14} className="text-primary" />
            </div>
            <div>
              <p className="text-[11px] font-medium text-foreground">SIP Calculator</p>
              <p className="text-[10px] text-muted-foreground">Smart tool</p>
            </div>
          </div>
          <p className="text-sm font-bold text-primary font-mono">Compound Growth</p>
          <p className="text-[10px] text-muted-foreground mt-1">Interactive projections</p>
        </motion.div>

        <motion.div
          variants={floatVariantsDelayed}
          initial="initial"
          animate="animate"
          className="absolute right-[4%] top-[28%] rounded-2xl border border-border bg-card p-4 shadow-panel"
          style={{ width: 190 }}
        >
          <div className="flex items-center gap-2 mb-2">
            <div className="h-7 w-7 rounded-lg bg-primary-tint flex items-center justify-center">
              <BookOpen size={14} className="text-primary" />
            </div>
            <div>
              <p className="text-[11px] font-medium text-foreground">Curriculum</p>
              <p className="text-[10px] text-muted-foreground">Structured</p>
            </div>
          </div>
          <p className="text-sm font-semibold text-foreground">Mutual Funds 101</p>
          <div className="mt-2 flex items-center gap-1.5">
            <div className="h-1 flex-1 rounded-full bg-secondary">
              <div className="h-full w-[75%] rounded-full bg-primary" />
            </div>
            <span className="text-[10px] text-muted-foreground">Module 3</span>
          </div>
        </motion.div>

        <motion.div
          variants={floatVariants}
          initial="initial"
          animate="animate"
          className="absolute left-[6%] bottom-[28%] rounded-2xl border border-border bg-card p-4 shadow-panel"
          style={{ width: 190 }}
        >
          <div className="flex items-center gap-2 mb-2">
            <div className="h-7 w-7 rounded-lg bg-primary-tint flex items-center justify-center">
              <Bot size={14} className="text-primary" />
            </div>
            <div>
              <p className="text-[11px] font-medium text-foreground">AI Tutor</p>
              <p className="text-[10px] text-muted-foreground">24/7 Available</p>
            </div>
          </div>
          <p className="text-xs font-medium text-foreground">&ldquo;Explain Rupee-Cost Averaging&rdquo;</p>
          <p className="mt-1 text-[10px] text-muted-foreground">Instant finance answers</p>
        </motion.div>
      </div>
    </section>
  );
}
