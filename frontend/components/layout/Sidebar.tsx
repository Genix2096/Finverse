"use client";

import { useState } from "react";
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
  Newspaper,
  ChevronLeft,
  ChevronRight,
  TrendingUp,
  X,
  LogOut,
} from "lucide-react";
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
    ],
  },
  {
    title: "Intelligence & AI",
    items: [
      { label: "Finance Agent", href: "/agent", icon: Sparkles, badge: "AI" },
      { label: "AI Tutor", href: "/ai-tutor", icon: Bot, badge: "AI" },
      { label: "News & Intel", href: "/news", icon: Newspaper },
    ],
  },
  {
    title: "Tools & Practice",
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

  const isExpanded = !collapsed || mobileOpen;

  const sidebarContent = (
    <div className="flex h-full flex-col bg-sidebar text-sidebar-foreground rounded-2xl border border-sidebar-border shadow-sidebar overflow-hidden">
      {/* Brand Header */}
      <div className="flex h-16 items-center justify-between border-b border-sidebar-border px-4 shrink-0">
        <Link href="/dashboard" className="flex items-center gap-2.5 group">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-primary text-primary-foreground shadow-sm group-hover:opacity-90 transition-opacity">
            <TrendingUp size={18} />
          </div>
          {isExpanded && (
            <div className="flex flex-col min-w-0">
              <span className="text-base font-bold tracking-tight text-foreground leading-none">
                Fin<span className="text-primary">Verse</span>
              </span>
              <span className="text-[10px] text-muted-foreground uppercase tracking-wider font-mono mt-0.5 truncate">
                Intelligence Hub
              </span>
            </div>
          )}
        </Link>

        {mobileOpen && onCloseMobile && (
          <button
            onClick={onCloseMobile}
            className="flex h-8 w-8 items-center justify-center rounded-lg text-muted-foreground hover:text-foreground hover:bg-secondary lg:hidden cursor-pointer"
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
              <p className="px-2.5 text-[10px] font-semibold uppercase tracking-wider text-muted-foreground mb-1">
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
                      className={cn(
                        "group relative flex items-center gap-2.5 px-2.5 py-2 text-xs sm:text-sm font-medium rounded-xl transition-all duration-150",
                        isActive
                          ? "bg-sidebar-accent text-sidebar-accent-foreground font-semibold border border-sidebar-border shadow-xs"
                          : "text-muted-foreground hover:bg-sidebar-accent/60 hover:text-foreground",
                        !isExpanded && "justify-center px-2"
                      )}
                      title={!isExpanded ? item.label : undefined}
                    >
                      <item.icon
                        size={17}
                        className={cn(
                          "shrink-0 transition-colors",
                          isActive
                            ? "text-primary"
                            : "text-muted-foreground group-hover:text-foreground"
                        )}
                      />
                      {isExpanded && (
                        <span className="flex-1 truncate">{item.label}</span>
                      )}
                      {isExpanded && item.badge && (
                        <span className="rounded-md bg-primary/10 border border-primary/20 px-1.5 py-0.2 text-[9px] font-bold uppercase tracking-wider text-primary">
                          {item.badge}
                        </span>
                      )}
                      {isActive && (
                        <span className="absolute left-0 top-1/2 -translate-y-1/2 w-1 h-4 rounded-r-full bg-primary" />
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
              "flex items-center gap-2.5 p-2 rounded-xl bg-card/60 border border-sidebar-border",
              !isExpanded && "justify-center p-1.5"
            )}
          >
            <div className="h-8 w-8 rounded-lg bg-primary text-primary-foreground flex items-center justify-center font-bold text-xs shrink-0">
              {user.firstName?.[0]?.toUpperCase() || "U"}
            </div>
            {isExpanded && (
              <div className="flex-1 min-w-0">
                <p className="text-xs font-semibold text-foreground truncate">
                  {user.firstName ? `${user.firstName} ${user.lastName || ""}` : "Learner"}
                </p>
                <p className="text-[10px] text-muted-foreground truncate">{user.email}</p>
              </div>
            )}
            {isExpanded && (
              <button
                onClick={() => logout()}
                title="Sign out"
                className="p-1.5 rounded-lg text-muted-foreground hover:text-destructive hover:bg-secondary transition-colors cursor-pointer"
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
              "flex w-full items-center gap-2 rounded-xl px-2.5 py-1.5 text-xs font-medium text-muted-foreground hover:bg-secondary hover:text-foreground transition-colors cursor-pointer",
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
      {/* Desktop Floating Persistent Sidebar */}
      <aside
        className={cn(
          "hidden lg:flex flex-col shrink-0 h-screen sticky top-0 py-3 pl-3 pr-1 transition-all duration-300 ease-in-out z-40",
          collapsed ? "w-[80px]" : "w-[264px]"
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
              className="fixed inset-0 z-50 bg-black/60 backdrop-blur-xs lg:hidden"
            />
            <motion.div
              initial={{ x: -280 }}
              animate={{ x: 0 }}
              exit={{ x: -280 }}
              transition={{ type: "spring", damping: 25, stiffness: 280 }}
              className="fixed top-0 bottom-0 left-0 z-50 w-[270px] p-3 shadow-2xl lg:hidden"
            >
              {sidebarContent}
            </motion.div>
          </>
        )}
      </AnimatePresence>
    </>
  );
}
