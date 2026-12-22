"use client";

import { motion } from "framer-motion";
import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import { Bot } from "lucide-react";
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
          <div className="w-8 h-8 rounded-xl bg-primary flex items-center justify-center text-primary-foreground text-xs font-bold shadow-sm">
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
        <span className="text-[10px] font-medium text-muted-foreground px-1">
          {isUser ? "You" : "FinVerse AI"}
        </span>
        <div
          className={`rounded-2xl px-4 py-3 text-sm leading-relaxed ${
            isUser
              ? "bg-secondary border border-border text-foreground rounded-tr-sm"
              : "bg-card border border-border text-foreground rounded-tl-sm shadow-sm"
          }`}
        >
          {isUser ? (
            <p className="whitespace-pre-wrap break-words">{message.content}</p>
          ) : (
            <div className="prose dark:prose-invert prose-sm max-w-none break-words
              [&_p]:mb-2 [&_p:last-child]:mb-0
              [&_ul]:pl-4 [&_ul]:mb-2 [&_ul]:space-y-1
              [&_ol]:pl-4 [&_ol]:mb-2 [&_ol]:space-y-1
              [&_li]:text-foreground
              [&_strong]:text-foreground [&_strong]:font-semibold
              [&_code]:bg-secondary [&_code]:rounded [&_code]:px-1.5 [&_code]:py-0.5 [&_code]:text-xs [&_code]:text-primary
              [&_h1]:text-base [&_h2]:text-sm [&_h3]:text-sm [&_h1]:font-bold [&_h2]:font-semibold [&_h3]:font-semibold
              [&_blockquote]:border-l-2 [&_blockquote]:border-positive [&_blockquote]:pl-3 [&_blockquote]:text-muted-foreground"
            >
              <ReactMarkdown remarkPlugins={[remarkGfm]}>
                {message.content}
              </ReactMarkdown>
            </div>
          )}
        </div>
        <span className="text-[10px] text-muted-foreground px-1 font-mono">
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
        <span className="text-[10px] font-medium text-muted-foreground px-1">FinVerse AI</span>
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
