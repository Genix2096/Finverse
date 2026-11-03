import Link from "next/link";
import { TrendingUp } from "lucide-react";
import { Container } from "@/components/ui/Container";
import { siteConfig, footerSections } from "@/lib/constants";

function GitHubIcon({ className = "h-4 w-4" }: { className?: string }) {
  return (
    <svg className={className} viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
      <path
        fillRule="evenodd"
        clipRule="evenodd"
        d="M12 2C6.477 2 2 6.484 2 12.017c0 4.425 2.865 8.18 6.839 9.504.5.092.682-.217.682-.483 0-.237-.008-.868-.013-1.703-2.782.605-3.369-1.343-3.369-1.343-.454-1.158-1.11-1.466-1.11-1.466-.908-.62.069-.608.069-.608 1.003.07 1.53 1.032 1.53 1.032.892 1.53 2.341 1.088 2.91.832.092-.647.35-1.088.636-1.338-2.22-.253-4.555-1.113-4.555-4.951 0-1.093.39-1.988 1.029-2.688-.103-.253-.446-1.272.098-2.65 0 0 .84-.27 2.75 1.026A9.564 9.564 0 0112 6.844c.85.004 1.705.115 2.504.337 1.909-1.296 2.747-1.027 2.747-1.027.546 1.379.202 2.398.1 2.651.64.7 1.028 1.595 1.028 2.688 0 3.848-2.339 4.695-4.566 4.943.359.309.678.92.678 1.855 0 1.338-.012 2.419-.012 2.747 0 .268.18.58.688.482A10.019 10.019 0 0022 12.017C22 6.484 17.522 2 12 2z"
      />
    </svg>
  );
}

export function Footer() {
  const currentYear = new Date().getFullYear();

  return (
    <footer className="relative border-t border-border bg-card text-card-foreground">
      <Container>
        <div className="py-12 lg:py-16">
          {/* Top Row */}
          <div className="grid grid-cols-1 gap-8 sm:grid-cols-2 md:grid-cols-5 lg:gap-10">
            {/* Brand Column */}
            <div className="sm:col-span-2 md:col-span-2">
              <Link
                href="/"
                className="mb-4 inline-flex items-center gap-2.5"
                aria-label={siteConfig.name}
              >
                <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground shadow-sm">
                  <TrendingUp size={18} />
                </div>
                <span className="text-xl font-bold tracking-tight text-foreground">
                  FinVerse
                </span>
              </Link>

              <p className="mb-6 max-w-sm text-sm leading-relaxed text-muted-foreground">
                {siteConfig.description}
              </p>

              {/* GitHub Link */}
              {siteConfig.social.github && (
                <div>
                  <a
                    href={siteConfig.social.github}
                    target="_blank"
                    rel="noopener noreferrer"
                    aria-label="GitHub Repository"
                    className="inline-flex items-center gap-2 rounded-lg border border-border bg-secondary/60 px-3 py-2 text-xs font-medium text-muted-foreground hover:text-foreground hover:bg-secondary hover:border-border/80 transition-all duration-150"
                  >
                    <GitHubIcon className="h-4 w-4" />
                    <span>View on GitHub</span>
                  </a>
                </div>
              )}
            </div>

            {/* Links Columns */}
            {footerSections.map((section) => (
              <div key={section.title} className="col-span-1">
                <h3 className="mb-3 text-xs font-semibold uppercase tracking-wider text-foreground">
                  {section.title}
                </h3>
                <ul className="flex flex-col gap-2.5">
                  {section.links.map((link) => (
                    <li key={link.href}>
                      <Link
                        href={link.href}
                        className="text-sm text-muted-foreground hover:text-foreground transition-colors duration-150"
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
