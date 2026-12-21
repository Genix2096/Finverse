"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import {
  Wallet,
  TrendingUp,
  FileText,
  Shield,
  PiggyBank,
  Coins,
  ChevronRight,
} from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import { learningCategories } from "@/lib/constants";
import { readableColor } from "@/lib/utils";

const iconMap: Record<string, React.ElementType> = {
  Wallet,
  TrendingUp,
  FileText,
  Shield,
  PiggyBank,
  Coins,
};

const difficultyVariantMap: Record<
  string,
  "success" | "warning" | "pink"
> = {
  Beginner: "success",
  Intermediate: "warning",
  Advanced: "pink",
};

export function LearningCategoriesSection() {
  return (
    <SectionWrapper id="learning" className="bg-background" withGrid>
      <SectionHeader
        badge="Learning Paths"
        title="Choose your"
        titleHighlight="finance track"
        description="Whether you're just starting out or leveling up, we have a structured path for every stage of your financial journey."
      />

      <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {learningCategories.map((category, idx) => {
          const Icon = iconMap[category.icon] ?? Wallet;
          const difficultyVariant = difficultyVariantMap[category.difficulty] ?? "success";

          return (
            <motion.div
              key={category.id}
              initial={{ opacity: 0, scale: 0.96 }}
              whileInView={{ opacity: 1, scale: 1 }}
              viewport={{ once: true, margin: "-50px" }}
              transition={{ duration: 0.4, delay: idx * 0.08, ease: "easeOut" }}
            >
              <Link
                href={`/learn/${category.id}`}
                className="block group relative h-full overflow-hidden rounded-2xl border border-border bg-card p-6 shadow-sm transition-all duration-300 hover:-translate-y-1 hover:border-border-strong hover:shadow-md dark:border-[rgba(255,255,255,0.06)] dark:bg-[rgba(255,255,255,0.02)] dark:hover:border-[rgba(255,255,255,0.12)] dark:hover:shadow-[0_8px_40px_rgba(0,0,0,0.4)] cursor-pointer"
                style={{ textDecoration: "none", color: "inherit" }}
              >
                {/* Background Gradient */}
                <div
                  className="pointer-events-none absolute inset-0 opacity-0 transition-opacity duration-500 group-hover:opacity-100"
                  style={{
                    background: `radial-gradient(ellipse 60% 50% at 50% 0%, ${category.color}15 0%, transparent 70%)`,
                  }}
                />

                <div className="relative">
                  {/* Icon + Module Count */}
                  <div className="mb-4 flex items-start justify-between">
                    <div
                      className="flex h-12 w-12 items-center justify-center rounded-xl transition-transform duration-300 group-hover:scale-110"
                      style={{
                        background: `${category.color}18`,
                        border: `1px solid ${category.color}30`,
                      }}
                    >
                      <Icon size={22} style={{ color: category.color }} />
                    </div>
                    <Badge variant={difficultyVariant} size="sm" dot dotColor={category.color}>
                      {category.difficulty}
                    </Badge>
                  </div>

                  {/* Title & Description */}
                  <h3 className="mb-2 text-lg font-semibold text-foreground group-hover:text-primary transition-colors">
                    {category.title}
                  </h3>
                  <p className="mb-4 text-sm leading-relaxed text-muted-foreground">
                    {category.description}
                  </p>

                  {/* Footer Row */}
                  <div className="flex items-center justify-between">
                    <span className="text-xs text-muted-foreground">
                      {category.moduleCount} modules
                    </span>
                    <div
                      className="flex items-center gap-1 text-xs font-medium opacity-0 transition-all duration-300 group-hover:opacity-100 group-hover:translate-x-0 -translate-x-2"
                      style={{ color: readableColor(category.color) }}
                    >
                      Start learning
                      <ChevronRight size={14} />
                    </div>
                  </div>

                  {/* Progress Bar Decoration */}
                  <div className="mt-4 h-px w-full bg-border">
                    <div
                      className="h-px transition-all duration-700 group-hover:w-full"
                      style={{
                        width: "0%",
                        background: `linear-gradient(90deg, ${category.color}, transparent)`,
                      }}
                    />
                  </div>
                </div>
              </Link>
            </motion.div>
          );
        })}
      </div>

      {/* CTA */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.5, delay: 0.4 }}
        className="mt-12 text-center"
      >
        <Link href="/learn">
          <Button
            variant="secondary"
            size="lg"
            rightIcon={<ChevronRight size={16} />}
          >
            View All Learning Tracks
          </Button>
        </Link>
      </motion.div>
    </SectionWrapper>
  );
}
