"use client";

import { motion } from "framer-motion";
import { MessageSquare, Users, CheckCircle2 } from "lucide-react";
import type { CommunityStats } from "@/types/community";
import { formatNumber } from "@/lib/utils";

interface CommunityStatsBarProps {
  stats: CommunityStats;
}

const items = [
  { one: "Discussion", many: "Discussions", key: "totalPosts",   icon: MessageSquare },
  { one: "Member",     many: "Members",     key: "totalMembers", icon: Users },
  { one: "Solved",     many: "Solved",      key: "solvedPosts",  icon: CheckCircle2 },
] as const;

export default function CommunityStatsBar({ stats }: CommunityStatsBarProps) {
  return (
    <div className="grid grid-cols-3 gap-3">
      {items.map(({ one, many, key, icon: Icon }, i) => (
        <motion.div
          key={key}
          initial={{ opacity: 0, y: 8 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: i * 0.08 }}
          className="flex flex-col items-center gap-1 rounded-xl border border-border bg-card p-4"
        >
          <div
            className="flex h-8 w-8 items-center justify-center rounded-lg mb-1 bg-primary-tint text-primary-tint-foreground"
          >
            <Icon size={16} />
          </div>
          <p className="text-lg font-mono font-medium text-foreground">{formatNumber(stats[key])}</p>
          <p className="text-xs text-muted-foreground">{stats[key] === 1 ? one : many}</p>
        </motion.div>
      ))}
    </div>
  );
}
