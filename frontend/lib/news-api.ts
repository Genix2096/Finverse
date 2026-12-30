import { api } from "@/lib/api";
import { serverFetch } from "@/lib/server-fetch";
import type {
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

  getByCategory: (category: NewsCategory, page = 0, size = 20) =>
    api.get<NewsPage>(`${BASE}/category/${category}?page=${page}&size=${size}`),

  search: (q: string, page = 0, size = 20) =>
    api.get<NewsPage>(`${BASE}/search?q=${encodeURIComponent(q)}&page=${page}&size=${size}`),

  // ── Bookmarks ─────────────────────────────────────────────────────────────
  getBookmarks: () =>
    api.get<NewsBookmark[]>(`${BASE}/bookmarks`),

  addBookmark: (articleId: string) =>
    api.post<void>(`${BASE}/bookmarks/${articleId}`, {}),

  removeBookmark: (articleId: string) =>
    api.delete<void>(`${BASE}/bookmarks/${articleId}`),

  // ── AI Analysis ──────────────────────────────────────────────────────────
  analyze: (slug: string) =>
    api.post<NewsAnalysis>(`${BASE}/${slug}/analyze`, {}),
};

// ─── Server-side helpers (for Next.js server components) ─────────────────────

export const newsServerApi = {
  getLatest: (page = 0, size = 20) =>
    serverFetch<NewsPage>(`${BASE}?page=${page}&size=${size}`),

  getFeatured: () =>
    serverFetch<NewsArticleSummary[]>(`${BASE}/featured`),

  getMarketNews: () =>
    serverFetch<NewsArticleSummary[]>(`${BASE}/markets`),
};
