import { cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { getStoredUser, setStoredUser } from "@/lib/auth";
import type { UserProfile } from "@/types/auth";
import { DeleteAccount } from "./DeleteAccount";

function confirmWith(password: string) {
  fireEvent.click(screen.getByRole("button", { name: "Delete my account" }));
  fireEvent.change(screen.getByLabelText("Password"), { target: { value: password } });
  fireEvent.click(screen.getByRole("button", { name: "Delete permanently" }));
}

describe("DeleteAccount", () => {
  beforeEach(() => setStoredUser({ id: "u1" } as UserProfile));
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  it("deletes the account after the password is entered, then forgets the user", async () => {
    const post = vi.spyOn(api, "post").mockResolvedValue({} as never);
    const onDeleted = vi.fn();
    render(<DeleteAccount onDeleted={onDeleted} />);

    confirmWith("secret-password");

    await waitFor(() => expect(onDeleted).toHaveBeenCalledOnce());
    expect(post).toHaveBeenCalledWith("/users/me/delete", { password: "secret-password" });
    expect(getStoredUser()).toBeNull();
  });

  it("keeps the user signed in when the password is wrong", async () => {
    vi.spyOn(api, "post").mockRejectedValue(new ApiError(400, "That password is not correct."));
    const onDeleted = vi.fn();
    render(<DeleteAccount onDeleted={onDeleted} />);

    confirmWith("wrong");

    expect(await screen.findByText("That password is not correct.")).toBeTruthy();
    expect(onDeleted).not.toHaveBeenCalled();
    expect(getStoredUser()?.id).toBe("u1");
  });
});
