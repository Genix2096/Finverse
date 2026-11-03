import { api } from "@/lib/api";
import type {
  DictionaryTermSummary,
  DictionaryTermDetail,
  DictionarySearchResponse,
  DictionaryCategoryDto,
  DictionaryBookmark,
  DictionaryPage,
} from "@/types/dictionary";

const BASE = "/dictionary";

// ─── Browse ───────────────────────────────────────────────────────

export interface BrowseParams {
  category?: string;
  difficulty?: string;
  page?: number;
  size?: number;
  sort?: string;
}

export async function browseDictionary(
  params: BrowseParams = {}
): Promise<DictionaryPage<DictionaryTermSummary>> {
  const q = new URLSearchParams();
  if (params.category)   q.set("category",   params.category);
  if (params.difficulty) q.set("difficulty",  params.difficulty);
  if (params.page != null) q.set("page",      String(params.page));
  if (params.size != null) q.set("size",      String(params.size));
  if (params.sort)       q.set("sort",        params.sort);
  const res = await api.get<DictionaryPage<DictionaryTermSummary>>(
    `${BASE}?${q.toString()}`
  );
  return res.data;
}

// ─── Search ───────────────────────────────────────────────────────

export async function searchDictionary(
  q: string
): Promise<DictionarySearchResponse> {
  const res = await api.get<DictionarySearchResponse>(
    `${BASE}/search?q=${encodeURIComponent(q)}`
  );
  return res.data;
}

// ─── Featured ────────────────────────────────────────────────────

export async function getFeaturedTerms(): Promise<DictionaryTermSummary[]> {
  const res = await api.get<DictionaryTermSummary[]>(`${BASE}/featured`);
  return res.data;
}

// ─── Categories ──────────────────────────────────────────────────

export async function getDictionaryCategories(): Promise<DictionaryCategoryDto[]> {
  const res = await api.get<DictionaryCategoryDto[]>(`${BASE}/categories`);
  return res.data;
}

// ─── Used Letters ─────────────────────────────────────────────────

export async function getUsedLetters(): Promise<string[]> {
  const res = await api.get<string[]>(`${BASE}/letters`);
  return res.data;
}

// ─── Letter Browse ────────────────────────────────────────────────

export async function getTermsByLetter(
  letter: string
): Promise<DictionaryTermSummary[]> {
  const res = await api.get<DictionaryTermSummary[]>(
    `${BASE}/letter/${letter}`
  );
  return res.data;
}

// ─── Recent ──────────────────────────────────────────────────────

export async function getRecentTerms(
  limit = 8
): Promise<DictionaryTermSummary[]> {
  const res = await api.get<DictionaryTermSummary[]>(
    `${BASE}/recent?limit=${limit}`
  );
  return res.data;
}

// ─── Detail ──────────────────────────────────────────────────────

export async function getTermDetail(
  slug: string
): Promise<DictionaryTermDetail> {
  const res = await api.get<DictionaryTermDetail>(`${BASE}/${slug}`);
  return res.data;
}

// ─── Bookmarks ───────────────────────────────────────────────────

export async function getDictionaryBookmarks(): Promise<DictionaryBookmark[]> {
  const res = await api.get<DictionaryBookmark[]>(`${BASE}/bookmarks`);
  return res.data;
}

export async function addDictionaryBookmark(
  termId: string
): Promise<DictionaryBookmark> {
  const res = await api.post<DictionaryBookmark>(
    `${BASE}/bookmarks/${termId}`,
    {}
  );
  return res.data;
}

export async function removeDictionaryBookmark(termId: string): Promise<void> {
  await api.delete<void>(`${BASE}/bookmarks/${termId}`);
}
