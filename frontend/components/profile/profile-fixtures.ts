import type { EarnedBadge, Profile } from "@/types/profile";

/** Sample data for the tests in this folder */
export const profile: Profile = {
  firstName: "Asha",
  lastName: "Rao",
  username: "asha1111",
  usernameChangeAllowedAt: null,
  dateOfBirth: "1999-05-04",
  memberSince: "2026-06-01T10:00:00",
  avatarId: 3,
  avatarBg: "GREEN",
  selectedFrame: null,
  frames: [
    { key: "WEEK_FLAME", name: "Week flame", requirement: "Learn 7 days in a row", unlocked: true },
    { key: "MONTH_FLAME", name: "Month flame", requirement: "Learn 30 days in a row", unlocked: false },
  ],
  xp: {
    totalXp: 120, level: 2, xpForCurrentLevel: 100, xpForNextLevel: 250, xpProgressInLevel: 20,
    xpNeededForNextLevel: 150, progressPercent: 13, levelTitle: "Learner",
  },
  streak: { currentStreak: 3, longestStreak: 7, lastActivityDate: "2026-12-22", activeToday: true },
};

export const badge = (id: string, pinnedPosition: number | null = null): EarnedBadge => ({
  id, code: id, name: `Badge ${id}`, description: "", icon: "🏅", color: "", earned: true, earnedAt: "2026-12-01T10:00:00", pinnedPosition,
});
