import { describe, expect, it } from "vitest";
import type { CommunityReply } from "@/types/community";
import { addReply, changeContent, removeReply } from "./community-replies";

const reply = (id: string, children: CommunityReply[] = [], parentReplyId: string | null = null) =>
  ({ id, content: id, parentReplyId, accepted: false, deleted: false, children }) as unknown as CommunityReply;

const list = () => [reply("a", [reply("a1", [], "a")]), reply("b")];
const ids = (replies: CommunityReply[]) => replies.map((r) => [r.id, r.children.map((c) => c.id)]);

describe("community replies", () => {
  it("puts an answer below the reply it belongs to", () => {
    expect(ids(addReply(list(), reply("b1", [], "b")))).toEqual([["a", ["a1"]], ["b", ["b1"]]]);
    expect(ids(addReply(list(), reply("c")))).toEqual([["a", ["a1"]], ["b", []], ["c", []]]);
  });

  it("changes the text of a reply or an answer", () => {
    const changed = changeContent(list(), "a1", "new");
    expect(changed[0].content).toBe("a");
    expect(changed[0].children[0].content).toBe("new");
  });

  it("removes a reply that nobody has answered", () => {
    expect(ids(removeReply(list(), "b"))).toEqual([["a", ["a1"]]]);
  });

  it("keeps the place of an answered reply until its last answer is gone", () => {
    const withNote = removeReply(list(), "a");
    expect(withNote[0]).toMatchObject({ id: "a", deleted: true });
    expect(ids(removeReply(withNote, "a1"))).toEqual([["b", []]]);
  });
});
