import type { Metadata } from "next";
import { Navbar } from "@/components/layout/Navbar";
import { Footer } from "@/components/layout/Footer";
import { Container } from "@/components/ui/Container";
import { ShieldAlert, BookOpen, UserCheck, Scale, FileText } from "lucide-react";

export const metadata: Metadata = {
  title: "Terms and Conditions | FinVerse",
  description: "Terms and Conditions governing the use of the FinVerse financial education platform.",
};

export default function TermsPage() {
  const lastUpdated = "November 2026";

  return (
    <div className="relative flex min-h-screen flex-col bg-background text-foreground">
      <Navbar />

      <main className="flex-1 py-16 sm:py-24">
        <Container size="md">
          {/* Header */}
          <div className="mb-12 text-center">
            <div className="inline-flex items-center gap-2 rounded-full border border-primary/20 bg-primary/10 px-3.5 py-1 text-xs font-semibold text-primary mb-4">
              <FileText size={14} />
              <span>Legal Agreement</span>
            </div>
            <h1 className="text-3xl sm:text-4xl lg:text-5xl font-extrabold tracking-tight text-foreground">
              Terms and Conditions
            </h1>
            <p className="mt-3 text-sm text-muted-foreground">
              Last updated: {lastUpdated} · Version 1.0
            </p>
          </div>

          {/* Critical Disclaimer Banner */}
          <div className="mb-10 rounded-2xl border border-amber-500/30 bg-amber-500/10 dark:bg-amber-950/30 dark:border-amber-500/30 p-5 sm:p-6 shadow-sm">
            <div className="flex items-start gap-3.5">
              <ShieldAlert className="h-6 w-6 shrink-0 text-amber-600 dark:text-amber-400 mt-0.5" />
              <div>
                <h2 className="text-sm font-bold uppercase tracking-wide text-amber-950 dark:text-amber-200">
                  Important Financial Education Disclaimer
                </h2>
                <p className="mt-1 text-xs sm:text-sm leading-relaxed text-stone-800 dark:text-amber-100/90">
                  FinVerse is strictly an educational and informational platform. FinVerse is not a registered investment advisor, broker, dealer, financial planner, or tax advisory service. None of the content, calculations, roadmap nodes, or AI Tutor replies constitute financial, legal, tax, or investment advice. Always consult a qualified, certified financial professional before making financial or investment decisions.
                </p>
              </div>
            </div>
          </div>

          {/* Terms Content */}
          <div className="space-y-10 text-sm leading-relaxed text-muted-foreground">
            {/* Section 1 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">1. Acceptance of Terms</h2>
              <p>
                By creating an account, accessing, or using FinVerse (&quot;the Platform&quot;), you acknowledge that you have read, understood, and agree to be bound by these Terms and Conditions (&quot;Terms&quot;). If you do not agree with any part of these Terms, you must not access or use the Platform.
              </p>
            </section>

            {/* Section 2 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">2. Purpose of the Platform</h2>
              <p>
                FinVerse provides interactive financial education modules, calculators (SIP, EMI, Compound Interest, Lumpsum, Retirement), dictionary definitions, curated news summaries, and an educational AI Finance Tutor. All features are designed solely for self-directed personal learning and conceptual understanding.
              </p>
              <p>
                Calculators are mathematical models providing hypothetical simulations based on user-supplied parameters. They do not account for individual tax circumstances, fee structures, inflation variations, or unpredictable market volatility, and do not guarantee future returns.
              </p>
            </section>

            {/* Section 3 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">3. User Accounts and Security</h2>
              <p>
                To access features such as bookmarking, progress tracking, community discussions, and the AI Finance Tutor, you must register an account. You agree to:
              </p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>Provide accurate, current, and complete registration information.</li>
                <li>Maintain the confidentiality of your password and account credentials.</li>
                <li>Promptly notify us of any unauthorized use or security compromise of your account.</li>
                <li>Take sole responsibility for all activities conducted under your credentials.</li>
              </ul>
            </section>

            {/* Section 4 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">4. Community Guidelines & Prohibited Conduct</h2>
              <p>
                FinVerse hosts a community forum intended for peer learning and educational discussion. When posting content, you agree not to:
              </p>
              <ul className="list-disc pl-5 space-y-1.5">
                <li>Promote speculative investment schemes, &quot;pump and dump&quot; activities, or solicit funds.</li>
                <li>Provide individualized stock tips, buy/sell recommendations, or guaranteed return claims.</li>
                <li>Post abusive, defamatory, harassing, discriminatory, or unlawful content.</li>
                <li>Distribute spam, referral links, phishing attempts, or unauthorized promotional material.</li>
                <li>Impersonate financial institutions, advisors, or other users.</li>
              </ul>
              <p>
                We reserve the right to moderate, hide, or delete community posts or suspend accounts that violate these guidelines.
              </p>
            </section>

            {/* Section 5 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">5. AI Finance Tutor Usage</h2>
              <p>
                The AI Finance Tutor is an artificial intelligence system trained to explain educational concepts. AI responses may occasionally be incomplete or inaccurate. The AI Tutor is programmed not to provide buy/sell advice or stock recommendations. You must independently verify any information before acting upon it.
              </p>
            </section>

            {/* Section 6 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">6. Intellectual Property</h2>
              <p>
                All original curriculum content, lesson structures, interactive quizzes, dictionary definitions, platform designs, code, and graphics are the intellectual property of FinVerse and are protected by applicable copyright laws. You are granted a limited, personal, non-commercial license to view and complete modules for educational purposes.
              </p>
            </section>

            {/* Section 7 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">7. Limitation of Liability</h2>
              <p>
                To the fullest extent permitted by law, FinVerse, its creators, and contributors shall not be liable for any direct, indirect, incidental, consequential, or punitive damages arising from your use of the Platform, educational materials, calculators, or AI responses. You assume full responsibility for your financial decisions.
              </p>
            </section>

            {/* Section 8 */}
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-foreground">8. Changes to These Terms</h2>
              <p>
                We may revise these Terms as the Platform evolves. When material changes are made, the &quot;Last updated&quot; date and policy version will be updated. Continued use of FinVerse following modifications constitutes your acceptance of the revised Terms.
              </p>
            </section>
          </div>
        </Container>
      </main>

      <Footer />
    </div>
  );
}
