package com.finverse.repository;

import com.finverse.entity.Bookmark;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface BookmarkRepository extends JpaRepository<Bookmark, UUID> {

    Optional<Bookmark> findByUserIdAndLessonId(UUID userId, UUID lessonId);

    @Query("SELECT b FROM Bookmark b JOIN FETCH b.lesson l JOIN FETCH l.category WHERE b.user.id = :userId ORDER BY b.createdAt DESC")
    List<Bookmark> findByUserIdWithLesson(@Param("userId") UUID userId);

    boolean existsByUserIdAndLessonId(UUID userId, UUID lessonId);

    @Modifying
    @Query("DELETE FROM Bookmark b WHERE b.user.id = :userId AND b.lesson.id = :lessonId")
    void deleteByUserIdAndLessonId(@Param("userId") UUID userId, @Param("lessonId") UUID lessonId);
}
