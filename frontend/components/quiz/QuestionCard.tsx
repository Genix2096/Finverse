"use client";

import { useEffect, useRef } from "react";
import { motion } from "framer-motion";
import type { QuizQuestion } from "@/types/quiz";
import OptionButton from "./OptionButton";
import { sentenceCase } from "@/lib/utils";

interface QuestionCardProps {
  question: QuizQuestion;
  questionNumber: number;
  selectedOption: string | null;
  revealed: boolean;
  correctOptionId: string | null;
  onSelect: (optionId: string) => void;
  /** Set when the learner came from another question, whose controls are gone */
  takesFocus?: boolean;
}

const DIFFICULTY_STYLES: Record<string, string> = {
  BEGINNER:     "bg-positive/10 text-positive border-positive/20",
  INTERMEDIATE: "bg-warning/10 text-warning border-warning/20",
  ADVANCED:     "bg-destructive/10 text-destructive border-destructive/20",
};

export default function QuestionCard({
  question,
  questionNumber,
  selectedOption,
  revealed,
  correctOptionId,
  onSelect,
  takesFocus = false,
}: QuestionCardProps) {
  const heading = useRef<HTMLHeadingElement>(null);
  const options = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (takesFocus) heading.current?.focus({ preventScroll: true });
    // Only when this question appears
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  /** Arrow keys move to and pick the next option, like a group of radio buttons */
  function onArrowKey(event: React.KeyboardEvent) {
    const step = { ArrowDown: 1, ArrowRight: 1, ArrowUp: -1, ArrowLeft: -1 }[event.key];
    if (!step || revealed) return;
    event.preventDefault();

    const buttons = [...(options.current?.querySelectorAll<HTMLElement>("[data-option]") ?? [])];
    const from = buttons.indexOf(document.activeElement as HTMLElement);
    const start = from === -1 && step === -1 ? 0 : from;
    const to = (start + step + buttons.length) % buttons.length;
    buttons[to]?.focus();
    onSelect(question.options[to].id);
  }

  return (
    <motion.div
      key={question.id}
      initial={{ opacity: 0, y: 30 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -30 }}
      transition={{ duration: 0.35, ease: "easeOut" }}
      onKeyDown={onArrowKey}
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
          {sentenceCase(question.difficulty)}
        </span>
        <span className="text-xs font-semibold px-3 py-1.5 rounded-full bg-secondary text-muted-foreground border border-border ml-auto">
          {question.points} pts
        </span>
      </div>

      {/* Question text */}
      <h2
        ref={heading}
        id={`question-${question.id}`}
        tabIndex={-1}
        className="outline-none text-lg sm:text-xl font-semibold text-foreground leading-relaxed"
      >
        {question.questionText}
      </h2>

      {/* Options */}
      <div ref={options} role="group" aria-labelledby={`question-${question.id}`} className="grid gap-3">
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
