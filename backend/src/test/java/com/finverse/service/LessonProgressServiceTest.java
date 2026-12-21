package com.finverse.service;

import com.finverse.dto.LessonProgressDto;
import com.finverse.dto.ProgressRequest;
import com.finverse.entity.Lesson;
import com.finverse.entity.LessonProgress;
import com.finverse.entity.User;
import com.finverse.repository.LessonProgressRepository;
import com.finverse.repository.LessonRepository;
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
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class LessonProgressServiceTest {

    @Mock LessonProgressRepository progressRepository;
    @Mock LessonRepository         lessonRepository;
    @Mock LessonService            lessonService;

    @InjectMocks LessonProgressService service;

    private final UUID userId   = UUID.randomUUID();
    private final UUID lessonId = UUID.randomUUID();
    private final User   user   = User.builder().build();
    private final Lesson lesson = Lesson.builder().published(true).build();

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(user, "id", userId);
        ReflectionTestUtils.setField(lesson, "id", lessonId);
        when(lessonRepository.findById(lessonId)).thenReturn(Optional.of(lesson));
        when(progressRepository.save(any())).thenAnswer(i -> i.getArgument(0));
    }

    @Test
    void reopeningAFinishedLesson_keepsItFinished() {
        savedProgress(100, true);

        LessonProgressDto dto = service.upsertProgress(user, request(20, false));

        assertThat(dto.isCompleted()).isTrue();
        assertThat(dto.getProgressPercentage()).isEqualTo(100);
        assertThat(dto.getLastReadPosition()).isEqualTo(20);
    }

    @Test
    void scrollingBackUp_keepsTheHighestProgress() {
        savedProgress(60, false);

        LessonProgressDto dto = service.upsertProgress(user, request(30, false));

        assertThat(dto.isCompleted()).isFalse();
        assertThat(dto.getProgressPercentage()).isEqualTo(60);
    }

    @Test
    void readingFurther_raisesProgress_andCompletesAt95() {
        savedProgress(60, false);

        assertThat(service.upsertProgress(user, request(94, false)).isCompleted()).isFalse();

        LessonProgressDto dto = service.upsertProgress(user, request(95, false));
        assertThat(dto.isCompleted()).isTrue();
        assertThat(dto.getProgressPercentage()).isEqualTo(95);
    }

    private void savedProgress(int percentage, boolean completed) {
        when(progressRepository.findByUserIdAndLessonId(userId, lessonId)).thenReturn(Optional.of(
            LessonProgress.builder().user(user).lesson(lesson)
                .progressPercentage(percentage).completed(completed).build()));
    }

    private ProgressRequest request(int percentage, boolean completed) {
        ProgressRequest request = new ProgressRequest();
        request.setLessonId(lessonId);
        request.setProgressPercentage(percentage);
        request.setCompleted(completed);
        request.setLastReadPosition(percentage);
        return request;
    }
}
