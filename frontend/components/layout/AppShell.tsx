"use client";

import { useState } from "react";
import { Sidebar } from "@/components/layout/Sidebar";
import { AccountRestoredNotice } from "@/components/layout/AccountRestoredNotice";
import { AppHeader } from "@/components/layout/AppHeader";
import { RewardsOverlay } from "@/components/rewards/RewardsOverlay";

interface AppShellProps {
  children: React.ReactNode;
}

export function AppShell({ children }: AppShellProps) {
  const [mobileSidebarOpen, setMobileSidebarOpen] = useState(false);

  return (
    <div className="min-h-screen bg-background text-foreground flex antialiased">
      {/* Desktop Sidebar & Mobile Drawer */}
      <Sidebar
        mobileOpen={mobileSidebarOpen}
        onCloseMobile={() => setMobileSidebarOpen(false)}
      />

      {/* Main Workspace Frame */}
      <div className="flex flex-1 flex-col min-w-0 min-h-screen overflow-x-clip">
        <AppHeader
          onToggleMobileSidebar={() => setMobileSidebarOpen((prev) => !prev)}
        />
        <main id="main" tabIndex={-1} className="outline-none flex-1 w-full mx-auto px-4 py-5 sm:px-6 sm:py-7 md:px-8 max-w-[1536px] transition-all">
          <AccountRestoredNotice />
          {children}
        </main>
      </div>
      <RewardsOverlay />
    </div>
  );
}
