package com.finverse.service;

import com.finverse.dto.NewsBookmarkDto;
import com.finverse.entity.NewsArticle;
import com.finverse.entity.User;
import com.finverse.repository.NewsArticleRepository;
import com.finverse.repository.NewsBookmarkRepository;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

@SpringJUnitConfig(DatabaseTestConfig.class)
class NewsBookmarkTest {

    @Autowired NewsArticleRepository  articles;
    @Autowired NewsBookmarkRepository bookmarks;
    @Autowired UserRepository         users;
    @Autowired JdbcTemplate           db;

    private NewsService news;
    private User        asha;
    private UUID        article;

    @BeforeEach
    void oneUserAndOneArticle() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        db.update("DELETE FROM news_articles");
        news = new NewsService(List.of(), articles, bookmarks, null);
        asha = users.findById(DatabaseTestConfig.addUser(db, "asha1111")).orElseThrow();
        article = articles.save(NewsArticle.builder()
            .title("Sensex &amp;amp; Nifty rise").slug("sensex-nifty-rise")
            .description("Banks lead&amp;nbsp;the gains")
            .sourceName("Example").sourceUrl("https://example.com/1")
            .fetchedAt(Instant.now()).build()).getId();
    }

    @Test
    void savingTwice_keepsTheBookmark() {
        news.addBookmark(asha, article);
        news.addBookmark(asha, article);

        assertThat(news.getBookmarks(asha)).extracting(NewsBookmarkDto::getArticleId).containsExactly(article);
    }

    @Test
    void removingTwice_isNoError() {
        news.addBookmark(asha, article);
        news.removeBookmark(asha, article);
        news.removeBookmark(asha, article);

        assertThat(news.getBookmarks(asha)).isEmpty();
    }

    @Test
    void articlesSavedEarlier_areShownWithoutHtmlCodes() {
        news.addBookmark(asha, article);

        assertThat(news.getBookmarks(asha).get(0).getArticleTitle()).isEqualTo("Sensex & Nifty rise");
        assertThat(news.getBySlug("sensex-nifty-rise", null).getDescription()).isEqualTo("Banks lead the gains");
    }
}
