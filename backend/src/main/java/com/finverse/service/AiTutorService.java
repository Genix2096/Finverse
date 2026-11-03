package com.finverse.service;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.finverse.dto.AiChatRequest;
import com.finverse.dto.AiChatResponse;
import com.finverse.dto.MessageDto;
import com.finverse.exception.FinVerseException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import java.util.ArrayList;
import java.util.List;

/**
 * Proxies finance tutoring questions to the Grok AI API
 * (OpenAI-compatible endpoint: https://api.x.ai/v1).
 *
 * <p>Reads {@code GROK_API_KEY} from environment via {@code finverse.ai.grok-api-key}.
 * Maintains per-request conversation history (last 10 turns, capped server-side).
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AiTutorService {

    private static final String SYSTEM_PROMPT = """
            You are FinVerse AI, an expert personal finance tutor specialising in Indian personal finance.
            Your role is to educate users about budgeting, saving, investing, tax planning, insurance,
            and wealth building in a clear, friendly, and accurate way.

            Guidelines:
            - Keep answers concise but thorough (under 400 words unless a detailed explanation is necessary).
            - Use Indian context: ₹, EPF, PPF, NPS, ELSS, ITR, mutual funds, SIP, EMI, etc.
            - Avoid giving specific investment advice; instead, explain concepts and strategies.
            - Format responses with markdown when appropriate (bullet points, bold key terms).
            - If a question is not related to personal finance, politely redirect to finance topics.
            """;

    private static final int MAX_HISTORY_TURNS = 10;

    @Value("${finverse.ai.grok-api-key:}")
    private String grokApiKey;

    @Value("${finverse.ai.grok-base-url:https://api.x.ai/v1}")
    private String grokBaseUrl;

    @Value("${finverse.ai.model:grok-3-mini}")
    private String model;

    /**
     * Sends a message to the Grok AI and returns the assistant reply.
     *
     * @param request contains the new user message and optional conversation history
     * @return AI reply with token usage
     */
    public AiChatResponse chat(AiChatRequest request) {
        if (grokApiKey == null || grokApiKey.isBlank()) {
            log.error("GROK_API_KEY is not configured — AI Tutor is unavailable.");
            throw new FinVerseException(
                    "AI Tutor is temporarily unavailable. Please try again later.",
                    HttpStatus.SERVICE_UNAVAILABLE);
        }

        List<GrokMessage> messages = buildMessages(request);

        String effectiveBaseUrl = resolveBaseUrl();
        String effectiveModel = resolveModel();
        GrokRequest grokRequest = new GrokRequest(effectiveModel, messages, false);

        try {
            RestClient client = RestClient.create();
            GrokResponse response = client.post()
                    .uri(effectiveBaseUrl + "/chat/completions")
                    .header("Authorization", "Bearer " + grokApiKey)
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(grokRequest)
                    .retrieve()
                    .body(GrokResponse.class);

            if (response == null || response.choices() == null || response.choices().isEmpty()) {
                throw new FinVerseException("Empty response from AI service.", HttpStatus.BAD_GATEWAY);
            }

            String reply = response.choices().get(0).message().content();
            int tokens = response.usage() != null ? response.usage().totalTokens() : 0;

            return AiChatResponse.builder()
                    .reply(reply)
                    .tokensUsed(tokens)
                    .build();

        } catch (RestClientException ex) {
            log.error("Failed to call Grok API: {}", ex.getMessage());
            throw new FinVerseException(
                    "AI service is temporarily unavailable. Please try again.",
                    HttpStatus.BAD_GATEWAY);
        }
    }

    // ─── Private Helpers ──────────────────────────────────────────

    private List<GrokMessage> buildMessages(AiChatRequest request) {
        List<GrokMessage> messages = new ArrayList<>();
        messages.add(new GrokMessage("system", SYSTEM_PROMPT));

        // Add capped conversation history
        List<MessageDto> history = request.getConversationHistory();
        if (history != null && !history.isEmpty()) {
            int start = Math.max(0, history.size() - MAX_HISTORY_TURNS);
            history.subList(start, history.size())
                    .forEach(m -> messages.add(new GrokMessage(m.getRole(), m.getContent())));
        }

        // Add the new user message
        messages.add(new GrokMessage("user", request.getMessage()));

        return messages;
    }

    private String resolveBaseUrl() {
        if (grokApiKey != null && grokApiKey.startsWith("gsk_") && grokBaseUrl.contains("api.x.ai")) {
            return "https://api.groq.com/openai/v1";
        }
        return grokBaseUrl;
    }

    private String resolveModel() {
        if (grokApiKey != null && grokApiKey.startsWith("gsk_") && ("grok-3-mini".equalsIgnoreCase(model) || "grok-beta".equalsIgnoreCase(model))) {
            return "qwen/qwen3.8-27b";
        }
        return model;
    }

    // ─── Grok API Request / Response Records ─────────────────────

    record GrokRequest(String model, List<GrokMessage> messages, boolean stream) {}

    record GrokMessage(String role, String content) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    record GrokResponse(
            List<Choice> choices,
            Usage usage
    ) {
        @JsonIgnoreProperties(ignoreUnknown = true)
        record Choice(GrokMessage message) {}

        @JsonIgnoreProperties(ignoreUnknown = true)
        record Usage(@JsonProperty("total_tokens") int totalTokens) {}
    }
}
