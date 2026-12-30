"use client";

import { useRef, useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Flag, AlertTriangle } from "lucide-react";
import { reportPost, reportReply } from "@/lib/community-api";
import type { ReportReason } from "@/types/community";
import { useFocusTrap } from "@/lib/useFocusTrap";
import { Portal } from "@/components/ui/Portal";
import { useAuth } from "@/context/AuthContext";
import { loginHref } from "@/lib/login-redirect";
import { useRouter } from "next/navigation";

interface ReportDialogProps {
  postId?: string;
  replyId?: string;
  onClose: () => void;
}

const REASONS: { value: ReportReason; label: string }[] = [
  { value: "SPAM",                   label: "Spam or irrelevant content" },
  { value: "MISINFORMATION",         label: "Financial misinformation" },
  { value: "HARASSMENT",             label: "Harassment or abuse" },
  { value: "OFF_TOPIC",              label: "Off-topic discussion" },
  { value: "FINANCIAL_SCAM",         label: "Financial scam or fraud" },
  { value: "INAPPROPRIATE_CONTENT",  label: "Inappropriate content" },
  { value: "OTHER",                  label: "Other" },
];

export default function ReportDialog({ postId, replyId, onClose }: ReportDialogProps) {
  const { isAuthenticated } = useAuth();
  const router = useRouter();
  const [reason, setReason] = useState<ReportReason | "">("");
  const [details, setDetails] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [submitted, setSubmitted] = useState(false);
  const [error, setError] = useState("");
  const dialogRef = useRef<HTMLDivElement>(null);
  useFocusTrap(dialogRef, true, onClose);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!reason) { setError("Please select a reason"); return; }
    if (!isAuthenticated) { router.push(loginHref()); return; }

    setIsLoading(true);
    setError("");
    try {
      if (postId) await reportPost(postId, { reason, details });
      else if (replyId) await reportReply(replyId, { reason, details });
      setSubmitted(true);
    } catch (err: any) {
      setError(err?.message ?? "Failed to submit report. Please try again.");
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <Portal>
      <AnimatePresence>
        <div
          className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60"
          onClick={onClose}
        >
          <motion.div
            ref={dialogRef}
            role="dialog"
            aria-modal="true"
            aria-label="Report content"
            tabIndex={-1}
            initial={{ opacity: 0, scale: 0.95 }}
            animate={{ opacity: 1, scale: 1 }}
            exit={{ opacity: 0, scale: 0.95 }}
            onClick={(e) => e.stopPropagation()}
            className="max-h-full w-full max-w-md overflow-y-auto rounded-2xl border border-border bg-popover p-6 shadow-popover text-foreground"
          >
            {submitted ? (
              <div className="text-center py-4">
                <div className="flex h-12 w-12 items-center justify-center rounded-full bg-positive/15 border border-positive/25 mx-auto mb-3">
                  <Flag size={20} className="text-positive" />
                </div>
                <h3 className="text-foreground font-semibold mb-2">Report Submitted</h3>
                <p className="text-sm text-muted-foreground mb-4">
                  Thank you. Our moderation team will review this shortly.
                </p>
                <button
                  onClick={onClose}
                  className="rounded-xl border border-border bg-secondary px-4 py-2 text-sm text-foreground hover:bg-accent transition-colors"
                >
                  Close
                </button>
              </div>
            ) : (
              <form onSubmit={handleSubmit}>
                <div className="flex items-center gap-3 mb-5">
                  <div className="flex h-9 w-9 items-center justify-center rounded-lg bg-destructive/10 border border-destructive/20">
                    <AlertTriangle size={16} className="text-destructive" />
                  </div>
                  <h3 className="text-foreground font-semibold">Report Content</h3>
                </div>

                <div className="space-y-2 mb-4">
                  {REASONS.map(({ value, label }) => (
                    <label
                      key={value}
                      className="flex items-center gap-3 rounded-xl border border-border px-3 py-2.5 cursor-pointer hover:bg-secondary/50 transition-colors"
                    >
                      <input
                        type="radio"
                        name="reason"
                        value={value}
                        checked={reason === value}
                        onChange={() => setReason(value)}
                        className="accent-primary"
                      />
                      <span className="text-sm text-foreground">{label}</span>
                    </label>
                  ))}
                </div>

                <textarea
                  value={details}
                  onChange={(e) => setDetails(e.target.value)}
                  placeholder="Additional details (optional)"
                  rows={3}
                  maxLength={1000}
                  className="w-full rounded-xl border border-border bg-card px-3 py-2.5 text-sm text-foreground placeholder:text-muted-foreground resize-none mb-4"
                />

                {error && <p className="text-destructive text-sm mb-3">{error}</p>}

                <div className="flex gap-3">
                  <button
                    type="button"
                    onClick={onClose}
                    className="flex-1 rounded-xl border border-border bg-secondary/50 py-2.5 text-sm text-muted-foreground hover:text-foreground hover:bg-secondary transition-colors"
                  >
                    Cancel
                  </button>
                  <button
                    type="submit"
                    disabled={isLoading || !reason}
                    className="flex-1 rounded-xl bg-destructive hover:bg-destructive/90 py-2.5 text-sm font-semibold text-destructive-foreground transition-all disabled:opacity-50"
                  >
                    {isLoading ? "Submitting…" : "Submit Report"}
                  </button>
                </div>
              </form>
            )}
          </motion.div>
        </div>
      </AnimatePresence>
    </Portal>
  );
}
