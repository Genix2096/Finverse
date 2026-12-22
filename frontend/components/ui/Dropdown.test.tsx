import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { Dropdown, DropdownItem, DropdownMenu, DropdownTrigger } from "./Dropdown";

const press = (key: string, shiftKey = false) =>
  fireEvent.keyDown(document.activeElement ?? document.body, { key, shiftKey });
const focused = () => document.activeElement?.textContent;

describe("Dropdown", () => {
  beforeEach(() => {
    render(
      <Dropdown>
        <DropdownTrigger>
          <button type="button">Account</button>
        </DropdownTrigger>
        <DropdownMenu>
          <DropdownItem href="/settings">Settings</DropdownItem>
          <DropdownItem>Sign out</DropdownItem>
        </DropdownMenu>
      </Dropdown>
    );
    screen.getByRole("button", { name: "Account" }).focus();
    fireEvent.click(screen.getByRole("button", { name: "Account" }));
  });
  afterEach(cleanup);

  it("opens with the focus on the first item and says it is open", () => {
    expect(focused()).toBe("Settings");
    expect(screen.getByRole("button", { name: "Account" }).getAttribute("aria-expanded")).toBe("true");
  });

  it("keeps Tab and the arrow keys inside the menu", () => {
    press("ArrowDown");
    expect(focused()).toBe("Sign out");
    press("Tab");
    expect(focused()).toBe("Settings");
    press("Tab", true);
    expect(focused()).toBe("Sign out");
  });

  it("closes on Escape and returns the focus to the button", () => {
    press("Escape");
    expect(screen.queryByRole("menu")).toBeNull();
    expect(focused()).toBe("Account");
  });
});
