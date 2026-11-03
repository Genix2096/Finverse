package com.finverse.repository;

import com.finverse.entity.LessonPrerequisite;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface LessonPrerequisiteRepository extends JpaRepository<LessonPrerequisite, UUID> {

    @Query("""
            SELECT lp FROM LessonPrerequisite lp
            JOIN FETCH lp.requiredLesson
            WHERE lp.lesson.id = :lessonId
            """)
    List<LessonPrerequisite> findByLessonId(@Param("lessonId") UUID lessonId);

    @Query("""
            SELECT lp.requiredLesson.id FROM LessonPrerequisite lp
            WHERE lp.lesson.id IN :lessonIds
            """)
    List<UUID> findRequiredLessonIdsByLessonIds(@Param("lessonIds") List<UUID> lessonIds);

    @Query("""
            SELECT lp FROM LessonPrerequisite lp
            JOIN FETCH lp.lesson l
            JOIN FETCH l.category
            JOIN FETCH lp.requiredLesson rl
            JOIN FETCH rl.category
            """)
    List<LessonPrerequisite> findAllWithLessons();
}
