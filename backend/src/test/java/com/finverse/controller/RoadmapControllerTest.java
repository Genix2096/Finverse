package com.finverse.controller;

import com.finverse.service.RecommendationService;
import org.junit.jupiter.api.Test;
import org.springframework.security.web.method.annotation.AuthenticationPrincipalArgumentResolver;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class RoadmapControllerTest {

    @Test
    void recommendation_withoutALearningPath_isAnEmptyResult() throws Exception {
        RecommendationService recommendations = mock(RecommendationService.class);
        when(recommendations.findRecommendation(any())).thenReturn(Optional.empty());

        MockMvcBuilders.standaloneSetup(new RoadmapController(null, null, recommendations, null, null))
            .setCustomArgumentResolvers(new AuthenticationPrincipalArgumentResolver())
            .build()
            .perform(get("/roadmap/recommended"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.success").value(true))
            .andExpect(jsonPath("$.data").isEmpty());
    }
}
