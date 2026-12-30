"use client";

import { useRef, useState } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { motion, AnimatePresence } from "framer-motion";
import {
  LayoutDashboard,
  Sparkles,
  BookOpen,
  Map,
  Calculator,
  Bot,
  Trophy,
  Award,
  Users,
  BookMarked,
  Bookmark,
  Newspaper,
  ChevronLeft,
  ChevronRight,
  X,
  LogOut,
} from "lucide-react";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { LogoMark } from "@/components/ui/Logo";
import { useFocusTrap } from "@/lib/useFocusTrap";
import { cn } from "@/lib/utils";
import { useAuth } from "@/context/AuthContext";

interface NavGroup {
  title: string;
  items: {
    label: string;
    href: string;
    icon: React.ElementType;
    badge?: string;
  }[];
}

const navGroups: NavGroup[] = [
  {
    title: "Workspace",
    items: [
      { label: "Dashboard", href: "/dashboard", icon: LayoutDashboard },
      { label: "Curriculum", href: "/learn", icon: BookOpen },
      { label: "Roadmap", href: "/roadmap", icon: Map },
      { label: "Saved", href: "/saved", icon: Bookmark },
    ],
  },
  {
    title: "Intelligence and AI",
    items: [
      { label: "Finance Agent", href: "/agent", icon: Sparkles, badge: "AI" },
      { label: "AI Tutor", href: "/ai-tutor", icon: Bot, badge: "AI" },
      { label: "News and Intel", href: "/news", icon: Newspaper },
    ],
  },
  {
    title: "Tools and practice",
    items: [
      { label: "Calculators", href: "/calculators", icon: Calculator },
      { label: "Quiz Arena", href: "/quizzes", icon: Trophy },
      { label: "Dictionary", href: "/dictionary", icon: BookMarked },
    ],
  },
  {
    title: "Community",
    items: [
      { label: "Discussions", href: "/community", icon: Users },
      { label: "Achievements", href: "/achievements", icon: Award },
    ],
  },
];

interface SidebarProps {
  defaultCollapsed?: boolean;
  mobileOpen?: boolean;
  onCloseMobile?: () => void;
}

export function Sidebar({
  defaultCollapsed = false,
  mobileOpen = false,
  onCloseMobile,
}: SidebarProps) {
  const [collapsed, setCollapsed] = useState(defaultCollapsed);
  const pathname = usePathname();
  const { user, logout } = useAuth();

  const drawerRef = useRef<HTMLDivElement>(null);
  useFocusTrap(drawerRef, mobileOpen, () => onCloseMobile?.());

  const isExpanded = !collapsed || mobileOpen;
  const onProfile = pathname.startsWith("/profile");

  const sidebarContent = (
    <div className="flex h-full flex-col bg-sidebar text-sidebar-foreground overflow-hidden [--ring:var(--sidebar-ring)]">
      {/* Brand Header */}
      <div className="flex h-16 items-center justify-between px-4 mt-2 shrink-0">
        <Link href="/dashboard" aria-label="FinVerse dashboard" className="flex items-center gap-3 rounded-md">
          <LogoMark />
          {isExpanded && (
            <span className="font-heading text-xl font-semibold text-sidebar-foreground leading-none">
              FinVerse
            </span>
          )}
        </Link>

        {mobileOpen && onCloseMobile && (
          <button
            onClick={onCloseMobile}
            className="flex h-8 w-8 items-center justify-center rounded-lg text-sidebar-muted hover:text-sidebar-foreground hover:bg-sidebar-accent lg:hidden cursor-pointer"
            aria-label="Close menu"
          >
            <X size={18} />
          </button>
        )}
      </div>

      {/* Navigation Groups */}
      <nav className="flex-1 overflow-y-auto px-2.5 py-3.5 space-y-4">
        {navGroups.map((group) => (
          <div key={group.title} className="space-y-1">
            {isExpanded && (
              <p className="px-3 text-xs font-medium text-sidebar-muted mb-1.5">
                {group.title}
              </p>
            )}
            <ul className="space-y-0.5">
              {group.items.map((item) => {
                const isActive =
                  pathname === item.href ||
                  (item.href !== "/" && pathname.startsWith(item.href));

                return (
                  <li key={item.href}>
                    <Link
                      href={item.href}
                      onClick={onCloseMobile}
                      aria-current={isActive ? "page" : undefined}
                      className={cn(
                        "group relative flex items-center gap-3 px-3 py-2 text-sm rounded-lg transition-colors duration-150",
                        isActive
                          ? "bg-sidebar-accent text-sidebar-accent-foreground font-medium"
                          : "text-sidebar-muted hover:bg-sidebar-accent/50 hover:text-sidebar-foreground",
                        !isExpanded && "justify-center px-2"
                      )}
                      title={!isExpanded ? item.label : undefined}
                    >
                      <item.icon
                        size={17}
                        className={cn(
                          "shrink-0 transition-colors",
                          isActive
                            ? "text-sidebar-primary"
                            : "text-sidebar-muted group-hover:text-sidebar-foreground"
                        )}
                      />
                      {isExpanded && (
                        <span className="flex-1 truncate">{item.label}</span>
                      )}
                      {isExpanded && item.badge && (
                        <span
                          className={cn(
                            "rounded-md border px-1.5 text-xs font-medium",
                            isActive
                              ? "border-sidebar-accent-foreground/30 text-sidebar-accent-foreground"
                              : "border-sidebar-border text-sidebar-muted"
                          )}
                        >
                          {item.badge}
                        </span>
                      )}
                    </Link>
                  </li>
                );
              })}
            </ul>
          </div>
        ))}
      </nav>

      {/* User Area & Collapse Button */}
      <div className="border-t border-sidebar-border p-2.5 space-y-2 bg-sidebar shrink-0">
        {user && (
          <div
            className={cn(
              "flex items-center rounded-xl transition-colors",
              onProfile ? "bg-sidebar-accent" : "bg-sidebar-accent/50 hover:bg-sidebar-accent",
              isExpanded && "pr-2"
            )}
          >
            <Link
              href="/profile"
              onClick={onCloseMobile}
              aria-label={isExpanded ? undefined : "Your profile"}
              aria-current={onProfile ? "page" : undefined}
              title="Your profile"
              className={cn(
                "flex min-w-0 flex-1 items-center gap-2.5 rounded-xl p-2",
                !isExpanded && "justify-center p-1.5"
              )}
            >
              <UserAvatar look={user} size={36} />
              {isExpanded && (
                <span className="min-w-0 flex-1">
                  <span className="sr-only">Your profile: </span>
                  <span className="block truncate text-sm font-medium text-sidebar-foreground">
                    {user.firstName ? `${user.firstName} ${user.lastName || ""}` : "Learner"}
                  </span>
                  <span className="block truncate text-xs text-sidebar-muted">{user.email}</span>
                </span>
              )}
            </Link>
            {isExpanded && (
              <button
                onClick={() => logout()}
                title="Sign out"
                className="p-1.5 rounded-lg text-sidebar-muted hover:text-sidebar-foreground hover:bg-sidebar transition-colors cursor-pointer"
                aria-label="Sign out"
              >
                <LogOut size={14} />
              </button>
            )}
          </div>
        )}

        {/* Desktop Collapse Toggle */}
        <div className="hidden lg:block">
          <button
            onClick={() => setCollapsed(!collapsed)}
            className={cn(
              "flex w-full items-center gap-2 rounded-xl px-2.5 py-1.5 text-xs font-medium text-sidebar-muted hover:bg-sidebar-accent/50 hover:text-sidebar-foreground transition-colors cursor-pointer",
              !isExpanded && "justify-center px-1"
            )}
            aria-label={collapsed ? "Expand sidebar" : "Collapse sidebar"}
            title={collapsed ? "Expand sidebar" : "Collapse sidebar"}
          >
            {collapsed ? (
              <ChevronRight size={16} />
            ) : (
              <>
                <ChevronLeft size={16} />
                <span>Collapse</span>
              </>
            )}
          </button>
        </div>
      </div>
    </div>
  );

  return (
    <>
      {/* Desktop sidebar */}
      <aside
        className={cn(
          "hidden lg:flex flex-col shrink-0 h-screen sticky top-0 border-r border-sidebar-border bg-sidebar transition-[width] dark:border-transparent duration-300 motion-reduce:transition-none ease-in-out z-40",
          collapsed ? "w-[72px]" : "w-60"
        )}
      >
        {sidebarContent}
      </aside>

      {/* Mobile Slide-Over Backdrop & Drawer */}
      <AnimatePresence>
        {mobileOpen && (
          <>
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{ duration: 0.2 }}
              onClick={onCloseMobile}
              className="fixed inset-0 z-50 bg-black/60 lg:hidden"
            />
            <motion.div
              ref={drawerRef}
              role="dialog"
              aria-modal="true"
              aria-label="Navigation menu"
              tabIndex={-1}
              initial={{ x: -280 }}
              animate={{ x: 0 }}
              exit={{ x: -280 }}
              transition={{ type: "spring", damping: 25, stiffness: 280 }}
              className="fixed top-0 bottom-0 left-0 z-50 w-[270px] shadow-popover lg:hidden"
            >
              {sidebarContent}
            </motion.div>
          </>
        )}
      </AnimatePresence>
    </>
  );
}
