"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import { CheckCircle2, Lock, Clock, ChevronRight, Zap } from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import { roadmapSteps } from "@/lib/constants";

const statusConfig = {
  available: {
    icon: CheckCircle2,
    badgeVariant: "success" as const,
    badgeLabel: "Available",
    lineColor: "#10B981",
    dotColor: "#10B981",
    dotGlow: "shadow-[0_0_12px_rgba(16,185,129,0.5)]",
  },
  "coming-soon": {
    icon: Zap,
    badgeVariant: "warning" as const,
    badgeLabel: "Coming Soon",
    lineColor: "#F59E0B",
    dotColor: "#F59E0B",
    dotGlow: "shadow-[0_0_12px_rgba(245,158,11,0.5)]",
  },
  locked: {
    icon: Lock,
    badgeVariant: "default" as const,
    badgeLabel: "Locked",
    lineColor: "rgba(255,255,255,0.1)",
    dotColor: "#52525B",
    dotGlow: "",
  },
};

export function RoadmapPreviewSection() {
  return (
    <SectionWrapper id="roadmap" className="bg-secondary/30 border-y border-border/60">
      <SectionHeader
        badge="Learning Roadmap"
        title="Your path to"
        titleHighlight="financial mastery"
        description="A structured 5-phase journey from financial foundations to advanced wealth-building strategies."
      />

      <div className="relative mx-auto max-w-3xl">
        {/* Vertical connecting line */}
        <div className="absolute left-6 top-6 bottom-6 w-px bg-gradient-to-b from-[#10B981] via-[#F59E0B] to-border hidden sm:block" />

        <div className="flex flex-col gap-6">
          {roadmapSteps.map((step, idx) => {
            const config = statusConfig[step.status];
            const StatusIcon = config.icon;
            const isLocked = step.status === "locked";

            return (
              <motion.div
                key={step.id}
                initial={{ opacity: 0, x: -24 }}
                whileInView={{ opacity: 1, x: 0 }}
                viewport={{ once: true, margin: "-40px" }}
                transition={{ duration: 0.5, delay: idx * 0.1, ease: "easeOut" }}
                className={`group relative flex gap-6 ${isLocked ? "opacity-50" : ""}`}
              >
                {/* Step Dot */}
                <div className="relative flex shrink-0 flex-col items-center sm:block">
                  <div
                    className={`relative z-10 flex h-12 w-12 items-center justify-center rounded-full border-2 transition-all duration-300 ${
                      isLocked
                        ? "border-border bg-secondary"
                        : "bg-card group-hover:scale-110"
                    } ${config.dotGlow}`}
                    style={{ borderColor: config.dotColor }}
                  >
                    <StatusIcon
                      size={20}
                      style={{ color: config.dotColor }}
                    />
                  </div>
                </div>

                {/* Card */}
                <div
                  className={`flex-1 rounded-2xl border bg-card p-5 transition-all duration-300 ${
                    !isLocked
                      ? "hover:bg-secondary/40 hover:border-border-strong hover:-translate-y-0.5 hover:shadow-md cursor-pointer"
                      : "cursor-not-allowed border-border"
                  }`}
                  style={{
                    borderColor: isLocked
                      ? undefined
                      : `${config.dotColor}40`,
                  }}
                >
                  {/* Header Row */}
                  <div className="mb-3 flex flex-wrap items-start justify-between gap-3">
                    <div>
                      <div className="flex items-center gap-2 mb-1">
                        <span className="text-xs font-medium text-muted-foreground">
                          Phase {step.phase}
                        </span>
                        <Badge variant={config.badgeVariant} size="sm">
                          {config.badgeLabel}
                        </Badge>
                      </div>
                      <h3 className="text-base font-semibold text-foreground">
                        {step.title}
                      </h3>
                    </div>
                    <div className="flex items-center gap-1.5 text-xs text-muted-foreground">
                      <Clock size={12} />
                      {step.estimatedTime}
                    </div>
                  </div>

                  <p className="mb-4 text-sm leading-relaxed text-muted-foreground">
                    {step.description}
                  </p>

                  {/* Topics */}
                  <div className="flex flex-wrap gap-2">
                    {step.topics.map((topic) => (
                      <span
                        key={topic}
                        className="rounded-lg border border-border bg-secondary px-2.5 py-1 text-xs text-muted-foreground"
                      >
                        {topic}
                      </span>
                    ))}
                  </div>
                </div>
              </motion.div>
            );
          })}
        </div>
      </div>

      {/* CTA */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.5 }}
        className="mt-14 text-center"
      >
        <Link href="/roadmap">
          <Button
            variant="primary"
            size="lg"
            rightIcon={<ChevronRight size={16} />}
          >
            View Full Roadmap
          </Button>
        </Link>
      </motion.div>
    </SectionWrapper>
  );
}
