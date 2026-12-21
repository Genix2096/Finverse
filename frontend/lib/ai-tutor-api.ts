import { api } from "@/lib/api";
import type { AiChatResponse, ChatMessage } from "@/types/ai-tutor";

// Match the limits in the backend's AiChatRequest, MessageDto and AiTutorService
export const MAX_MESSAGE_LENGTH = 2000;
const MAX_HISTORY_MESSAGES = 10;
const MAX_HISTORY_MESSAGE_LENGTH = 8000;

// ─── AI Tutor API ─────────────────────────────────────────────────

export async function sendMessage(
  message: string,
  conversationHistory: ChatMessage[]
): Promise<AiChatResponse> {
  const res = await api.post<AiChatResponse>("/ai-tutor/chat", {
    message,
    conversationHistory: conversationHistory.slice(-MAX_HISTORY_MESSAGES).map((m) => ({
      role: m.role,
      content: m.content.slice(0, MAX_HISTORY_MESSAGE_LENGTH),
    })),
  });
  return res.data;
}
