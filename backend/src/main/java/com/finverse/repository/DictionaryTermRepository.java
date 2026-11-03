package com.finverse.repository;

import com.finverse.entity.DictionaryTerm;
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
public interface DictionaryTermRepository extends JpaRepository<DictionaryTerm, UUID> {

    Optional<DictionaryTerm> findBySlugAndPublishedTrue(String slug);

    // ─── Browsing ──────────────────────────────────────────────────

    Page<DictionaryTerm> findByPublishedTrue(Pageable pageable);

    Page<DictionaryTerm> findByCategoryAndPublishedTrue(String category, Pageable pageable);

    Page<DictionaryTerm> findByDifficultyAndPublishedTrue(String difficulty, Pageable pageable);

    Page<DictionaryTerm> findByCategoryAndDifficultyAndPublishedTrue(
            String category, String difficulty, Pageable pageable);

    // ─── Alphabetical browsing ─────────────────────────────────────

    @Query("SELECT t FROM DictionaryTerm t WHERE UPPER(t.term) LIKE UPPER(CONCAT(:letter, '%')) AND t.published = true ORDER BY t.term ASC")
    List<DictionaryTerm> findByTermStartingWithIgnoreCase(@Param("letter") String letter);

    @Query("SELECT DISTINCT UPPER(SUBSTRING(t.term, 1, 1)) FROM DictionaryTerm t WHERE t.published = true ORDER BY UPPER(SUBSTRING(t.term, 1, 1)) ASC")
    List<String> findUsedLetters();

    // ─── Featured ─────────────────────────────────────────────────

    List<DictionaryTerm> findByFeaturedTrueAndPublishedTrueOrderByDisplayOrderAsc();

    // ─── Search ───────────────────────────────────────────────────

    @Query("""
        SELECT t FROM DictionaryTerm t
        WHERE t.published = true AND (
            LOWER(t.term) LIKE LOWER(CONCAT('%', :q, '%'))
            OR LOWER(t.abbreviation) LIKE LOWER(CONCAT('%', :q, '%'))
            OR LOWER(t.shortDefinition) LIKE LOWER(CONCAT('%', :q, '%'))
            OR LOWER(t.fullDefinition) LIKE LOWER(CONCAT('%', :q, '%'))
            OR LOWER(t.relatedTerms) LIKE LOWER(CONCAT('%', :q, '%'))
        )
        ORDER BY
            CASE WHEN LOWER(t.term) = LOWER(:q) THEN 0
                 WHEN LOWER(t.abbreviation) = LOWER(:q) THEN 1
                 WHEN LOWER(t.term) LIKE LOWER(CONCAT(:q, '%')) THEN 2
                 ELSE 3 END,
            t.displayOrder ASC
        """)
    List<DictionaryTerm> search(@Param("q") String q);

    // ─── Category stats ────────────────────────────────────────────

    @Query("SELECT t.category, COUNT(t) FROM DictionaryTerm t WHERE t.published = true GROUP BY t.category ORDER BY COUNT(t) DESC")
    List<Object[]> countByCategory();

    // ─── Related terms ─────────────────────────────────────────────

    @Query("SELECT t FROM DictionaryTerm t WHERE t.slug IN :slugs AND t.published = true")
    List<DictionaryTerm> findBySlugs(@Param("slugs") List<String> slugs);

    // ─── Recently added ────────────────────────────────────────────

    @Query("SELECT t FROM DictionaryTerm t WHERE t.published = true ORDER BY t.createdAt DESC")
    List<DictionaryTerm> findRecentlyAdded(Pageable pageable);
}
