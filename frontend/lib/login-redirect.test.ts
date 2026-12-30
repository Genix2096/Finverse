import { describe, expect, it } from "vitest";
import { pageAfterLogin } from "./login-redirect";

const after = (page: string) => pageAfterLogin(`?redirect=${encodeURIComponent(page)}`);

describe("pageAfterLogin", () => {
  it("goes back to the page that asked for the login", () => {
    expect(after("/community/create")).toBe("/community/create");
    expect(after("/learn/stocks/what-is-a-stock?from=search#risk")).toBe(
      "/learn/stocks/what-is-a-stock?from=search#risk"
    );
  });

  it("opens the dashboard when no page asked, or a page of the login itself", () => {
    expect(pageAfterLogin("")).toBe("/dashboard");
    expect(after("/login?redirect=/login")).toBe("/dashboard");
    expect(after("/register")).toBe("/dashboard");
  });

  it.each([
    "https://example.com",
    "//example.com",
    "/\\example.com",
    "/\t/example.com",
    "/.//example.com",
    "/learn/..//example.com",
    "javascript:alert(1)",
    "example.com",
    "//",
  ])("never leaves the website: %s", (page) => {
    expect(after(page)).toBe("/dashboard");
  });
});
