"use client";

import { useRef, useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { X, ChevronRight, Sparkles } from "lucide-react";
import type {
  KnowledgeLevel,
  LearningGoal,
  StudyTime,
  OnboardingStatus,
} from "@/types/roadmap";
import { useFocusTrap } from "@/lib/useFocusTrap";
import { Portal } from "@/components/ui/Portal";
import { submitOnboarding } from "@/lib/roadmap-api";

interface OnboardingModalProps {
  onComplete: (status: OnboardingStatus) => void;
  onDismiss: () => void;
}

type Step = "knowledge" | "goal" | "time" | "result";

const KNOWLEDGE_OPTIONS: { value: KnowledgeLevel; label: string; emoji: string; description: string }[] = [
  { value: "BEGINNER",     label: "Beginner",     emoji: "🌱", description: "New to personal finance" },
  { value: "INTERMEDIATE", label: "Intermediate", emoji: "📈", description: "Know the basics, want to grow" },
  { value: "ADVANCED",     label: "Advanced",     emoji: "🚀", description: "Ready for deep dives" },
];

const GOAL_OPTIONS: { value: LearningGoal; label: string; emoji: string; description: string }[] = [
  { value: "INVESTING",   label: "Investing",   emoji: "📊", description: "Stocks, MFs, ETFs" },
  { value: "SAVING",      label: "Saving",      emoji: "💰", description: "Build your savings" },
  { value: "BUDGETING",   label: "Budgeting",   emoji: "📋", description: "Control spending" },
  { value: "TAXATION",    label: "Tax Planning",emoji: "🧾", description: "Save on taxes legally" },
  { value: "RETIREMENT",  label: "Retirement",  emoji: "🌅", description: "Plan your future" },
  { value: "INSURANCE",   label: "Insurance",   emoji: "🛡️", description: "Protect what matters" },
];

const TIME_OPTIONS: { value: StudyTime; label: string; emoji: string; description: string }[] = [
  { value: 15, label: "15 min/day", emoji: "⚡", description: "Quick daily habit" },
  { value: 30, label: "30 min/day", emoji: "⏱",  description: "Steady & consistent" },
  { value: 60, label: "1 hour/day", emoji: "🎯", description: "Fast-track your learning" },
];

export function OnboardingModal({ onComplete, onDismiss }: OnboardingModalProps) {
  const [step, setStep] = useState<Step>("knowledge");
  const [knowledge, setKnowledge] = useState<KnowledgeLevel | null>(null);
  const [goal, setGoal] = useState<LearningGoal | null>(null);
  const [time, setTime] = useState<StudyTime | null>(null);
  const [result, setResult] = useState<OnboardingStatus | null>(null);
  const [loading, setLoading] = useState(false);
  const dialogRef = useRef<HTMLDivElement>(null);
  useFocusTrap(dialogRef, true, onDismiss);

  const handleNext = async () => {
    if (step === "knowledge" && knowledge) setStep("goal");
    else if (step === "goal" && goal) setStep("time");
    else if (step === "time" && time) {
      setLoading(true);
      try {
        const res = await submitOnboarding({
          knowledgeLevel: knowledge!,
          learningGoal: goal!,
          dailyStudyMinutes: time,
        });
        setResult(res);
        setStep("result");
      } catch {
        // Silently handle — still show result
        setStep("result");
      } finally {
        setLoading(false);
      }
    } else if (step === "result" && result) {
      onComplete(result);
    }
  };

  const canNext = () => {
    if (step === "knowledge") return !!knowledge;
    if (step === "goal") return !!goal;
    if (step === "time") return !!time;
    if (step === "result") return true;
    return false;
  };

  const stepIndex = ["knowledge", "goal", "time", "result"].indexOf(step);

  return (
    <Portal>
      <AnimatePresence>
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          className="fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-4"
        >
          <motion.div
            ref={dialogRef}
            role="dialog"
            aria-modal="true"
            aria-labelledby="onboarding-title"
            tabIndex={-1}
            initial={{ scale: 0.9, opacity: 0, y: 20 }}
            animate={{ scale: 1, opacity: 1, y: 0 }}
            exit={{ scale: 0.9, opacity: 0 }}
            className="relative max-h-full w-full max-w-lg overflow-y-auto bg-popover border border-border text-foreground rounded-2xl shadow-popover"
          >
            {/* Header */}
            <div className="flex items-center justify-between px-6 pt-6 pb-4 border-b border-border">
              <div className="flex items-center gap-2">
                <Sparkles className="w-5 h-5 text-primary" />
                <span id="onboarding-title" className="font-semibold text-foreground">Personalise Your Roadmap</span>
              </div>
              <button
                onClick={onDismiss}
                aria-label="Close"
                className="p-1.5 rounded-lg hover:bg-secondary text-muted-foreground hover:text-foreground transition-colors"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            {/* Progress dots */}
            {step !== "result" && (
              <div className="flex items-center gap-2 px-6 pt-4">
                {[0, 1, 2].map((i) => (
                  <div
                    key={i}
                    className={`h-1 flex-1 rounded-full transition-all duration-300 ${
                      i <= stepIndex ? "bg-primary" : "bg-secondary"
                    }`}
                  />
                ))}
              </div>
            )}

            {/* Content */}
            <div className="px-6 py-6 min-h-[320px]">
              <AnimatePresence mode="wait">

                {/* Step 1: Knowledge */}
                {step === "knowledge" && (
                  <motion.div key="knowledge" initial={{ opacity: 0, x: 20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: -20 }}>
                    <h2 className="text-xl font-semibold text-foreground mb-1">What's your finance knowledge level?</h2>
                    <p className="text-sm text-muted-foreground mb-5">We'll recommend the perfect starting point.</p>
                    <div className="space-y-3">
                      {KNOWLEDGE_OPTIONS.map((opt) => (
                        <button
                          key={opt.value}
                          aria-pressed={knowledge === opt.value}
                          onClick={() => setKnowledge(opt.value)}
                          className={`w-full flex items-center gap-4 p-4 rounded-xl border text-left transition-all ${
                            knowledge === opt.value
                              ? "border-primary/50 bg-primary/10"
                              : "border-border bg-card hover:bg-secondary hover:border-border/80"
                          }`}
                        >
                          <span className="text-2xl">{opt.emoji}</span>
                          <div>
                            <p className="font-semibold text-foreground text-sm">{opt.label}</p>
                            <p className="text-xs text-muted-foreground">{opt.description}</p>
                          </div>
                          {knowledge === opt.value && (
                            <div className="ml-auto w-5 h-5 rounded-full bg-primary flex items-center justify-center text-primary-foreground">
                              <span className="text-xs font-semibold">✓</span>
                            </div>
                          )}
                        </button>
                      ))}
                    </div>
                  </motion.div>
                )}

                {/* Step 2: Goal */}
                {step === "goal" && (
                  <motion.div key="goal" initial={{ opacity: 0, x: 20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: -20 }}>
                    <h2 className="text-xl font-semibold text-foreground mb-1">What's your primary learning goal?</h2>
                    <p className="text-sm text-muted-foreground mb-5">We'll map you to the most relevant path.</p>
                    <div className="grid grid-cols-2 gap-3">
                      {GOAL_OPTIONS.map((opt) => (
                        <button
                          key={opt.value}
                          aria-pressed={goal === opt.value}
                          onClick={() => setGoal(opt.value)}
                          className={`flex flex-col items-start gap-2 p-4 rounded-xl border text-left transition-all ${
                            goal === opt.value
                              ? "border-primary/50 bg-primary/10"
                              : "border-border bg-card hover:bg-secondary hover:border-border/80"
                          }`}
                        >
                          <span className="text-2xl">{opt.emoji}</span>
                          <div>
                            <p className="font-semibold text-foreground text-xs">{opt.label}</p>
                            <p className="text-xs text-muted-foreground">{opt.description}</p>
                          </div>
                        </button>
                      ))}
                    </div>
                  </motion.div>
                )}

                {/* Step 3: Study Time */}
                {step === "time" && (
                  <motion.div key="time" initial={{ opacity: 0, x: 20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: -20 }}>
                    <h2 className="text-xl font-semibold text-foreground mb-1">How much time can you study daily?</h2>
                    <p className="text-sm text-muted-foreground mb-5">We'll estimate your completion time accordingly.</p>
                    <div className="space-y-3">
                      {TIME_OPTIONS.map((opt) => (
                        <button
                          key={opt.value}
                          aria-pressed={time === opt.value}
                          onClick={() => setTime(opt.value)}
                          className={`w-full flex items-center gap-4 p-4 rounded-xl border text-left transition-all ${
                            time === opt.value
                              ? "border-primary/50 bg-primary/10"
                              : "border-border bg-card hover:bg-secondary hover:border-border/80"
                          }`}
                        >
                          <span className="text-2xl">{opt.emoji}</span>
                          <div>
                            <p className="font-semibold text-foreground text-sm">{opt.label}</p>
                            <p className="text-xs text-muted-foreground">{opt.description}</p>
                          </div>
                          {time === opt.value && (
                            <div className="ml-auto w-5 h-5 rounded-full bg-primary flex items-center justify-center text-primary-foreground">
                              <span className="text-xs font-semibold">✓</span>
                            </div>
                          )}
                        </button>
                      ))}
                    </div>
                  </motion.div>
                )}

                {/* Step 4: Result */}
                {step === "result" && (
                  <motion.div key="result" initial={{ opacity: 0, scale: 0.95 }} animate={{ opacity: 1, scale: 1 }} className="text-center py-4">
                    <motion.div
                      initial={{ scale: 0 }}
                      animate={{ scale: 1 }}
                      transition={{ type: "spring", bounce: 0.4 }}
                      className="text-5xl mb-4"
                    >
                      🎉
                    </motion.div>
                    <h2 className="text-xl font-semibold text-foreground mb-2">Your roadmap is ready!</h2>
                    {result?.recommendedPath && (
                      <div className="mt-4 p-4 rounded-xl bg-primary/10 border border-primary/25 text-left">
                        <p className="text-xs text-muted-foreground mb-1">Recommended Path</p>
                        <p className="font-semibold text-foreground text-sm">{result.recommendedPath.title}</p>
                        <p className="text-xs text-muted-foreground mt-1 line-clamp-2">{result.recommendedPath.description}</p>
                      </div>
                    )}
                    <p className="text-sm text-muted-foreground mt-4">You're enrolled and ready to start learning.</p>
                  </motion.div>
                )}

              </AnimatePresence>
            </div>

            {/* Footer */}
            <div className="px-6 pb-6">
              <button
                onClick={handleNext}
                disabled={!canNext() || loading}
                className="w-full flex items-center justify-center gap-2 py-3 px-6 rounded-xl bg-primary hover:bg-primary-hover text-primary-foreground font-semibold text-sm disabled:opacity-40 disabled:cursor-not-allowed transition-all"
              >
                {loading ? (
                  <div className="w-4 h-4 rounded-full border-2 border-primary-foreground border-t-transparent animate-spin" />
                ) : step === "result" ? (
                  "Start Learning 🚀"
                ) : (
                  <>Next <ChevronRight className="w-4 h-4" /></>
                )}
              </button>
            </div>
          </motion.div>
        </motion.div>
      </AnimatePresence>
    </Portal>
  );
}
