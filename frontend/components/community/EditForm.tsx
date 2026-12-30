"use client";

import { useId, useState } from "react";
import { Button } from "@/components/ui/Button";

const FIELD =
  "w-full rounded-xl border border-border bg-card px-4 py-3 text-sm text-foreground transition-all disabled:opacity-60";

export interface EditedText {
  title: string;
  content: string;
}

interface EditFormProps {
  /** Left out for replies, which have no title */
  title?: string;
  content: string;
  minContentLength: number;
  maxContentLength: number;
  onSave: (text: EditedText) => Promise<void>;
  onCancel: () => void;
}

/** Changes the text of your own discussion or reply, in its place on the page. */
export default function EditForm({
  title: savedTitle,
  content: savedContent,
  minContentLength,
  maxContentLength,
  onSave,
  onCancel,
}: EditFormProps) {
  const id = useId();
  const [title, setTitle] = useState(savedTitle ?? "");
  const [content, setContent] = useState(savedContent);
  const [isSaving, setIsSaving] = useState(false);
  const [error, setError] = useState("");
  const hasTitle = savedTitle !== undefined;

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (hasTitle && title.trim().length < 5) {
      setError("Title must be at least 5 characters");
      return;
    }
    if (content.trim().length < minContentLength) {
      setError(`Text must be at least ${minContentLength} characters`);
      return;
    }
    setIsSaving(true);
    setError("");
    try {
      await onSave({ title: title.trim(), content: content.trim() });
    } catch (err) {
      setError(err instanceof Error ? err.message : "Your changes couldn't be saved. Please try again.");
      setIsSaving(false);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="mb-6 space-y-3" noValidate>
      {hasTitle && (
        <div>
          <label htmlFor={`${id}-title`} className="mb-2 block text-sm font-medium text-foreground">
            Title
          </label>
          <input
            id={`${id}-title`}
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            maxLength={300}
            disabled={isSaving}
            autoFocus
            className={FIELD}
          />
        </div>
      )}
      <div>
        <label htmlFor={`${id}-content`} className="mb-2 block text-sm font-medium text-foreground">
          {hasTitle ? "Description" : "Edit your reply"}
        </label>
        <textarea
          id={`${id}-content`}
          value={content}
          onChange={(e) => setContent(e.target.value)}
          rows={hasTitle ? 8 : 4}
          maxLength={maxContentLength}
          disabled={isSaving}
          autoFocus={!hasTitle}
          className={`${FIELD} resize-y`}
        />
      </div>
      {error && (
        <p role="alert" className="text-xs text-destructive">
          {error}
        </p>
      )}
      <div className="flex justify-end gap-2">
        <Button type="button" variant="secondary" size="sm" onClick={onCancel} disabled={isSaving}>
          Cancel
        </Button>
        <Button type="submit" size="sm" isLoading={isSaving}>
          Save
        </Button>
      </div>
    </form>
  );
}
