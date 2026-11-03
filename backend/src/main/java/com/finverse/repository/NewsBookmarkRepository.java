package com.finverse.repository;

import com.finverse.entity.NewsBookmark;
import com.finverse.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface NewsBookmarkRepository extends JpaRepository<NewsBookmark, UUID> {

    boolean existsByUserAndArticleId(User user, UUID articleId);

    Optional<NewsBookmark> findByUserAndArticleId(User user, UUID articleId);

    @Query("SELECT b FROM NewsBookmark b " +
           "JOIN FETCH b.article a " +
           "WHERE b.user = :user AND a.published = true " +
           "ORDER BY b.createdAt DESC")
    List<NewsBookmark> findByUserWithArticle(@Param("user") User user);
}
