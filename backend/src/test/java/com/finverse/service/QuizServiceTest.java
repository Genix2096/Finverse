package com.finverse.service;

import com.finverse.dto.LessonSummaryWithQuizDto;
import com.finverse.dto.QuizAnswerDto;
import com.finverse.dto.QuizAttemptResultDto;
import com.finverse.dto.StreakDto;
import com.finverse.dto.QuizSubmitRequest;
import com.finverse.entity.Lesson;
import com.finverse.entity.QuizOption;
import com.finverse.entity.QuizQuestion;
import com.finverse.entity.User;
import com.finverse.repository.LessonRepository;
import com.finverse.repository.QuizAttemptRepository;
import com.finverse.repository.QuizOptionRepository;
import com.finverse.repository.QuizQuestionRepository;
import com.finverse.repository.QuizResultRepository;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoMoreInteractions;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class QuizServiceTest {

    private static final String SLUG = "budgeting-basics";

    @Mock QuizQuestionRepository   questionRepository;
    @Mock QuizOptionRepository     optionRepository;
    @Mock QuizAttemptRepository    attemptRepository;
    @Mock QuizResultRepository     resultRepository;
    @Mock LessonRepository         lessonRepository;
    @Mock UserRepository           userRepository;
    @Mock XpService                xpService;
    @Mock StreakService            streakService;
    @Mock MilestoneService         milestoneService;

    @InjectMocks QuizService service;

    private final User               user      = withId(User.builder().build());
    private final Lesson             lesson    = withId(Lesson.builder().slug(SLUG).title("Budgeting").build());
    private final List<QuizQuestion> questions = new ArrayList<>();
    private final List<QuizOption>   correct   = new ArrayList<>();
    private final List<QuizOption>   wrong     = new ArrayList<>();

    @BeforeEach
    void setUp() {
        List<QuizOption> options = new ArrayList<>();
        for (int i = 0; i < 5; i++) {
            QuizQuestion q = withId(QuizQuestion.builder()
                .lesson(lesson).questionText("Q" + i).points(10).build());
            questions.add(q);
            correct.add(withId(QuizOption.builder().question(q).optionText("right").correct(true).build()));
            wrong.add(withId(QuizOption.builder().question(q).optionText("wrong").correct(false).build()));
        }
        options.addAll(correct);
        options.addAll(wrong);

        when(lessonRepository.findBySlug(SLUG)).thenReturn(Optional.of(lesson));
        when(questionRepository.findByLessonSlug(SLUG)).thenReturn(questions);
        when(optionRepository.findByQuestionIdIn(any())).thenReturn(options);
        when(attemptRepository.save(any())).thenAnswer(i -> i.getArgument(0));
        when(userRepository.getReferenceById(user.getId())).thenReturn(user);
        when(userRepository.findById(user.getId())).thenReturn(Optional.of(user));
        when(milestoneService.unlockEarned(user.getId()))
            .thenReturn(new MilestoneService.Unlocked(List.of(), List.of()));
    }

    @Test
    void quizList_isLoadedWithoutAQueryPerLesson() {
        var summary = new LessonSummaryWithQuizDto(SLUG, "Budgeting", Lesson.Difficulty.BEGINNER, "Saving", 5L);
        when(questionRepository.findQuizSummaries()).thenReturn(List.of(summary));

        assertThat(service.getAllQuizSummaries()).containsExactly(summary);
        assertThat(summary.getDifficulty()).isEqualTo("BEGINNER");
        verify(questionRepository).findQuizSummaries();
        verifyNoMoreInteractions(questionRepository, lessonRepository);
    }

    @Test
    void repeatingOneCorrectAnswer_countsItOnce() {
        QuizAttemptResultDto result = submit(List.of(
            answer(0, true), answer(0, true), answer(0, true), answer(0, true), answer(0, true)));

        assertThat(result.getCorrectCount()).isEqualTo(1);
        assertThat(result.getScore()).isEqualTo(10);
        assertThat(result.isPassed()).isFalse();
        assertThat(result.getResults()).hasSize(1);
    }

    @Test
    void changingAnAnswerInTheSameRequest_keepsTheFirst() {
        QuizAttemptResultDto result = submit(List.of(answer(0, false), answer(0, true)));

        assertThat(result.getCorrectCount()).isZero();
    }

    @Test
    void answeringEveryQuestionCorrectly_isAPerfectScore() {
        QuizAttemptResultDto result = submit(answers(5));

        assertThat(result.getScore()).isEqualTo(50);
        assertThat(result.isPassed()).isTrue();
        assertThat(result.isPerfectScore()).isTrue();
    }

    @Test
    void firstPass_awards50Xp_andFirstPerfectScore100() {
        assertThat(submit(answers(3)).getXpAwarded()).isEqualTo(50);
        assertThat(submit(answers(5)).getXpAwarded()).isEqualTo(100);
    }

    @Test
    void retakingAPassedQuiz_awardsNoMoreXp() {
        previousXp(50);

        assertThat(submit(answers(4)).getXpAwarded()).isZero();
        verify(xpService, never()).awardXp(any(), anyInt());
    }

    @Test
    void improvingAPassToAPerfectScore_awardsTheDifference() {
        previousXp(50);

        assertThat(submit(answers(5)).getXpAwarded()).isEqualTo(50);
        verify(xpService).awardXp(user.getId(), 50);
    }

    @Test
    void retakingAPerfectQuiz_awardsNoMoreXp() {
        previousXp(300); // earned by retaking before this was limited

        assertThat(submit(answers(5)).getXpAwarded()).isZero();
    }

    @Test
    void totalXpGained_includesStreakAndAchievementXp() {
        previousXp(100); // the quiz itself gives nothing this time
        when(streakService.recordActivity(user.getId())).thenAnswer(i -> gainXp(25, true));
        when(streakService.getStreak(user.getId())).thenReturn(StreakDto.builder().currentStreak(4).build());
        when(milestoneService.unlockEarned(user.getId())).thenAnswer(i ->
            gainXp(150, new MilestoneService.Unlocked(List.of(), List.of())));

        QuizAttemptResultDto result = submit(answers(5));

        assertThat(result.getXpAwarded()).isZero();
        assertThat(result.getTotalXpGained()).isEqualTo(175);
        assertThat(result.getNewStreak()).isEqualTo(4);
    }

    @Test
    void aSecondQuizOnTheSameDay_hasNoNewStreak() {
        assertThat(submit(answers(5)).getNewStreak()).isNull();
    }

    private <T> T gainXp(int xp, T returned) {
        user.setXpPoints(user.getXpPoints() + xp);
        return returned;
    }

    private void previousXp(int xp) {
        when(attemptRepository.sumXpAwarded(user.getId(), lesson.getId())).thenReturn(xp);
    }

    private QuizAttemptResultDto submit(List<QuizAnswerDto> answers) {
        return service.submitQuiz(user.getId(), new QuizSubmitRequest(SLUG, answers));
    }

    /** One answer per question, of which the first {@code correctCount} are right. */
    private List<QuizAnswerDto> answers(int correctCount) {
        List<QuizAnswerDto> answers = new ArrayList<>();
        for (int i = 0; i < questions.size(); i++) answers.add(answer(i, i < correctCount));
        return answers;
    }

    private QuizAnswerDto answer(int question, boolean right) {
        return new QuizAnswerDto(questions.get(question).getId(),
            (right ? correct : wrong).get(question).getId());
    }

    private static <T> T withId(T entity) {
        ReflectionTestUtils.setField(entity, "id", UUID.randomUUID());
        return entity;
    }
}
