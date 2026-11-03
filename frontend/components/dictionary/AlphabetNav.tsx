"use client";

import { motion } from "framer-motion";

interface AlphabetNavProps {
  usedLetters: string[];
  activeLetter: string | null;
  onLetterClick: (letter: string | null) => void;
}

const ALL_LETTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".split("");

export function AlphabetNav({ usedLetters, activeLetter, onLetterClick }: AlphabetNavProps) {
  const usedSet = new Set(usedLetters.map((l) => l.toUpperCase()));

  return (
    <div
      role="navigation"
      aria-label="Browse dictionary alphabetically"
      className="flex items-center gap-1 overflow-x-auto pb-1 scrollbar-hide"
    >
      {/* All button */}
      <motion.button
        whileTap={{ scale: 0.9 }}
        onClick={() => onLetterClick(null)}
        id="dict-alpha-all"
        aria-pressed={activeLetter === null}
        className={`flex-shrink-0 w-9 h-9 rounded-xl text-xs font-bold transition-all duration-150 cursor-pointer ${
          activeLetter === null
            ? "bg-primary text-primary-foreground shadow-sm"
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
            whileTap={enabled ? { scale: 0.9 } : undefined}
            onClick={enabled ? () => onLetterClick(letter) : undefined}
            id={`dict-alpha-${letter}`}
            aria-pressed={active}
            aria-disabled={!enabled}
            className={`flex-shrink-0 w-9 h-9 rounded-xl text-xs font-bold transition-all duration-150 ${
              !enabled
                ? "text-muted-foreground/30 cursor-not-allowed"
                : active
                ? "bg-primary text-primary-foreground shadow-sm cursor-pointer"
                : "bg-secondary text-muted-foreground hover:text-foreground hover:bg-accent cursor-pointer"
            }`}
          >
            {letter}
          </motion.button>
        );
      })}
    </div>
  );
}
