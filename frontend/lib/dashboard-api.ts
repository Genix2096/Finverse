import { api } from "@/lib/api";
import type { DashboardStats } from "@/types/dashboard";

/**
 * Fetch the aggregated dashboard statistics for the logged-in user.
 * Requires a valid JWT token in localStorage.
 */
export async function getDashboardStats(): Promise<DashboardStats> {
  const res = await api.get<DashboardStats>("/users/me/stats");
  return res.data!;
}
