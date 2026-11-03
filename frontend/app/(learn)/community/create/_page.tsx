"use client";

import { useEffect } from "react";
import { useRouter } from "next/navigation";
import { motion } from "framer-motion";
import CreatePostForm from "@/components/community/CreatePostForm";
import { useAuth } from "@/context/AuthContext";
import { PenLine } from "lucide-react";

export default function CreatePostPage() {
  const { isAuthenticated, isLoading } = useAuth();
  const router = useRouter();

  useEffect(() => {
    if (!isLoading && !isAuthenticated) {
      router.replace("/login?redirect=/community/create");
    }
  }, [isAuthenticated, isLoading, router]);

  if (isLoading || !isAuthenticated) return null;

  return (
    <div className="w-full max-w-3xl mx-auto px-4 md:px-8 py-6">
      {/* Header */}
      <motion.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        className="mb-8"
      >
        <div className="flex items-center gap-3 mb-2">
          <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-primary/10 border border-primary/20">
            <PenLine size={18} className="text-primary" />
          </div>
          <h1 className="text-2xl font-bold text-foreground">Ask a Question</h1>
        </div>
        <p className="text-sm text-muted-foreground ml-12">
          Share your finance question with the FinVerse community. Earn{" "}
          <span className="text-primary font-medium">+10 XP</span> for every discussion you start.
        </p>
      </motion.div>

      {/* Tips */}
      <motion.div
        initial={{ opacity: 0, y: 8 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.1 }}
        className="mb-6 rounded-xl border border-indigo-500/20 bg-indigo-500/5 p-4"
      >
        <p className="text-xs font-semibold text-indigo-600 dark:text-indigo-400 mb-2 uppercase tracking-wide">Tips for a great question</p>
        <ul className="text-xs text-muted-foreground space-y-1">
          <li>• Be specific — explain your situation clearly</li>
          <li>• Link a related lesson if your question came from learning</li>
          <li>• Choose the most relevant category</li>
          <li>• Avoid duplicate questions — search first!</li>
        </ul>
      </motion.div>

      {/* Form */}
      <motion.div
        initial={{ opacity: 0, y: 8 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.15 }}
        className="rounded-2xl border border-white/8 bg-white/3 p-6"
      >
        <CreatePostForm />
      </motion.div>
    </div>
  );
}
