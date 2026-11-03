package com.finverse.repository;

import com.finverse.entity.QuizResult;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface QuizResultRepository extends JpaRepository<QuizResult, UUID> {

    @Query("SELECT r FROM QuizResult r JOIN FETCH r.question q JOIN FETCH r.selectedOption WHERE r.attempt.id = :attemptId ORDER BY q.displayOrder ASC")
    List<QuizResult> findByAttemptId(@Param("attemptId") UUID attemptId);
}
