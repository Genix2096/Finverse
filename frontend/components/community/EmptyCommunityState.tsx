"use client";

import Link from "next/link";
import { motion } from "framer-motion";
import { MessageSquare, Plus } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";

interface EmptyCommunityStateProps {
  message?: string;
}

export default function EmptyCommunityState({
  message = "No discussions found. Be the first to start one!",
}: EmptyCommunityStateProps) {
  const { isAuthenticated } = useAuth();
  const loginHref = useLoginHref();

  return (
    <motion.div
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      className="flex flex-col items-center justify-center py-20 text-center"
    >
      <div className="flex h-16 w-16 items-center justify-center rounded-2xl border border-border bg-card mb-4">
        <MessageSquare size={28} className="text-muted-foreground" />
      </div>
      <h3 className="text-lg font-semibold text-foreground mb-2">Nothing here yet</h3>
      <p className="text-sm text-muted-foreground max-w-xs mb-6">{message}</p>
      {isAuthenticated ? (
        <Link
          href="/community/create"
          className="pressable flex items-center gap-2 rounded-xl bg-primary hover:bg-primary-hover px-4 py-2.5 text-sm font-semibold text-primary-foreground transition-all"
        >
          <Plus size={16} />
          Ask a Question
        </Link>
      ) : (
        <Link
          href={loginHref}
          className="pressable rounded-xl border border-primary/40 px-4 py-2.5 text-sm font-medium text-primary hover:bg-primary/10 transition-all"
        >
          Sign in to participate
        </Link>
      )}
    </motion.div>
  );
}
