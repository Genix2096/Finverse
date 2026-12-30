package com.finverse.controller;

import com.finverse.dto.LessonDetailDto;
import com.finverse.entity.User;
import com.finverse.service.BookmarkService;
import com.finverse.service.LessonService;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.security.authentication.TestingAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.method.annotation.AuthenticationPrincipalArgumentResolver;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.UUID;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class LessonControllerTest {

    private final LessonService   lessons   = mock(LessonService.class);
    private final BookmarkService bookmarks = mock(BookmarkService.class);
    private final UUID lessonId = UUID.randomUUID();

    private final MockMvc mvc = MockMvcBuilders
        .standaloneSetup(new LessonController(lessons, bookmarks))
        .setCustomArgumentResolvers(new AuthenticationPrincipalArgumentResolver())
        .build();

    @BeforeEach
    void setUp() {
        when(lessons.getLessonBySlug("sip")).thenReturn(LessonDetailDto.builder().id(lessonId).slug("sip").build());
    }

    @AfterEach
    void signOut() {
        SecurityContextHolder.clearContext();
    }

    @ParameterizedTest
    @ValueSource(booleans = {true, false})
    void lesson_saysWhetherTheUserBookmarkedIt(boolean bookmarked) throws Exception {
        UUID userId = signIn();
        when(bookmarks.isBookmarked(userId, lessonId)).thenReturn(bookmarked);

        mvc.perform(get("/lessons/sip"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.data.bookmarked").value(bookmarked));
    }

    @Test
    void lesson_isNeverBookmarkedForGuests() throws Exception {
        mvc.perform(get("/lessons/sip"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.data.bookmarked").value(false));

        verifyNoInteractions(bookmarks);
    }

    private UUID signIn() {
        UUID id = UUID.randomUUID();
        User user = User.builder().build();
        ReflectionTestUtils.setField(user, "id", id);
        SecurityContextHolder.getContext().setAuthentication(new TestingAuthenticationToken(user, null));
        return id;
    }
}
