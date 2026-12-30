import { useEffect, useSyncExternalStore } from "react";
import { newsApi } from "@/lib/news-api";

// The news pages are the same for everyone and kept for five minutes, so they can't
// say what a user has saved. All bookmark buttons on a page share this list instead.

let savedIds: ReadonlySet<string> | null = null;
let owner: string | null = null;
const listeners = new Set<() => void>();

function update(next: ReadonlySet<string> | null) {
  savedIds = next;
  listeners.forEach((listener) => listener());
}

function subscribe(listener: () => void) {
  listeners.add(listener);
  return () => {
    listeners.delete(listener);
  };
}

async function load(userId: string) {
  if (owner === userId) return;
  owner = userId;
  update(null);
  try {
    const res = await newsApi.getBookmarks();
    if (owner === userId) update(new Set(res.data.map((b) => b.articleId)));
  } catch {
    if (owner === userId) owner = null; // the next button tries again
  }
}

/** The ids of the articles the user has saved, or null while that isn't known. */
export function useSavedNews(userId: string | undefined): ReadonlySet<string> | null {
  useEffect(() => {
    if (userId) void load(userId);
  }, [userId]);
  const ids = useSyncExternalStore(subscribe, () => savedIds, () => null);
  return userId && userId === owner ? ids : null;
}

export async function setNewsSaved(articleId: string, saved: boolean): Promise<void> {
  if (saved) await newsApi.addBookmark(articleId);
  else await newsApi.removeBookmark(articleId);
  if (!savedIds) return;
  const next = new Set(savedIds);
  if (saved) next.add(articleId);
  else next.delete(articleId);
  update(next);
}
