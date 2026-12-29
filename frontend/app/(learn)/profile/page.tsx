import type { Metadata } from "next";
import { ProfileClient } from "@/components/profile/ProfileClient";

export const metadata: Metadata = {
  title: "Profile",
  description: "Your FinVerse profile and progress.",
};

export default function ProfilePage() {
  return <ProfileClient />;
}
