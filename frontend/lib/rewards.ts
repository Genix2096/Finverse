import type { Badge } from "@/types/quiz";

/** What finishing a lesson or quiz earned. Both are empty most of the time. */
export interface Rewards {
  /** Streak length, only when it just went up */
  streak?: number | null;
  badges?: Badge[];
}

const REWARDS_EVENT = "finverse:rewards";
const STREAK_LANDED_EVENT = "finverse:streak-landed";

/** Elements that rewards fly to carry this attribute */
export const FLY_TO = { streak: { "data-fly-to": "streak" }, avatar: { "data-fly-to": "avatar" } };

/** These streaks also earn a badge, so they get a bigger fire */
export const BIG_STREAKS = [3, 7, 30];

export function streakLabel(days: number): string {
  return `${days} day streak`;
}

function on<T>(name: string, listener: (detail: T) => void): () => void {
  const handler = (event: Event) => listener((event as CustomEvent<T>).detail);
  window.addEventListener(name, handler);
  return () => window.removeEventListener(name, handler);
}

/** Plays the animations for these rewards. Does nothing when there are none. */
export function announceRewards({ streak, badges }: Rewards): void {
  if (!streak && !badges?.length) return;
  window.dispatchEvent(new CustomEvent<Rewards>(REWARDS_EVENT, { detail: { streak, badges } }));
}

export const onRewards = (listener: (rewards: Rewards) => void) => on(REWARDS_EVENT, listener);

/** The fire reached the counter in the top bar */
export function streakLanded(days: number): void {
  window.dispatchEvent(new CustomEvent<number>(STREAK_LANDED_EVENT, { detail: days }));
}

export const onStreakLanded = (listener: (days: number) => void) => on(STREAK_LANDED_EVENT, listener);
