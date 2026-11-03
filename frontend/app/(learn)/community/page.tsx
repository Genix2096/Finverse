import type { Metadata } from "next";
import { Suspense } from "react";
import CommunityPageClient from "./_page";

export const metadata: Metadata = {
  title: "Finance Community | FinVerse",
  description:
    "Join thousands of FinVerse learners asking questions, sharing insights, and discussing personal finance, investing, taxes, and more.",
  openGraph: {
    title: "Finance Community | FinVerse",
    description: "Ask questions, discuss financial concepts, and help fellow learners.",
    type: "website",
  },
};

export default function CommunityPage() {
  return (
    <Suspense fallback={null}>
      <CommunityPageClient />
    </Suspense>
  );
}
