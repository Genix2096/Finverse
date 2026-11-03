-- ── Phase 11: Personal Finance Intelligence Agent ───────────────────────────
-- Migration: V19__create_agent_schema.sql

-- ── agent_recommendations ─────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS agent_recommendations (
    id                        UUID         PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id                   UUID         NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    recommendation_type       VARCHAR(50)  NOT NULL,
    status                    VARCHAR(20)  NOT NULL DEFAULT 'PENDING',
    title                     TEXT         NOT NULL,
    reason                    TEXT,
    priority_score            NUMERIC(5,2) NOT NULL DEFAULT 0,
    target_lesson_id          UUID         REFERENCES lessons(id)           ON DELETE SET NULL,
    target_category_id        UUID         REFERENCES categories(id)        ON DELETE SET NULL,
    target_news_article_id    UUID         REFERENCES news_articles(id)     ON DELETE SET NULL,
    target_dictionary_term_id UUID         REFERENCES dictionary_terms(id)  ON DELETE SET NULL,
    target_lesson_slug        VARCHAR(400),
    target_resource_url       TEXT,
    estimated_minutes         INT          NOT NULL DEFAULT 10,
    metadata                  JSONB,
    acted_at                  TIMESTAMPTZ,
    created_at                TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMPTZ  NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_agent_rec_type CHECK (recommendation_type IN (
        'NEXT_LESSON','REVIEW_WEAK_TOPIC','RETAKE_QUIZ',
        'LEARN_DICTIONARY_TERM','READ_RELEVANT_NEWS',
        'CONTINUE_ROADMAP','REVISE_BEFORE_ADVANCING','CELEBRATE_PROGRESS'
    )),
    CONSTRAINT chk_agent_rec_status CHECK (status IN (
        'PENDING','VIEWED','ACCEPTED','COMPLETED','DISMISSED','EXPIRED'
    ))
);

CREATE INDEX IF NOT EXISTS idx_agent_rec_user_id      ON agent_recommendations (user_id);
CREATE INDEX IF NOT EXISTS idx_agent_rec_user_status  ON agent_recommendations (user_id, status);
CREATE INDEX IF NOT EXISTS idx_agent_rec_user_type    ON agent_recommendations (user_id, recommendation_type);
CREATE INDEX IF NOT EXISTS idx_agent_rec_created_at   ON agent_recommendations (created_at DESC);

-- ── agent_daily_plans ─────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS agent_daily_plans (
    id              UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    plan_date       DATE        NOT NULL,
    items           JSONB       NOT NULL DEFAULT '[]',
    total_minutes   INT         NOT NULL DEFAULT 0,
    budget_minutes  INT         NOT NULL DEFAULT 30,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_agent_plan_user_date UNIQUE (user_id, plan_date)
);

CREATE INDEX IF NOT EXISTS idx_agent_plan_user_date ON agent_daily_plans (user_id, plan_date DESC);
