package com.finverse.controller;

import com.finverse.entity.User;
import com.finverse.exception.GlobalExceptionHandler;
import com.finverse.service.BadgeService;
import com.finverse.service.ProfileProgressService;
import com.finverse.service.ProfileService;
import com.finverse.service.UsernameService;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.springframework.http.MediaType;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.method.annotation.AuthenticationPrincipalArgumentResolver;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.List;
import java.util.UUID;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** The backend checks every field itself, whatever the website sends. */
class ProfileControllerTest {

    private final ProfileService  profiles  = mock(ProfileService.class);
    private final UsernameService usernames = mock(UsernameService.class);
    private final BadgeService    badges    = mock(BadgeService.class);
    private final User            user      = User.builder().build();

    private final MockMvc mvc = MockMvcBuilders
        .standaloneSetup(new ProfileController(profiles, usernames, mock(ProfileProgressService.class), badges))
        .setControllerAdvice(new GlobalExceptionHandler())
        .setCustomArgumentResolvers(new AuthenticationPrincipalArgumentResolver())
        .build();

    @BeforeEach
    void signIn() {
        user.setId(UUID.randomUUID());
        SecurityContextHolder.getContext().setAuthentication(new UsernamePasswordAuthenticationToken(user, null, List.of()));
    }

    @AfterEach
    void signOut() {
        SecurityContextHolder.clearContext();
    }

    @ParameterizedTest
    @CsvSource(delimiter = '|', value = {
        "/users/me/profile       | {'firstName':' ','lastName':'Rao'}",
        "/users/me/profile       | {'firstName':'Asha'}",
        "/users/me/profile       | {'firstName':'Asha','lastName':'Rao','dateOfBirth':'31-12-2000'}",
        "/users/me/profile       | {'firstName':'Asha','lastName':'Rao','dateOfBirth':'2001-02-30'}",
        "/users/me/username      | {}",
        "/users/me/avatar        | {'avatarId':0,'avatarBg':'GREEN'}",
        "/users/me/avatar        | {'avatarId':11,'avatarBg':'GREEN'}",
        "/users/me/avatar        | {'avatarId':1}",
        "/users/me/avatar        | {'avatarId':1,'avatarBg':'#ff0000'}",
        "/users/me/avatar        | {'avatarId':1,'avatarBg':'GREEN','selectedFrame':'GOLD'}",
        "/users/me/pinned-badges | {}",
        "/users/me/pinned-badges | {'badgeIds':[null]}",
        "/users/me/pinned-badges | {'badgeIds':['not-an-id']}",
    })
    void badInput_is400(String url, String body) throws Exception {
        mvc.perform(put(url).contentType(MediaType.APPLICATION_JSON).content(body.replace('\'', '"')))
            .andExpect(status().isBadRequest())
            .andExpect(jsonPath("$.success").value(false))
            .andExpect(jsonPath("$.message").isNotEmpty());
        verifyNoInteractions(profiles, usernames, badges);
    }

    @Test
    void moreThanThreePins_is400() throws Exception {
        String ids = "\"" + UUID.randomUUID() + "\"" + (",\"" + UUID.randomUUID() + "\"").repeat(3);
        mvc.perform(put("/users/me/pinned-badges").contentType(MediaType.APPLICATION_JSON).content("{\"badgeIds\":[" + ids + "]}"))
            .andExpect(status().isBadRequest())
            .andExpect(jsonPath("$.message").value("badgeIds: You can pin up to 3 badges"));
    }

    @Test
    void anotherUsersIdInTheRequest_isIgnored() throws Exception {
        String body = "{\"id\":\"%s\",\"userId\":\"%<s\",\"firstName\":\"Asha\",\"lastName\":\"Rao\"}".formatted(UUID.randomUUID());
        mvc.perform(put("/users/me/profile").contentType(MediaType.APPLICATION_JSON).content(body));
        verify(profiles).updateDetails(eq(user.getId()), any());
    }
}
