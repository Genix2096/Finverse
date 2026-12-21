"use client";

import { motion } from "framer-motion";
import { CheckCircle2, XCircle, Clock, TrendingUp } from "lucide-react";
import type { AgentHistory } from "@/types/agent";
import { RECOMMENDATION_TYPE_META } from "@/types/agent";
import { formatDistanceToNow } from "date-fns";

interface Props {
  history: AgentHistory[];
}

const STATUS_CONFIG: Record<
  string,
  { icon: React.ReactNode; color: string; label: string }
> = {
  COMPLETED:  { icon: <CheckCircle2 className="w-4 h-4" />, color: "text-positive",   label: "Completed" },
  ACCEPTED:   { icon: <TrendingUp   className="w-4 h-4" />, color: "text-sky-800 dark:text-sky-400",   label: "In Progress" },
  DISMISSED:  { icon: <XCircle      className="w-4 h-4" />, color: "text-text-muted", label: "Dismissed" },
  EXPIRED:    { icon: <Clock        className="w-4 h-4" />, color: "text-text-muted", label: "Expired" },
};

export default function AgentHistory({ history }: Props) {
  if (history.length === 0) {
    return (
      <div className="rounded-2xl border border-border bg-card p-6 text-center text-muted-foreground text-xs">
        No recommendation history yet. Complete some actions to see them here!
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-border bg-card overflow-hidden shadow-sm">
      <div className="px-5 pt-5 pb-4 border-b border-border">
        <h2 className="text-base sm:text-lg font-bold text-foreground">Recent History</h2>
        <p className="text-xs text-muted-foreground mt-0.5">Your last {history.length} recommendation outcomes</p>
      </div>

      <div className="divide-y divide-border">
        {history.map((item, idx) => {
          const meta = RECOMMENDATION_TYPE_META[item.recommendationType] ?? {
            label: item.recommendationType,
            icon: "🤖",
            color: "text-muted-foreground",
          };
          const statusCfg = STATUS_CONFIG[item.status] ?? {
            icon: <Clock className="w-4 h-4" />,
            color: "text-text-muted",
            label: item.status,
          };

          let timeAgo = "";
          try {
            timeAgo = formatDistanceToNow(new Date(item.actedAt ?? item.createdAt), {
              addSuffix: true,
            });
          } catch {
            timeAgo = "recently";
          }

          return (
            <motion.div
              key={item.id}
              initial={{ opacity: 0, x: -6 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: idx * 0.03 }}
              className="flex items-center gap-3.5 px-5 py-3.5 hover:bg-secondary/50 transition-colors"
            >
              <span className="text-xl shrink-0">{meta.icon}</span>
              <div className="flex-1 min-w-0">
                <p className="text-xs sm:text-sm font-semibold text-foreground truncate">{item.title}</p>
                <p className="text-xs text-muted-foreground mt-0.5">{meta.label} · {timeAgo}</p>
              </div>
              <div className={`flex items-center gap-1.5 text-xs font-semibold ${statusCfg.color} shrink-0`}>
                {statusCfg.icon}
                <span className="hidden sm:inline">{statusCfg.label}</span>
              </div>
            </motion.div>
          );
        })}
      </div>
    </div>
  );
}
