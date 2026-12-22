"use client";

import { motion } from "framer-motion";
import { Bot, Zap } from "lucide-react";

interface Props {
  onRun: () => void;
  isRunning: boolean;
}

export default function AgentEmptyState({ onRun, isRunning }: Props) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      className="rounded-2xl border border-border bg-card p-8 sm:p-10 flex flex-col items-center justify-center text-center shadow-sm"
    >
      <div className="relative mb-4">
        <div className="w-14 h-14 rounded-2xl bg-secondary border border-border flex items-center justify-center text-positive">
          <Bot className="w-7 h-7" />
        </div>
        <span className="absolute -top-1 -right-1 flex h-3 w-3">
          <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-positive opacity-75" />
          <span className="relative inline-flex rounded-full h-3 w-3 bg-positive" />
        </span>
      </div>

      <h2 className="text-xl sm:text-2xl font-bold text-foreground tracking-tight mb-2">
        Autonomous Finance Intelligence Ready
      </h2>
      <p className="text-xs sm:text-sm text-muted-foreground max-w-md mb-6 leading-relaxed">
        The agent evaluates your knowledge profile, quiz accuracy, and roadmap momentum to score and rank tailored learning actions.
      </p>

      <button
        onClick={onRun}
        disabled={isRunning}
        className="flex items-center gap-2 px-5 py-2.5 rounded-xl font-semibold text-xs sm:text-sm text-primary-foreground
          bg-primary hover:bg-primary/90 disabled:opacity-60 disabled:cursor-not-allowed
          transition-all shadow-sm cursor-pointer"
      >
        <Zap className={`w-4 h-4 ${isRunning ? "animate-spin" : ""}`} />
        <span>{isRunning ? "Running Analysis Pipeline…" : "Run Agent Now"}</span>
      </button>

      <p className="mt-4 text-xs font-mono text-muted-foreground">
        Deterministic scoring pipeline · Curated curriculum targets
      </p>
    </motion.div>
  );
}
