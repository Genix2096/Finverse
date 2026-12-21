import type { Metadata } from "next";
import { AuthCard } from "@/components/auth/AuthCard";
import { ResetPasswordForm } from "@/components/auth/ResetPasswordForm";

export const metadata: Metadata = {
  title: "Choose a New Password",
  description: "Choose a new password for your FinVerse account.",
};

export default function ResetPasswordPage() {
  return (
    <AuthCard
      title="Choose a new password"
      subtitle="You'll be signed out on all your devices"
      footerText="Link not working?"
      footerLinkText="Request a new one"
      footerLinkHref="/forgot-password"
    >
      <ResetPasswordForm />
    </AuthCard>
  );
}
