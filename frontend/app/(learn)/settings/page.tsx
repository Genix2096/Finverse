import type { Metadata } from "next";
import { AccountSettings } from "@/components/settings/AccountSettings";
import { PageContainer } from "@/components/ui/PageContainer";

export const metadata: Metadata = {
  title: "Settings",
  description: "Your FinVerse account.",
};

export default function SettingsPage() {
  return (
    <PageContainer size="sm">
      <AccountSettings />
    </PageContainer>
  );
}
