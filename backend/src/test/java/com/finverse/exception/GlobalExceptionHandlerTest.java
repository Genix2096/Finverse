package com.finverse.exception;

import com.finverse.controller.CommunityPostController;
import com.finverse.controller.DictionaryController;
import com.finverse.controller.LessonController;
import com.finverse.controller.QuizController;
import com.finverse.repository.LessonRepository;
import com.finverse.service.BookmarkService;
import com.finverse.security.CommunityRateLimiter;
import com.finverse.service.CommunityPostService;
import com.finverse.service.CommunityReplyService;
import com.finverse.service.DictionaryService;
import com.finverse.service.LessonService;
import com.finverse.service.QuizService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.http.MediaType;
import org.springframework.security.web.method.annotation.AuthenticationPrincipalArgumentResolver;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Sends bad requests to the real controllers and checks the error codes. */
class GlobalExceptionHandlerTest {

    private final CommunityPostService postService = mock(CommunityPostService.class);
    private final QuizService quizService = new QuizService(
        null, null, null, null, mock(LessonRepository.class), null, null, null, null);

    private final MockMvc mvc = MockMvcBuilders
        .standaloneSetup(
            new LessonController(mock(LessonService.class), mock(BookmarkService.class)),
            new DictionaryController(mock(DictionaryService.class)),
            new CommunityPostController(postService, mock(CommunityReplyService.class), new CommunityRateLimiter()),
            new QuizController(quizService))
        .setControllerAdvice(new GlobalExceptionHandler())
        .setCustomArgumentResolvers(new AuthenticationPrincipalArgumentResolver())
        .build();

    @ParameterizedTest
    @ValueSource(strings = {
        "/lessons?page=-1", "/lessons?size=0", "/lessons?page=2147483647", "/lessons?page=abc",
        "/lessons?difficulty=EXPERT", "/dictionary?page=-1", "/dictionary/recent?limit=0",
        "/dictionary/search", "/community/posts?page=-1", "/community/posts?size=abc",
    })
    void badParameters_are400(String url) throws Exception {
        mvc.perform(get(url))
            .andExpect(status().isBadRequest())
            .andExpect(jsonPath("$.success").value(false))
            .andExpect(jsonPath("$.message").isNotEmpty());
    }

    @Test
    void negativePage_saysWhatIsWrong() throws Exception {
        mvc.perform(get("/lessons?page=-1"))
            .andExpect(jsonPath("$.message").value("page: must be greater than or equal to 0"));
    }

    @Test
    void brokenJson_is400_withoutParserDetails() throws Exception {
        mvc.perform(post("/quizzes/submit").contentType(MediaType.APPLICATION_JSON).content("{\"lessonSlug\": "))
            .andExpect(status().isBadRequest())
            .andExpect(jsonPath("$.message").value("The request body is missing or invalid."));
    }

    @Test
    void unknownQuiz_is404() throws Exception {
        mvc.perform(get("/quizzes/no-such-quiz"))
            .andExpect(status().isNotFound())
            .andExpect(jsonPath("$.message").value("Quiz not found"));
    }

    @Test
    void wrongMethod_is405() throws Exception {
        mvc.perform(delete("/lessons")).andExpect(status().isMethodNotAllowed());
    }

    @Test
    void unexpectedErrors_areStill500_withoutDetails() throws Exception {
        when(postService.getDetail("x", null)).thenThrow(new IllegalStateException("secret detail"));

        mvc.perform(get("/community/posts/x"))
            .andExpect(status().isInternalServerError())
            .andExpect(jsonPath("$.message").value("An unexpected error occurred. Please try again."));
    }
}
