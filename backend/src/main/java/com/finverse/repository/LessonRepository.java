package com.finverse.repository;

import com.finverse.entity.Lesson;
import com.finverse.entity.Lesson.Difficulty;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface LessonRepository extends JpaRepository<Lesson, UUID> {

    Optional<Lesson> findBySlugAndPublishedTrue(String slug);

    Optional<Lesson> findBySlug(String slug);

    Page<Lesson> findByPublishedTrue(Pageable pageable);

    Page<Lesson> findByPublishedTrueAndDifficulty(Difficulty difficulty, Pageable pageable);

    List<Lesson> findByCategorySlugAndPublishedTrueOrderByDisplayOrderAsc(String categorySlug);

    @Query("""
            SELECT l FROM Lesson l
            JOIN FETCH l.category c
            WHERE l.published = true
            AND (LOWER(l.title) LIKE LOWER(CONCAT('%', :q, '%'))
              OR LOWER(l.description) LIKE LOWER(CONCAT('%', :q, '%'))
              OR LOWER(c.name) LIKE LOWER(CONCAT('%', :q, '%')))
            ORDER BY l.createdAt DESC
            """)
    List<Lesson> searchPublished(@Param("q") String query);

    @Query("""
            SELECT l FROM Lesson l
            WHERE l.category.id = :catId
            AND l.published = true
            AND l.displayOrder < :order
            ORDER BY l.displayOrder DESC
            """)
    List<Lesson> findPreviousInCategory(
            @Param("catId") UUID categoryId,
            @Param("order") int displayOrder,
            Pageable pageable);

    @Query("""
            SELECT l FROM Lesson l
            WHERE l.category.id = :catId
            AND l.published = true
            AND l.displayOrder > :order
            ORDER BY l.displayOrder ASC
            """)
    List<Lesson> findNextInCategory(
            @Param("catId") UUID categoryId,
            @Param("order") int displayOrder,
            Pageable pageable);

    long countByPublishedTrue();

    @Query("SELECT COUNT(l) FROM Lesson l WHERE l.category.id = :catId AND l.published = true")
    long countPublishedByCategoryId(@Param("catId") UUID categoryId);

    @Query("""
            SELECT l FROM Lesson l
            JOIN FETCH l.category c
            WHERE l.published = true
            ORDER BY c.displayOrder ASC, l.displayOrder ASC
            """)
    List<Lesson> findAllPublishedWithCategoryOrdered();
}
