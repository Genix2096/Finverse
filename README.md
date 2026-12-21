# FinVerse

> **Learn Finance. Build Wealth. Make Better Decisions.**

FinVerse is a modern finance education platform that helps users understand personal finance through structured learning, interactive tools, AI assistance, quizzes, calculators, and community discussions.

---

## Monorepo Structure

```
finverse/
├── frontend/          # Next.js 16 — App Router, TypeScript, Tailwind CSS
├── backend/           # Spring Boot 4 — Java 21, Maven
├── docs/              # Architecture docs, API contracts, ADRs
└── README.md
```

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | Next.js 16, React, TypeScript, Tailwind CSS, Framer Motion |
| UI Components | shadcn/ui, Lucide React, Recharts |
| Backend | Java 21, Spring Boot 4, Maven |
| Database | PostgreSQL (Supabase) |
| Auth | JWT (Spring Security) |
| AI | Grok API |

---

## Getting Started

### Frontend

```bash
cd frontend
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

### Backend

```bash
cd backend
mvn spring-boot:run
```

`JWT_SECRET` must be set to a random value of at least 32 characters, or the API will not start. `backend/.env.example` lists the main variables.

Logging is quiet by default. Set `LOG_LEVEL=DEBUG` for detailed app logs, or `SQL_LOG_LEVEL=DEBUG` to print every database query.

The API documentation is off by default. Set `API_DOCS_ENABLED=true` to open it at [http://localhost:8080/api/swagger-ui.html](http://localhost:8080/api/swagger-ui.html).

The API will start on [http://localhost:8080](http://localhost:8080).

---

## Phase Roadmap

| Phase | Description | Status |
|---|---|---|
| Phase 1 | Project Foundation & Landing Page | ✅ Done |
| Phase 2 | Authentication & User Dashboard | ✅ Done |
| Phase 3 | Learning Modules & Roadmap | ✅ Done |
| Phase 4 | AI Tutor & Calculators | ✅ Current |
| Phase 5 | Quiz System & Community | 🔜 |

---

## License

MIT © FinVerse
