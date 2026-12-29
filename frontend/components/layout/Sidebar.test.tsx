import { cleanup, render, screen, within } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { Sidebar } from "./Sidebar";

vi.mock("next/navigation", () => ({ usePathname: () => "/profile" }));
vi.mock("@/context/AuthContext", () => ({
  useAuth: () => ({ user: { firstName: "Asha", lastName: "Rao", email: "asha@example.test", avatarId: 3 }, logout: vi.fn() }),
}));

describe("Sidebar", () => {
  afterEach(cleanup);

  it.each([false, true])("opens the profile from the user area only (collapsed: %s)", (collapsed) => {
    render(<Sidebar defaultCollapsed={collapsed} />);
    const link = screen.getByRole("link", { name: /Your profile/ });
    expect(link.getAttribute("href")).toBe("/profile");
    expect(link.getAttribute("aria-current")).toBe("page");
    expect(within(screen.getByRole("navigation")).queryByText("Profile")).toBeNull();
  });
});
