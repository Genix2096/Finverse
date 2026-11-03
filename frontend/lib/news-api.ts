import { api } from "@/lib/api";
import type {
  NewsArticle,
  NewsArticleSummary,
  NewsAnalysis,
  NewsBookmark,
  NewsCategory,
  NewsPage,
} from "@/types/news";

const BASE = "/news";

export const newsApi = {
  // ── Listing ──────────────────────────────────────────────────────────────
  getLatest: (page = 0, size = 20) =>
    api.get<NewsPage>(`${BASE}?page=${page}&size=${size}`),

  getFeatured: () =>
    api.get<NewsArticleSummary[]>(`${BASE}/featured`),

  getByCategory: (category: NewsCategory, page = 0, size = 20) =>
    api.get<NewsPage>(`${BASE}/category/${category}?page=${page}&size=${size}`),

  search: (q: string, page = 0, size = 20) =>
    api.get<NewsPage>(`${BASE}/search?q=${encodeURIComponent(q)}&page=${page}&size=${size}`),

  getMarketNews: () =>
    api.get<NewsArticleSummary[]>(`${BASE}/markets`),

  // ── Detail ───────────────────────────────────────────────────────────────
  getBySlug: (slug: string) =>
    api.get<NewsArticle>(`${BASE}/${slug}`),

  // ── Bookmarks ─────────────────────────────────────────────────────────────
  getBookmarks: () =>
    api.get<NewsBookmark[]>(`${BASE}/bookmarks`),

  toggleBookmark: (articleId: string) =>
    api.post<boolean>(`${BASE}/bookmarks/${articleId}`, {}),

  removeBookmark: (articleId: string) =>
    api.delete<boolean>(`${BASE}/bookmarks/${articleId}`),

  // ── AI Analysis ──────────────────────────────────────────────────────────
  analyze: (slug: string) =>
    api.post<NewsAnalysis>(`${BASE}/${slug}/analyze`, {}),
};

// ─── Server-side helpers (for Next.js server components) ─────────────────────

const API_BASE = process.env.NEXT_PUBLIC_API_URL ?? "http://localhost:8080/api";

async function serverFetch<T>(path: string): Promise<T | null> {
  try {
    const res = await fetch(`${API_BASE}${path}`, {
      next: { revalidate: 300 }, // 5 minute cache
      headers: { "Content-Type": "application/json" },
    });
    if (!res.ok) return null;
    const body = await res.json();
    return body.data as T;
  } catch {
    return null;
  }
}

export const newsServerApi = {
  getLatest: (page = 0, size = 20) =>
    serverFetch<NewsPage>(`${BASE}?page=${page}&size=${size}`),

  getFeatured: () =>
    serverFetch<NewsArticleSummary[]>(`${BASE}/featured`),

  getByCategory: (category: NewsCategory, page = 0, size = 20) =>
    serverFetch<NewsPage>(`${BASE}/category/${category}?page=${page}&size=${size}`),

  getMarketNews: () =>
    serverFetch<NewsArticleSummary[]>(`${BASE}/markets`),

  getBySlug: (slug: string) =>
    serverFetch<NewsArticle>(`${BASE}/${slug}`),
};
