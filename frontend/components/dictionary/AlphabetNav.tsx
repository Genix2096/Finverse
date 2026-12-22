"use client";

import { motion } from "framer-motion";
import { ScrollRow } from "@/components/ui/ScrollRow";

interface AlphabetNavProps {
  usedLetters: string[];
  activeLetter: string | null;
  onLetterClick: (letter: string | null) => void;
}

const ALL_LETTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".split("");

export function AlphabetNav({ usedLetters, activeLetter, onLetterClick }: AlphabetNavProps) {
  const usedSet = new Set(usedLetters.map((l) => l.toUpperCase()));

  return (
    <ScrollRow
      role="navigation"
      aria-label="Browse dictionary alphabetically"
      className="items-center gap-1 pb-1"
    >
      {/* All button */}
      <motion.button
        onClick={() => onLetterClick(null)}
        id="dict-alpha-all"
        aria-pressed={activeLetter === null}
        className={`flex-shrink-0 w-9 h-9 rounded-xl text-xs font-semibold transition-all duration-150 cursor-pointer ${
          activeLetter === null
            ? "bg-primary text-primary-foreground "
            : "bg-secondary text-muted-foreground hover:text-foreground hover:bg-accent"
        }`}
      >
        All
      </motion.button>

      {ALL_LETTERS.map((letter) => {
        const enabled = usedSet.has(letter);
        const active  = activeLetter === letter;

        return (
          <motion.button
            key={letter}
            onClick={enabled ? () => onLetterClick(letter) : undefined}
            id={`dict-alpha-${letter}`}
            aria-pressed={active}
            disabled={!enabled}
            className={`flex-shrink-0 w-9 h-9 rounded-xl text-xs font-semibold transition-all duration-150 ${
              !enabled
                ? "text-muted-foreground/30 cursor-not-allowed"
                : active
                ? "bg-primary text-primary-foreground cursor-pointer"
                : "bg-secondary text-muted-foreground hover:text-foreground hover:bg-accent cursor-pointer"
            }`}
          >
            {letter}
          </motion.button>
        );
      })}
    </ScrollRow>
  );
}
