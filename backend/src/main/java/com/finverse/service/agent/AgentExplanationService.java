package com.finverse.service.agent;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.finverse.entity.AgentRecommendationType;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import java.util.List;

/**
 * EXPLAIN step of the agent pipeline.
 *
 * <p>Calls Grok to generate a concise, educational natural-language explanation
 * for a recommended action. If Grok is unavailable, falls back gracefully to
 * the deterministic reason string already computed by {@link AgentDecisionEngine}.
 *
 * <p><strong>Grok receives NO personally identifiable information.</strong>
 * Only structured, anonymised learning context is sent:
 * knowledge level, goal, roadmap progress %, average quiz score, weak topic name.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AgentExplanationService {

    private static final String AGENT_SYSTEM_PROMPT = """
            You are FinVerse's educational learning assistant. Your task is to write
            a short, encouraging, factual explanation (2–3 sentences, max 60 words)
            for why a user should take a specific educational action.
            
            Rules:
            - Do NOT give investment advice or recommend specific stocks/funds.
            - Do NOT mention specific prices or returns.
            - Use Indian financial context (SIP, mutual funds, EPF, PPF where relevant).
            - Be warm and motivational, not preachy.
            - Focus on educational value.
            """;

    @Value("${finverse.ai.grok-api-key:}")
    private String grokApiKey;

    @Value("${finverse.ai.grok-base-url:https://api.x.ai/v1}")
    private String grokBaseUrl;

    @Value("${finverse.ai.model:grok-3-mini}")
    private String model;

    /**
     * Enrich an action with a Grok-generated reason. Falls back to the
     * deterministic reason if Grok is unavailable or not configured.
     *
     * @param action  the scored action to enrich
     * @param ctx     anonymised user learning context
     * @return the Grok-generated reason, or the deterministic fallback
     */
    public String generateReason(ScoredAction action, UserLearningContext ctx) {
        // Never call Grok for CELEBRATE_PROGRESS — deterministic text is better
        if (action.getType() == AgentRecommendationType.CELEBRATE_PROGRESS) {
            return action.getDeterministicReason();
        }

        if (!isGrokAvailable()) {
            log.debug("AgentExplanationService: Grok not configured, using deterministic reason");
            return action.getDeterministicReason();
        }

        try {
            String prompt = buildPrompt(action, ctx);
            return callGrok(prompt);
        } catch (Exception ex) {
            log.warn("AgentExplanationService: Grok call failed ({}), using fallback", ex.getMessage());
            return action.getDeterministicReason();
        }
    }

    // ── Private ────────────────────────────────────────────────────────────────

    private boolean isGrokAvailable() {
        return grokApiKey != null && !grokApiKey.isBlank();
    }

    private String buildPrompt(ScoredAction action, UserLearningContext ctx) {
        return String.format("""
            User learning context (anonymised):
            - Knowledge level: %s
            - Learning goal: %s
            - Roadmap progress: %d/%d lessons
            - Overall quiz average: %.0f%%
            - Weak topic: %s
            - Daily study budget: %d minutes
            
            Recommended action: %s
            Action title: %s
            
            Write a short, encouraging educational explanation for why this action is the best next step.
            Max 60 words. Educational only — no investment advice.
            """,
            ctx.getKnowledgeLevel() != null ? ctx.getKnowledgeLevel().name() : "BEGINNER",
            ctx.getLearningGoal()   != null ? ctx.getLearningGoal().name()   : "GENERAL",
            ctx.getRoadmapCompletedNodes(), ctx.getRoadmapTotalNodes(),
            ctx.getOverallAvgScore(),
            ctx.getWeakCategoryName() != null ? ctx.getWeakCategoryName() : "none identified",
            ctx.getDailyStudyMinutes(),
            action.getType().name(),
            action.getTitle()
        );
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

    private String callGrok(String userPrompt) {
        record GrokMsg(String role, String content) {}
        record GrokReq(String model, List<GrokMsg> messages, boolean stream) {}

        @JsonIgnoreProperties(ignoreUnknown = true)
        record Choice(GrokMsg message) {}
        @JsonIgnoreProperties(ignoreUnknown = true)
        record GrokResp(List<Choice> choices) {}

        String effectiveBaseUrl = resolveBaseUrl();
        String effectiveModel = resolveModel();

        var request = new GrokReq(effectiveModel, List.of(
            new GrokMsg("system", AGENT_SYSTEM_PROMPT),
            new GrokMsg("user",   userPrompt)
        ), false);

        GrokResp response = RestClient.create()
            .post()
            .uri(effectiveBaseUrl + "/chat/completions")
            .header("Authorization", "Bearer " + grokApiKey)
            .contentType(MediaType.APPLICATION_JSON)
            .body(request)
            .retrieve()
            .body(GrokResp.class);

        if (response == null || response.choices() == null || response.choices().isEmpty()) {
            throw new RestClientException("Empty Grok response");
        }
        return response.choices().get(0).message().content().strip();
    }
}
