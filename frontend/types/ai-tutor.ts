// ─── AI Tutor Types ───────────────────────────────────────────────

export type MessageRole = "user" | "assistant";

export interface ChatMessage {
  id: string;
  role: MessageRole;
  content: string;
  timestamp: Date;
}

export interface AiChatResponse {
  reply: string;
  tokensUsed: number;
}
