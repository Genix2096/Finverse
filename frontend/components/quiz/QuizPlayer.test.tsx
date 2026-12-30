import { cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { ApiError } from "@/lib/api";
import { quizApi } from "@/lib/quiz-api";
import * as rewards from "@/lib/rewards";
import type { QuizAttemptResult, QuizDto } from "@/types/quiz";
import QuizPlayer from "./QuizPlayer";

const auth = vi.hoisted(() => ({ isAuthenticated: true, isLoading: false }));
const push = vi.hoisted(() => vi.fn());
vi.mock("@/context/AuthContext", () => ({ useAuth: () => auth }));
vi.mock("next/navigation", () => ({ useRouter: () => ({ push }), usePathname: () => "/quizzes/budgeting" }));

const quiz: QuizDto = {
  lessonSlug: "budgeting",
  lessonTitle: "Budgeting",
  totalQuestions: 1,
  totalPoints: 10,
  questions: [
    {
      id: "q1",
      questionText: "What is a budget?",
      difficulty: "BEGINNER",
      points: 10,
      displayOrder: 1,
      options: [
        { id: "a", optionText: "A spending plan", displayOrder: 1 },
        { id: "b", optionText: "A loan", displayOrder: 2 },
      ],
    },
  ],
};

const result: QuizAttemptResult = {
  attemptId: "1",
  lessonSlug: "budgeting",
  lessonTitle: "Budgeting",
  score: 10,
  maxScore: 10,
  correctCount: 1,
  totalQuestions: 1,
  xpAwarded: 0,
  totalXpGained: 0,
  passed: true,
  perfectScore: true,
  percentage: 100,
  completedAt: "2026-01-01T00:00:00Z",
  results: [],
  newStreak: null,
  newBadgesUnlocked: [],
  newAchievementsUnlocked: [],
};

function answerAndSubmit() {
  render(<QuizPlayer quiz={quiz} />);
  fireEvent.click(screen.getByRole("button", { name: /A spending plan/ }));
  fireEvent.click(screen.getByRole("button", { name: /Submit Quiz/ }));
}

describe("QuizPlayer", () => {
  beforeEach(() => {
    auth.isAuthenticated = true;
    push.mockReset();
  });
  afterEach(cleanup);

  it("submits the chosen answers and shows the result", async () => {
    const submit = vi.spyOn(quizApi, "submit").mockResolvedValue(result);

    answerAndSubmit();

    expect(await screen.findByText("Answer Review")).toBeTruthy();
    expect(submit).toHaveBeenCalledWith({
      lessonSlug: "budgeting",
      answers: [{ questionId: "q1", selectedOptionId: "a" }],
    });
  });

  it("shows the XP first, then announces the streak and badges", async () => {
    const announce = vi.spyOn(rewards, "announceRewards");
    vi.spyOn(quizApi, "submit").mockResolvedValue({ ...result, totalXpGained: 50, newStreak: 2 });

    answerAndSubmit();

    expect(await screen.findByText("+50 XP")).toBeTruthy();
    expect(announce).not.toHaveBeenCalled();
    await waitFor(() => expect(announce).toHaveBeenCalledWith({ streak: 2, badges: [] }), { timeout: 3000 });
    expect(screen.queryByText("+50 XP")).toBeNull();
  });

  it("keeps the answers when submitting fails", async () => {
    vi.spyOn(quizApi, "submit").mockRejectedValue(new ApiError(500, "Server error"));

    answerAndSubmit();

    expect((await screen.findByRole("alert")).textContent).toContain("Your answers are still here");
    expect(screen.getByText("1/1 answered")).toBeTruthy();
    await waitFor(() =>
      expect(screen.getByRole("button", { name: /Submit Quiz/ })).toHaveProperty("disabled", false)
    );
  });

  it("asks the user to log in again when the session has expired", async () => {
    vi.spyOn(quizApi, "submit").mockRejectedValue(new ApiError(401, "Unauthorized"));

    answerAndSubmit();

    expect((await screen.findByRole("alert")).textContent).toContain("session has expired");
  });

  it("tells signed-out visitors to log in before they start", () => {
    auth.isAuthenticated = false;

    render(<QuizPlayer quiz={quiz} />);

    expect(screen.getByRole("link", { name: "log in" }).getAttribute("href")).toBe("/login?redirect=%2Fquizzes%2Fbudgeting");
  });

  it("shows no login notice when signed in", () => {
    render(<QuizPlayer quiz={quiz} />);

    expect(screen.queryByRole("link", { name: "log in" })).toBeNull();
  });

  describe("keyboard", () => {
    const press = (key: string) => fireEvent.keyDown(document.activeElement ?? document.body, { key });
    const isPicked = (name: RegExp) =>
      screen.getByRole("button", { name }).getAttribute("aria-pressed") === "true";
    const twoQuestions: QuizDto = {
      ...quiz,
      totalQuestions: 2,
      questions: [
        quiz.questions[0],
        { ...quiz.questions[0], id: "q2", questionText: "What is a loan?", displayOrder: 2 },
      ],
    };

    it("picks an option by number and ignores numbers without one", () => {
      render(<QuizPlayer quiz={quiz} />);

      press("2");
      expect(isPicked(/A loan/)).toBe(true);
      press("4");
      expect(isPicked(/A loan/)).toBe(true);
    });

    it("moves between options with the arrow keys", () => {
      render(<QuizPlayer quiz={quiz} />);
      screen.getByRole("button", { name: /A spending plan/ }).focus();

      press("ArrowDown");
      expect(isPicked(/A loan/)).toBe(true);
      press("ArrowDown");
      expect(isPicked(/A spending plan/)).toBe(true);
    });

    it("continues with Enter, and only submits on the last question", async () => {
      const submit = vi.spyOn(quizApi, "submit").mockClear().mockResolvedValue(result);
      render(<QuizPlayer quiz={twoQuestions} />);

      press("Enter");
      expect(screen.getByText("What is a budget?")).toBeTruthy();

      press("1");
      press("Enter");
      const second = await screen.findByText("What is a loan?");
      expect(document.activeElement).toBe(second);
      expect(submit).not.toHaveBeenCalled();

      press("2");
      press("Enter");
      expect(await screen.findByText("Answer Review")).toBeTruthy();
      expect(submit).toHaveBeenCalledTimes(1);
    });
  });
});
