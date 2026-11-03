import { api } from "@/lib/api";
import type { AiChatResponse, ChatMessage } from "@/types/ai-tutor";

// ─── AI Tutor API ─────────────────────────────────────────────────

export async function sendMessage(
  message: string,
  conversationHistory: ChatMessage[]
): Promise<AiChatResponse> {
  const res = await api.post<AiChatResponse>("/ai-tutor/chat", {
    message,
    conversationHistory: conversationHistory.map((m) => ({
      role: m.role,
      content: m.content,
    })),
  });
  return res.data;
}
