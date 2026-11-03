// ─── Navigation ─────────────────────────────────────────────────
export interface NavItem {
  label: string;
  href: string;
  icon?: string;
  badge?: string;
  children?: NavItem[];
}

// ─── Features ───────────────────────────────────────────────────
export interface Feature {
  id: string;
  icon: string;
  title: string;
  description: string;
  tag?: string;
  color?: string;
}

// ─── Learning Categories ─────────────────────────────────────────
export interface LearningCategory {
  id: string;
  title: string;
  description: string;
  icon: string;
  moduleCount: number;
  difficulty: "Beginner" | "Intermediate" | "Advanced";
  color: string;
  gradient: string;
}

// ─── Roadmap ─────────────────────────────────────────────────────
export interface RoadmapStep {
  id: string;
  phase: number;
  title: string;
  description: string;
  topics: string[];
  status: "available" | "coming-soon" | "locked";
  estimatedTime: string;
}

// ─── Testimonials ────────────────────────────────────────────────
export interface Testimonial {
  id: string;
  name: string;
  role: string;
  company: string;
  avatar: string;
  quote: string;
  rating: number;
  achievement?: string;
}

// ─── Stats ───────────────────────────────────────────────────────
export interface Stat {
  value: string;
  label: string;
  suffix?: string;
  prefix?: string;
}

// ─── Calculator Types ────────────────────────────────────────────
export type CalculatorType =
  | "compound-interest"
  | "sip"
  | "emi"
  | "retirement"
  | "inflation"
  | "budget";

export interface CalculatorPreview {
  id: CalculatorType;
  title: string;
  description: string;
  icon: string;
  color: string;
}

// ─── AI Tutor ────────────────────────────────────────────────────
export interface ChatMessage {
  id: string;
  role: "user" | "assistant";
  content: string;
  timestamp: Date;
}

// ─── Site Config ─────────────────────────────────────────────────
export interface SiteConfig {
  name: string;
  tagline: string;
  description: string;
  url: string;
  keywords: string[];
  social: {
    twitter?: string;
    github?: string;
    linkedin?: string;
    discord?: string;
  };
}

// ─── Footer ──────────────────────────────────────────────────────
export interface FooterSection {
  title: string;
  links: { label: string; href: string }[];
}
