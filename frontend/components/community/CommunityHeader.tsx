"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import { Users, MessageSquare, TrendingUp, Plus } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";

export default function CommunityHeader() {
  const { isAuthenticated } = useAuth();
  const loginHref = useLoginHref();

  return (
    <div className="relative overflow-hidden rounded-2xl border border-border bg-card p-6 sm:p-8">
      <div className="relative flex flex-col md:flex-row items-start md:items-center justify-between gap-6">
        <div>
          <div className="flex items-center gap-2 mb-3">
            <div className="flex h-8 w-8 items-center justify-center rounded-xl bg-secondary border border-border text-positive">
              <Users size={16} />
            </div>
            <span className="text-xs font-semibold text-positive">
              Finance Community
            </span>
          </div>

          <motion.h1
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            className="text-2xl sm:text-3xl lg:text-4xl font-semibold text-foreground leading-tight"
          >
            Ask.{" "}
            <span className="text-primary">Learn.</span>{" "}
            Discuss.
          </motion.h1>
          <motion.p
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: 0.1 }}
            className="mt-2 text-muted-foreground text-xs sm:text-sm max-w-xl leading-relaxed"
          >
            Connect with FinVerse learners to ask questions, share insights,
            and help each other master personal finance.
          </motion.p>
        </div>

        <motion.div
          initial={{ opacity: 0, scale: 0.95 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ delay: 0.15 }}
          className="flex items-center gap-3 shrink-0"
        >
          {isAuthenticated ? (
            <Link
              href="/community/create"
              className="pressable flex items-center gap-2 rounded-xl bg-primary hover:bg-primary-hover px-4 py-2.5 text-xs sm:text-sm font-semibold text-primary-foreground transition-all"
            >
              <Plus size={16} />
              <span>Ask a Question</span>
            </Link>
          ) : (
            <Link
              href={loginHref}
              className="pressable flex items-center gap-2 rounded-xl bg-primary hover:bg-primary-hover px-4 py-2.5 text-xs sm:text-sm font-semibold text-primary-foreground transition-all"
            >
              <span>Sign in to participate</span>
            </Link>
          )}
        </motion.div>
      </div>

      {/* Stats Row */}
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.2 }}
        className="mt-6 pt-5 border-t border-border/60 flex flex-wrap items-center gap-6 text-xs text-muted-foreground"
      >
        <span className="flex items-center gap-1.5">
          <MessageSquare size={14} className="text-positive" />
          <span>Finance discussions</span>
        </span>
        <span className="flex items-center gap-1.5">
          <TrendingUp size={14} className="text-primary" />
          <span>Earn XP by helping others</span>
        </span>
        <span className="flex items-center gap-1.5">
          <Users size={14} className="text-info" />
          <span>Connect lessons to discussions</span>
        </span>
      </motion.div>
    </div>
  );
}
