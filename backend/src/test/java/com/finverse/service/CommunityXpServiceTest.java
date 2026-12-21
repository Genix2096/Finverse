package com.finverse.service;

import com.finverse.entity.CommunityPost;
import com.finverse.entity.CommunityReply;
import com.finverse.entity.User;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.XpAwardRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.UUID;

import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CommunityXpServiceTest {

    @Mock XpService               xpService;
    @Mock CommunityPostRepository postRepository;
    @Mock XpAwardRepository       awardRepository;

    @InjectMocks CommunityXpService service;

    private final User author = user();
    private final User other  = user();

    @Test
    void acceptingTheSameReplyTwice_awardsXpOnce() {
        CommunityReply reply = withId(CommunityReply.builder().user(author).build());
        when(awardRepository.recordIfAbsent("REPLY_ACCEPTED", reply.getId(), other.getId(), author.getId(), 20))
            .thenReturn(1, 0);

        service.awardReplyAccepted(reply, other);
        service.awardReplyAccepted(reply, other);

        verify(xpService, times(1)).awardXp(author.getId(), 20);
    }

    @Test
    void acceptingYourOwnReply_awardsNothing() {
        CommunityReply reply = withId(CommunityReply.builder().user(author).build());

        service.awardReplyAccepted(reply, author);

        verifyNoInteractions(xpService, awardRepository);
    }

    @Test
    void likingAPostAgainAfterUnliking_awardsXpOnce() {
        CommunityPost post = withId(CommunityPost.builder().user(author).build());
        when(awardRepository.recordIfAbsent("POST_LIKED", post.getId(), other.getId(), author.getId(), 2))
            .thenReturn(1, 0);

        service.awardPostLiked(post, other);
        service.awardPostLiked(post, other);

        verify(xpService, times(1)).awardXp(author.getId(), 2);
    }

    @Test
    void likingAReplyAgainAfterUnliking_awardsXpOnce() {
        CommunityReply reply = withId(CommunityReply.builder().user(author).build());
        when(awardRepository.recordIfAbsent("REPLY_LIKED", reply.getId(), other.getId(), author.getId(), 2))
            .thenReturn(1, 0);

        service.awardReplyLiked(reply, other);
        service.awardReplyLiked(reply, other);

        verify(xpService, times(1)).awardXp(author.getId(), 2);
    }

    @Test
    void likingContentOfADeletedUser_awardsNothing() {
        User deleted = User.builder().build();
        deleted.setId(User.DELETED_USER_ID);

        service.awardPostLiked(withId(CommunityPost.builder().user(deleted).build()), other);

        verifyNoInteractions(xpService, awardRepository);
    }

    @Test
    void firstPost_awardsTheBonus() {
        when(postRepository.countByUserId(author.getId())).thenReturn(1L);

        service.awardPostCreated(author, withId(CommunityPost.builder().user(author).build()));

        verify(xpService).awardXp(author.getId(), 10);
        verify(xpService).awardXp(author.getId(), 25);
    }

    @Test
    void postingAgainAfterDeletingTheFirstPost_awardsNoBonus() {
        when(postRepository.countByUserId(author.getId())).thenReturn(2L); // one of them deleted

        service.awardPostCreated(author, withId(CommunityPost.builder().user(author).build()));

        verify(xpService).awardXp(author.getId(), 10);
        verify(xpService, never()).awardXp(author.getId(), 25);
    }

    private static User user() {
        return withId(User.builder().firstName("Asha").lastName("Rao").build());
    }

    private static <T> T withId(T entity) {
        ReflectionTestUtils.setField(entity, "id", UUID.randomUUID());
        return entity;
    }
}
