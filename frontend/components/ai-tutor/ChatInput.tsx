"use client";

import { useRef, useEffect, KeyboardEvent } from "react";
import { motion } from "framer-motion";
import { ArrowUp } from "lucide-react";
import { MAX_MESSAGE_LENGTH } from "@/lib/ai-tutor-api";

interface ChatInputProps {
  value: string;
  onChange: (value: string) => void;
  onSend: () => void;
  disabled?: boolean;
  placeholder?: string;
}

export function ChatInput({
  value,
  onChange,
  onSend,
  disabled,
  placeholder = "Ask anything about personal finance…",
}: ChatInputProps) {
  const textareaRef = useRef<HTMLTextAreaElement>(null);

  // Auto-resize textarea
  useEffect(() => {
    const ta = textareaRef.current;
    if (!ta) return;
    ta.style.height = "auto";
    ta.style.height = `${Math.min(ta.scrollHeight, 160)}px`;
  }, [value]);

  const handleKeyDown = (e: KeyboardEvent<HTMLTextAreaElement>) => {
    if (e.key === "Enter" && !e.shiftKey) {
      e.preventDefault();
      if (!disabled && value.trim()) onSend();
    }
  };

  const canSend = !disabled && value.trim().length > 0;

  return (
    <div className="relative flex items-end gap-3 p-3 rounded-2xl bg-card border border-border focus-within:border-primary/50 focus-within:bg-card transition-all duration-200 shadow-sm">
      <textarea
        ref={textareaRef}
        id="ai-tutor-input"
        rows={1}
        value={value}
        onChange={(e) => onChange(e.target.value)}
        onKeyDown={handleKeyDown}
        disabled={disabled}
        placeholder={placeholder}
        maxLength={MAX_MESSAGE_LENGTH}
        className="flex-1 resize-none bg-transparent text-sm text-foreground placeholder:text-muted-foreground outline-none leading-relaxed min-h-[22px] max-h-[160px] py-0.5 scrollbar-none"
      />
      <motion.button
        id="ai-tutor-send-btn"
        aria-label="Send message"
        onClick={onSend}
        disabled={!canSend}
        whileHover={canSend ? { scale: 1.05 } : {}}
        whileTap={canSend ? { scale: 0.95 } : {}}
        className={`flex-shrink-0 flex items-center justify-center w-8 h-8 rounded-xl transition-all duration-200 ${
          canSend
            ? "bg-primary text-primary-foreground hover:bg-primary/90 cursor-pointer shadow-sm"
            : "bg-secondary text-muted-foreground cursor-not-allowed border border-border"
        }`}
      >
        <ArrowUp size={16} strokeWidth={2.5} />
      </motion.button>
    </div>
  );
}
