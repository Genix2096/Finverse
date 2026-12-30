import { notFound } from "next/navigation";
import { BACKEND_URL } from "@/lib/backend-url";

// For server components. Browsers use lib/api.ts instead.

function request(path: string): Promise<Response> {
  return fetch(`${BACKEND_URL}${path}`, {
    next: { revalidate: 300 }, // 5 minute cache
    headers: { "Content-Type": "application/json" },
  });
}

/** Null if there is nothing to show, for whatever reason. */
export async function serverFetch<T>(path: string): Promise<T | null> {
  try {
    const res = await request(path);
    return res.ok ? ((await res.json()).data as T) : null;
  } catch {
    return null;
  }
}

/**
 * Loads what a page is about. If it doesn't exist, visitors get the "page not found" page,
 * and search engines are told not to list the address.
 *
 * @returns null if the backend can't be reached. The page may well exist then.
 */
export async function loadPageData<T>(path: string): Promise<T | null> {
  let res: Response;
  try {
    res = await request(path);
  } catch {
    return null;
  }
  if (res.status === 404) notFound();
  return res.ok ? ((await res.json()).data as T) : null;
}
