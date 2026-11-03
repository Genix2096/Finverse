# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users
Early-career professionals, young adults, and students learning personal finance, budgeting, and wealth building from the ground up.

## Product Purpose
Empower individuals to demystify personal finance and make confident wealth-building decisions through structured interactive learning, hands-on tools, AI guidance, and community support.

## Positioning
An interactive, gamified learning hub integrating structured roadmaps, hands-on calculators, and an AI tutor with community discussions, bridging the gap between passive educational content and actionable personal financial decisions.

## Operating Context
- Responsive web application accessed via desktop and mobile browsers.
- Self-paced modular learning, milestone-based roadmap progression, financial simulations (calculators), quiz assessments, news feed, and community forums.
- AI assistant integration (Grok API) for conversational breakdowns of complex finance concepts.

## Capabilities and Constraints
- **Stack & Architecture**: Next.js 15 (App Router, React 19, TypeScript, Tailwind CSS v4, Framer Motion, shadcn/ui, Recharts) on the client; Spring Boot 3 (Java 21, Spring Security, JWT) on the backend; Supabase PostgreSQL for data persistence.
- **Current Modules**: Landing page, Auth (JWT login/register), Dashboard, Learning roadmaps & modules, AI Tutor, Financial Calculators, Quizzes, Community Discussions, Financial Dictionary, and Financial News.
- **Technical & Security Constraints**: Decoupled frontend/backend architecture; no client-side secret exposure; WCAG accessibility across themes.
- **Application Code Guarantee**: Zero modification to existing FinVerse application code during design system setup.

## Brand Commitments
- **Name**: FinVerse
- **Tagline**: Learn Finance. Build Wealth. Make Better Decisions.
- **Voice**: Clear, empowering, approachable, and jargon-free without condescension.
- **Visual Foundation**: Modern dark/light theme aesthetic, clean typography, and intuitive data visualizations.

## Evidence on Hand
- Full Next.js frontend code in `frontend/` with working routes and components.
- Complete Spring Boot backend implementation in `backend/`.
- Architecture specification in `docs/ARCHITECTURE.md` and high-level roadmap in `README.md`.

## Product Principles
1. **Interactive Over Passive**: Financial concepts are mastered best through dynamic calculators, roadmap milestones, and quizzes rather than passive lectures.
2. **Jargon-Free Clarity**: Complex financial concepts (compound interest, inflation, asset allocation) are translated into intuitive, plain-language insights.
3. **Action-Oriented Progression**: Every lesson, quiz, and tool connects directly to real-world wealth-building actions.
4. **Trust and Accuracy**: Calculations, formulas, and educational content must remain objective, transparent, and accurate.

## Accessibility & Inclusion
- High color contrast readability across both light and dark modes (WCAG AA).
- Responsive, keyboard-accessible forms, calculators, and navigation across mobile and desktop viewports.
