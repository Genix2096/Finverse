"use client";

import { motion } from "framer-motion";
import { MessageSquare, Users, CheckCircle2, TrendingUp } from "lucide-react";
import type { CommunityStats } from "@/types/community";
import { formatNumber } from "@/lib/utils";

interface CommunityStatsBarProps {
  stats: CommunityStats;
}

const items = [
  { label: "Discussions",   key: "totalPosts",   icon: MessageSquare, color: "#FF6B35" },
  { label: "Members",       key: "totalMembers", icon: Users,         color: "#6366F1" },
  { label: "Solved",        key: "solvedPosts",  icon: CheckCircle2,  color: "#10B981" },
] as const;

export default function CommunityStatsBar({ stats }: CommunityStatsBarProps) {
  return (
    <div className="grid grid-cols-3 gap-3">
      {items.map(({ label, key, icon: Icon, color }, i) => (
        <motion.div
          key={key}
          initial={{ opacity: 0, y: 8 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: i * 0.08 }}
          className="flex flex-col items-center gap-1 rounded-xl border border-border bg-card p-4"
        >
          <div
            className="flex h-8 w-8 items-center justify-center rounded-lg mb-1"
            style={{ backgroundColor: color + "18", border: `1px solid ${color}25` }}
          >
            <Icon size={16} style={{ color }} />
          </div>
          <p className="text-lg font-bold text-foreground">{formatNumber(stats[key])}</p>
          <p className="text-[11px] text-muted-foreground">{label}</p>
        </motion.div>
      ))}
    </div>
  );
}
