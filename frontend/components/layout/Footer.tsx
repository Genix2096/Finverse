import Link from "next/link";
import {
  TrendingUp,
  X,
  Code2,
  Briefcase,
  MessageSquare,
} from "lucide-react";
import { Container } from "@/components/ui/Container";
import { siteConfig, footerSections } from "@/lib/constants";

const socialLinks = [
  {
    label: "Twitter / X",
    href: siteConfig.social.twitter ?? "#",
    icon: X,
  },
  {
    label: "GitHub",
    href: siteConfig.social.github ?? "#",
    icon: Code2,
  },
  {
    label: "LinkedIn",
    href: siteConfig.social.linkedin ?? "#",
    icon: Briefcase,
  },
  {
    label: "Discord",
    href: siteConfig.social.discord ?? "#",
    icon: MessageSquare,
  },
];

export function Footer() {
  const currentYear = new Date().getFullYear();

  return (
    <footer className="relative border-t border-border bg-card text-card-foreground">
      <Container>
        <div className="py-12 lg:py-16">
          {/* Top Row */}
          <div className="grid grid-cols-2 gap-8 md:grid-cols-6 lg:grid-cols-6">
            {/* Brand Column */}
            <div className="col-span-2">
              <Link
                href="/"
                className="mb-4 flex items-center gap-2.5"
                aria-label={siteConfig.name}
              >
                <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground">
                  <TrendingUp size={18} />
                </div>
                <span className="text-xl font-bold text-foreground">
                  FinVerse
                </span>
              </Link>

              <p className="mb-6 max-w-xs text-sm leading-relaxed text-muted-foreground">
                {siteConfig.tagline}. Master your finances with structured
                learning, AI guidance, and a supportive community.
              </p>

              {/* Social Links */}
              <div className="flex items-center gap-2.5">
                {socialLinks.map(({ label, href, icon: Icon }) => (
                  <a
                    key={label}
                    href={href}
                    target="_blank"
                    rel="noopener noreferrer"
                    aria-label={label}
                    className="flex h-8 w-8 items-center justify-center rounded-lg border border-border bg-secondary/50 text-muted-foreground hover:text-foreground hover:bg-secondary transition-colors"
                  >
                    <Icon size={15} />
                  </a>
                ))}
              </div>
            </div>

            {/* Links Columns */}
            {footerSections.map((section) => (
              <div key={section.title} className="col-span-1">
                <h3 className="mb-3 text-xs font-semibold uppercase tracking-wider text-foreground">
                  {section.title}
                </h3>
                <ul className="flex flex-col gap-2">
                  {section.links.map((link) => (
                    <li key={link.href}>
                      <Link
                        href={link.href}
                        className="text-sm text-muted-foreground hover:text-foreground transition-colors"
                      >
                        {link.label}
                      </Link>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </div>

          {/* Divider */}
          <div className="mt-12 border-t border-border" />

          {/* Bottom Row */}
          <div className="mt-6 flex flex-col items-center justify-between gap-4 sm:flex-row text-xs text-muted-foreground">
            <p>
              © {currentYear} {siteConfig.name}. All rights reserved.
            </p>
            <div className="flex items-center gap-2">
              <span>Not financial advice.</span>
              <span>·</span>
              <span>Educational purposes only.</span>
            </div>
          </div>
        </div>
      </Container>
    </footer>
  );
}
