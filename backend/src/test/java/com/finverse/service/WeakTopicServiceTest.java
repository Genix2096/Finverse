package com.finverse.service;

import com.finverse.dto.WeakTopicAnalysisDto;
import com.finverse.dto.WeakTopicDto;
import com.finverse.entity.Category;
import com.finverse.entity.Lesson;
import com.finverse.entity.QuizAttempt;
import com.finverse.entity.User;
import com.finverse.repository.QuizAttemptRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class WeakTopicServiceTest {

    @Mock QuizAttemptRepository quizAttemptRepository;

    @InjectMocks WeakTopicService service;

    @Test
    void theOverallAverageIsThatOfAllQuizzes_notOfTheTopics() {
        User user = new User();
        ReflectionTestUtils.setField(user, "id", UUID.randomUUID());
        Lesson budgeting = lesson("Budgeting");
        Lesson bonds     = lesson("Bonds");
        when(quizAttemptRepository.findByUserIdOrderByCompletedAtDesc(user.getId())).thenReturn(List.of(
            attempt(budgeting, 50), attempt(budgeting, 40), attempt(budgeting, 45), attempt(bonds, 0)));

        WeakTopicAnalysisDto analysis = service.analyse(user);

        assertThat(analysis.getTopics()).extracting(WeakTopicDto::getAvgScore).containsExactly(0.0, 90.0);
        assertThat(analysis.getOverallAvgScore()).isEqualTo(67.5); // the topics alone would give 45
    }

    private static Lesson lesson(String topic) {
        Category category = Category.builder().name(topic).build();
        ReflectionTestUtils.setField(category, "id", UUID.randomUUID());
        return Lesson.builder().title(topic).category(category).build();
    }

    private static QuizAttempt attempt(Lesson lesson, int score) {
        return QuizAttempt.builder().lesson(lesson).score(score).maxScore(50).build();
    }
}
