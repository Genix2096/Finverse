"use client";

import { useState, useEffect, useRef } from "react";
import { useRouter } from "next/navigation";
import { motion } from "framer-motion";
import { BookOpen, ChevronDown, Info } from "lucide-react";
import { createPost, getCommunityCategories, MAX_POST_LENGTH } from "@/lib/community-api";
import { searchLessons } from "@/lib/learn-api";
import type { CommunityCategory } from "@/types/community";
import type { LessonSummary } from "@/types/learn";
import { cn } from "@/lib/utils";

const MAX_LESSONS = 6;

export default function CreatePostForm() {
  const router = useRouter();
  const [categories, setCategories] = useState<CommunityCategory[]>([]);
  const [lessonQuery, setLessonQuery] = useState("");
  const [lessonResults, setLessonResults] = useState<LessonSummary[] | null>(null);
  const [selectedLesson, setSelectedLesson] = useState<LessonSummary | null>(null);
  const [showLessonDropdown, setShowLessonDropdown] = useState(false);
  const lessonField = useRef<HTMLDivElement>(null);

  const [form, setForm] = useState({
    title: "",
    categoryId: "",
    content: "",
    lessonId: undefined as string | undefined,
  });
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [isLoading, setIsLoading] = useState(false);

  useEffect(() => {
    getCommunityCategories().then(setCategories).catch(console.error);
  }, []);

  useEffect(() => {
    const query = lessonQuery.trim();
    if (query.length < 2) {
      setLessonResults(null);
      return;
    }
    let current = true;
    const t = setTimeout(async () => {
      const found = await searchLessons(query).catch(() => null);
      if (current) setLessonResults(found?.slice(0, MAX_LESSONS) ?? null);
    }, 300);
    return () => {
      current = false;
      clearTimeout(t);
    };
  }, [lessonQuery]);

  useEffect(() => {
    if (!showLessonDropdown) return;
    const closeOutside = (e: PointerEvent) => {
      if (!lessonField.current?.contains(e.target as Node)) setShowLessonDropdown(false);
    };
    document.addEventListener("pointerdown", closeOutside);
    return () => document.removeEventListener("pointerdown", closeOutside);
  }, [showLessonDropdown]);

  const validate = () => {
    const e: Record<string, string> = {};
    if (!form.title.trim() || form.title.trim().length < 5) e.title = "Title must be at least 5 characters";
    if (!form.categoryId) e.categoryId = "Please select a category";
    if (!form.content.trim() || form.content.trim().length < 10) e.content = "Content must be at least 10 characters";
    return e;
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    const v = validate();
    if (Object.keys(v).length > 0) { setErrors(v); return; }

    setIsLoading(true);
    try {
      const post = await createPost({
        title: form.title.trim(),
        categoryId: form.categoryId,
        content: form.content.trim(),
        lessonId: form.lessonId,
      });
      router.push(`/community/${post.slug}`);
    } catch (err: any) {
      setErrors({ submit: err?.message ?? "Failed to create post. Please try again." });
      setIsLoading(false);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="flex flex-col gap-6" noValidate>
      {/* Title */}
      <div>
        <label htmlFor="post-title" className="block text-sm font-medium text-foreground mb-2">
          Question Title <span className="text-destructive">*</span>
        </label>
        <input
          id="post-title"
          type="text"
          value={form.title}
          onChange={(e) => setForm({ ...form, title: e.target.value })}
          placeholder="e.g. What is the difference between SIP and lump-sum investing?"
          maxLength={300}
          className={cn(
            "w-full rounded-xl border bg-card px-4 py-3 text-sm text-foreground placeholder:text-muted-foreground transition-all",
            "",
            errors.title ? "border-destructive/50" : "border-border"
          )}
          aria-describedby={errors.title ? "title-error" : undefined}
        />
        {errors.title && <p id="title-error" className="mt-1 text-xs text-destructive">{errors.title}</p>}
        <p className="mt-1 text-xs text-muted-foreground">{form.title.length}/300</p>
      </div>

      {/* Category */}
      <div>
        <label htmlFor="post-category" className="block text-sm font-medium text-foreground mb-2">
          Category <span className="text-destructive">*</span>
        </label>
        <div className="relative">
          <select
            id="post-category"
            value={form.categoryId}
            onChange={(e) => setForm({ ...form, categoryId: e.target.value })}
            className={cn(
              "w-full appearance-none rounded-xl border bg-card px-4 py-3 text-sm transition-all pr-10",
              form.categoryId ? "text-foreground" : "text-muted-foreground",
              errors.categoryId ? "border-destructive/50" : "border-border"
            )}
            aria-describedby={errors.categoryId ? "cat-error" : undefined}
          >
            <option value="" disabled>Select a category…</option>
            {categories.map((cat) => (
              <option key={cat.id} value={cat.id}>
                {cat.icon} {cat.name}
              </option>
            ))}
          </select>
          <ChevronDown size={16} className="absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground pointer-events-none" />
        </div>
        {errors.categoryId && <p id="cat-error" className="mt-1 text-xs text-destructive">{errors.categoryId}</p>}
      </div>

      {/* Content */}
      <div>
        <label htmlFor="post-content" className="block text-sm font-medium text-foreground mb-2">
          Description <span className="text-destructive">*</span>
        </label>
        <textarea
          id="post-content"
          maxLength={MAX_POST_LENGTH}
          value={form.content}
          onChange={(e) => setForm({ ...form, content: e.target.value })}
          placeholder="Describe your question or topic in detail. The more context you provide, the better answers you'll receive."
          rows={8}
          className={cn(
            "w-full rounded-xl border bg-card px-4 py-3 text-sm text-foreground placeholder:text-muted-foreground resize-none transition-all",
            "",
            errors.content ? "border-destructive/50" : "border-border"
          )}
          aria-describedby={errors.content ? "content-error" : undefined}
        />
        {errors.content && <p id="content-error" className="mt-1 text-xs text-destructive">{errors.content}</p>}
      </div>

      {/* Related Lesson (optional) */}
      <div>
        <label htmlFor="lesson-search" className="block text-sm font-medium text-foreground mb-2">
          <span className="flex items-center gap-2">
            <BookOpen size={14} className="text-primary" />
            Related Lesson
            <span className="rounded-md border border-border px-1.5 py-0.5 text-xs text-muted-foreground">Optional</span>
          </span>
        </label>

        {selectedLesson ? (
          <div className="flex items-center justify-between rounded-xl border border-primary/20 bg-primary/5 px-4 py-3">
            <div className="flex items-center gap-2.5">
              <BookOpen size={14} className="text-primary" />
              <span className="text-sm text-foreground">{selectedLesson.title}</span>
            </div>
            <button
              type="button"
              onClick={() => { setSelectedLesson(null); setForm({ ...form, lessonId: undefined }); }}
              className="text-xs text-muted-foreground hover:text-destructive transition-colors"
            >
              Remove
            </button>
          </div>
        ) : (
          <div
            ref={lessonField}
            onKeyDown={(e) => {
              if (e.key === "Escape") setShowLessonDropdown(false);
              // Enter would post the unfinished question
              if (e.key === "Enter" && e.target instanceof HTMLInputElement) e.preventDefault();
            }}
          >
            <input
              id="lesson-search"
              type="text"
              value={lessonQuery}
              onChange={(e) => { setLessonQuery(e.target.value); setShowLessonDropdown(true); }}
              onFocus={() => setShowLessonDropdown(true)}
              placeholder="Search for a related lesson…"
              className="w-full rounded-xl border border-border bg-card px-4 py-3 text-sm text-foreground placeholder:text-muted-foreground transition-all"
            />
            {showLessonDropdown && lessonResults?.length === 0 && (
              <p role="status" className="mt-2 text-sm text-muted-foreground">
                No lessons found for &quot;{lessonQuery.trim()}&quot;.
              </p>
            )}
            {/* Pushes the buttons below down instead of covering them */}
            {showLessonDropdown && lessonResults && lessonResults.length > 0 && (
              <motion.ul
                initial={{ opacity: 0, y: -4 }}
                animate={{ opacity: 1, y: 0 }}
                className="mt-1 w-full rounded-xl border border-border bg-popover overflow-hidden"
              >
                {lessonResults.map((lesson) => (
                  <li key={lesson.id}>
                    <button
                      type="button"
                      onClick={() => {
                        setSelectedLesson(lesson);
                        setForm({ ...form, lessonId: lesson.id });
                        setShowLessonDropdown(false);
                        setLessonQuery("");
                      }}
                      className="flex w-full items-center gap-3 px-4 py-3 text-sm text-muted-foreground hover:bg-accent hover:text-foreground transition-colors text-left"
                    >
                      <BookOpen size={14} className="text-primary shrink-0" />
                      {lesson.title}
                    </button>
                  </li>
                ))}
              </motion.ul>
            )}
          </div>
        )}
        <p className="mt-1.5 flex items-center gap-1.5 text-xs text-muted-foreground">
          <Info size={11} />
          Linking a lesson helps others find relevant learning material
        </p>
      </div>

      {errors.submit && (
        <p className="rounded-xl border border-destructive/20 bg-destructive/10 px-4 py-3 text-sm text-destructive">
          {errors.submit}
        </p>
      )}

      <div className="flex gap-3 pt-2">
        <button
          type="button"
          onClick={() => router.back()}
          className="flex-1 rounded-xl border border-border bg-secondary/50 py-3 text-sm text-muted-foreground hover:text-foreground hover:bg-secondary transition-colors"
        >
          Cancel
        </button>
        <motion.button
          type="submit"
          disabled={isLoading}
          className="flex-2 rounded-xl bg-primary hover:bg-primary-hover px-4 py-3 text-sm font-semibold whitespace-nowrap text-primary-foreground sm:px-8 transition-all disabled:opacity-60"
        >
          {isLoading ? "Posting…" : "Post Question"}
        </motion.button>
      </div>
    </form>
  );
}
