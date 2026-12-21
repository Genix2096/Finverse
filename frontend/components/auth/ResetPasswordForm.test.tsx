import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { ResetPasswordForm } from "./ResetPasswordForm";

function submit(password: string, confirm = password) {
  fireEvent.change(screen.getByLabelText("New password"), { target: { value: password } });
  fireEvent.change(screen.getByLabelText("Confirm new password"), { target: { value: confirm } });
  fireEvent.click(screen.getByRole("button", { name: "Change password" }));
}

describe("ResetPasswordForm", () => {
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
    window.location.hash = "";
  });

  it("sends the token from the link and offers to sign in", async () => {
    window.location.hash = "#token=abc-123";
    const post = vi.spyOn(api, "post").mockResolvedValue({} as never);
    render(<ResetPasswordForm />);

    submit("new-password");

    expect(await screen.findByRole("status")).toBeTruthy();
    expect(post).toHaveBeenCalledWith("/auth/reset-password", { token: "abc-123", password: "new-password" });
    expect(screen.getByRole("link").getAttribute("href")).toBe("/login");
  });

  it("sends nothing when the passwords differ or the link has no token", () => {
    const post = vi.spyOn(api, "post");
    render(<ResetPasswordForm />);

    submit("new-password", "other-password");
    expect(screen.getByRole("alert").textContent).toContain("do not match");
    submit("new-password");
    expect(screen.getByRole("alert").textContent).toContain("incomplete");
    expect(post).not.toHaveBeenCalled();
  });

  it("shows why the API refused", async () => {
    window.location.hash = "#token=old";
    vi.spyOn(api, "post").mockRejectedValue(new ApiError(400, "This link is no longer valid."));
    render(<ResetPasswordForm />);

    submit("new-password");

    expect((await screen.findByRole("alert")).textContent).toContain("no longer valid");
  });
});
