-- FinVerse Phase 8: Onboarding & Learning Recommendations Schema
-- Migration: V15__create_onboarding_schema.sql

-- ── User Onboarding ─────────────────────────────────────────────────
-- Stores the first-visit questionnaire answers that drive path recommendations.
CREATE TABLE IF NOT EXISTS user_onboarding (
    id                  UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id             UUID                        NOT NULL,
    knowledge_level     VARCHAR(20)                 NOT NULL DEFAULT 'BEGINNER',
    learning_goal       VARCHAR(50)                 NOT NULL DEFAULT 'INVESTING',
    daily_study_minutes INTEGER                     NOT NULL DEFAULT 30,
    recommended_path_slug VARCHAR(200),
    completed           BOOLEAN                     NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_user_onboarding           PRIMARY KEY (id),
    CONSTRAINT uq_user_onboarding_user      UNIQUE (user_id),
    CONSTRAINT fk_user_onboarding_user      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT chk_onboarding_knowledge     CHECK (knowledge_level IN ('BEGINNER','INTERMEDIATE','ADVANCED')),
    CONSTRAINT chk_onboarding_goal          CHECK (learning_goal IN ('INVESTING','SAVING','BUDGETING','TAXATION','RETIREMENT','INSURANCE')),
    CONSTRAINT chk_onboarding_study_time    CHECK (daily_study_minutes IN (15, 30, 60))
);

CREATE INDEX IF NOT EXISTS idx_user_onboarding_user_id ON user_onboarding (user_id);

CREATE TRIGGER trg_user_onboarding_updated_at
    BEFORE UPDATE ON user_onboarding
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  user_onboarding                       IS 'One-time onboarding questionnaire answers per user';
COMMENT ON COLUMN user_onboarding.knowledge_level       IS 'BEGINNER | INTERMEDIATE | ADVANCED';
COMMENT ON COLUMN user_onboarding.learning_goal         IS 'INVESTING | SAVING | BUDGETING | TAXATION | RETIREMENT | INSURANCE';
COMMENT ON COLUMN user_onboarding.daily_study_minutes   IS '15 | 30 | 60 minutes per day commitment';
COMMENT ON COLUMN user_onboarding.recommended_path_slug IS 'The slug of the learning path recommended by the engine';

-- ── Learning Recommendations ────────────────────────────────────────
-- Persists engine-generated recommendations (weak topics, next lessons).
CREATE TABLE IF NOT EXISTS learning_recommendations (
    id              UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id         UUID                        NOT NULL,
    lesson_id       UUID,
    category_id     UUID,
    type            VARCHAR(30)                 NOT NULL DEFAULT 'NEXT_LESSON',
    reason          TEXT,
    avg_score       NUMERIC(5,2),
    created_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_learning_recommendations      PRIMARY KEY (id),
    CONSTRAINT fk_lr_user                       FOREIGN KEY (user_id)    REFERENCES users(id)      ON DELETE CASCADE,
    CONSTRAINT fk_lr_lesson                     FOREIGN KEY (lesson_id)  REFERENCES lessons(id)    ON DELETE SET NULL,
    CONSTRAINT fk_lr_category                   FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
    CONSTRAINT chk_lr_type                      CHECK (type IN ('NEXT_LESSON','WEAK_TOPIC','REVISION','QUIZ_RETAKE'))
);

CREATE INDEX IF NOT EXISTS idx_lr_user_id   ON learning_recommendations (user_id);
CREATE INDEX IF NOT EXISTS idx_lr_type      ON learning_recommendations (user_id, type);

COMMENT ON TABLE  learning_recommendations      IS 'Engine-generated lesson and topic recommendations';
COMMENT ON COLUMN learning_recommendations.type IS 'NEXT_LESSON | WEAK_TOPIC | REVISION | QUIZ_RETAKE';
COMMENT ON COLUMN learning_recommendations.avg_score IS 'Average quiz score for the topic (used for WEAK_TOPIC)';
