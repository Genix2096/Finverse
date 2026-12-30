"use client";

import { useState, useRef, useEffect, useCallback } from "react";
import { motion, AnimatePresence } from "framer-motion";
import Link from "next/link";
import { Bot, Sparkles, LogIn, RotateCcw, Info } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { useLoginHref } from "@/lib/login-redirect";
import { sendMessage } from "@/lib/ai-tutor-api";
import { ChatBubble, TypingIndicator } from "@/components/ai-tutor/ChatBubble";
import { ChatInput } from "@/components/ai-tutor/ChatInput";
import type { ChatMessage } from "@/types/ai-tutor";
import { ApiError } from "@/lib/api";

// ─── Suggested Prompts ──────────────────────────────────────────
const SUGGESTED_PROMPTS = [
  "What's the difference between SIP and lump sum investing?",
  "How much should I keep in my emergency fund?",
  "Explain 80C tax deductions in simple terms",
  "What is ELSS and how is it different from PPF?",
  "How do I start investing in index funds?",
  "What is compound interest and how does it work?",
];

// ─── Welcome Message ─────────────────────────────────────────────
const WELCOME: ChatMessage = {
  id: "welcome",
  role: "assistant",
  content:
    "👋 Hi! I'm **FinVerse AI**, your personal finance tutor.\n\n" +
    "Ask me anything about budgeting, investing, tax planning, SIPs, insurance, or any other financial topic — especially in the Indian context.\n\n" +
    "_Tip: Press **Enter** to send, **Shift+Enter** for a new line._",
  timestamp: new Date(),
};

function nanoid() {
  return Math.random().toString(36).slice(2, 10);
}

export default function AiTutorPage() {
  const { user } = useAuth();
  const loginHref = useLoginHref();
  const isAuthenticated = !!user;

  const [messages, setMessages] = useState<ChatMessage[]>([WELCOME]);
  const [input, setInput] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const bottomRef = useRef<HTMLDivElement>(null);
  const chatRef = useRef<HTMLDivElement>(null);

  // Scroll to bottom whenever messages change
  useEffect(() => {
    bottomRef.current?.scrollIntoView({ behavior: "smooth" });
  }, [messages, isLoading]);

  const handleSend = useCallback(async () => {
    const text = input.trim();
    if (!text || isLoading || !isAuthenticated) return;

    setError(null);
    setInput("");

    const userMsg: ChatMessage = {
      id: nanoid(),
      role: "user",
      content: text,
      timestamp: new Date(),
    };

    setMessages((prev) => [...prev, userMsg]);
    setIsLoading(true);

    try {
      const history = messages
        .filter((m) => m.id !== "welcome")
        .map((m) => ({ id: m.id, role: m.role, content: m.content, timestamp: m.timestamp }));

      const response = await sendMessage(text, [...history, userMsg]);

      const assistantMsg: ChatMessage = {
        id: nanoid(),
        role: "assistant",
        content: response.reply,
        timestamp: new Date(),
      };

      setMessages((prev) => [...prev, assistantMsg]);
    } catch (err) {
      const msg =
        err instanceof ApiError
          ? err.message
          : "Something went wrong. Please try again.";
      setError(msg);
    } finally {
      setIsLoading(false);
    }
  }, [input, isLoading, isAuthenticated, messages]);

  const handleReset = () => {
    setMessages([WELCOME]);
    setError(null);
    setInput("");
  };

  const handlePromptClick = (prompt: string) => {
    setInput(prompt);
  };

  return (
    <div className="relative flex flex-col h-[calc(100dvh-9.5rem)] min-h-96 max-w-4xl mx-auto w-full">
      <div className="relative flex flex-col h-full w-full">
        {/* ── Header ──────────────────────────────────────────────── */}
        <motion.header
          initial={{ opacity: 0, y: -8 }}
          animate={{ opacity: 1, y: 0 }}
          className="flex items-center justify-between pb-4 border-b border-border flex-shrink-0"
        >
          <div className="flex items-center gap-3">
            <div className="flex items-center justify-center w-10 h-10 rounded-xl bg-secondary border border-border text-positive">
              <Bot className="w-5 h-5" />
            </div>
            <div>
              <h1 className="text-xl font-semibold text-foreground leading-tight">AI Finance Tutor</h1>
              <p className="text-xs text-muted-foreground">Financial intelligence · Indian tax &amp; market context</p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            {messages.length > 1 && (
              <button
                id="ai-tutor-reset-btn"
                onClick={handleReset}
                className="flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-card hover:bg-secondary border border-border text-muted-foreground hover:text-foreground text-xs font-semibold transition-all cursor-pointer"
              >
                <RotateCcw className="w-3.5 h-3.5" />
                <span>New Chat</span>
              </button>
            )}
          </div>
        </motion.header>

        {/* ── Auth Gate ───────────────────────────────────────────── */}
        {!isAuthenticated && (
          <motion.div
            initial={{ opacity: 0, y: 12 }}
            animate={{ opacity: 1, y: 0 }}
            className="flex-1 flex flex-col items-center justify-center gap-6 py-12"
          >
            <div className="flex items-center justify-center w-16 h-16 rounded-2xl bg-card border border-border text-positive">
              <Bot className="w-8 h-8" />
            </div>
            <div className="text-center max-w-sm">
              <h2 className="text-2xl font-semibold text-foreground mb-2">Meet Your AI Finance Tutor</h2>
              <p className="text-muted-foreground text-xs sm:text-sm leading-relaxed">
                Sign in to access your personal AI tutor — ask anything about investing, budgeting,
                tax planning, and more. Available 24/7.
              </p>
            </div>
            <div className="flex gap-3">
              <Link
                href={loginHref}
                id="ai-tutor-signin-btn"
                className="pressable inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-primary text-primary-foreground font-semibold text-xs sm:text-sm hover:bg-primary-hover transition-all"
              >
                <LogIn className="w-4 h-4" />
                <span>Sign In Free</span>
              </Link>
              <Link
                href="/register"
                className="pressable inline-flex items-center px-5 py-2.5 rounded-xl bg-card hover:bg-secondary border border-border text-foreground font-semibold text-xs sm:text-sm transition-all"
              >
                <span>Create Account</span>
              </Link>
            </div>

            {/* Sample prompts preview */}
            <div className="w-full max-w-lg mt-2">
              <p className="text-center text-xs text-muted-foreground mb-3">
                Suggested Questions
              </p>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                {SUGGESTED_PROMPTS.slice(0, 4).map((p) => (
                  <div
                    key={p}
                    className="px-3 py-2.5 rounded-xl bg-card border border-border text-xs text-muted-foreground leading-snug"
                  >
                    &ldquo;{p}&rdquo;
                  </div>
                ))}
              </div>
            </div>
          </motion.div>
        )}

        {/* ── Chat Area (authenticated) ────────────────────────────── */}
        {isAuthenticated && (
          <>
            {/* Messages */}
            <div
              ref={chatRef}
              role="region"
              aria-label="Chat messages"
              tabIndex={0}
              className="flex-1 overflow-y-auto py-5 space-y-4 scrollbar-none"
            >
              <AnimatePresence initial={false}>
                {messages.map((msg, i) => (
                  <ChatBubble key={msg.id} message={msg} index={i} />
                ))}

                {isLoading && (
                  <motion.div
                    key="typing"
                    initial={{ opacity: 0, y: 6 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0 }}
                  >
                    <TypingIndicator />
                  </motion.div>
                )}
              </AnimatePresence>

              {/* Error */}
              <AnimatePresence>
                {error && (
                  <motion.div
                    key="error"
                    initial={{ opacity: 0, y: 6 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0 }}
                    className="flex items-center gap-2 px-4 py-3 rounded-xl bg-destructive/10 border border-destructive/20 text-destructive text-xs"
                  >
                    <Info className="w-4 h-4 flex-shrink-0" />
                    <span>{error}</span>
                  </motion.div>
                )}
              </AnimatePresence>

              <div ref={bottomRef} />
            </div>

            {/* ── Suggested Prompts (only when only welcome message shown) ── */}
            <AnimatePresence>
              {messages.length === 1 && !isLoading && (
                <motion.div
                  key="suggestions"
                  initial={{ opacity: 0, y: 8 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, y: 8 }}
                  className="py-2.5 flex-shrink-0"
                >
                  <p className="text-xs text-muted-foreground mb-2">
                    Suggested questions
                  </p>
                  <div className="flex flex-wrap gap-2">
                    {SUGGESTED_PROMPTS.map((prompt) => (
                      <button
                        key={prompt}
                        onClick={() => handlePromptClick(prompt)}
                        className="flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-card hover:bg-secondary border border-border hover:border-border-strong text-xs text-muted-foreground hover:text-foreground transition-all cursor-pointer text-left"
                      >
                        <Sparkles className="w-3 h-3 text-positive flex-shrink-0" />
                        <span>{prompt}</span>
                      </button>
                    ))}
                  </div>
                </motion.div>
              )}
            </AnimatePresence>

            {/* ── Input ──────────────────────────────────────────────── */}
            <div className="py-3 flex-shrink-0">
              <ChatInput
                value={input}
                onChange={setInput}
                onSend={handleSend}
                disabled={isLoading}
              />
              <p className="text-center text-xs text-muted-foreground mt-2">
                Educational guidance only — not personalised investment or legal advice.
              </p>
            </div>
          </>
        )}
      </div>
    </div>
  );
}
