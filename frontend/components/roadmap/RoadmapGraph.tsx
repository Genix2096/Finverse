"use client";

import { useRef } from "react";
import { motion, useInView } from "framer-motion";
import { RoadmapNodeCard } from "./RoadmapNode";
import type { RoadmapNode } from "@/types/roadmap";

interface RoadmapGraphProps {
  nodes: RoadmapNode[];
}

export function RoadmapGraph({ nodes }: RoadmapGraphProps) {
  const ref = useRef<HTMLDivElement>(null);
  const isInView = useInView(ref, { once: true, margin: "-50px" });

  return (
    <div ref={ref} className="relative">
      {nodes.map((node, i) => (
        <div key={node.id} className="relative">
          {/* Animated connector line between nodes */}
          {i > 0 && (
            <div className="flex justify-center">
              <div className="relative w-px h-6 overflow-hidden">
                <motion.div
                  className="absolute inset-0"
                  initial={{ scaleY: 0, originY: 0 }}
                  animate={isInView ? { scaleY: 1 } : {}}
                  transition={{
                    delay: i * 0.06 + 0.3,
                    duration: 0.4,
                    ease: "easeOut",
                  }}
                >
                  {/* Coloured up to the point the learner has reached */}
                  <div
                    className={`w-full h-full ${
                      nodes[i - 1].state === "COMPLETED"
                        ? "bg-positive/60"
                        : nodes[i - 1].state === "CURRENT"
                        ? "bg-primary/60"
                        : "bg-border"
                    }`}
                  />
                </motion.div>
                {/* Travelling dot for CURRENT node */}
                {nodes[i - 1].state === "CURRENT" && (
                  <motion.div
                    className="absolute left-1/2 -translate-x-1/2 w-1.5 h-1.5 rounded-full bg-primary"
                    animate={{ y: ["0%", "100%", "0%"] }}
                    transition={{ repeat: Infinity, duration: 1.8, ease: "linear" }}
                  />
                )}
              </div>
            </div>
          )}

          <RoadmapNodeCard node={node} index={i} />
        </div>
      ))}

      {/* End marker */}
      {nodes.length > 0 && (
        <motion.div
          initial={{ opacity: 0, scale: 0.8 }}
          animate={isInView ? { opacity: 1, scale: 1 } : {}}
          transition={{ delay: nodes.length * 0.06 + 0.2 }}
          className="flex justify-center mt-4"
        >
          <div className="flex items-center gap-2 px-4 py-2 rounded-full bg-secondary border border-border">
            <div className="w-2 h-2 rounded-full bg-muted-foreground/30" />
            <span className="text-xs text-muted-foreground">End of Path</span>
          </div>
        </motion.div>
      )}
    </div>
  );
}
