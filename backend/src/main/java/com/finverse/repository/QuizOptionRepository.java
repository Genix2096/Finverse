package com.finverse.repository;

import com.finverse.entity.QuizOption;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface QuizOptionRepository extends JpaRepository<QuizOption, UUID> {

    @Query("SELECT o FROM QuizOption o WHERE o.question.id = :questionId ORDER BY o.displayOrder ASC")
    List<QuizOption> findByQuestionId(@Param("questionId") UUID questionId);

    @Query("SELECT o FROM QuizOption o WHERE o.question.id IN :questionIds ORDER BY o.question.id, o.displayOrder ASC")
    List<QuizOption> findByQuestionIdIn(@Param("questionIds") List<UUID> questionIds);
}
