"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import type { QuizQuestion } from "@/types/quiz";
import OptionButton from "./OptionButton";

interface QuestionCardProps {
  question: QuizQuestion;
  questionNumber: number;
  selectedOption: string | null;
  revealed: boolean;
  correctOptionId: string | null;
  onSelect: (optionId: string) => void;
}

const DIFFICULTY_STYLES: Record<string, string> = {
  BEGINNER:     "bg-positive/10 text-positive border-positive/20",
  INTERMEDIATE: "bg-amber-500/10 text-amber-600 dark:text-amber-400 border-amber-500/20",
  ADVANCED:     "bg-red-500/10 text-red-600 dark:text-red-400 border-red-500/20",
};

export default function QuestionCard({
  question,
  questionNumber,
  selectedOption,
  revealed,
  correctOptionId,
  onSelect,
}: QuestionCardProps) {
  return (
    <motion.div
      key={question.id}
      initial={{ opacity: 0, y: 30 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -30 }}
      transition={{ duration: 0.35, ease: "easeOut" }}
      className="space-y-6"
    >
      {/* Question meta */}
      <div className="flex items-center gap-3 flex-wrap">
        <span className="text-xs font-semibold px-3 py-1.5 rounded-full bg-primary/10 text-primary border border-primary/20">
          Q{questionNumber}
        </span>
        <span
          className={`text-xs font-semibold px-3 py-1.5 rounded-full border ${
            DIFFICULTY_STYLES[question.difficulty] ?? DIFFICULTY_STYLES.BEGINNER
          }`}
        >
          {question.difficulty}
        </span>
        <span className="text-xs font-semibold px-3 py-1.5 rounded-full bg-secondary text-muted-foreground border border-border ml-auto">
          {question.points} pts
        </span>
      </div>

      {/* Question text */}
      <h2 className="text-lg sm:text-xl font-semibold text-foreground leading-relaxed">
        {question.questionText}
      </h2>

      {/* Options */}
      <div className="grid gap-3">
        {question.options.map((option, i) => (
          <OptionButton
            key={option.id}
            option={option}
            index={i}
            selected={selectedOption === option.id}
            disabled={revealed}
            revealed={revealed}
            isCorrect={revealed && option.id === correctOptionId}
            isSelectedWrong={
              revealed &&
              selectedOption === option.id &&
              option.id !== correctOptionId
            }
            onClick={onSelect}
          />
        ))}
      </div>
    </motion.div>
  );
}
