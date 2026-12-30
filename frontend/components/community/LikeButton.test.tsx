import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import * as communityApi from "@/lib/community-api";
import LikeButton from "./LikeButton";

vi.mock("@/context/AuthContext", () => ({ useAuth: () => ({ isAuthenticated: true }) }));
vi.mock("next/navigation", () => ({ useRouter: () => ({ push: vi.fn() }) }));

describe("LikeButton", () => {
  beforeEach(() => {
    vi.spyOn(communityApi, "togglePostLike").mockResolvedValue({ liked: true } as never);
  });
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  it("says why your own post can't be liked", () => {
    render(<LikeButton postId="p1" liked={false} count={3} isOwn />);
    fireEvent.click(screen.getByRole("button", { name: "Like" }));

    expect(screen.getByRole("status").textContent).toBe("You can't like your own post");
    expect(communityApi.togglePostLike).not.toHaveBeenCalled();
  });

  it("takes the like back and shows the reason when it fails", async () => {
    vi.mocked(communityApi.togglePostLike).mockRejectedValue(new Error("This discussion is locked"));
    render(<LikeButton postId="p1" liked={false} count={3} />);
    fireEvent.click(screen.getByRole("button", { name: "Like" }));

    expect(await screen.findByText("This discussion is locked")).toBeTruthy();
    expect(screen.getByRole("button", { name: "Like" }).textContent).toBe("3");
  });
});
