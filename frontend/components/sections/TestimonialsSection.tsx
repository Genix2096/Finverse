"use client";

import { motion } from "framer-motion";
import {
  BookOpen,
  Map,
  Calculator,
  Bot,
  Users,
  BookMarked,
  ArrowRight,
  ChevronRight,
  ShieldCheck,
  CheckCircle2,
} from "lucide-react";
import Link from "next/link";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";

const platformPillars = [
  {
    title: "16 Learning Categories",
    description: "Structured curriculum covering budgeting, mutual funds, equity markets, taxation, and retirement planning.",
    icon: BookOpen,
    href: "/learn",
    badge: "Curriculum",
    color: "#FF6B35",
  },
  {
    title: "Visual Learning Roadmap",
    description: "Step-by-step interactive roadmap that guides learners from basic money management to advanced wealth building.",
    icon: Map,
    href: "/roadmap",
    badge: "Guided Path",
    color: "#3B82F6",
  },
  {
    title: "5 Financial Calculators",
    description: "Interactive tools for SIP, EMI, Compound Interest, Lumpsum, and Retirement with real-time projections.",
    icon: Calculator,
    href: "/calculators",
    badge: "Interactive Tools",
    color: "#10B981",
  },
  {
    title: "24/7 AI Finance Tutor",
    description: "Get immediate, accurate explanations of financial concepts tailored to the Indian financial ecosystem.",
    icon: Bot,
    href: "/ai-tutor",
    badge: "AI Powered",
    color: "#8B5CF6",
  },
  {
    title: "Community Discussions",
    description: "Connect with fellow learners, ask questions, share insights, and discuss financial topics together.",
    icon: Users,
    href: "/community",
    badge: "Collaborative",
    color: "#EC4899",
  },
  {
    title: "Finance Dictionary",
    description: "Searchable glossary of 500+ financial terms explained clearly in accessible, jargon-free language.",
    icon: BookMarked,
    href: "/dictionary",
    badge: "Reference",
    color: "#6366F1",
  },
];

export function TestimonialsSection() {
  return (
    <SectionWrapper id="platform-overview" className="bg-background">
      <SectionHeader
        badge="Platform Ecosystem"
        title="Everything you need to"
        titleHighlight="master your money"
        description="Explore the comprehensive suite of educational modules, interactive calculators, and AI assistance built into FinVerse."
      />

      {/* Grid of Verified Features */}
      <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {platformPillars.map((pillar, idx) => {
          const Icon = pillar.icon;
          return (
            <motion.div
              key={pillar.title}
              initial={{ opacity: 0, y: 24 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true, margin: "-50px" }}
              transition={{ duration: 0.5, delay: idx * 0.06, ease: "easeOut" }}
            >
              <Link
                href={pillar.href}
                className="group relative flex h-full flex-col justify-between rounded-2xl border border-border bg-card p-6 shadow-sm transition-all duration-300 hover:-translate-y-1 hover:border-primary/40 hover:shadow-md dark:border-[rgba(255,255,255,0.08)] dark:bg-[rgba(255,255,255,0.03)] dark:hover:border-[rgba(255,107,53,0.35)] dark:hover:bg-[rgba(255,255,255,0.06)] dark:hover:shadow-[0_8px_32px_rgba(0,0,0,0.5)]"
              >
                <div>
                  <div className="mb-4 flex items-center justify-between">
                    <div
                      className="flex h-11 w-11 items-center justify-center rounded-xl transition-transform group-hover:scale-105"
                      style={{
                        background: `${pillar.color}20`,
                        color: pillar.color,
                      }}
                    >
                      <Icon size={22} />
                    </div>
                    <span className="rounded-full border border-border bg-secondary px-2.5 py-0.5 text-[11px] font-medium text-muted-foreground">
                      {pillar.badge}
                    </span>
                  </div>

                  <h3 className="text-base font-bold text-foreground group-hover:text-primary transition-colors">
                    {pillar.title}
                  </h3>

                  <p className="mt-2 text-xs sm:text-sm leading-relaxed text-muted-foreground">
                    {pillar.description}
                  </p>
                </div>

                <div className="mt-5 flex items-center gap-1.5 text-xs font-semibold text-primary group-hover:translate-x-1 transition-transform">
                  <span>Explore {pillar.badge}</span>
                  <ArrowRight size={13} />
                </div>
              </Link>
            </motion.div>
          );
        })}
      </div>

      {/* Call to Action Banner */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.5 }}
        className="mt-16 rounded-2xl border border-primary/25 bg-gradient-to-br from-primary/10 via-primary/5 to-transparent p-8 sm:p-10 text-center"
      >
        <p className="text-2xl sm:text-3xl font-extrabold text-foreground mb-3">
          Take Control of Your Financial Future
        </p>
        <p className="text-sm sm:text-base text-muted-foreground mb-6 max-w-xl mx-auto">
          Start your financial education journey today — completely free. Learn at your own pace with structured modules, interactive tools, and community discussions.
        </p>
        <div className="flex flex-col sm:flex-row items-center justify-center gap-4">
          <Link
            href="/register"
            className="inline-flex items-center gap-2 rounded-xl bg-primary px-7 py-3.5 text-sm font-semibold text-primary-foreground shadow-lg shadow-[rgba(255,107,53,0.3)] hover:bg-[#E55A24] hover:shadow-[rgba(255,107,53,0.5)] hover:scale-[1.02] active:scale-[0.98] transition-all duration-200"
          >
            Create Free Account
            <ChevronRight size={16} />
          </Link>
          <span className="text-xs text-muted-foreground">
            Educational purposes only · Not financial advice
          </span>
        </div>
      </motion.div>
    </SectionWrapper>
  );
}
