import type { CommunityReply } from "@/types/community";

// Changes to the list of replies on a discussion page. Replies have at most one level
// of answers below them.

/** Adds a new reply at the end, or below the reply that it answers. */
export function addReply(replies: CommunityReply[], added: CommunityReply): CommunityReply[] {
  const reply = { ...added, children: [] };
  if (!added.parentReplyId) return [...replies, reply];
  return replies.map((r) =>
    r.id === added.parentReplyId ? { ...r, children: [...r.children, reply] } : r
  );
}

export function changeContent(replies: CommunityReply[], id: string, content: string): CommunityReply[] {
  return replies.map((r) =>
    r.id === id ? { ...r, content } : { ...r, children: changeContent(r.children, id, content) }
  );
}

/** Removes a reply. While others have answered it, a note stays in its place, as after a reload. */
export function removeReply(replies: CommunityReply[], id: string): CommunityReply[] {
  return replies
    .map((r) =>
      r.id === id
        ? { ...r, deleted: true, accepted: false }
        : { ...r, children: r.children.filter((child) => child.id !== id) }
    )
    .filter((r) => !r.deleted || r.children.length > 0);
}
