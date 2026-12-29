import { act, cleanup, fireEvent, render, screen, within } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { AvatarPicker } from "./AvatarPicker";
import { profile } from "./profile-fixtures";
import { AVATAR_NAMES } from "./UserAvatar";

const group = (name: string) => screen.getByRole("radiogroup", { name });
const option = (name: string | RegExp) => screen.getByRole("radio", { name });
const checked = (name: string) => within(group(name)).getAllByRole("radio", { checked: true }).map((o) => o.getAttribute("aria-label"));
const press = (key: string) => fireEvent.keyDown(document.activeElement!, { key });

function open() {
  const onSaved = vi.fn();
  const onClose = vi.fn();
  render(<AvatarPicker profile={profile} open onClose={onClose} onSaved={onSaved} />);
  return { onSaved, onClose };
}

describe("AvatarPicker", () => {
  afterEach(cleanup);

  it("starts from the saved avatar", () => {
    open();
    expect(within(group("Picture")).getAllByRole("radio")).toHaveLength(10);
    expect(within(group("Background")).getAllByRole("radio")).toHaveLength(8);
    expect(checked("Picture")).toEqual([AVATAR_NAMES[2]]);
    expect(checked("Background")).toEqual(["Green"]);
    expect(checked("Frame")).toEqual(["No frame"]);
  });

  it("moves with the arrow keys, and only a choice changes the picture", () => {
    open();
    const chosen = option(AVATAR_NAMES[2]);
    expect(chosen.tabIndex).toBe(0);
    chosen.focus();

    press("ArrowRight");
    expect(document.activeElement).toBe(option(AVATAR_NAMES[3]));
    expect(checked("Picture")).toEqual([AVATAR_NAMES[2]]);
    press("End");
    press("ArrowRight"); // nothing after the last one
    expect(document.activeElement).toBe(option(AVATAR_NAMES[9]));

    // Browsers turn Enter and Space on a button into a click
    fireEvent.click(document.activeElement!);
    expect(checked("Picture")).toEqual([AVATAR_NAMES[9]]);
  });

  it("moves up and down by one row", () => {
    // Two columns
    vi.spyOn(HTMLElement.prototype, "offsetTop", "get").mockImplementation(function (this: HTMLElement) {
      return Math.floor([...this.parentElement!.children].indexOf(this) / 2);
    });
    open();
    option(AVATAR_NAMES[2]).focus();
    press("ArrowDown");
    expect(document.activeElement).toBe(option(AVATAR_NAMES[4]));
    press("ArrowUp");
    press("ArrowUp");
    expect(document.activeElement).toBe(option(AVATAR_NAMES[0]));
  });

  it("shows how to earn a locked frame, but does not let it be chosen", () => {
    open();
    const locked = option("Month flame, locked. Learn 30 days in a row to unlock it");
    expect(locked.getAttribute("aria-disabled")).toBe("true");
    fireEvent.click(locked);
    expect(checked("Frame")).toEqual(["No frame"]);

    // It is the tab stop while it has the focus, so Tab goes on from here
    act(() => locked.focus());
    expect(locked.tabIndex).toBe(0);
    act(() => locked.blur());
    expect(option("No frame").tabIndex).toBe(0);

    fireEvent.click(option("Week flame"));
    expect(checked("Frame")).toEqual(["Week flame"]);
  });

  it("saves only when asked to, with all three choices", async () => {
    const saved = { ...profile, avatarId: 1 };
    const put = vi.spyOn(api, "put").mockResolvedValue({ data: saved } as never);
    const { onSaved, onClose } = open();
    fireEvent.click(option(AVATAR_NAMES[0]));
    fireEvent.click(option("Peach"));
    fireEvent.click(option("Week flame"));
    expect(put).not.toHaveBeenCalled();

    await act(async () => { fireEvent.click(screen.getByRole("button", { name: "Save" })); });

    expect(put).toHaveBeenCalledExactlyOnceWith("/users/me/avatar", { avatarId: 1, avatarBg: "PEACH", selectedFrame: "WEEK_FLAME" });
    expect(onSaved).toHaveBeenCalledExactlyOnceWith(saved);
    expect(onClose).toHaveBeenCalledOnce();
  });

  it("stays open with the reason when saving fails", async () => {
    vi.spyOn(api, "put").mockRejectedValue(new ApiError(403, "You haven't unlocked that frame"));
    const { onSaved, onClose } = open();
    await act(async () => { fireEvent.click(screen.getByRole("button", { name: "Save" })); });
    expect(screen.getByRole("alert").textContent).toBe("You haven't unlocked that frame");
    expect(onSaved).not.toHaveBeenCalled();
    expect(onClose).not.toHaveBeenCalled();
  });
});
