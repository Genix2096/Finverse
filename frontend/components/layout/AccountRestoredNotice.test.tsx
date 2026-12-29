import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AuthProvider, useAuth } from "@/context/AuthContext";
import { api } from "@/lib/api";
import { AccountRestoredNotice } from "./AccountRestoredNotice";

vi.mock("next/navigation", () => {
  const router = { push: vi.fn(), replace: vi.fn() };
  return { useRouter: () => router };
});

function LoginButton() {
  const { login } = useAuth();
  return <button onClick={() => login({ email: "asha@example.test", password: "x" })}>Log in</button>;
}

async function logIn(accountRestored: boolean) {
  vi.spyOn(api, "post").mockResolvedValue({ data: { user: { id: "u1" }, accountRestored } } as never);
  render(<AuthProvider><LoginButton /><AccountRestoredNotice /></AuthProvider>);
  await act(async () => { fireEvent.click(screen.getByText("Log in")); });
}

describe("AccountRestoredNotice", () => {
  afterEach(() => {
    cleanup();
    localStorage.clear();
    vi.restoreAllMocks();
  });

  it("welcomes back a user whose account was going to be deleted, until dismissed", async () => {
    await logIn(true);
    expect(screen.getByRole("status").textContent).toContain("Your account is active again");
    fireEvent.click(screen.getByRole("button", { name: "Dismiss" }));
    expect(screen.queryByRole("status")).toBeNull();
  });

  it("says nothing after a normal login", async () => {
    await logIn(false);
    expect(screen.queryByRole("status")).toBeNull();
  });
});
