"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Sparkles, ChevronDown, AlertCircle } from "lucide-react";
import { newsApi } from "@/lib/news-api";
import { useAuth } from "@/context/AuthContext";
import { useRouter } from "next/navigation";
import type { NewsAnalysis } from "@/types/news";

interface AiNewsAnalysisProps {
  slug: string;
}

export function AiNewsAnalysis({ slug }: AiNewsAnalysisProps) {
  const [analysis, setAnalysis] = useState<NewsAnalysis | null>(null);
  const [loading,  setLoading]  = useState(false);
  const [error,    setError]    = useState<string | null>(null);
  const [open,     setOpen]     = useState(false);
  const { isAuthenticated }     = useAuth();
  const router                  = useRouter();

  const handleAnalyze = async () => {
    if (!isAuthenticated) {
      router.push("/login");
      return;
    }
    if (analysis) {
      setOpen((o) => !o);
      return;
    }
    setLoading(true);
    setError(null);
    try {
      const res = await newsApi.analyze(slug);
      setAnalysis(res.data);
      setOpen(true);
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "AI analysis unavailable";
      setError(msg);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="rounded-2xl bg-card border border-violet-500/20 overflow-hidden shadow-sm">
      {/* Header button */}
      <button
        onClick={handleAnalyze}
        disabled={loading}
        aria-expanded={open}
        className="w-full flex items-center justify-between gap-3 p-4
                   hover:bg-accent/40 transition-colors group cursor-pointer"
      >
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-xl bg-violet-500/15 flex items-center
                          justify-center shrink-0">
            <Sparkles className="w-4 h-4 text-violet-400" />
          </div>
          <div className="text-left">
            <p className="text-sm font-bold text-foreground">AI News Analysis</p>
            <p className="text-xs text-muted-foreground">
              {isAuthenticated
                ? analysis
                  ? "Educational breakdown from FinVerse AI"
                  : "Get an educational breakdown from FinVerse AI"
                : "Sign in to unlock AI analysis"}
            </p>
          </div>
        </div>
        <div className="flex items-center gap-2 shrink-0">
          {loading && (
            <div className="w-4 h-4 border-2 border-violet-400/30 border-t-violet-400
                            rounded-full animate-spin" />
          )}
          {analysis && (
            <ChevronDown
              className={`w-4 h-4 text-muted-foreground transition-transform ${open ? "rotate-180" : ""}`}
            />
          )}
          {!analysis && !loading && (
            <span className="text-xs font-semibold text-violet-500 dark:text-violet-400 bg-violet-500/10
                             px-2 py-1 rounded-lg border border-violet-500/20">
              {isAuthenticated ? "Analyze →" : "Sign in"}
            </span>
          )}
        </div>
      </button>

      {/* Error */}
      {error && (
        <div className="px-4 pb-4">
          <div className="flex items-center gap-2 p-3 rounded-xl bg-red-500/10
                          border border-red-500/20">
            <AlertCircle className="w-4 h-4 text-red-400 shrink-0" />
            <p className="text-sm text-red-500 dark:text-red-300">{error}</p>
          </div>
        </div>
      )}

      {/* Analysis content */}
      <AnimatePresence>
        {open && analysis && (
          <motion.div
            key="analysis"
            initial={{ height: 0, opacity: 0 }}
            animate={{ height: "auto", opacity: 1 }}
            exit={{ height: 0, opacity: 0 }}
            transition={{ duration: 0.35 }}
            className="overflow-hidden"
          >
            <div className="px-4 pb-4 border-t border-border">
              {/* Disclaimer */}
              <div className="flex items-start gap-2 p-3 rounded-xl bg-amber-500/10
                              border border-amber-500/20 mt-4 mb-4">
                <span className="text-amber-500 text-sm shrink-0">⚠️</span>
                <p className="text-xs text-amber-700 dark:text-amber-300/80">
                  This is an educational analysis only — NOT financial advice.
                  Do not make investment decisions based on this content.
                  Always consult a qualified financial advisor.
                </p>
              </div>

              {/* Raw analysis as markdown-like text */}
              <div className="prose dark:prose-invert prose-sm max-w-none">
                <pre className="whitespace-pre-wrap font-sans text-sm text-foreground
                                leading-relaxed bg-transparent border-0 p-0">
                  {analysis.rawAnalysis}
                </pre>
              </div>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
