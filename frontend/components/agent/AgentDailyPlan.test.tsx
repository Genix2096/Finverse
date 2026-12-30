import { useState } from "react";
import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import * as agentApi from "@/lib/agent-api";
import type { AgentDailyPlan as Plan } from "@/types/agent";
import AgentDailyPlan from "./AgentDailyPlan";

vi.mock("next/navigation", () => ({ useRouter: () => ({ push: vi.fn() }) }));

const saved = {
  id: "plan-1",
  items: [{ title: "Read a lesson", itemType: "LESSON", estimatedMinutes: 10, completed: false }],
  totalMinutes: 10,
  budgetMinutes: 15,
  completedMinutes: 0,
  progressPercent: 0,
} as unknown as Plan;

function Page() {
  const [plan, setPlan] = useState(saved);
  return <AgentDailyPlan plan={plan} onUpdate={setPlan} />;
}

describe("AgentDailyPlan", () => {
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  it("saves a tick", async () => {
    const save = vi.spyOn(agentApi, "setPlanItemCompleted").mockResolvedValue({
      ...saved,
      items: [{ ...saved.items[0], completed: true }],
    });
    render(<Page />);
    fireEvent.click(screen.getByRole("button", { name: "Mark completed" }));

    expect(await screen.findByRole("button", { name: "Mark incomplete" })).toBeTruthy();
    expect(save).toHaveBeenCalledExactlyOnceWith("plan-1", 0, true);
  });

  it("takes a tick back and says so when it can't be saved", async () => {
    vi.spyOn(agentApi, "setPlanItemCompleted").mockRejectedValue(new Error("offline"));
    render(<Page />);
    fireEvent.click(screen.getByRole("button", { name: "Mark completed" }));

    expect((await screen.findByRole("alert")).textContent).toMatch(/couldn't be saved/);
    expect(screen.getByRole("button", { name: "Mark completed" })).toBeTruthy();
  });

  it("says so when a new plan can't be made", async () => {
    vi.spyOn(agentApi, "regenerateDailyPlan").mockRejectedValue(new Error("offline"));
    render(<Page />);
    fireEvent.click(screen.getByRole("button", { name: /Regenerate/ }));

    expect((await screen.findByRole("alert")).textContent).toMatch(/couldn't be made/);
  });
});
