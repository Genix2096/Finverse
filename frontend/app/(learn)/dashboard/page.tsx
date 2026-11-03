import type { Metadata } from "next";
import DashboardClient from "./DashboardClient";

export const metadata: Metadata = {
  title: "Dashboard — FinVerse",
  description:
    "Your personal finance learning dashboard. Track XP, streaks, lessons, quiz scores, badges, and more.",
};

/**
 * Dashboard page — renders the authenticated user's personal hub.
 * All data fetching is done client-side (JWT from localStorage).
 */
export default function DashboardPage() {
  return <DashboardClient />;
}
