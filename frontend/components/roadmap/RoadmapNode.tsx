"use client";

import { motion } from "framer-motion";
import { Lock, Check, Clock, BookOpen, ChevronRight, Star } from "lucide-react";
import Link from "next/link";
import type { RoadmapNode } from "@/types/roadmap";

interface RoadmapNodeCardProps {
  node: RoadmapNode;
  index: number;
}

const STATE_CONFIG = {
  COMPLETED: {
    ring: "ring-positive/30",
    bg: "bg-card",
    border: "border-positive/30",
    dot: "bg-positive",
    icon: <Check className="w-5 h-5 text-positive" strokeWidth={3} />,
    badge: "text-positive bg-positive/10",
    badgeText: "Completed",
    cursor: "cursor-pointer",
    glowClass: "",
  },
  CURRENT: {
    ring: "ring-primary/40",
    bg: "bg-secondary",
    border: "border-primary/40",
    dot: "bg-primary",
    icon: <ChevronRight className="w-5 h-5 text-primary" />,
    badge: "text-primary bg-primary/10",
    badgeText: "Current",
    cursor: "cursor-pointer",
    glowClass: "",
  },
  RECOMMENDED: {
    ring: "ring-purple-500/30",
    bg: "bg-card",
    border: "border-purple-500/30",
    dot: "bg-purple-500 dark:bg-purple-400",
    icon: <Star className="w-5 h-5 text-purple-500 dark:text-purple-400" />,
    badge: "text-purple-600 dark:text-purple-400 bg-purple-500/10",
    badgeText: "Recommended",
    cursor: "cursor-pointer",
    glowClass: "",
  },
  UNLOCKED: {
    ring: "ring-border",
    bg: "bg-card",
    border: "border-border",
    dot: "bg-amber-500 dark:bg-amber-400",
    icon: <BookOpen className="w-5 h-5 text-amber-500 dark:text-amber-400" />,
    badge: "text-amber-600 dark:text-amber-400 bg-amber-500/10",
    badgeText: "Unlocked",
    cursor: "cursor-pointer",
    glowClass: "",
  },
  LOCKED: {
    ring: "ring-border/40",
    bg: "bg-secondary/40",
    border: "border-border/40",
    dot: "bg-muted-foreground/60",
    icon: <Lock className="w-4 h-4 text-muted-foreground/60" />,
    badge: "text-muted-foreground bg-secondary",
    badgeText: "Locked",
    cursor: "cursor-not-allowed",
    glowClass: "",
  },
} as const;

const DIFFICULTY_COLORS = {
  BEGINNER: "text-emerald-600 dark:text-emerald-400",
  INTERMEDIATE: "text-amber-600 dark:text-amber-400",
  ADVANCED: "text-rose-600 dark:text-rose-400",
} as const;

export function RoadmapNodeCard({ node, index }: RoadmapNodeCardProps) {
  const config = STATE_CONFIG[node.state];
  const isClickable = node.state !== "LOCKED";

  const cardContent = (
    <motion.div
      initial={{ opacity: 0, x: -20 }}
      animate={{ opacity: 1, x: 0 }}
      transition={{ delay: index * 0.06, duration: 0.4 }}
      whileHover={isClickable ? { scale: 1.01, x: 4 } : {}}
      className={`
        relative flex items-center gap-4 p-4 rounded-xl border ring-1
        transition-all duration-200 group
        ${config.bg} ${config.border} ${config.ring} ${config.glowClass} ${config.cursor}
      `}
    >
      {/* CURRENT animated pulse ring */}
      {node.state === "CURRENT" && (
        <motion.div
          className="absolute inset-0 rounded-xl ring-2 ring-primary/30"
          animate={{ opacity: [0.3, 0.8, 0.3] }}
          transition={{ repeat: Infinity, duration: 2, ease: "easeInOut" }}
        />
      )}

      {/* Step indicator */}
      <div className="flex-shrink-0 relative">
        <div
          className={`
            flex items-center justify-center w-10 h-10 rounded-full border-2
            ${config.border} ${config.bg}
          `}
        >
          {config.icon}
        </div>
        {/* Status dot */}
        <div
          className={`absolute -top-0.5 -right-0.5 w-3 h-3 rounded-full border-2 border-card ${config.dot}`}
        />
      </div>

      {/* Content */}
      <div className="flex-1 min-w-0">
        <div className="flex items-center gap-2 mb-0.5 flex-wrap">
          <span className="text-xs text-muted-foreground font-mono">
            #{node.displayOrder}
          </span>
          <span
            className={`text-xs font-medium px-2 py-0.5 rounded-full ${config.badge}`}
          >
            {config.badgeText}
          </span>
          <span
            className={`text-xs font-medium ${DIFFICULTY_COLORS[node.difficulty]}`}
          >
            {node.difficulty.charAt(0) + node.difficulty.slice(1).toLowerCase()}
          </span>
        </div>

        <h3
          className={`font-semibold text-sm leading-snug mb-1 transition-colors ${
            node.state === "LOCKED" ? "text-muted-foreground/60" : "text-foreground"
          } ${isClickable ? "group-hover:text-primary" : ""}`}
        >
          {node.nodeTitle || node.lessonTitle}
        </h3>

        {node.nodeDescription && node.state !== "LOCKED" && (
          <p className="text-xs text-muted-foreground line-clamp-1 mb-1.5">
            {node.nodeDescription}
          </p>
        )}

        <div className="flex items-center gap-3 text-xs text-muted-foreground">
          <span className="flex items-center gap-1">
            <Clock className="w-3 h-3" />
            {node.estimatedCompletionTime} min
          </span>
          <span className="flex items-center gap-1">
            <BookOpen className="w-3 h-3" />
            {node.categoryName}
          </span>
        </div>
      </div>

      {/* Arrow */}
      {isClickable && (
        <ChevronRight
          className="flex-shrink-0 w-4 h-4 text-muted-foreground/60 group-hover:text-primary group-hover:translate-x-1 transition-all"
        />
      )}
    </motion.div>
  );

  if (isClickable) {
    return (
      <Link
        href={`/learn/${node.categorySlug}/${node.lessonSlug}`}
        id={`roadmap-node-${node.lessonSlug}`}
        className="block"
      >
        {cardContent}
      </Link>
    );
  }

  return <div id={`roadmap-node-${node.lessonSlug}`}>{cardContent}</div>;
}
