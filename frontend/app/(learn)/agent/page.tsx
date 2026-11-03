import type { Metadata } from "next";
import AgentDashboard from "@/components/agent/AgentDashboard";

export const metadata: Metadata = {
  title: "Personal Finance Intelligence Agent | FinVerse",
  description:
    "Your Personal Finance Intelligence Agent. Get AI-powered, personalised learning recommendations based on your goals, quiz performance, and learning progress.",
};

export default function AgentPage() {
  return <AgentDashboard />;
}
