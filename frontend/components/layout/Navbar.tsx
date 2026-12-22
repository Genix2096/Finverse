"use client";

import { useState, useEffect, useRef } from "react";
import Link from "next/link";
import { motion, AnimatePresence } from "framer-motion";
import { Menu, X, ChevronRight, LayoutDashboard, LogOut } from "lucide-react";
import { useFocusTrap } from "@/lib/useFocusTrap";
import { cn } from "@/lib/utils";
import { navLinks, siteConfig } from "@/lib/constants";
import { LogoMark } from "@/components/ui/Logo";
import { Button, ButtonLink } from "@/components/ui/Button";
import { Container } from "@/components/ui/Container";
import { ThemeToggle } from "@/components/ui/ThemeToggle";
import { useAuth } from "@/context/AuthContext";

export function Navbar() {
  const [isScrolled, setIsScrolled] = useState(false);
  const [isMobileOpen, setIsMobileOpen] = useState(false);
  const { isAuthenticated, logout } = useAuth();

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 20);
    };
    window.addEventListener("scroll", handleScroll, { passive: true });
    return () => window.removeEventListener("scroll", handleScroll);
  }, []);

  // Includes the button that opens the menu, so it stays reachable
  const menuRef = useRef<HTMLDivElement>(null);
  useFocusTrap(menuRef, isMobileOpen, () => setIsMobileOpen(false));

  useEffect(() => {
    if (isMobileOpen) {
      document.body.style.overflow = "hidden";
    } else {
      document.body.style.overflow = "";
    }
    return () => {
      document.body.style.overflow = "";
    };
  }, [isMobileOpen]);

  function handleLogout() {
    logout();
    setIsMobileOpen(false);
  }

  return (
    <div ref={menuRef}>
      <header
        className={cn(
          "fixed top-0 left-0 right-0 z-50 transition-all duration-200 bg-background",
          isScrolled ? "border-b border-border " : "border-b border-transparent"
        )}
      >
        <Container>
          <nav className="flex h-16 items-center justify-between">
            {/* Logo */}
            <Link
              href="/"
              className="flex items-center gap-2.5"
              aria-label={siteConfig.name}
            >
              <LogoMark />
              <span className="font-heading text-xl font-semibold text-foreground">
                FinVerse
              </span>
            </Link>

            {/* Desktop Nav */}
            <ul className="hidden xl:flex items-center gap-1">
              {navLinks.map((item) => (
                <li key={item.href}>
                  <Link
                    href={item.href}
                    className="whitespace-nowrap px-3 py-2 text-sm font-medium text-muted-foreground hover:text-foreground transition-colors rounded-md hover:bg-muted"
                  >
                    {item.label}
                  </Link>
                </li>
              ))}
            </ul>

            {/* Desktop CTA */}
            <div className="hidden xl:flex items-center gap-3">
              <ThemeToggle />
              {isAuthenticated ? (
                <>
                  <ButtonLink href="/dashboard" variant="ghost" size="sm" leftIcon={<LayoutDashboard size={15} />}>
                      Dashboard
                    </ButtonLink>
                  <Button
                    variant="secondary"
                    size="sm"
                    leftIcon={<LogOut size={15} />}
                    onClick={handleLogout}
                  >
                    Logout
                  </Button>
                </>
              ) : (
                <>
                  <ButtonLink href="/login" variant="ghost" size="sm">
                      Sign In
                    </ButtonLink>
                  <ButtonLink href="/register"
                      variant="primary"
                      size="sm"
                      rightIcon={<ChevronRight size={16} />}>
                      Get Started Free
                    </ButtonLink>
                </>
              )}
            </div>

            {/* Mobile Menu Toggle */}
            <button
              id="navbar-mobile-toggle"
              className="flex xl:hidden items-center justify-center h-9 w-9 rounded-lg border border-border bg-card text-muted-foreground hover:text-foreground transition-colors cursor-pointer"
              onClick={() => setIsMobileOpen((prev) => !prev)}
              aria-label="Toggle navigation"
              aria-expanded={isMobileOpen}
            >
              {isMobileOpen ? <X size={18} /> : <Menu size={18} />}
            </button>
          </nav>
        </Container>
      </header>

      {/* Mobile Menu Overlay */}
      <AnimatePresence>
        {isMobileOpen && (
          <motion.div
            initial={{ opacity: 0, y: -8 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.15, ease: "easeOut" }}
            className="fixed inset-0 top-16 z-40 bg-background border-t border-border overflow-y-auto xl:hidden"
          >
            <Container>
              <div className="py-6 flex flex-col gap-4">
                {/* Nav Links */}
                <ul className="flex flex-col gap-1">
                  {navLinks.map((item) => (
                    <li key={item.href}>
                      <Link
                        href={item.href}
                        onClick={() => setIsMobileOpen(false)}
                        className="flex items-center justify-between px-4 py-3 rounded-lg text-muted-foreground hover:text-foreground hover:bg-muted transition-colors"
                      >
                        <span className="font-medium">{item.label}</span>
                        <ChevronRight size={16} className="text-muted-foreground" />
                      </Link>
                    </li>
                  ))}
                </ul>

                {/* Theme & CTA */}
                <div className="flex items-center justify-between px-2 pt-2 border-t border-border">
                  <span className="text-xs font-medium text-muted-foreground">Appearance</span>
                  <ThemeToggle />
                </div>

                {/* Mobile CTA */}
                <div className="flex flex-col gap-3 pt-2">
                  {isAuthenticated ? (
                    <>
                      <ButtonLink href="/dashboard" onClick={() => setIsMobileOpen(false)} variant="secondary" className="w-full" leftIcon={<LayoutDashboard size={16} />}>
                          Dashboard
                        </ButtonLink>
                      <Button
                        variant="secondary"
                        className="w-full"
                        leftIcon={<LogOut size={16} />}
                        onClick={handleLogout}
                      >
                        Logout
                      </Button>
                    </>
                  ) : (
                    <>
                      <ButtonLink href="/login" onClick={() => setIsMobileOpen(false)} variant="secondary" className="w-full">
                          Sign In
                        </ButtonLink>
                      <ButtonLink href="/register" onClick={() => setIsMobileOpen(false)} variant="primary" className="w-full" rightIcon={<ChevronRight size={16} />}>
                          Get Started Free
                        </ButtonLink>
                    </>
                  )}
                </div>
              </div>
            </Container>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
