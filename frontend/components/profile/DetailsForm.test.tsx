import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { toDay } from "@/lib/profile-rules";
import { DetailsForm } from "./DetailsForm";
import { profile } from "./profile-fixtures";

const birthday = () => screen.getByLabelText<HTMLInputElement>("Date of birth (optional)");
const change = (label: string, value: string) => fireEvent.change(screen.getByLabelText(label), { target: { value } });
const save = () => act(async () => { fireEvent.click(screen.getByRole("button", { name: "Save details" })); });

function yearsAgo(years: number) {
  const date = new Date();
  date.setFullYear(date.getFullYear() - years);
  return toDay(date);
}

describe("DetailsForm", () => {
  afterEach(cleanup);

  it.each([
    [yearsAgo(13), "You must be at least 14 years old."],
    [yearsAgo(-1), "Your date of birth can't be in the future."],
  ])("refuses the date of birth %s and moves the focus there", async (date, message) => {
    const put = vi.spyOn(api, "put");
    render(<DetailsForm profile={profile} onSaved={() => {}} />);

    change("Date of birth (optional)", date);
    await save();

    expect(screen.getByText(message).id).toBe(birthday().getAttribute("aria-describedby"));
    expect(document.activeElement).toBe(birthday());
    expect(put).not.toHaveBeenCalled();
  });

  it("requires both names", async () => {
    const put = vi.spyOn(api, "put");
    render(<DetailsForm profile={profile} onSaved={() => {}} />);
    change("First name", "  ");
    await save();
    expect(screen.getByText("First name is required")).toBeTruthy();
    expect(put).not.toHaveBeenCalled();
  });

  it("removes the date of birth when it is cleared", async () => {
    const saved = { ...profile, dateOfBirth: null };
    const put = vi.spyOn(api, "put").mockResolvedValue({ data: saved } as never);
    const onSaved = vi.fn();
    render(<DetailsForm profile={profile} onSaved={onSaved} />);
    expect(birthday().value).toBe("1999-05-04");

    change("Date of birth (optional)", "");
    await save();

    expect(put).toHaveBeenCalledExactlyOnceWith("/users/me/profile", { firstName: "Asha", lastName: "Rao", dateOfBirth: null });
    expect(onSaved).toHaveBeenCalledExactlyOnceWith(saved);
    expect(screen.getByText("Saved")).toBeTruthy();
  });

  it("does not delete the stored date when a new one is only half typed", async () => {
    const put = vi.spyOn(api, "put");
    render(<DetailsForm profile={profile} onSaved={() => {}} />);
    change("Date of birth (optional)", "");
    Object.defineProperty(birthday(), "validity", { value: { badInput: true } });
    await save();
    expect(screen.getByText("Enter the full date, or clear it.")).toBeTruthy();
    expect(put).not.toHaveBeenCalled();
  });

  it("shows the backend's reason when saving fails", async () => {
    vi.spyOn(api, "put").mockRejectedValue(new ApiError(400, "Reason from the backend"));
    render(<DetailsForm profile={profile} onSaved={() => {}} />);
    await save();
    expect(screen.getByRole("alert").textContent).toBe("Reason from the backend");
  });
});
