import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { getStoredUser, setStoredUser } from "@/lib/auth";
import type { UserProfile } from "@/types/auth";
import { DeleteAccount } from "./DeleteAccount";

const FULL_HOLD = 2000;
const SHORT_HOLD = 1000;

const holdButton = () => screen.getByRole("button", { name: "Press and hold to delete your account" });
const wait = (ms: number) => act(() => vi.advanceTimersByTimeAsync(ms));

function openWith(password: string) {
  fireEvent.click(screen.getByRole("button", { name: "Delete my account" }));
  fireEvent.change(screen.getByLabelText("Password"), { target: { value: password } });
}

describe("DeleteAccount", () => {
  beforeEach(() => {
    vi.useFakeTimers();
    setStoredUser({ id: "u1" } as UserProfile);
  });
  afterEach(() => {
    cleanup();
    vi.useRealTimers();
    vi.restoreAllMocks();
  });

  it("deletes the account once the hold completes, then forgets the user", async () => {
    const post = vi.spyOn(api, "post").mockResolvedValue({} as never);
    const onDeleted = vi.fn();
    render(<DeleteAccount onDeleted={onDeleted} />);
    openWith("secret-password");

    fireEvent.pointerDown(holdButton(), { button: 0 });
    await wait(FULL_HOLD);

    expect(post).toHaveBeenCalledExactlyOnceWith("/users/me/delete", { password: "secret-password" });
    expect(getStoredUser()).toBeNull();
    expect(screen.getByRole("dialog", { name: "Your account is deleted" }).textContent).toContain("within 15 days");
    expect(onDeleted).not.toHaveBeenCalled();

    const goOn = screen.getByRole("button", { name: "Go to the homepage" });
    expect(document.activeElement).toBe(goOn);
    fireEvent.click(goOn);
    expect(onDeleted).toHaveBeenCalledOnce();
  });

  it.each([
    ["the pointer is released", (b: HTMLElement) => fireEvent.pointerUp(b)],
    ["the pointer slides off the button", (b: HTMLElement) => fireEvent.pointerLeave(b)],
    ["the touch is interrupted", (b: HTMLElement) => fireEvent.pointerCancel(b)],
  ])("does not delete when %s early", async (_, release) => {
    const post = vi.spyOn(api, "post");
    render(<DeleteAccount onDeleted={vi.fn()} />);
    openWith("secret-password");

    fireEvent.pointerDown(holdButton(), { button: 0 });
    await wait(SHORT_HOLD);
    release(holdButton());
    await wait(FULL_HOLD);

    expect(post).not.toHaveBeenCalled();
  });

  it("starts again from zero after an early release", async () => {
    const post = vi.spyOn(api, "post");
    render(<DeleteAccount onDeleted={vi.fn()} />);
    openWith("secret-password");

    for (let i = 0; i < 3; i++) {
      fireEvent.pointerDown(holdButton(), { button: 0 });
      await wait(SHORT_HOLD);
      fireEvent.pointerUp(holdButton());
    }

    expect(post).not.toHaveBeenCalled();
  });

  it.each([" ", "Enter"])("works by holding the %j key", async (key) => {
    const post = vi.spyOn(api, "post").mockResolvedValue({} as never);
    render(<DeleteAccount onDeleted={vi.fn()} />);
    openWith("secret-password");

    fireEvent.keyDown(holdButton(), { key });
    await wait(SHORT_HOLD);
    fireEvent.keyUp(holdButton(), { key });
    await wait(FULL_HOLD);
    expect(post).not.toHaveBeenCalled();

    fireEvent.keyDown(holdButton(), { key });
    fireEvent.keyDown(holdButton(), { key, repeat: true });
    await wait(FULL_HOLD);
    expect(post).toHaveBeenCalledOnce();
  });

  it("does not delete on a click or when Enter is pressed in the password field", async () => {
    const post = vi.spyOn(api, "post");
    render(<DeleteAccount onDeleted={vi.fn()} />);
    openWith("secret-password");

    fireEvent.click(holdButton());
    fireEvent.submit(screen.getByLabelText("Password").closest("form")!);
    await wait(FULL_HOLD);

    expect(post).not.toHaveBeenCalled();
    expect(document.activeElement).toBe(holdButton());
  });

  it("needs the password before the hold can start", () => {
    render(<DeleteAccount onDeleted={vi.fn()} />);
    fireEvent.click(screen.getByRole("button", { name: "Delete my account" }));

    expect(holdButton()).toHaveProperty("disabled", true);
  });

  it("keeps the user signed in when the password is wrong", async () => {
    vi.spyOn(api, "post").mockRejectedValue(new ApiError(400, "That password is not correct."));
    const onDeleted = vi.fn();
    render(<DeleteAccount onDeleted={onDeleted} />);
    openWith("wrong");

    fireEvent.pointerDown(holdButton(), { button: 0 });
    await wait(FULL_HOLD);

    expect(screen.getByText("That password is not correct.")).toBeTruthy();
    expect(onDeleted).not.toHaveBeenCalled();
    expect(getStoredUser()?.id).toBe("u1");
  });
});
