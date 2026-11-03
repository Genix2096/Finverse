-- ── Phase 10: Finance News & Market Intelligence ─────────────────────────────
-- Migration: V18__create_news_schema.sql
-- Creates: news_articles, news_bookmarks

-- ── news_articles ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS news_articles (
    id          UUID         PRIMARY KEY DEFAULT gen_random_uuid(),
    title       TEXT         NOT NULL,
    slug        VARCHAR(400) NOT NULL UNIQUE,
    description TEXT,
    content     TEXT,
    source_name VARCHAR(200) NOT NULL,
    source_url  TEXT         NOT NULL,
    image_url   TEXT,
    author      VARCHAR(300),
    category    VARCHAR(50)  NOT NULL DEFAULT 'ECONOMY',
    impact      VARCHAR(20)  NOT NULL DEFAULT 'UNKNOWN',
    published   BOOLEAN      NOT NULL DEFAULT TRUE,
    featured    BOOLEAN      NOT NULL DEFAULT FALSE,
    external_id VARCHAR(500) UNIQUE,
    published_at TIMESTAMPTZ,
    fetched_at  TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ  NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_news_category CHECK (category IN (
        'INDIA_MARKETS','GLOBAL_MARKETS','STOCKS','MUTUAL_FUNDS',
        'BANKING','PERSONAL_FINANCE','TAX','ECONOMY','IPO','FINTECH','COMMODITIES'
    )),
    CONSTRAINT chk_news_impact CHECK (impact IN (
        'POSITIVE','NEGATIVE','MIXED','NEUTRAL','UNKNOWN'
    ))
);

-- ── Indexes for news_articles ─────────────────────────────────────────────────
CREATE INDEX IF NOT EXISTS idx_news_slug         ON news_articles (slug);
CREATE INDEX IF NOT EXISTS idx_news_published_at ON news_articles (published_at DESC NULLS LAST);
CREATE INDEX IF NOT EXISTS idx_news_category     ON news_articles (category);
CREATE INDEX IF NOT EXISTS idx_news_featured     ON news_articles (featured) WHERE featured = TRUE;
CREATE INDEX IF NOT EXISTS idx_news_published    ON news_articles (published) WHERE published = TRUE;
CREATE INDEX IF NOT EXISTS idx_news_source_name  ON news_articles (source_name);
CREATE INDEX IF NOT EXISTS idx_news_external_id  ON news_articles (external_id) WHERE external_id IS NOT NULL;

-- Full-text search index on title + description
CREATE INDEX IF NOT EXISTS idx_news_fts ON news_articles
    USING gin(to_tsvector('english', coalesce(title,'') || ' ' || coalesce(description,'')));

-- ── news_bookmarks ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS news_bookmarks (
    id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id    UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    article_id UUID        NOT NULL REFERENCES news_articles(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_news_bookmark_user_article UNIQUE (user_id, article_id)
);

CREATE INDEX IF NOT EXISTS idx_news_bm_user_id    ON news_bookmarks (user_id);
CREATE INDEX IF NOT EXISTS idx_news_bm_article_id ON news_bookmarks (article_id);
