import type { Metadata } from "next";
import { AuthCard } from "@/components/auth/AuthCard";
import { ForgotPasswordForm } from "@/components/auth/ForgotPasswordForm";

export const metadata: Metadata = {
  title: "Forgot Password",
  description: "Get a link to choose a new FinVerse password.",
};

export default function ForgotPasswordPage() {
  return (
    <AuthCard
      title="Forgot your password?"
      subtitle="Enter your email address and we'll send you a link to choose a new one"
      footerText="Remembered it?"
      footerLinkText="Sign in"
      footerLinkHref="/login"
    >
      <ForgotPasswordForm />
    </AuthCard>
  );
}
