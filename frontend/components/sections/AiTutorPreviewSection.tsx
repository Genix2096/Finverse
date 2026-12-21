"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import { Bot, Send, Sparkles, ChevronRight, User } from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { Button } from "@/components/ui/Button";

const demoMessages = [
  {
    role: "user" as const,
    content: "What is the difference between ELSS and PPF for tax saving?",
  },
  {
    role: "assistant" as const,
    content:
      "Great question! Both ELSS and PPF fall under Section 80C (up to ₹1.5L deduction), but they differ significantly:\n\n**ELSS (Equity Linked Savings Scheme)**\n• Lock-in: 3 years (shortest among 80C options)\n• Returns: Market-linked (~12–15% historically)\n• Taxability: LTCG tax at 10% above ₹1L gains\n\n**PPF (Public Provident Fund)**\n• Lock-in: 15 years\n• Returns: Fixed (~7.1% p.a., government-set)\n• Taxability: Completely tax-free (EEE status)\n\nIf you can tolerate market risk and have a 5+ year horizon, ELSS is typically better for wealth creation. If you want guaranteed, tax-free returns with safety, PPF is ideal.",
  },
  {
    role: "user" as const,
    content: "Which one should I choose as a 28-year-old?",
  },
];

const suggestedQuestions = [
  "How do I start investing with ₹5,000/month?",
  "What is compound interest?",
  "Explain SIP vs lump sum investing",
  "How to build an emergency fund?",
];

export function AiTutorPreviewSection() {
  return (
    <SectionWrapper id="ai-tutor" className="bg-background">
      <div className="grid grid-cols-1 gap-12 lg:grid-cols-2 lg:gap-16 items-center">
        {/* Left — Copy */}
        <motion.div
          initial={{ opacity: 0, x: -30 }}
          whileInView={{ opacity: 1, x: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, ease: "easeOut" }}
        >
          <div className="mb-4 inline-flex items-center gap-2 rounded-full border border-violet-500/30 bg-violet-500/10 px-4 py-1.5">
            <Sparkles size={14} className="text-violet-700 dark:text-violet-400" />
            <span className="text-xs font-semibold uppercase tracking-widest text-violet-700 dark:text-violet-400">
              AI Powered
            </span>
          </div>

          <h2 className="mt-3 text-3xl font-bold tracking-tight text-foreground sm:text-4xl lg:text-5xl">
            Your personal{" "}
            <span className="gradient-text">AI Finance Tutor</span>
          </h2>

          <p className="mt-5 text-base leading-relaxed text-muted-foreground md:text-lg">
            Ask anything about personal finance and get instant, accurate, and
            jargon-free explanations. Available 24/7, powered by advanced AI.
          </p>

          <ul className="mt-8 flex flex-col gap-3">
            {[
              "Answers 500+ finance topics instantly",
              "Personalized advice based on your profile",
              "Explains complex terms in simple language",
              "Cites sources and calculations transparently",
            ].map((point) => (
              <li key={point} className="flex items-center gap-3 text-sm text-muted-foreground">
                <span className="flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-violet-500/15 text-violet-700 dark:text-violet-400">
                  <Sparkles size={10} />
                </span>
                {point}
              </li>
            ))}
          </ul>

          <div className="mt-10">
            <Link href="/ai-tutor">
              <Button
                variant="outline"
                size="lg"
                rightIcon={<ChevronRight size={16} />}
                className="border-violet-500/40 text-violet-700 dark:text-violet-400 hover:bg-violet-500/10"
              >
                Try AI Tutor Free
              </Button>
            </Link>
          </div>
        </motion.div>

        {/* Right — Chat UI Mockup */}
        <motion.div
          initial={{ opacity: 0, x: 30 }}
          whileInView={{ opacity: 1, x: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, delay: 0.15, ease: "easeOut" }}
          className="relative"
        >
          {/* Glow */}
          <div className="pointer-events-none absolute -inset-4 rounded-3xl bg-[radial-gradient(ellipse_60%_50%_at_50%_50%,rgba(139,92,246,0.12)_0%,transparent_70%)]" />

          <div className="relative rounded-2xl border border-border bg-card shadow-lg dark:border-[rgba(139,92,246,0.2)] dark:bg-[#0D0D0D] dark:shadow-[0_8px_48px_rgba(0,0,0,0.6)] overflow-hidden">
            {/* Chat Header */}
            <div className="flex items-center gap-3 border-b border-border bg-violet-500/5 px-5 py-4">
              <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-violet-500/15 border border-violet-500/30">
                <Bot size={18} className="text-violet-700 dark:text-violet-400" />
              </div>
              <div>
                <p className="text-sm font-semibold text-foreground">FinVerseAI</p>
                <div className="flex items-center gap-1.5">
                  <span className="h-1.5 w-1.5 rounded-full bg-emerald-500 animate-pulse" />
                  <span className="text-xs text-muted-foreground">Online · AI Assistant</span>
                </div>
              </div>
            </div>

            {/* Messages */}
            <div
              role="region"
              aria-label="Example conversation"
              tabIndex={0}
              className="flex flex-col gap-4 p-5 max-h-80 overflow-y-auto focus-visible:-outline-offset-2"
            >
              {demoMessages.map((msg, idx) => (
                <motion.div
                  key={idx}
                  initial={{ opacity: 0, y: 10 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: idx * 0.12, duration: 0.4 }}
                  className={`flex gap-3 ${msg.role === "user" ? "flex-row-reverse" : ""}`}
                >
                  {/* Avatar */}
                  <div
                    className={`flex h-7 w-7 shrink-0 items-center justify-center rounded-full ${
                      msg.role === "assistant"
                        ? "bg-violet-500/15 border border-violet-500/30"
                        : "bg-primary/15 border border-primary/30"
                    }`}
                  >
                    {msg.role === "assistant" ? (
                      <Bot size={13} className="text-violet-700 dark:text-violet-400" />
                    ) : (
                      <User size={13} className="text-primary" />
                    )}
                  </div>

                  {/* Bubble */}
                  <div
                    className={`max-w-[80%] rounded-2xl px-4 py-3 text-xs leading-relaxed ${
                      msg.role === "user"
                        ? "bg-primary/10 text-foreground border border-primary/20 rounded-tr-sm"
                        : "bg-secondary text-foreground border border-border rounded-tl-sm dark:bg-white/[0.04] dark:border-white/[0.06]"
                    }`}
                  >
                    {msg.content.split("\n").map((line, i) => (
                      <span key={i}>
                        {line.startsWith("**") ? (
                          <strong className="text-foreground font-semibold">
                            {line.replace(/\*\*/g, "")}
                          </strong>
                        ) : (
                          line
                        )}
                        {i < msg.content.split("\n").length - 1 && <br />}
                      </span>
                    ))}
                  </div>
                </motion.div>
              ))}

              {/* Typing Indicator */}
              <div className="flex gap-3">
                <div className="flex h-7 w-7 items-center justify-center rounded-full bg-violet-500/15 border border-violet-500/30">
                  <Bot size={13} className="text-violet-700 dark:text-violet-400" />
                </div>
                <div className="flex items-center gap-1.5 rounded-2xl bg-secondary border border-border px-4 py-3 dark:bg-white/[0.04] dark:border-white/[0.06]">
                  {[0, 0.2, 0.4].map((delay, i) => (
                    <span
                      key={i}
                      className="h-1.5 w-1.5 rounded-full bg-muted-foreground animate-bounce"
                      style={{ animationDelay: `${delay}s` }}
                    />
                  ))}
                </div>
              </div>
            </div>

            {/* Suggested Questions */}
            <div className="border-t border-border px-4 py-3">
              <p className="mb-2 text-[10px] font-medium uppercase tracking-widest text-muted-foreground">
                Suggested
              </p>
              <div className="flex flex-wrap gap-2">
                {suggestedQuestions.slice(0, 2).map((q) => (
                  <button
                    key={q}
                    className="rounded-lg border border-violet-500/20 bg-violet-500/10 px-3 py-1.5 text-[11px] text-violet-700 dark:text-violet-300 hover:bg-violet-500/20 transition-colors"
                  >
                    {q}
                  </button>
                ))}
              </div>
            </div>

            {/* Input */}
            <div className="border-t border-border p-4">
              <div className="flex items-center gap-3 rounded-xl border border-border bg-secondary/50 px-4 py-3">
                <input
                  className="flex-1 bg-transparent text-sm text-foreground placeholder:text-muted-foreground outline-none"
                  placeholder="Ask anything about finance..."
                  readOnly
                />
                <button aria-label="Send message" className="flex h-7 w-7 items-center justify-center rounded-lg bg-[#FF6B35] text-primary-foreground hover:bg-[#E55A24] transition-colors shrink-0">
                  <Send size={13} />
                </button>
              </div>
            </div>
          </div>
        </motion.div>
      </div>
    </SectionWrapper>
  );
}
