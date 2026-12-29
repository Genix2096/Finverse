import type { Metadata } from "next";
import { Navbar } from "@/components/layout/Navbar";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/ui/Container";
import { ShieldCheck, Lock, Database, EyeOff } from "lucide-react";

export const metadata: Metadata = {
  title: "Privacy Policy | FinVerse",
  description: "Learn how FinVerse collects, uses, and protects your personal information.",
};

export default function PrivacyPage() {
  const lastUpdated = "December 2026";

  return (
    <div className="relative flex min-h-screen flex-col bg-background text-foreground">
      <Navbar />

      <main id="main" tabIndex={-1} className="outline-none flex-1 py-16 sm:py-24">
        <Container size="md">
          {/* Header */}
          <div className="mb-12 text-center">
            <div className="inline-flex items-center gap-2 rounded-full border border-primary/20 bg-primary/10 px-3.5 py-1 text-xs font-semibold text-primary mb-4">
              <ShieldCheck size={14} />
              <span>Data Protection</span>
            </div>
            <h1 className="text-3xl sm:text-4xl lg:text-5xl font-semibold text-foreground">
              Privacy Policy
            </h1>
            <p className="mt-3 text-sm text-muted-foreground">
              Last updated: {lastUpdated} · Version 1.0
            </p>
          </div>

          {/* Core Privacy Highlights */}
          <div className="mb-10 grid grid-cols-1 gap-4 sm:grid-cols-3">
            <div className="rounded-xl border border-border bg-card p-4 text-center">
              <Lock className="mx-auto mb-2 h-5 w-5 text-primary" />
              <p className="text-xs font-semibold text-foreground">Encrypted Passwords</p>
              <p className="text-xs text-muted-foreground mt-1">Salted BCrypt hashing</p>
            </div>
            <div className="rounded-xl border border-border bg-card p-4 text-center">
              <EyeOff className="mx-auto mb-2 h-5 w-5 text-primary" />
              <p className="text-xs font-semibold text-foreground">No Ad Trackers</p>
              <p className="text-xs text-muted-foreground mt-1">Zero third-party advertising</p>
            </div>
            <div className="rounded-xl border border-border bg-card p-4 text-center">
              <Database className="mx-auto mb-2 h-5 w-5 text-primary" />
              <p className="text-xs font-semibold text-foreground">Minimal Data</p>
              <p className="text-xs text-muted-foreground mt-1">Only data needed for learning</p>
            </div>
          </div>

          {/* Privacy Content */}
          <div className="space-y-10 text-sm leading-relaxed text-muted-foreground">
            {/* Section 1 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">1. Introduction</h2>
              <p>
                FinVerse (&quot;we&quot;, &quot;our&quot;, or &quot;the Platform&quot;) respects your privacy and is committed to protecting your personal data. This Privacy Policy describes how we collect, store, and process your information when you use our web application.
              </p>
            </section>

            {/* Section 2 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">2. Information We Collect</h2>
              <p>We collect only the information necessary to provide you with educational services:</p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>
                  <strong className="text-foreground">Account Information:</strong> First name, last name, and email address provided during registration; a username we create for you, which you can change; the avatar you choose; and, only if you add it, your date of birth.
                </li>
                <li>
                  <strong className="text-foreground">Authentication Credentials:</strong> Passwords are cryptographically salted and hashed using BCrypt before storage; plain-text passwords are never stored or accessible by administrators.
                </li>
                <li>
                  <strong className="text-foreground">Learning Activity &amp; Progress:</strong> Completed lessons, quiz attempt scores, earned experience points (XP), learning streak, the days you were active, the learning paths you completed, and saved bookmarks.
                </li>
                <li>
                  <strong className="text-foreground">Community Contributions:</strong> Posts, replies, and likes you explicitly create within the public community forum.
                </li>
                <li>
                  <strong className="text-foreground">Legal Consent Records:</strong> The timestamp and policy version recorded when you agree to our Terms and acknowledge our Privacy Policy upon registration.
                </li>
              </ul>
              <p className="text-xs bg-secondary/50 p-3 rounded-lg border border-border">
                <strong>Financial Inputs:</strong> Values you input into our calculators (e.g. SIP amounts, monthly salary, loan interest rates) are processed client-side in your browser and are not stored in your permanent profile database.
              </p>
            </section>

            {/* Section 3 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">3. How We Use Your Information</h2>
              <p>We process your data exclusively for educational and operational platform purposes:</p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>Authenticating your account and maintaining secure sessions via JSON Web Tokens (JWT).</li>
                <li>Recording module completion status and generating personalized roadmap progress.</li>
                <li>Displaying community discussions. Others see your username, avatar and level. We never show them your real name, email address or date of birth.</li>
                <li>Preventing malicious activity, spam, and unauthorized API abuse.</li>
              </ul>
            </section>

            {/* Section 4 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">4. AI Tutor Data Handling</h2>
              <p>
                When you interact with the AI Finance Tutor, your prompts and conversation history turns are transmitted to OpenAI-compatible AI API endpoints to generate educational replies.
              </p>
              <p>
                <strong>Privacy Safeguard:</strong> FinVerse does not transmit your personal profile details (such as your real name, email, or passwords) to the AI service. Only your educational query and context are sent for response generation.
              </p>
            </section>

            {/* Section 5 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">5. Data Sharing and Third Parties</h2>
              <p>
                We do not sell, rent, monetize, or trade your personal information with third-party data brokers or marketing firms. Data is only processed by essential infrastructure providers:
              </p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>Database hosting and managed PostgreSQL services for data storage.</li>
                <li>An email provider, for sending password reset links.</li>
                <li>AI inference APIs for real-time educational responses.</li>
              </ul>
            </section>

            {/* Section 6 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">6. Data Security</h2>
              <p>
                We implement technical and organizational security measures to protect your information, including HTTPS/TLS 1.3 in-transit encryption, BCrypt password hashing, Spring Security authentication filters, and PostgreSQL row-level and role-level isolation.
              </p>
            </section>

            {/* Section 7 */}
            <section className="space-y-3">
              <h2 className="text-lg font-semibold text-foreground">7. Your Data Rights</h2>
              <p>
                You have the right to access your account profile, correct outdated personal information, or delete your account. You can correct your name, username and date of birth yourself on the Profile page. To correct anything else, contact us through our official project repository.
              </p>
              <p>
                You can delete your account yourself on the Settings page. Your account then becomes inactive and you are signed out on every device. We keep your data for 15 days so that you can change your mind: logging in during that time makes your account active again. After 15 days we permanently erase your name, username, avatar, date of birth, email address, password, learning progress, achievements, and bookmarks. Your community posts and replies stay visible, but from the moment you delete your account they are shown without your username or avatar, as written by &quot;Anonymous&quot;. If you want them removed, delete them before you delete your account.
              </p>
            </section>
          </div>
        </Container>
      </main>

      <Footer />
    </div>
  );
}
