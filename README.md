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

The website passes browser calls to `/api` on to the backend. Settings for deployment:

| Variable | Set on | Purpose |
|---|---|---|
| `API_URL` | Website | Address of the backend, ending in `/api`. Default: `http://localhost:8080/api`. `NEXT_PUBLIC_API_URL` still works if this is not set. |
| `BACKEND_PROXY_SECRET` | Website and backend | The same long random value on both, so that the login attempt limit can tell visitors apart. Without it, all visitors share one limit. |
| `CLIENT_IP_HEADER` | Website (optional) | Header in which your host puts the visitor's IP address, if not `X-Forwarded-For`. The host must overwrite or append to it. |
| `COOKIE_SECURE` | Backend (optional) | Set to `false` only to test over plain HTTP in Safari or on an address other than `localhost`. |

Password reset emails work with any provider that offers SMTP. Until `MAIL_HOST` and `MAIL_FROM` are set, asking for a reset shows a "not available" message. Set these on the backend:

| Variable | Purpose |
|---|---|
| `MAIL_HOST`, `MAIL_PORT` | The provider's SMTP server. The port defaults to `587`. |
| `MAIL_USERNAME`, `MAIL_PASSWORD` | SMTP login from the provider |
| `MAIL_FROM` | Sender address, for example `FinVerse <no-reply@your-domain>` |
| `FRONTEND_URL` | Address of the website, used in the emailed link. Default: `http://localhost:3000` |
| `MAIL_SMTP_AUTH`, `MAIL_STARTTLS` | Set both to `false` only for a local test mail server |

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
