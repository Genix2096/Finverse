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
5. **Scalability** — Stateless API, ready for horizontal scaling

## ADR Log

| # | Decision | Rationale |
|---|---|---|
| 001 | Next.js App Router | Built-in streaming, RSC, and layouts |
| 002 | Tailwind CSS | Rapid, consistent styling without runtime CSS |
| 003 | Spring Boot 4 | Production-grade, Java 21 virtual threads ready |
| 004 | Supabase PostgreSQL | Managed infra, real-time capabilities |
| 005 | JWT Stateless Auth | Scales horizontally without session state |
| 006 | Spring CSRF protection off | The API accepts a login only from the `Authorization` header, which browsers never add to a request by themselves, so another site cannot act as a signed-in user. This must be revisited if the API ever accepts logins from cookies. |
