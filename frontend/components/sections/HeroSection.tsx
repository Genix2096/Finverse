"use client";

import { motion, type Variants } from "framer-motion";
import {
  ArrowRight,
  Play,
  TrendingUp,
  Users,
  BookOpen,
  Star,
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
  "Active Learners": Users,
  "Finance Modules": BookOpen,
  "Average Rating": Star,
  "Financial Literacy Boost": TrendingUp,
};

export function HeroSection() {
  return (
    <section
      id="hero"
      className="relative flex min-h-screen flex-col items-center justify-center overflow-hidden py-24 pt-32"
    >
      {/* Background Effects */}
      <div className="pointer-events-none absolute inset-0">
        {/* Radial orange glow top */}
        <div className="absolute inset-x-0 top-0 h-[600px] bg-[radial-gradient(ellipse_80%_60%_at_50%_-10%,rgba(255,107,53,0.18)_0%,transparent_60%)]" />
        {/* Grid pattern */}
        <div className="absolute inset-0 bg-[linear-gradient(rgba(255,255,255,0.02)_1px,transparent_1px),linear-gradient(90deg,rgba(255,255,255,0.02)_1px,transparent_1px)] bg-[size:64px_64px] [mask-image:radial-gradient(ellipse_80%_80%_at_50%_0%,black_40%,transparent_100%)]" />
        {/* Floating orbs */}
        <div className="absolute left-[10%] top-1/3 h-72 w-72 rounded-full bg-[#FF6B35] opacity-[0.04] blur-[120px]" />
        <div className="absolute right-[10%] top-1/4 h-56 w-56 rounded-full bg-[#8B5CF6] opacity-[0.05] blur-[100px]" />
        <div className="absolute bottom-1/4 left-1/4 h-40 w-40 rounded-full bg-[#3B82F6] opacity-[0.04] blur-[80px]" />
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
              className="group inline-flex items-center gap-2.5 rounded-full border border-[rgba(255,107,53,0.25)] bg-[rgba(255,107,53,0.07)] px-4 py-2 text-sm font-medium text-[#FF8C5A] transition-all duration-200 hover:border-[rgba(255,107,53,0.4)] hover:bg-[rgba(255,107,53,0.12)]"
            >
              <span className="flex h-1.5 w-1.5 rounded-full bg-[#FF6B35] animate-pulse" />
              <span>Over 50,000+ active learners trust FinVerse</span>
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
            className="max-w-5xl text-5xl font-extrabold leading-[1.1] tracking-tight text-white sm:text-6xl md:text-7xl lg:text-8xl"
          >
            Learn Finance.{" "}
            <span className="relative inline-block">
              <span className="gradient-text">Build Wealth.</span>
              <svg
                className="absolute -bottom-4 left-0 w-full"
                viewBox="0 0 500 16"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
                aria-hidden="true"
              >
                <path
                  d="M4 12 Q250 4 496 10"
                  stroke="url(#underline-gradient)"
                  strokeWidth="3"
                  strokeLinecap="round"
                />
                <defs>
                  <linearGradient id="underline-gradient" x1="0%" y1="0%" x2="100%" y2="0%">
                    <stop offset="0%" stopColor="#FF6B35" stopOpacity="0.8" />
                    <stop offset="100%" stopColor="#FFB347" stopOpacity="0.8" />
                  </linearGradient>
                </defs>
              </svg>
            </span>{" "}
            <br className="hidden sm:block" />
            Make Better Decisions.
          </motion.h1>

          {/* Sub-headline */}
          <motion.p
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.3, ease: "easeOut" }}
            className="mt-8 max-w-2xl text-lg leading-relaxed text-[#A1A1AA] md:text-xl"
          >
            FinVerse is the all-in-one platform for mastering personal finance.
            From budgeting to investing, guided by AI, powered by community.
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
              Watch Demo
            </Button>
          </motion.div>

          {/* Social Proof */}
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.7, delay: 0.6, ease: "easeOut" }}
            className="mt-8 flex items-center gap-3"
          >
            <div className="flex -space-x-2">
              {["A", "B", "C", "D", "E"].map((letter, idx) => (
                <div
                  key={idx}
                  className="flex h-8 w-8 items-center justify-center rounded-full border-2 border-[#0A0A0A] text-xs font-semibold text-white"
                  style={{
                    background: [
                      "#FF6B35",
                      "#3B82F6",
                      "#8B5CF6",
                      "#10B981",
                      "#F59E0B",
                    ][idx],
                  }}
                >
                  {letter}
                </div>
              ))}
            </div>
            <div className="flex flex-col items-start">
              <div className="flex items-center gap-1">
                {[...Array(5)].map((_, i) => (
                  <Star
                    key={i}
                    size={12}
                    className="fill-amber-400 text-amber-400"
                  />
                ))}
              </div>
              <span className="text-xs text-[#71717A]">
                Loved by 50,000+ learners
              </span>
            </div>
          </motion.div>

          {/* Stats Row */}
          <motion.div
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.7, ease: "easeOut" }}
            className="mt-20 grid grid-cols-2 gap-4 sm:grid-cols-4 w-full max-w-4xl"
          >
            {heroStats.map((stat, idx) => {
              const Icon = statIconMap[stat.label] ?? TrendingUp;
              return (
                <div
                  key={idx}
                  className="glass rounded-2xl p-5 text-center transition-all duration-300 hover:border-[rgba(255,107,53,0.2)] hover:shadow-[0_0_0_1px_rgba(255,107,53,0.1),0_8px_24px_rgba(0,0,0,0.4)]"
                >
                  <Icon
                    size={20}
                    className="mx-auto mb-2 text-[#FF6B35] opacity-80"
                  />
                  <p className="text-2xl font-extrabold text-white sm:text-3xl font-mono tabular-nums">
                    {stat.prefix}
                    {stat.value}
                    {stat.suffix}
                  </p>
                  <p className="mt-1 text-xs text-[#71717A]">{stat.label}</p>
                </div>
              );
            })}
          </motion.div>
        </div>
      </Container>

      {/* Floating Cards */}
      <div className="pointer-events-none absolute inset-0 overflow-hidden hidden lg:block">
        <motion.div
          variants={floatVariants}
          initial="initial"
          animate="animate"
          className="absolute left-[4%] top-[32%] rounded-2xl glass p-4 shadow-[0_8px_32px_rgba(0,0,0,0.4)]"
          style={{ width: 180 }}
        >
          <div className="flex items-center gap-2 mb-2">
            <div className="h-7 w-7 rounded-lg bg-[rgba(16,185,129,0.15)] flex items-center justify-center">
              <TrendingUp size={14} className="text-emerald-400" />
            </div>
            <div>
              <p className="text-[11px] font-medium text-white">Portfolio</p>
              <p className="text-[10px] text-[#71717A]">This month</p>
            </div>
          </div>
          <p className="text-xl font-bold text-emerald-400 font-mono tabular-nums">+18.4%</p>
          <p className="text-[10px] text-[#52525B] mt-1 font-mono tabular-nums">₹1,23,000 gain</p>
        </motion.div>

        <motion.div
          variants={floatVariantsDelayed}
          initial="initial"
          animate="animate"
          className="absolute right-[4%] top-[28%] rounded-2xl glass p-4 shadow-[0_8px_32px_rgba(0,0,0,0.4)]"
          style={{ width: 190 }}
        >
          <div className="flex items-center gap-2 mb-2">
            <div className="h-7 w-7 rounded-lg bg-[rgba(255,107,53,0.15)] flex items-center justify-center">
              <BookOpen size={14} className="text-[#FF6B35]" />
            </div>
            <div>
              <p className="text-[11px] font-medium text-white">Module Done</p>
              <p className="text-[10px] text-[#71717A]">Just now</p>
            </div>
          </div>
          <p className="text-sm font-semibold text-white">Mutual Funds 101</p>
          <div className="mt-2 flex items-center gap-1.5">
            <div className="h-1 flex-1 rounded-full bg-[rgba(255,255,255,0.06)]">
              <div className="h-full w-[75%] rounded-full bg-[#FF6B35]" />
            </div>
            <span className="text-[10px] text-[#71717A]">75%</span>
          </div>
        </motion.div>

        <motion.div
          variants={floatVariants}
          initial="initial"
          animate="animate"
          className="absolute left-[6%] bottom-[28%] rounded-2xl glass p-4 shadow-[0_8px_32px_rgba(0,0,0,0.4)]"
          style={{ width: 170 }}
        >
          <div className="mb-2 flex items-center gap-1">
            {[...Array(5)].map((_, i) => (
              <Star key={i} size={11} className="fill-amber-400 text-amber-400" />
            ))}
          </div>
          <p className="text-[11px] font-medium text-white">&quot;Changed my life!&quot;</p>
          <p className="mt-1 text-[10px] text-[#52525B]">— Priya S., Engineer</p>
        </motion.div>
      </div>

      {/* Bottom Fade */}
      <div className="pointer-events-none absolute bottom-0 inset-x-0 h-32 bg-gradient-to-t from-[#0A0A0A] to-transparent" />
    </section>
  );
}
