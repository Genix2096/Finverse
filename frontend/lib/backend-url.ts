/**
 * Address of the backend API, for code that runs on the website's server.
 * Browsers use /api instead (see app/api/[...path]/route.ts).
 */
export const BACKEND_URL = (
  process.env.API_URL ??
  process.env.NEXT_PUBLIC_API_URL ??
  "http://localhost:8080/api"
).replace(/\/+$/, "");
