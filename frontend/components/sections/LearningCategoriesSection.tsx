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
import { ButtonLink } from "@/components/ui/Button";
import { learningCategories } from "@/lib/constants";
import { sentenceCase } from "@/lib/utils";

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
  "success" | "warning" | "destructive"
> = {
  Beginner: "success",
  Intermediate: "warning",
  Advanced: "destructive",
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
                className="pressable block group relative h-full overflow-hidden rounded-2xl border border-border bg-card p-6 transition-colors duration-200 hover:border-border-strong hover:bg-secondary/40"
                style={{ textDecoration: "none", color: "inherit" }}
              >
                <div className="relative">
                  {/* Icon + Module Count */}
                  <div className="mb-4 flex items-start justify-between">
                    <div
                      className="flex h-12 w-12 items-center justify-center rounded-xl bg-primary-tint text-primary"
                    >
                      <Icon size={22} />
                    </div>
                    <Badge variant={difficultyVariant} size="sm">
                      {sentenceCase(category.difficulty)}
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
                      className="flex items-center gap-1 text-xs font-medium opacity-0 transition-all duration-300 group-hover:opacity-100 group-hover:translate-x-0 -translate-x-2 text-primary"
                    >
                      Start learning
                      <ChevronRight size={14} />
                    </div>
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
        <ButtonLink href="/learn"
            variant="secondary"
            size="lg"
            rightIcon={<ChevronRight size={16} />}>
            View All Learning Tracks
          </ButtonLink>
      </motion.div>
    </SectionWrapper>
  );
}
