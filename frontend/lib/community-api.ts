import { api } from "@/lib/api";
import type {
  CommunityCategory,
  CommunityPostSummary,
  CommunityPostDetail,
  CommunityReply,
  CommunityStats,
  CommunityPage,
  CommunityFeedParams,
  CreatePostPayload,
  UpdatePostPayload,
  CreateReplyPayload,
  ReportPayload,
} from "@/types/community";

const BASE = "/community";

// ─── Categories ───────────────────────────────────────────────────

// Match the limits in the backend's request DTOs
export const MAX_POST_LENGTH = 10_000;
export const MAX_REPLY_LENGTH = 5_000;

export async function getCommunityCategories(): Promise<CommunityCategory[]> {
  const res = await api.get<CommunityCategory[]>(`${BASE}/categories`);
  return res.data;
}

// ─── Feed ─────────────────────────────────────────────────────────

export async function getCommunityFeed(
  params: CommunityFeedParams = {}
): Promise<CommunityPage<CommunityPostSummary>> {
  const q = new URLSearchParams();
  if (params.category) q.set("category", params.category);
  if (params.search)   q.set("search",   params.search);
  if (params.sort)     q.set("sort",     params.sort);
  if (params.page != null) q.set("page", String(params.page));
  if (params.size != null) q.set("size", String(params.size));
  const res = await api.get<CommunityPage<CommunityPostSummary>>(
    `${BASE}/posts?${q.toString()}`
  );
  return res.data;
}

// ─── Post Detail ─────────────────────────────────────────────────

export async function getPostBySlug(slug: string): Promise<CommunityPostDetail> {
  const res = await api.get<CommunityPostDetail>(`${BASE}/posts/${slug}`);
  return res.data;
}

// ─── Create Post ─────────────────────────────────────────────────

export async function createPost(payload: CreatePostPayload): Promise<CommunityPostDetail> {
  const res = await api.post<CommunityPostDetail>(`${BASE}/posts`, payload);
  return res.data;
}

// ─── Update Post ─────────────────────────────────────────────────

export async function updatePost(
  postId: string,
  payload: UpdatePostPayload
): Promise<CommunityPostDetail> {
  const res = await api.put<CommunityPostDetail>(`${BASE}/posts/${postId}`, payload);
  return res.data;
}

// ─── Delete Post ─────────────────────────────────────────────────

export async function deletePost(postId: string): Promise<void> {
  await api.delete<void>(`${BASE}/posts/${postId}`);
}

// ─── Mark Solved ─────────────────────────────────────────────────

export async function markPostSolved(postId: string): Promise<CommunityPostDetail> {
  const res = await api.post<CommunityPostDetail>(`${BASE}/posts/${postId}/solve`, {});
  return res.data;
}

// ─── Accept Reply ─────────────────────────────────────────────────

export async function acceptReply(
  postId: string,
  replyId: string
): Promise<CommunityReply> {
  const res = await api.post<CommunityReply>(
    `${BASE}/posts/${postId}/accept-reply/${replyId}`,
    {}
  );
  return res.data;
}

// ─── Replies ─────────────────────────────────────────────────────

export async function getReplies(
  postId: string,
  page = 0,
  size = 50
): Promise<CommunityPage<CommunityReply>> {
  const res = await api.get<CommunityPage<CommunityReply>>(
    `${BASE}/posts/${postId}/replies?page=${page}&size=${size}`
  );
  return res.data;
}

export async function createReply(
  postId: string,
  payload: CreateReplyPayload
): Promise<CommunityReply> {
  const res = await api.post<CommunityReply>(
    `${BASE}/posts/${postId}/replies`,
    payload
  );
  return res.data;
}

export async function updateReply(
  replyId: string,
  content: string
): Promise<CommunityReply> {
  const res = await api.put<CommunityReply>(`${BASE}/replies/${replyId}`, { content });
  return res.data;
}

export async function deleteReply(replyId: string): Promise<void> {
  await api.delete<void>(`${BASE}/replies/${replyId}`);
}

// ─── Likes ───────────────────────────────────────────────────────

export async function togglePostLike(postId: string): Promise<{ liked: boolean }> {
  const res = await api.post<{ liked: boolean }>(`${BASE}/posts/${postId}/like`, {});
  return res.data;
}

export async function toggleReplyLike(replyId: string): Promise<{ liked: boolean }> {
  const res = await api.post<{ liked: boolean }>(`${BASE}/replies/${replyId}/like`, {});
  return res.data;
}

// ─── Bookmarks ───────────────────────────────────────────────────

export async function getCommunityBookmarks(): Promise<CommunityPostSummary[]> {
  const res = await api.get<CommunityPostSummary[]>(`${BASE}/bookmarks`);
  return res.data;
}

export async function addCommunityBookmark(postId: string): Promise<void> {
  await api.post<void>(`${BASE}/posts/${postId}/bookmark`, {});
}

export async function removeCommunityBookmark(postId: string): Promise<void> {
  await api.delete<void>(`${BASE}/posts/${postId}/bookmark`);
}

// ─── Reports ─────────────────────────────────────────────────────

export async function reportPost(
  postId: string,
  payload: ReportPayload
): Promise<void> {
  await api.post<void>(`${BASE}/posts/${postId}/report`, payload);
}

export async function reportReply(
  replyId: string,
  payload: ReportPayload
): Promise<void> {
  await api.post<void>(`${BASE}/replies/${replyId}/report`, payload);
}

// ─── Stats ───────────────────────────────────────────────────────

export async function getCommunityStats(): Promise<CommunityStats> {
  const res = await api.get<CommunityStats>(`${BASE}/stats`);
  return res.data;
}

// ─── User Activity ────────────────────────────────────────────────

export async function getUserCommunityPosts(
  userId: string,
  page = 0,
  size = 20
): Promise<CommunityPage<CommunityPostSummary>> {
  const res = await api.get<CommunityPage<CommunityPostSummary>>(
    `${BASE}/users/${userId}/posts?page=${page}&size=${size}`
  );
  return res.data;
}
