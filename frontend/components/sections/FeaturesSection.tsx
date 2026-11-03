"use client";

import { motion } from "framer-motion";
import {
  BookOpen,
  Map,
  Bot,
  Calculator,
  Trophy,
  Users,
  Newspaper,
  BookMarked,
} from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { features } from "@/lib/constants";

const iconMap: Record<string, React.ElementType> = {
  BookOpen,
  Map,
  Bot,
  Calculator,
  Trophy,
  Users,
  Newspaper,
  BookMarked,
};

const variantMap: Record<
  string,
  "default" | "primary" | "info" | "purple" | "success" | "warning" | "pink"
> = {
  "#FF6B35": "primary",
  "#3B82F6": "info",
  "#8B5CF6": "purple",
  "#10B981": "success",
  "#F59E0B": "warning",
  "#EC4899": "pink",
  "#14B8A6": "success",
  "#6366F1": "purple",
};

export function FeaturesSection() {
  return (
    <SectionWrapper id="features" className="bg-secondary/40 border-y border-border/60">
      <SectionHeader
        badge="Platform Features"
        title="Everything you need to"
        titleHighlight="master finance"
        description="A comprehensive platform built to take you from complete beginner to confident financial decision-maker."
      />

      <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
        {features.map((feature, idx) => {
          const Icon = iconMap[feature.icon] ?? BookOpen;
          const badgeVariant = variantMap[feature.color ?? "#FF6B35"] ?? "primary";

          return (
            <motion.div
              key={feature.id}
              initial={{ opacity: 0, y: 24 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true, margin: "-60px" }}
              transition={{ duration: 0.5, delay: idx * 0.07, ease: "easeOut" }}
            >
              <Card
                variant="default"
                hoverable
                glowOnHover
                className="group h-full flex flex-col"
              >
                {/* Icon */}
                <div
                  className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl transition-transform duration-300 group-hover:scale-110"
                  style={{
                    background: `${feature.color ?? "#FF6B35"}18`,
                    border: `1px solid ${feature.color ?? "#FF6B35"}30`,
                  }}
                >
                  <Icon
                    size={20}
                    style={{ color: feature.color ?? "#FF6B35" }}
                  />
                </div>

                {/* Tag */}
                {feature.tag && (
                  <Badge variant={badgeVariant} size="sm" className="mb-3 self-start">
                    {feature.tag}
                  </Badge>
                )}

                {/* Content */}
                <h3 className="mb-2 text-base font-semibold text-foreground">
                  {feature.title}
                </h3>
                <p className="flex-1 text-sm leading-relaxed text-muted-foreground">
                  {feature.description}
                </p>

                {/* Hover Underline */}
                <div
                  className="mt-4 h-0.5 w-0 rounded-full transition-all duration-500 group-hover:w-full"
                  style={{
                    background: `linear-gradient(90deg, ${feature.color ?? "#FF6B35"}, transparent)`,
                  }}
                />
              </Card>
            </motion.div>
          );
        })}
      </div>
    </SectionWrapper>
  );
}
