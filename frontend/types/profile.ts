import type { Badge, StreakDto, XpSummary } from "@/types/quiz";

/** Keys of the backend's AvatarBackground. Each one is a theme colour, see UserAvatar */
export type AvatarBackground = "GREEN" | "MINT" | "TEAL" | "FOREST" | "BLUE" | "PEACH" | "MIST" | "SAGE";

/** Keys of the backend's AvatarFrame, which also decides who has unlocked them */
export type AvatarFrame = "WEEK_FLAME" | "MONTH_FLAME" | "PATHFINDER" | "BULLSEYE" | "QUIZ_CHAMPION" | "SCHOLAR";

/** How somebody appears in the app */
export interface AvatarLook {
  /** 1 to 10: public/avatars/{avatarId}.svg */
  avatarId: number;
  avatarBg: AvatarBackground;
  selectedFrame: AvatarFrame | null;
}

export interface FrameOption {
  key: AvatarFrame;
  name: string;
  /** How to unlock it, e.g. "Learn 7 days in a row" */
  requirement: string;
  unlocked: boolean;
}

/** GET /users/me/profile */
export interface Profile extends AvatarLook {
  firstName: string;
  lastName: string;
  username: string;
  /** Null if the username may be changed now */
  usernameChangeAllowedAt: string | null;
  dateOfBirth: string | null;
  memberSince: string;
  frames: FrameOption[];
  xp: XpSummary;
  streak: StreakDto;
}

/** Active days from `from` to `to` (the server's today), as yyyy-mm-dd */
export interface Activity {
  from: string;
  to: string;
  activeDays: string[];
}

export interface EarnedBadge extends Badge {
  /** 1 to 3 if pinned */
  pinnedPosition: number | null;
}

export interface Certificate {
  pathTitle: string;
  pathSlug: string;
  completedAt: string;
}

export interface TopicScore {
  name: string;
  averageScore: number;
  attempts: number;
}

export interface QuizStats {
  attempts: number;
  averageScore: number;
  /** Both null until quizzes in two topics have different scores */
  strongest: TopicScore | null;
  weakest: TopicScore | null;
}

/** GET /users/me/profile/progress */
export interface ProfileProgress {
  activity: Activity;
  badges: EarnedBadge[];
  certificates: Certificate[];
  quizStats: QuizStats;
}

export interface UsernameAvailability {
  status: "AVAILABLE" | "TAKEN" | "INVALID";
  message: string;
}

export interface ProfileDetails {
  firstName: string;
  lastName: string;
  dateOfBirth: string | null;
}
