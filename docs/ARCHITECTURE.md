# FinVerse — Architecture Overview

## System Design

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                             │
│                                                                 │
│   Next.js 16 (App Router)  ·  Tailwind CSS  ·  Framer Motion  │
│   shadcn/ui  ·  Lucide React  ·  Recharts                      │
└─────────────────────┬───────────────────────────────────────────┘
                      │ HTTP / REST
┌─────────────────────▼───────────────────────────────────────────┐
│                        API LAYER                                │
│                                                                 │
│   Spring Boot 4  ·  Java 21  ·  Spring Web                     │
│   Spring Security  ·  JWT  ·  Springdoc OpenAPI                │
└──────────┬───────────────────────────┬──────────────────────────┘
           │ JPA / Hibernate           │ REST
┌──────────▼──────────────┐  ┌─────────▼────────────────────────┐
│     DATABASE            │  │        EXTERNAL SERVICES          │
│                         │  │                                   │
│  PostgreSQL (Supabase)  │  │  Grok AI API  ·  (future: S3)    │
└─────────────────────────┘  └───────────────────────────────────┘
```

## Package Structure

### Frontend (`frontend/`)

```
app/                   → Next.js App Router pages & layouts
├── layout.tsx         → Root layout (fonts, providers, nav, footer)
└── page.tsx           → Home / Landing page

components/
├── ui/                → Atomic design system components
│   ├── Button.tsx
│   ├── Card.tsx
│   ├── Container.tsx
│   ├── SectionWrapper.tsx
│   └── Badge.tsx
├── layout/            → Page-level layout elements
│   ├── Navbar.tsx
│   ├── Footer.tsx
│   └── Sidebar.tsx
├── sections/          → Landing page section components
│   ├── HeroSection.tsx
│   ├── FeaturesSection.tsx
│   ├── LearningCategoriesSection.tsx
│   ├── RoadmapPreviewSection.tsx
│   ├── AiTutorPreviewSection.tsx
│   ├── CalculatorPreviewSection.tsx
│   └── TestimonialsSection.tsx
└── providers/
    └── ThemeProvider.tsx

lib/
├── utils.ts           → Utility helpers (cn, formatters)
└── constants.ts       → Site-wide constants

types/
└── index.ts           → Shared TypeScript interfaces

styles/
└── globals.css        → CSS custom properties & base styles
```

### Backend (`backend/src/main/java/com/finverse/`)

```
config/                → Spring configuration beans
controller/            → REST API controllers
service/               → Business logic services
repository/            → Spring Data JPA repositories
entity/                → JPA entities
dto/                   → Data Transfer Objects
security/              → JWT filters, UserDetails implementation
exception/             → Global exception handling
util/                  → Shared utility classes
```

## Design Principles

1. **Separation of Concerns** — UI, business logic, and data layers are fully decoupled
2. **Component-First** — Atomic, reusable UI components before full pages
3. **Type Safety** — TypeScript on the frontend, strongly-typed DTOs on the backend
4. **Security by Default** — Spring Security + JWT on every protected endpoint
5. **Scalability** — No state in API memory apart from rate limits, ready for horizontal scaling

## ADR Log

| # | Decision | Rationale |
|---|---|---|
| 001 | Next.js App Router | Built-in streaming, RSC, and layouts |
| 002 | Tailwind CSS | Rapid, consistent styling without runtime CSS |
| 003 | Spring Boot 4 | Production-grade, Java 21 virtual threads ready |
| 004 | Supabase PostgreSQL | Managed infra, real-time capabilities |
| 005 | JWT logins backed by a `user_sessions` table | Each login is one row, so logging out cancels it at once on that device. The rows are in the shared database, so the API still scales horizontally |
| 006 | Logins in an HttpOnly cookie, CSRF protection on | Scripts on the page cannot read the cookie, so they cannot steal a login. Browsers add cookies to requests by themselves, so every change must also send the `XSRF-TOKEN` cookie's value in the `X-XSRF-TOKEN` header, which other sites cannot read. Replaces the earlier `Authorization` header login, which had CSRF protection off. |
| 007 | Browsers reach the API through the website's `/api` route | The login cookie belongs to the website wherever the API is hosted. The website adds the visitor's IP address, which the API trusts only with the shared `BACKEND_PROXY_SECRET`. |
