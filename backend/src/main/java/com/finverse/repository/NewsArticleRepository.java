package com.finverse.repository;

import com.finverse.entity.NewsArticle;
import com.finverse.entity.NewsCategory;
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
public interface NewsArticleRepository extends JpaRepository<NewsArticle, UUID> {

    Optional<NewsArticle> findBySlugAndPublishedTrue(String slug);

    boolean existsByExternalId(String externalId);

    Optional<NewsArticle> findByExternalId(String externalId);

    Page<NewsArticle> findByPublishedTrueOrderByPublishedAtDesc(Pageable pageable);

    Page<NewsArticle> findByCategoryAndPublishedTrueOrderByPublishedAtDesc(
            NewsCategory category, Pageable pageable);

    List<NewsArticle> findByFeaturedTrueAndPublishedTrueOrderByPublishedAtDesc(Pageable pageable);

    @Query("SELECT a FROM NewsArticle a WHERE a.published = true " +
           "AND (LOWER(a.title) LIKE LOWER(CONCAT('%', :q, '%')) " +
           "  OR LOWER(a.description) LIKE LOWER(CONCAT('%', :q, '%')))" +
           " ORDER BY a.publishedAt DESC")
    Page<NewsArticle> searchPublished(@Param("q") String query, Pageable pageable);

    @Query("SELECT a FROM NewsArticle a WHERE a.published = true " +
           "AND a.category = :cat AND a.id <> :excludeId " +
           "ORDER BY a.publishedAt DESC")
    List<NewsArticle> findRelated(
            @Param("cat") NewsCategory category,
            @Param("excludeId") UUID excludeId,
            Pageable pageable);
}
