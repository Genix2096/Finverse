"use client";

import { motion } from "framer-motion";
import { Bot } from "lucide-react";
import { AiAnswer } from "@/components/ui/AiAnswer";
import type { ChatMessage } from "@/types/ai-tutor";

interface ChatBubbleProps {
  message: ChatMessage;
  index: number;
}

export function ChatBubble({ message, index }: ChatBubbleProps) {
  const isUser = message.role === "user";

  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.25, delay: Math.min(index * 0.03, 0.25) }}
      className={`flex gap-3 ${isUser ? "flex-row-reverse" : "flex-row"}`}
    >
      {/* Avatar */}
      <div className="flex-shrink-0 mt-0.5">
        {isUser ? (
          <div className="w-8 h-8 rounded-xl bg-primary flex items-center justify-center text-primary-foreground text-xs font-semibold">
            U
          </div>
        ) : (
          <div className="w-8 h-8 rounded-xl bg-secondary border border-border flex items-center justify-center text-positive">
            <Bot size={16} />
          </div>
        )}
      </div>

      {/* Bubble */}
      <div className={`flex flex-col gap-1 max-w-[80%] min-w-0 ${isUser ? "items-end" : "items-start"}`}>
        <span className="text-xs font-medium text-muted-foreground px-1">
          {isUser ? "You" : "FinVerse AI"}
        </span>
        <div
          className={`rounded-2xl px-4 py-3 text-sm leading-relaxed ${
            isUser
              ? "bg-secondary border border-border text-foreground rounded-tr-sm"
              : "bg-card border border-border text-foreground rounded-tl-sm "
          }`}
        >
          {isUser ? (
            <p className="whitespace-pre-wrap break-words">{message.content}</p>
          ) : (
            <AiAnswer>{message.content}</AiAnswer>
          )}
        </div>
        <span className="text-xs text-muted-foreground px-1 font-mono">
          {message.timestamp.toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}
        </span>
      </div>
    </motion.div>
  );
}

// ─── Typing Indicator ─────────────────────────────────────────────

export function TypingIndicator() {
  return (
    <div className="flex gap-3 items-start">
      <div className="w-8 h-8 rounded-xl bg-secondary border border-border flex items-center justify-center text-positive flex-shrink-0 mt-0.5">
        <Bot size={16} />
      </div>
      <div className="flex flex-col gap-1 items-start">
        <span className="text-xs font-medium text-muted-foreground px-1">FinVerse AI</span>
        <div className="rounded-2xl rounded-tl-sm px-4 py-3 bg-card border border-border">
          <div className="flex items-center gap-1.5 h-4">
            {[0, 0.15, 0.3].map((delay) => (
              <motion.div
                key={delay}
                className="w-1.5 h-1.5 rounded-full bg-positive"
                animate={{ y: [0, -4, 0], opacity: [0.4, 1, 0.4] }}
                transition={{ repeat: Infinity, duration: 0.8, delay, ease: "easeInOut" }}
              />
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
