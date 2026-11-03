"use client";

import {
  Wallet,
  PieChart,
  PiggyBank,
  Building2,
  TrendingUp,
  BarChart3,
  Activity,
  ShieldCheck,
  Shield,
  FileText,
  CreditCard,
  Star,
  Sunset,
  Umbrella,
  BookOpen,
  type LucideIcon,
} from "lucide-react";

/**
 * The backend stores curriculum category icons as Lucide component names
 * (e.g. "PiggyBank"), not glyphs. Rendering that string directly overflows
 * any fixed-size icon tile, so we resolve the name to a real icon here.
 * Non-name values (e.g. emoji used by other modules) are rendered as text.
 */
const ICONS: Record<string, LucideIcon> = {
  Wallet,
  PieChart,
  PiggyBank,
  Building2,
  TrendingUp,
  BarChart3,
  Activity,
  ShieldCheck,
  Shield,
  FileText,
  CreditCard,
  Star,
  Sunset,
  Umbrella,
  BookOpen,
};

interface CategoryIconProps {
  name?: string | null;
  size?: number;
  className?: string;
}

export function CategoryIcon({ name, size = 20, className }: CategoryIconProps) {
  const value = (name ?? "").trim();
  const Icon = ICONS[value];

  if (Icon) {
    return <Icon size={size} className={className} aria-hidden="true" />;
  }

  // Looks like an unmapped icon name (plain word) → generic icon, never the raw word.
  if (!value || /^[A-Za-z0-9_-]+$/.test(value)) {
    return <BookOpen size={size} className={className} aria-hidden="true" />;
  }

  // Emoji / glyph.
  return (
    <span className={className} style={{ fontSize: size, lineHeight: 1 }} aria-hidden="true">
      {value}
    </span>
  );
}
