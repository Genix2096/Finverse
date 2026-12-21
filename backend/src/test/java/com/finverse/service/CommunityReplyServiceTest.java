package com.finverse.service;

import com.finverse.entity.CommunityPost;
import com.finverse.entity.CommunityReply;
import com.finverse.entity.User;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.CommunityReplyLikeRepository;
import com.finverse.repository.CommunityReplyRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CommunityReplyServiceTest {

    @Mock CommunityReplyRepository     replyRepository;
    @Mock CommunityReplyLikeRepository replyLikeRepository;
    @Mock CommunityPostService         postService;
    @Mock CommunityPostRepository      postRepository;
    @Mock CommunityXpService           xpService;

    @InjectMocks CommunityReplyService service;

    private final User           postOwner = withId(User.builder().firstName("Asha").lastName("Rao").build());
    private final User           replier   = withId(User.builder().firstName("Ravi").lastName("Nair").build());
    private final CommunityPost  post      = withId(CommunityPost.builder().user(postOwner).build());
    private final CommunityReply reply     = withId(CommunityReply.builder()
        .post(post).user(replier).content("An answer").build());

    @BeforeEach
    void setUp() {
        when(postService.getPostOrThrow(post.getId())).thenReturn(post);
        when(replyRepository.findById(reply.getId())).thenReturn(Optional.of(reply));
    }

    @Test
    void acceptReply_replacesTheAcceptedAnswer_andAwardsXp() {
        when(replyRepository.save(any())).thenAnswer(i -> i.getArgument(0));

        assertThat(service.acceptReply(post.getId(), reply.getId(), postOwner).isAccepted()).isTrue();

        verify(replyRepository).clearAccepted(post.getId());
        verify(xpService).awardReplyAccepted(reply, postOwner);
    }

    @Test
    void acceptReply_whenAlreadyAccepted_changesNothing() {
        reply.setAccepted(true);

        assertThat(service.acceptReply(post.getId(), reply.getId(), postOwner).isAccepted()).isTrue();

        verify(replyRepository, never()).clearAccepted(any());
        verifyNoInteractions(xpService);
    }

    private static <T> T withId(T entity) {
        ReflectionTestUtils.setField(entity, "id", UUID.randomUUID());
        return entity;
    }
}
