import type { Metadata } from "next";
import { Navbar } from "@/components/layout/Navbar";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/ui/Container";
import { Cookie, CheckCircle2 } from "lucide-react";

export const metadata: Metadata = {
  title: "Cookie Policy",
  description: "Understand the local storage and session technologies used by FinVerse.",
};

export default function CookiesPage() {
  const lastUpdated = "December 2026";

  return (
    <div className="relative flex min-h-screen flex-col bg-background text-foreground">
      <Navbar />

      <main id="main" tabIndex={-1} className="outline-none flex-1 py-16 sm:py-24">
        <Container size="md">
          {/* Header */}
          <div className="mb-12 text-center">
            <div className="inline-flex items-center gap-2 rounded-full border border-primary/20 bg-primary/10 px-3.5 py-1 text-xs font-semibold text-primary mb-4">
              <Cookie size={14} />
              <span>Storage Policy</span>
            </div>
            <h1 className="text-3xl sm:text-4xl lg:text-5xl font-semibold text-foreground">
              Cookie &amp; Storage Policy
            </h1>
            <p className="mt-3 text-sm text-muted-foreground">
              Last updated: {lastUpdated} · Version 1.0
            </p>
          </div>

          {/* Quick Summary Banner */}
          <div className="mb-10 rounded-2xl border border-border bg-card p-5 sm:p-6">
            <div className="flex items-start gap-3.5">
              <CheckCircle2 className="h-6 w-6 shrink-0 text-primary mt-0.5" />
              <div>
                <h2 className="text-sm font-semibold text-foreground">
                  No Third-Party Advertising or Tracking Cookies
                </h2>
                <p className="mt-1 text-xs sm:text-sm text-muted-foreground leading-relaxed">
                  FinVerse uses only strictly necessary browser storage technologies to keep you authenticated and remember your display preferences. We do not use third-party advertising cookies, cross-site trackers, or behavioral profiling mechanisms.
                </p>
              </div>
            </div>
          </div>

          {/* Cookie Content */}
          <div className="space-y-10 text-sm leading-relaxed text-muted-foreground">
            {/* Section 1 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">1. What Are Cookies and Local Storage?</h2>
              <p>
                Cookies and local storage are small text files or key-value entries stored in your web browser by websites you visit. They enable the web application to remember your login session, saved preferences, and interface settings across page reloads.
              </p>
            </section>

            {/* Section 2 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">2. Technologies Used by FinVerse</h2>
              <p>FinVerse utilizes the following strictly necessary client storage keys:</p>

              <div className="overflow-x-auto mt-3">
                <table className="w-full text-left text-xs border border-border rounded-xl overflow-hidden">
                  <thead className="bg-secondary/60 text-foreground font-semibold">
                    <tr>
                      <th className="p-3 border-b border-border">Storage Key / Cookie</th>
                      <th className="p-3 border-b border-border">Type</th>
                      <th className="p-3 border-b border-border">Purpose</th>
                      <th className="p-3 border-b border-border">Duration</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-border">
                    <tr>
                      <td className="p-3 font-mono font-medium text-foreground">finverse_session</td>
                      <td className="p-3">Cookie</td>
                      <td className="p-3">Keeps you signed in. Scripts on the page cannot read it.</td>
                      <td className="p-3">Until sign out / 24 hours</td>
                    </tr>
                    <tr>
                      <td className="p-3 font-mono font-medium text-foreground">XSRF-TOKEN</td>
                      <td className="p-3">Cookie</td>
                      <td className="p-3">Security code that stops other websites from acting on your behalf.</td>
                      <td className="p-3">Until you close the browser</td>
                    </tr>
                    <tr>
                      <td className="p-3 font-mono font-medium text-foreground">finverse_user</td>
                      <td className="p-3">localStorage</td>
                      <td className="p-3">Caches basic user profile (name, XP) for responsive client-side UI rendering.</td>
                      <td className="p-3">Until sign out</td>
                    </tr>
                    <tr>
                      <td className="p-3 font-mono font-medium text-foreground">finverse_roadmap_setup</td>
                      <td className="p-3">localStorage</td>
                      <td className="p-3">Remembers that you closed the roadmap&apos;s setup questions, so they don&apos;t open again.</td>
                      <td className="p-3">Persistent</td>
                    </tr>
                    <tr>
                      <td className="p-3 font-mono font-medium text-foreground">theme</td>
                      <td className="p-3">localStorage</td>
                      <td className="p-3">Remembers your chosen interface color theme (Light mode or Dark mode).</td>
                      <td className="p-3">Persistent</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </section>

            {/* Section 3 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">3. What We Do Not Use</h2>
              <ul className="list-disc pl-5 space-y-1.5">
                <li><strong className="text-foreground">No Advertising Cookies:</strong> We do not host third-party marketing networks, affiliate trackers, or banner ad cookies.</li>
                <li><strong className="text-foreground">No Social Media Trackers:</strong> We do not load external tracking pixels from social media platforms.</li>
                <li><strong className="text-foreground">No Cross-Site Profiling:</strong> Your activity on FinVerse is never tracked across external third-party websites.</li>
              </ul>
            </section>

            {/* Section 4 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">4. How to Control or Clear Browser Storage</h2>
              <p>
                You have full control over your stored browser data. You can clear your cookies and local storage at any time through your browser settings:
              </p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>Chrome: Settings → Privacy and security → Clear browsing data → Cookies and other site data.</li>
                <li>Firefox: Settings → Privacy &amp; Security → Cookies and Site Data → Clear Data.</li>
                <li>Safari: Preferences → Privacy → Manage Website Data.</li>
              </ul>
              <p className="text-xs">
                <em>Note: Clearing your local storage will log you out of your FinVerse account and reset your theme preference to the system default.</em>
              </p>
            </section>
          </div>
        </Container>
      </main>

      <Footer />
    </div>
  );
}
