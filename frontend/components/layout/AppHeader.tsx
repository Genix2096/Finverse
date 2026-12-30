"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Menu,
  LogOut,
  Sparkles,
  Zap,
  Map,
  Settings,
  User,
} from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { HeaderSearch } from "@/components/layout/HeaderSearch";
import { HeaderStreak } from "@/components/layout/HeaderStreak";
import {
  Dropdown,
  DropdownItem,
  DropdownMenu,
  DropdownSeparator,
  DropdownTrigger,
} from "@/components/ui/Dropdown";
import { ThemeToggle } from "@/components/ui/ThemeToggle";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { FLY_TO } from "@/lib/rewards";

interface AppHeaderProps {
  onToggleMobileSidebar: () => void;
}

const SECTION_LABELS: Record<string, string> = {
  dashboard: "Dashboard",
  learn: "Curriculum",
  roadmap: "Roadmap",
  saved: "Saved",
  agent: "Finance Agent",
  "ai-tutor": "AI Tutor",
  news: "News and Intel",
  calculators: "Calculators",
  quizzes: "Quiz Arena",
  dictionary: "Dictionary",
  community: "Community",
  achievements: "Achievements",
  profile: "Profile",
  settings: "Settings",
};

export function AppHeader({ onToggleMobileSidebar }: AppHeaderProps) {
  const pathname = usePathname();
  const { user, logout } = useAuth();

  // Derive human-readable section name from pathname
  const sectionKey = pathname.split("/")[1] || "dashboard";
  const formattedSection =
    SECTION_LABELS[sectionKey] ??
    (sectionKey.charAt(0).toUpperCase() +
      sectionKey.slice(1).replace(/-/g, " "));

  return (
    <header className="sticky top-0 z-30 flex h-16 w-full items-center justify-between border-b border-border bg-background px-4 sm:px-6 md:px-8 transition-colors">
      {/* Left: Mobile Toggle & Breadcrumb */}
      <div className="flex min-w-0 items-center gap-3">
        <button
          onClick={onToggleMobileSidebar}
          className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl border border-border bg-card text-muted-foreground hover:text-foreground lg:hidden transition-colors cursor-pointer"
          aria-label="Toggle navigation menu"
        >
          <Menu size={18} />
        </button>

        {/* Breadcrumb Hierarchy */}
        <nav aria-label="Breadcrumb" className="flex min-w-0 items-center gap-2 text-sm">
          <Link
            href="/dashboard"
            className="text-muted-foreground hover:text-foreground font-medium transition-colors hidden sm:inline"
          >
            FinVerse
          </Link>
          <span className="text-muted-foreground/40 hidden sm:inline" aria-hidden="true">
            /
          </span>
          <span className="truncate font-semibold text-foreground">
            {formattedSection}
          </span>
        </nav>
      </div>

      {/* Right Controls: Search, Streak, Theme Toggle, Profile */}
      <div className="flex shrink-0 items-center gap-2 pl-2 sm:gap-3">
        <HeaderSearch />

        <HeaderStreak />

        {/* Global Dark / Light Theme Toggle */}
        <ThemeToggle />

        {/* User Profile Menu */}
        <Dropdown>
          <DropdownTrigger>
            <button
              {...FLY_TO.avatar}
              type="button"
              className="flex items-center rounded-full p-0.5 cursor-pointer"
              aria-label="User account menu"
            >
              <UserAvatar look={user} size={36} />
            </button>
          </DropdownTrigger>
          <DropdownMenu
            aria-label="Account"
            className="w-56"
            header={
              <div className="px-3 py-2 border-b border-border mb-1">
                <p className="text-xs font-semibold text-foreground truncate">
                  {user?.firstName ? `${user.firstName} ${user.lastName || ""}` : "Learner"}
                </p>
                <p className="text-xs text-muted-foreground truncate">{user?.email}</p>
              </div>
            }
          >
            <DropdownItem href="/profile" icon={<User size={14} />}>Profile</DropdownItem>
            <DropdownItem href="/agent" icon={<Sparkles size={14} />}>Finance Agent</DropdownItem>
            <DropdownItem href="/roadmap" icon={<Map size={14} />}>Learning Roadmap</DropdownItem>
            <DropdownItem href="/achievements" icon={<Zap size={14} />}>Achievements</DropdownItem>
            <DropdownItem href="/settings" icon={<Settings size={14} />}>Settings</DropdownItem>
            <DropdownSeparator />
            <DropdownItem destructive onClick={() => logout()} icon={<LogOut size={14} className="text-destructive" />}>
              Sign out
            </DropdownItem>
          </DropdownMenu>
        </Dropdown>
      </div>
    </header>
  );
}
