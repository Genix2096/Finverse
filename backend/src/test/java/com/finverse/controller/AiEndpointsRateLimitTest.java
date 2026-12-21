package com.finverse.controller;

import com.finverse.config.AiRateLimitProperties;
import com.finverse.dto.AiChatRequest;
import com.finverse.entity.User;
import com.finverse.exception.RateLimitExceededException;
import com.finverse.security.AiRateLimiter;
import com.finverse.service.AiTutorService;
import com.finverse.service.NewsService;
import com.finverse.service.PersonalFinanceAgent;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;

/** Every endpoint that calls the paid AI service draws on one allowance per user. */
class AiEndpointsRateLimitTest {

    private final AiTutorService       tutor = mock(AiTutorService.class);
    private final NewsService          news  = mock(NewsService.class);
    private final PersonalFinanceAgent agent = mock(PersonalFinanceAgent.class);

    private final AiChatRequest question = new AiChatRequest("What is a SIP?", null);

    private User user;
    private AiTutorController tutorController;
    private NewsController    newsController;
    private AgentController   agentController;

    @BeforeEach
    void setUp() {
        AiRateLimitProperties props = new AiRateLimitProperties();
        props.setMaxPerMinute(1);
        AiRateLimiter limiter = new AiRateLimiter(props);
        tutorController = new AiTutorController(tutor, limiter);
        newsController  = new NewsController(news, limiter);
        agentController = new AgentController(agent, limiter);

        user = User.builder().email("user@example.com").build();
        user.setId(UUID.randomUUID());
    }

    @Test
    void afterAChat_analysisAndAgentRunsAreRefused() {
        tutorController.chat(user, question);

        assertRefused(() -> newsController.analyze(user, "some-article"));
        assertRefused(() -> agentController.run(user));
        verify(tutor).chat(question);
        verifyNoInteractions(news, agent);
    }

    @Test
    void afterAnAnalysis_chatIsRefused() {
        newsController.analyze(user, "some-article");

        assertRefused(() -> tutorController.chat(user, question));
        verifyNoInteractions(tutor);
    }

    @Test
    void afterAnAgentRun_chatIsRefused_butReadingTheOverviewIsNot() {
        agentController.run(user);

        assertRefused(() -> tutorController.chat(user, question));
        agentController.getOverview(user);
        verify(agent).getOverview(user);
        verifyNoInteractions(tutor);
    }

    private static void assertRefused(org.assertj.core.api.ThrowableAssert.ThrowingCallable call) {
        assertThatThrownBy(call).isInstanceOf(RateLimitExceededException.class);
    }
}
