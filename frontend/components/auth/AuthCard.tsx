"use client";

import Link from "next/link";
import { TrendingUp } from "lucide-react";

interface AuthCardProps {
  title: string;
  subtitle: string;
  children: React.ReactNode;
  footerText: string;
  footerLinkText: string;
  footerLinkHref: string;
}

export function AuthCard({
  title,
  subtitle,
  children,
  footerText,
  footerLinkText,
  footerLinkHref,
}: AuthCardProps) {
  return (
    <div className="w-full rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-sm text-card-foreground">
      {/* Brand Logo */}
      <div className="flex items-center justify-center gap-2 mb-6">
        <div className="flex h-9 w-9 items-center justify-center rounded-lg bg-primary text-primary-foreground">
          <TrendingUp size={18} />
        </div>
        <span className="font-bold text-xl tracking-tight text-foreground">
          FinVerse
        </span>
      </div>

      {/* Header */}
      <div className="text-center mb-6">
        <h1 className="text-xl font-bold text-foreground mb-1">{title}</h1>
        <p className="text-sm text-muted-foreground">{subtitle}</p>
      </div>

      {/* Form Content */}
      {children}

      {/* Footer */}
      <p className="mt-6 text-center text-xs text-muted-foreground">
        {footerText}{" "}
        <Link
          href={footerLinkHref}
          className="text-primary font-medium hover:underline"
        >
          {footerLinkText}
        </Link>
      </p>
    </div>
  );
}
