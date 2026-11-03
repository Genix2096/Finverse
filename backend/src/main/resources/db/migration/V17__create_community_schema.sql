-- =============================================================
-- V17 — Finance Community Schema
-- =============================================================

-- ── community_categories ─────────────────────────────────────────
CREATE TABLE community_categories (
    id            UUID         NOT NULL DEFAULT gen_random_uuid(),
    name          VARCHAR(100) NOT NULL,
    slug          VARCHAR(100) NOT NULL,
    description   TEXT,
    icon          VARCHAR(20)  NOT NULL DEFAULT '💬',
    color         VARCHAR(20)  NOT NULL DEFAULT '#FF6B35',
    active        BOOLEAN      NOT NULL DEFAULT TRUE,
    display_order INTEGER      NOT NULL DEFAULT 0,
    created_at    TIMESTAMP    NOT NULL DEFAULT NOW(),
    updated_at    TIMESTAMP    NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_categories PRIMARY KEY (id),
    CONSTRAINT uq_comm_cat_slug UNIQUE (slug)
);

CREATE INDEX idx_comm_cat_active ON community_categories (active, display_order);

-- ── community_posts ──────────────────────────────────────────────
CREATE TABLE community_posts (
    id          UUID         NOT NULL DEFAULT gen_random_uuid(),
    user_id     UUID         NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    category_id UUID         NOT NULL REFERENCES community_categories(id),
    lesson_id   UUID         REFERENCES lessons(id) ON DELETE SET NULL,
    title       VARCHAR(300) NOT NULL,
    content     TEXT         NOT NULL,
    slug        VARCHAR(350) NOT NULL,
    solved      BOOLEAN      NOT NULL DEFAULT FALSE,
    pinned      BOOLEAN      NOT NULL DEFAULT FALSE,
    locked      BOOLEAN      NOT NULL DEFAULT FALSE,
    deleted     BOOLEAN      NOT NULL DEFAULT FALSE,
    view_count  INTEGER      NOT NULL DEFAULT 0,
    like_count  INTEGER      NOT NULL DEFAULT 0,
    reply_count INTEGER      NOT NULL DEFAULT 0,
    created_at  TIMESTAMP    NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP    NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_posts PRIMARY KEY (id),
    CONSTRAINT uq_comm_post_slug UNIQUE (slug)
);

CREATE INDEX idx_comm_post_category    ON community_posts (category_id);
CREATE INDEX idx_comm_post_user        ON community_posts (user_id);
CREATE INDEX idx_comm_post_created     ON community_posts (created_at DESC);
CREATE INDEX idx_comm_post_solved      ON community_posts (solved);
CREATE INDEX idx_comm_post_deleted     ON community_posts (deleted);
CREATE INDEX idx_comm_post_pinned      ON community_posts (pinned);
CREATE INDEX idx_comm_post_like_count  ON community_posts (like_count DESC);
CREATE INDEX idx_comm_post_reply_count ON community_posts (reply_count DESC);

-- Full-text search index
CREATE INDEX idx_comm_post_search
    ON community_posts USING GIN (to_tsvector('english', title || ' ' || content));

-- ── community_replies ────────────────────────────────────────────
CREATE TABLE community_replies (
    id              UUID      NOT NULL DEFAULT gen_random_uuid(),
    post_id         UUID      NOT NULL REFERENCES community_posts(id) ON DELETE CASCADE,
    user_id         UUID      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    parent_reply_id UUID      REFERENCES community_replies(id) ON DELETE CASCADE,
    content         TEXT      NOT NULL,
    accepted        BOOLEAN   NOT NULL DEFAULT FALSE,
    deleted         BOOLEAN   NOT NULL DEFAULT FALSE,
    like_count      INTEGER   NOT NULL DEFAULT 0,
    created_at      TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_replies PRIMARY KEY (id)
);

CREATE INDEX idx_comm_reply_post_id  ON community_replies (post_id, created_at);
CREATE INDEX idx_comm_reply_user_id  ON community_replies (user_id);
CREATE INDEX idx_comm_reply_parent   ON community_replies (parent_reply_id);
CREATE INDEX idx_comm_reply_created  ON community_replies (created_at);

-- ── community_post_likes ─────────────────────────────────────────
CREATE TABLE community_post_likes (
    id         UUID      NOT NULL DEFAULT gen_random_uuid(),
    user_id    UUID      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    post_id    UUID      NOT NULL REFERENCES community_posts(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_post_likes PRIMARY KEY (id),
    CONSTRAINT uq_comm_post_like UNIQUE (user_id, post_id)
);

CREATE INDEX idx_comm_post_like_post ON community_post_likes (post_id);
CREATE INDEX idx_comm_post_like_user ON community_post_likes (user_id);

-- ── community_reply_likes ────────────────────────────────────────
CREATE TABLE community_reply_likes (
    id         UUID      NOT NULL DEFAULT gen_random_uuid(),
    user_id    UUID      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    reply_id   UUID      NOT NULL REFERENCES community_replies(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_reply_likes PRIMARY KEY (id),
    CONSTRAINT uq_comm_reply_like UNIQUE (user_id, reply_id)
);

CREATE INDEX idx_comm_reply_like_reply ON community_reply_likes (reply_id);
CREATE INDEX idx_comm_reply_like_user  ON community_reply_likes (user_id);

-- ── community_bookmarks ──────────────────────────────────────────
CREATE TABLE community_bookmarks (
    id         UUID      NOT NULL DEFAULT gen_random_uuid(),
    user_id    UUID      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    post_id    UUID      NOT NULL REFERENCES community_posts(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_bookmarks PRIMARY KEY (id),
    CONSTRAINT uq_comm_bookmark UNIQUE (user_id, post_id)
);

CREATE INDEX idx_comm_bm_user ON community_bookmarks (user_id);
CREATE INDEX idx_comm_bm_post ON community_bookmarks (post_id);

-- ── community_reports ────────────────────────────────────────────
CREATE TABLE community_reports (
    id          UUID         NOT NULL DEFAULT gen_random_uuid(),
    reporter_id UUID         NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    post_id     UUID         REFERENCES community_posts(id)  ON DELETE CASCADE,
    reply_id    UUID         REFERENCES community_replies(id) ON DELETE CASCADE,
    reason      VARCHAR(50)  NOT NULL,
    details     TEXT,
    status      VARCHAR(20)  NOT NULL DEFAULT 'PENDING',
    created_at  TIMESTAMP    NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_community_reports PRIMARY KEY (id),
    CONSTRAINT chk_report_target CHECK (post_id IS NOT NULL OR reply_id IS NOT NULL)
);

CREATE INDEX idx_comm_report_status   ON community_reports (status);
CREATE INDEX idx_comm_report_reporter ON community_reports (reporter_id);
CREATE INDEX idx_comm_report_post     ON community_reports (post_id);
CREATE INDEX idx_comm_report_reply    ON community_reports (reply_id);

-- ── Seed: Community Categories ───────────────────────────────────
INSERT INTO community_categories (id, name, slug, description, icon, color, active, display_order) VALUES
    (gen_random_uuid(), 'Personal Finance',  'personal-finance',  'Discuss budgeting, savings, and overall money management',                           '💰', '#FF6B35', TRUE,  1),
    (gen_random_uuid(), 'Budgeting & Saving','budgeting-saving',  'Tips, tricks, and strategies for effective budgeting and growing your savings',       '🐷', '#10B981', TRUE,  2),
    (gen_random_uuid(), 'Investing',         'investing',         'General investing concepts, strategies, and market discussions',                       '📈', '#6366F1', TRUE,  3),
    (gen_random_uuid(), 'Stocks',            'stocks',            'Stock market discussions, equity research, and trading strategies',                    '📊', '#8B5CF6', TRUE,  4),
    (gen_random_uuid(), 'Mutual Funds',      'mutual-funds',      'SIP, lump-sum, fund selection, and NAV discussions',                                  '🧩', '#3B82F6', TRUE,  5),
    (gen_random_uuid(), 'ETFs',              'etfs',              'Exchange-traded funds — selection, costs, and strategies',                             '⚡', '#F59E0B', TRUE,  6),
    (gen_random_uuid(), 'Taxes',             'taxes',             'Income tax, capital gains tax, deductions, and tax planning in India',                 '🧾', '#EF4444', TRUE,  7),
    (gen_random_uuid(), 'Insurance',         'insurance',         'Life, health, vehicle, and other insurance products',                                  '🛡️', '#14B8A6', TRUE,  8),
    (gen_random_uuid(), 'Loans & Credit',    'loans-credit',      'Home loans, personal loans, credit cards, EMI, and credit scores',                    '💳', '#F97316', TRUE,  9),
    (gen_random_uuid(), 'Retirement',        'retirement',        'NPS, PPF, EPF, and long-term retirement planning',                                     '🌅', '#EC4899', TRUE, 10),
    (gen_random_uuid(), 'Economics',         'economics',         'Macroeconomics, RBI policy, inflation, GDP, and global markets',                       '🌐', '#06B6D4', TRUE, 11),
    (gen_random_uuid(), 'General Finance',   'general-finance',   'Anything finance-related that does not fit into other categories',                     '💬', '#84CC16', TRUE, 12);
