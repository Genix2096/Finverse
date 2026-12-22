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
                className="group h-full flex flex-col"
              >
                {/* Icon */}
                <div
                  className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl bg-primary-tint text-primary"
                >
                  <Icon size={20} />
                </div>

                {/* Tag */}
                {feature.tag && (
                  <Badge variant="primary" size="sm" className="mb-3 self-start">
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
              </Card>
            </motion.div>
          );
        })}
      </div>
    </SectionWrapper>
  );
}
