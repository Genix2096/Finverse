import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import type { UsernameAvailability } from "@/types/profile";
import { profile } from "./profile-fixtures";
import { CHECK_AFTER_MS, UsernameForm } from "./UsernameForm";

const field = () => screen.getByRole<HTMLInputElement>("textbox", { name: "Username" });
const button = () => screen.getByRole<HTMLButtonElement>("button", { name: "Change username" });
const type = (value: string) => fireEvent.change(field(), { target: { value } });
const pause = (ms = CHECK_AFTER_MS) => act(() => vi.advanceTimersByTimeAsync(ms));
const status = () => screen.getByRole("status").textContent;

const answer = (data: UsernameAvailability) => ({ data }) as never;
const AVAILABLE = answer({ status: "AVAILABLE", message: "That username is available." });
const TAKEN = answer({ status: "TAKEN", message: "That username is taken." });

describe("UsernameForm", () => {
  beforeEach(() => vi.useFakeTimers());
  afterEach(() => {
    cleanup();
    vi.useRealTimers();
  });

  it("asks once, after a pause in the typing, and then allows saving", async () => {
    const get = vi.spyOn(api, "get").mockResolvedValue(AVAILABLE);
    render(<UsernameForm profile={profile} onSaved={() => {}} />);
    expect(button().disabled).toBe(true);

    type("asha_");
    await pause(CHECK_AFTER_MS - 100);
    type("asha_rao");
    expect(status()).toBe("Checking…");
    expect(button().disabled).toBe(true);
    await pause();

    expect(get).toHaveBeenCalledExactlyOnceWith("/users/me/username-availability?username=asha_rao");
    expect(status()).toBe("That username is available.");
    expect(button().disabled).toBe(false);
  });

  it("shows a badly formed name at once, without asking the backend", async () => {
    const get = vi.spyOn(api, "get");
    render(<UsernameForm profile={profile} onSaved={() => {}} />);

    type("asha-rao");
    await pause();

    expect(status()).toMatch(/letters, numbers and underscores/);
    expect(field().getAttribute("aria-invalid")).toBe("true");
    expect(button().disabled).toBe(true);
    expect(get).not.toHaveBeenCalled();
  });

  it("turns capitals into lowercase", () => {
    render(<UsernameForm profile={profile} onSaved={() => {}} />);
    type("AshaRao");
    expect(field().value).toBe("asharao");
  });

  it("does not allow a taken or reserved name", async () => {
    vi.spyOn(api, "get")
      .mockResolvedValueOnce(TAKEN)
      .mockResolvedValueOnce(answer({ status: "INVALID", message: "That username is reserved." }));
    render(<UsernameForm profile={profile} onSaved={() => {}} />);

    type("ravi2222");
    await pause();
    expect(status()).toBe("That username is taken.");
    expect(button().disabled).toBe(true);

    type("admin");
    await pause();
    expect(status()).toBe("That username is reserved.");
    expect(button().disabled).toBe(true);
  });

  it("ignores a late answer about an earlier name", async () => {
    let answerFirst!: (value: never) => void;
    vi.spyOn(api, "get")
      .mockReturnValueOnce(new Promise((resolve) => { answerFirst = resolve; }))
      .mockResolvedValueOnce(TAKEN);
    render(<UsernameForm profile={profile} onSaved={() => {}} />);

    type("first_name");
    await pause();
    type("second_name");
    await pause();
    await act(async () => answerFirst(AVAILABLE));

    expect(status()).toBe("That username is taken.");
    expect(button().disabled).toBe(true);
  });

  it("says so when someone else takes the name just before saving", async () => {
    vi.spyOn(api, "get").mockResolvedValue(AVAILABLE);
    vi.spyOn(api, "put").mockRejectedValue(new ApiError(409, "That username is taken."));
    const onSaved = vi.fn();
    render(<UsernameForm profile={profile} onSaved={onSaved} />);

    type("popular");
    await pause();
    await act(async () => { fireEvent.click(button()); });

    expect(status()).toBe("That username is taken.");
    expect(onSaved).not.toHaveBeenCalled();
  });

  it("saves, then shows when the next change is allowed", async () => {
    vi.spyOn(api, "get").mockResolvedValue(AVAILABLE);
    const updated = { ...profile, username: "asha_rao", usernameChangeAllowedAt: "2027-01-21T10:00:00Z" };
    const put = vi.spyOn(api, "put").mockResolvedValue({ data: updated } as never);
    const onSaved = vi.fn();
    const { rerender } = render(<UsernameForm profile={profile} onSaved={onSaved} />);

    type("asha_rao");
    await pause();
    await act(async () => { fireEvent.click(button()); });
    expect(put).toHaveBeenCalledExactlyOnceWith("/users/me/username", { username: "asha_rao" });
    expect(onSaved).toHaveBeenCalledExactlyOnceWith(updated);

    rerender(<UsernameForm profile={updated} onSaved={onSaved} />);
    expect(field().disabled).toBe(true);
    expect(screen.getByText("21 January 2027")).toBeTruthy();
    expect(screen.queryByRole("button", { name: "Change username" })).toBeNull();
  });
});
