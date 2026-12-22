import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { api } from "@/lib/api";
import { BadgeShelf } from "./BadgeShelf";
import { badge } from "./profile-fixtures";

const pin = (id: string) => screen.getByRole("button", { name: `Pin Badge ${id}` });
const click = (id: string) => act(async () => { fireEvent.click(pin(id)); });

describe("BadgeShelf", () => {
  afterEach(cleanup);

  it("adds a pin after the existing ones, and removes only the one that is unpinned", async () => {
    const put = vi.spyOn(api, "put").mockResolvedValue({ data: [] } as never);
    render(<BadgeShelf badges={[badge("a", 1), badge("b", 2), badge("c")]} onChange={() => {}} />);

    await click("c");
    expect(put).toHaveBeenLastCalledWith("/users/me/pinned-badges", { badgeIds: ["a", "b", "c"] });
    await click("a");
    expect(put).toHaveBeenLastCalledWith("/users/me/pinned-badges", { badgeIds: ["b"] });
  });

  it("does not pin a fourth badge", async () => {
    const put = vi.spyOn(api, "put");
    render(<BadgeShelf badges={[badge("a", 1), badge("b", 2), badge("c", 3), badge("d")]} onChange={() => {}} />);
    await click("d");
    expect(screen.getByRole("status").textContent).toBe("You can pin 3 badges. Unpin one first.");
    expect(put).not.toHaveBeenCalled();
  });

  it("keeps the focus on the button when its badge moves to the top", async () => {
    const updated = [badge("c", 1), badge("a"), badge("b")];
    vi.spyOn(api, "put").mockResolvedValue({ data: updated } as never);
    const onChange = vi.fn((badges) => rerender(<BadgeShelf badges={badges} onChange={onChange} />));
    const { rerender } = render(<BadgeShelf badges={[badge("a"), badge("b"), badge("c")]} onChange={onChange} />);
    pin("c").focus();
    await click("c");
    expect(document.activeElement).toBe(pin("c"));
    expect(pin("c").getAttribute("aria-pressed")).toBe("true");
  });

  it("says how to get the first badge", () => {
    render(<BadgeShelf badges={[]} onChange={() => {}} />);
    expect(screen.getByText(/No badges yet/)).toBeTruthy();
  });
});
