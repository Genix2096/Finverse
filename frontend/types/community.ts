import type { AvatarLook } from "@/types/profile";

// ─── Community Category ──────────────────────────────────────────
export interface CommunityCategory {
  id: string;
  name: string;
  slug: string;
  description: string;
  icon: string;
  color: string;
  displayOrder: number;
  postCount: number;
}

// ─── Community User ──────────────────────────────────────────────
/** All that the forum shows about an author */
export interface CommunityUser extends Omit<AvatarLook, "avatarId"> {
  /** Null for a deleted account, which gets a neutral icon */
  avatarId: number | null;
  username: string;
  level: number;
}

// ─── Community Post Summary ──────────────────────────────────────
export interface CommunityPostSummary {
  id: string;
  title: string;
  slug: string;
  contentPreview: string;
  author: CommunityUser;
  category: CommunityCategory;
  relatedLessonTitle: string | null;
  relatedLessonSlug: string | null;
  solved: boolean;
  pinned: boolean;
  locked: boolean;
  viewCount: number;
  likeCount: number;
  replyCount: number;
  likedByCurrentUser: boolean;
  bookmarkedByCurrentUser: boolean;
  createdAt: string;
  updatedAt: string;
}

// ─── Community Post Detail ───────────────────────────────────────
export interface CommunityPostDetail {
  id: string;
  title: string;
  slug: string;
  content: string;
  author: CommunityUser;
  category: CommunityCategory;
  relatedLessonId: string | null;
  relatedLessonTitle: string | null;
  relatedLessonSlug: string | null;
  relatedLessonCategorySlug?: string | null;
  relatedLessonDescription: string | null;
  solved: boolean;
  pinned: boolean;
  locked: boolean;
  viewCount: number;
  likeCount: number;
  replyCount: number;
  likedByCurrentUser: boolean;
  bookmarkedByCurrentUser: boolean;
  ownedByCurrentUser: boolean;
  createdAt: string;
  updatedAt: string;
}

// ─── Community Reply ─────────────────────────────────────────────
export interface CommunityReply {
  id: string;
  postId: string;
  parentReplyId: string | null;
  author: CommunityUser;
  content: string;
  accepted: boolean;
  /** Deleted by its author, but still listed without its text because others have answered it */
  deleted: boolean;
  likeCount: number;
  likedByCurrentUser: boolean;
  ownedByCurrentUser: boolean;
  children: CommunityReply[];
  createdAt: string;
  updatedAt: string;
}

// ─── Community Stats ─────────────────────────────────────────────
export interface CommunityStats {
  totalPosts: number;
  totalReplies: number;
  solvedPosts: number;
  totalMembers: number;
}

// ─── Community Feed Page ─────────────────────────────────────────
export interface CommunityPage<T> {
  content: T[];
  totalElements: number;
  totalPages: number;
  number: number;
  size: number;
  first: boolean;
  last: boolean;
}

// ─── Report Reasons ──────────────────────────────────────────────
export type ReportReason =
  | "SPAM"
  | "MISINFORMATION"
  | "HARASSMENT"
  | "OFF_TOPIC"
  | "FINANCIAL_SCAM"
  | "INAPPROPRIATE_CONTENT"
  | "OTHER";

// ─── Request Types ───────────────────────────────────────────────
export interface CreatePostPayload {
  title: string;
  categoryId: string;
  content: string;
  lessonId?: string;
}

export interface UpdatePostPayload {
  title: string;
  content: string;
}

export interface CreateReplyPayload {
  content: string;
  parentReplyId?: string;
}

export interface ReportPayload {
  reason: ReportReason;
  details?: string;
}

// ─── Sort Options ────────────────────────────────────────────────
export type CommunitySortOption = "latest" | "popular" | "unanswered" | "most-replied";

export interface CommunityFeedParams {
  category?: string;
  search?: string;
  sort?: CommunitySortOption;
  page?: number;
  size?: number;
}
