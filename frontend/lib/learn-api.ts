import { api } from "@/lib/api";
import type {
  Category,
  LessonSummary,
  LessonDetail,
  LessonProgress,
  ProgressRequest,
  Bookmark,
} from "@/types/learn";

// ─── Categories ───────────────────────────────────────────────────

export async function getCategories(): Promise<Category[]> {
  const res = await api.get<Category[]>("/categories");
  return res.data;
}

export async function getCategory(slug: string): Promise<Category> {
  const res = await api.get<Category>(`/categories/${slug}`);
  return res.data;
}

export async function getLessonsByCategory(
  categorySlug: string
): Promise<LessonSummary[]> {
  const res = await api.get<LessonSummary[]>(
    `/categories/${categorySlug}/lessons`
  );
  return res.data;
}

// ─── Lessons ──────────────────────────────────────────────────────

export async function getLessons(params?: {
  page?: number;
  size?: number;
  difficulty?: string;
  category?: string;
  search?: string;
}): Promise<LessonSummary[]> {
  const query = new URLSearchParams();
  if (params?.page !== undefined) query.set("page", String(params.page));
  if (params?.size !== undefined) query.set("size", String(params.size));
  if (params?.difficulty) query.set("difficulty", params.difficulty);
  if (params?.category) query.set("category", params.category);
  if (params?.search) query.set("search", params.search);
  const qs = query.toString();
  const res = await api.get<LessonSummary[]>(`/lessons${qs ? `?${qs}` : ""}`);
  return res.data;
}

/** Finds lessons by title, description or category name */
export async function searchLessons(q: string): Promise<LessonSummary[]> {
  const res = await api.get<LessonSummary[]>(`/lessons/search?q=${encodeURIComponent(q)}`);
  return res.data;
}

export async function getLesson(slug: string): Promise<LessonDetail> {
  const res = await api.get<LessonDetail>(`/lessons/${slug}`);
  return res.data;
}

// ─── Progress (auth required) ─────────────────────────────────────

export async function getProgress(): Promise<LessonProgress[]> {
  const res = await api.get<LessonProgress[]>("/progress");
  return res.data;
}

export async function upsertProgress(
  request: ProgressRequest
): Promise<LessonProgress> {
  const res = await api.post<LessonProgress>("/progress", request);
  return res.data;
}

// ─── Bookmarks (auth required) ───────────────────────────────────

export async function getBookmarks(): Promise<Bookmark[]> {
  const res = await api.get<Bookmark[]>("/bookmarks");
  return res.data;
}

export async function addBookmark(lessonId: string): Promise<void> {
  await api.post("/bookmarks", { lessonId });
}

export async function removeBookmark(lessonId: string): Promise<void> {
  await api.delete(`/bookmarks/${lessonId}`);
}
