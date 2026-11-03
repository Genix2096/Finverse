"use client";

import { motion } from "framer-motion";
import type { QuizOption } from "@/types/quiz";

interface OptionButtonProps {
  option: QuizOption;
  index: number;
  selected: boolean;
  disabled: boolean;
  revealed: boolean;
  isCorrect?: boolean;
  isSelectedWrong?: boolean;
  onClick: (id: string) => void;
}

const LABELS = ["A", "B", "C", "D"];

export default function OptionButton({
  option,
  index,
  selected,
  disabled,
  revealed,
  isCorrect,
  isSelectedWrong,
  onClick,
}: OptionButtonProps) {
  const getStyles = () => {
    if (!revealed) {
      if (selected)
        return "border-primary bg-primary/10 text-foreground shadow-sm";
      return "border-border bg-card text-foreground hover:border-border-strong hover:bg-secondary/40";
    }
    if (isCorrect)
      return "border-positive bg-positive/15 text-positive font-semibold";
    if (isSelectedWrong)
      return "border-destructive bg-destructive/15 text-destructive font-semibold";
    return "border-border/40 bg-secondary/30 text-text-muted opacity-60";
  };

  return (
    <motion.button
      initial={{ opacity: 0, x: -20 }}
      animate={{ opacity: 1, x: 0 }}
      transition={{ delay: index * 0.08 }}
      whileHover={!disabled ? { scale: 1.01 } : undefined}
      whileTap={!disabled ? { scale: 0.99 } : undefined}
      onClick={() => !disabled && onClick(option.id)}
      disabled={disabled}
      className={`w-full flex items-center gap-4 p-4 rounded-xl border-2 transition-all duration-200 text-left cursor-pointer disabled:cursor-not-allowed ${getStyles()}`}
    >
      {/* Label badge */}
      <span
        className={`flex-shrink-0 w-8 h-8 rounded-lg flex items-center justify-center text-sm font-bold transition-colors ${
          revealed && isCorrect
            ? "bg-positive text-positive-foreground"
            : revealed && isSelectedWrong
            ? "bg-destructive text-destructive-foreground"
            : selected
            ? "bg-primary text-primary-foreground"
            : "bg-secondary text-muted-foreground"
        }`}
      >
        {LABELS[index] ?? String.fromCharCode(65 + index)}
      </span>
      <span className="flex-1 text-sm font-medium leading-relaxed">
        {option.optionText}
      </span>
      {/* Revealed result icons */}
      {revealed && isCorrect && (
        <span className="text-positive text-xl">✓</span>
      )}
      {revealed && isSelectedWrong && (
        <span className="text-destructive text-xl">✗</span>
      )}
    </motion.button>
  );
}
