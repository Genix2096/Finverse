package com.finverse.service;

import com.finverse.dto.CommunityPostDetailDto;
import com.finverse.entity.Category;
import com.finverse.entity.CommunityPost;
import com.finverse.entity.Lesson;
import com.finverse.entity.User;
import com.finverse.repository.CommunityBookmarkRepository;
import com.finverse.repository.CommunityCategoryRepository;
import com.finverse.repository.CommunityPostLikeRepository;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.LessonRepository;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

@ExtendWith(MockitoExtension.class)
class CommunityPostServiceTest {

    @Mock CommunityPostRepository     postRepository;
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

    private static CommunityPost post(Lesson lesson) {
        User author = User.builder().firstName("Asha").lastName("Rao").build();
        return CommunityPost.builder()
            .user(author).lesson(lesson)
            .title("A question").slug("a-question").content("Some content")
            .build();
    }

    @Test
    void authorNames_areShortened_exceptForDeletedUsers() {
        User author = User.builder().firstName("Priya").lastName("Test").build();
        User deleted = User.builder().firstName("Deleted").lastName("user").build();
        deleted.setId(User.DELETED_USER_ID);

        assertThat(CommunityPostService.toUserDto(author).getDisplayName()).isEqualTo("Priya T.");
        assertThat(CommunityPostService.toUserDto(deleted).getDisplayName()).isEqualTo("Deleted user");
    }
}
