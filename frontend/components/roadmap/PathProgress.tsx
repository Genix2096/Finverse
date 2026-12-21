"use client";

import { motion } from "framer-motion";
import { readableColor } from "@/lib/utils";

interface PathProgressProps {
  progressPercentage: number;
  completedNodes: number;
  totalNodes: number;
  pathTitle: string;
  pathColor?: string;
}

export function PathProgress({
  progressPercentage,
  completedNodes,
  totalNodes,
  pathTitle,
  pathColor = "#FF6B35",
}: PathProgressProps) {
  return (
    <motion.div
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      className="space-y-2"
    >
      {/* Label row */}
      <div className="flex items-center justify-between text-xs">
        <span className="text-muted-foreground truncate max-w-[60%]">{pathTitle}</span>
        <span className="font-bold" style={{ color: readableColor(pathColor) }}>
          {progressPercentage}%
        </span>
      </div>

      {/* Bar */}
      <div className="h-2 bg-secondary rounded-full overflow-hidden">
        <motion.div
          className="h-full rounded-full"
          style={{ backgroundColor: pathColor }}
          initial={{ width: 0 }}
          animate={{ width: `${progressPercentage}%` }}
          transition={{ duration: 1, ease: "easeOut" }}
        />
      </div>

      {/* Nodes */}
      <p className="text-xs text-muted-foreground">
        {completedNodes} / {totalNodes} lessons completed
      </p>
    </motion.div>
  );
}
