"use client";

import { useState } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Menu,
  Flame,
  Search,
  LogOut,
  Sparkles,
  Zap,
  Map,
  Settings,
} from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { ThemeToggle } from "@/components/ui/ThemeToggle";

interface AppHeaderProps {
  onToggleMobileSidebar: () => void;
}

const SECTION_LABELS: Record<string, string> = {
  dashboard: "Dashboard",
  learn: "Curriculum",
  roadmap: "Roadmap",
  agent: "Finance Agent",
  "ai-tutor": "AI Tutor",
  news: "News & Intel",
  calculators: "Calculators",
  quizzes: "Quiz Arena",
  dictionary: "Dictionary",
  community: "Community",
  achievements: "Achievements",
};

export function AppHeader({ onToggleMobileSidebar }: AppHeaderProps) {
  const pathname = usePathname();
  const { user, logout } = useAuth();
  const [profileOpen, setProfileOpen] = useState(false);

  // Derive human-readable section name from pathname
  const sectionKey = pathname.split("/")[1] || "dashboard";
  const formattedSection =
    SECTION_LABELS[sectionKey] ??
    (sectionKey.charAt(0).toUpperCase() +
      sectionKey.slice(1).replace(/-/g, " "));

  return (
    <header className="sticky top-0 z-30 flex h-16 w-full items-center justify-between border-b border-border bg-background/85 px-4 sm:px-6 md:px-8 backdrop-blur-md transition-colors">
      {/* Left: Mobile Toggle & Breadcrumb */}
      <div className="flex items-center gap-3">
        <button
          onClick={onToggleMobileSidebar}
          className="flex h-9 w-9 items-center justify-center rounded-xl border border-border bg-card text-muted-foreground hover:text-foreground lg:hidden transition-colors cursor-pointer"
          aria-label="Toggle navigation menu"
        >
          <Menu size={18} />
        </button>

        {/* Breadcrumb Hierarchy */}
        <nav aria-label="Breadcrumb" className="flex items-center gap-2 text-sm">
          <Link
            href="/dashboard"
            className="text-muted-foreground hover:text-foreground font-medium transition-colors hidden sm:inline"
          >
            FinVerse
          </Link>
          <span className="text-muted-foreground/40 hidden sm:inline" aria-hidden="true">
            /
          </span>
          <span className="font-semibold text-foreground tracking-tight">
            {formattedSection}
          </span>
        </nav>
      </div>

      {/* Right Controls: Search, Streak, Theme Toggle, Profile */}
      <div className="flex items-center gap-2.5 sm:gap-3">
        {/* Dictionary Search Shortcut */}
        <Link
          href="/dictionary"
          className="hidden sm:flex items-center gap-2 text-xs text-muted-foreground hover:text-foreground bg-card border border-border px-3 py-1.5 rounded-lg hover:border-border-strong transition-all"
          title="Search financial dictionary"
        >
          <Search size={14} className="text-muted-foreground" />
          <span className="hidden md:inline">Dictionary</span>
          <kbd className="rounded bg-secondary px-1.5 py-0.5 text-[10px] font-mono text-muted-foreground">
            /
          </kbd>
        </Link>

        {/* Streak Active Status */}
        <div className="hidden xs:flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-card border border-border text-foreground text-xs font-medium shadow-xs">
          <Flame size={14} className="text-primary" />
          <span className="font-mono text-[11px]">Active</span>
        </div>

        {/* Global Dark / Light Theme Toggle */}
        <ThemeToggle />

        {/* User Profile Menu */}
        <div className="relative">
          <button
            onClick={() => setProfileOpen(!profileOpen)}
            className="flex items-center gap-2 p-0.5 rounded-full hover:ring-2 hover:ring-ring transition-all cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
            aria-label="User account menu"
            aria-expanded={profileOpen}
          >
            <div className="h-8 w-8 rounded-lg bg-primary text-primary-foreground flex items-center justify-center text-xs font-bold shadow-xs">
              {user?.firstName?.[0]?.toUpperCase() || "U"}
            </div>
          </button>

          {profileOpen && (
            <>
              <div
                className="fixed inset-0 z-40"
                onClick={() => setProfileOpen(false)}
                aria-hidden="true"
              />
              <div className="absolute right-0 top-full mt-2 w-56 rounded-xl border border-border bg-popover text-popover-foreground p-1.5 shadow-panel z-50 animate-in fade-in-0 zoom-in-95">
                <div className="px-3 py-2 border-b border-border mb-1">
                  <p className="text-xs font-semibold text-foreground truncate">
                    {user?.firstName ? `${user.firstName} ${user.lastName || ""}` : "Learner"}
                  </p>
                  <p className="text-[10px] text-muted-foreground truncate">{user?.email}</p>
                </div>

                <Link
                  href="/agent"
                  onClick={() => setProfileOpen(false)}
                  className="flex w-full items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium text-foreground hover:bg-secondary transition-colors"
                >
                  <Sparkles size={14} className="text-primary" />
                  <span>Finance Agent</span>
                </Link>

                <Link
                  href="/roadmap"
                  onClick={() => setProfileOpen(false)}
                  className="flex w-full items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium text-foreground hover:bg-secondary transition-colors"
                >
                  <Map size={14} className="text-muted-foreground" />
                  <span>Learning Roadmap</span>
                </Link>

                <Link
                  href="/achievements"
                  onClick={() => setProfileOpen(false)}
                  className="flex w-full items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium text-foreground hover:bg-secondary transition-colors"
                >
                  <Zap size={14} className="text-warning" />
                  <span>Achievements</span>
                </Link>

                <Link
                  href="/settings"
                  onClick={() => setProfileOpen(false)}
                  className="flex w-full items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium text-foreground hover:bg-secondary transition-colors"
                >
                  <Settings size={14} className="text-muted-foreground" />
                  <span>Settings</span>
                </Link>

                <div className="my-1 h-px bg-border" role="separator" />

                <button
                  onClick={() => {
                    setProfileOpen(false);
                    logout();
                  }}
                  className="flex w-full items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium text-destructive hover:bg-destructive/10 transition-colors cursor-pointer text-left"
                >
                  <LogOut size={14} />
                  <span>Sign out</span>
                </button>
              </div>
            </>
          )}
        </div>
      </div>
    </header>
  );
}
