package com.finverse.service;

import com.finverse.dto.CommunityPostDetailDto;
import com.finverse.dto.CommunityUserDto;
import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.Category;
import com.finverse.entity.CommunityPost;
import com.finverse.entity.Lesson;
import com.finverse.entity.User;
import com.finverse.repository.CommunityBookmarkRepository;
import com.finverse.repository.CommunityCategoryRepository;
import com.finverse.repository.CommunityPostLikeRepository;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.CommunityReplyRepository;
import com.finverse.repository.LessonRepository;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CommunityPostServiceTest {

    @Mock CommunityPostRepository     postRepository;
    @Mock CommunityReplyRepository    replyRepository;
    @Mock CommunityCategoryRepository categoryRepository;
    @Mock LessonRepository            lessonRepository;
    @Mock CommunityPostLikeRepository likeRepository;
    @Mock CommunityBookmarkRepository bookmarkRepository;
    @Mock CommunityCategoryService    categoryService;
    @Mock CommunityXpService          xpService;
    @Mock UserRepository              userRepository;

    @InjectMocks CommunityPostService service;

    @Test
    void toDetailDto_exposesLessonCategorySlug_soTheLessonLinkCanBeBuilt() {
        Lesson lesson = Lesson.builder()
            .slug("fundamental-analysis")
            .title("Fundamental Analysis")
            .category(Category.builder().slug("stocks").build())
            .build();
        ReflectionTestUtils.setField(lesson, "id", UUID.randomUUID());

        CommunityPostDetailDto dto = service.toDetailDto(post(lesson), null);

        assertThat(dto.getRelatedLessonSlug()).isEqualTo("fundamental-analysis");
        assertThat(dto.getRelatedLessonCategorySlug()).isEqualTo("stocks");
    }

    @Test
    void toDetailDto_withoutLesson_hasNoLessonFields() {
        CommunityPostDetailDto dto = service.toDetailDto(post(null), null);

        assertThat(dto.getRelatedLessonSlug()).isNull();
        assertThat(dto.getRelatedLessonCategorySlug()).isNull();
    }

    @Test
    void getDetail_countsVisitsOfOthersOnly() {
        CommunityPost post = post(null);
        User author = post.getUser();
        ReflectionTestUtils.setField(author, "id", UUID.randomUUID());
        ReflectionTestUtils.setField(post, "id", UUID.randomUUID());
        User reader = User.builder().firstName("Ravi").lastName("Das").build();
        ReflectionTestUtils.setField(reader, "id", UUID.randomUUID());
        when(postRepository.findBySlugWithDetails("a-question")).thenReturn(Optional.of(post));

        service.getDetail("a-question", author);
        verify(postRepository, never()).incrementViewCount(any());

        service.getDetail("a-question", reader);
        service.getDetail("a-question", null); // not signed in
        verify(postRepository, times(2)).incrementViewCount(post.getId());
    }

    private static CommunityPost post(Lesson lesson) {
        User author = User.builder().firstName("Asha").lastName("Rao").build();
        return CommunityPost.builder()
            .user(author).lesson(lesson)
            .title("A question").slug("a-question").content("Some content")
            .build();
    }

    @Test
    void authors_areShownByUsername_exceptForDeletedUsers() {
        User author = User.builder().handle("priya1234").build();
        User deleted = User.builder().firstName("Deleted").lastName("user").handle("deleted_user").build();
        deleted.setId(User.DELETED_USER_ID);

        assertThat(CommunityPostService.toUserDto(author).getUsername()).isEqualTo("priya1234");
        assertThat(CommunityPostService.toUserDto(deleted).getUsername()).isEqualTo("Anonymous");
        assertThat(CommunityPostService.toUserDto(deleted).getAvatarId()).isNull();
    }

    @Test
    void anInactiveAccount_isAnonymousAtOnce_withNothingThatGivesItAway() {
        User leaving = User.builder().handle("asha1111").avatarId(3).level(7)
            .avatarBackground(AvatarBackground.PEACH).selectedFrame(AvatarFrame.WEEK_FLAME)
            .deletionRequestedAt(Instant.now()).build();

        assertThat(CommunityPostService.toUserDto(leaving)).isEqualTo(CommunityUserDto.builder()
            .username("Anonymous").avatarBg(AvatarBackground.MIST).level(1).build());
    }

    /** Forum pages are public. Add a field here only if everyone on the internet may see it. */
    @Test
    void authors_onlyExposePublicFields() {
        assertThat(CommunityUserDto.class.getDeclaredFields()).extracting(java.lang.reflect.Field::getName)
            .containsExactlyInAnyOrder("username", "avatarId", "avatarBg", "selectedFrame", "level");
    }
}
