-- FinVerse Phase 3: Learning Module Schema
-- Migration: V2__create_learning_schema.sql
-- NOTE: update_updated_at_column() function already exists from V1

-- ── Categories ────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS categories (
    id              UUID                        NOT NULL DEFAULT gen_random_uuid(),
    name            VARCHAR(100)                NOT NULL,
    slug            VARCHAR(100)                NOT NULL,
    description     TEXT,
    icon            VARCHAR(50),
    color           VARCHAR(20),
    display_order   INTEGER                     NOT NULL DEFAULT 0,
    created_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_categories            PRIMARY KEY (id),
    CONSTRAINT uq_categories_slug       UNIQUE (slug),
    CONSTRAINT chk_categories_order     CHECK (display_order >= 0)
);

CREATE INDEX IF NOT EXISTS idx_categories_slug          ON categories (slug);
CREATE INDEX IF NOT EXISTS idx_categories_display_order ON categories (display_order);

CREATE TRIGGER trg_categories_updated_at
    BEFORE UPDATE ON categories
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  categories                IS 'Finance learning categories';
COMMENT ON COLUMN categories.slug           IS 'URL-safe unique identifier';
COMMENT ON COLUMN categories.icon           IS 'Lucide icon name';
COMMENT ON COLUMN categories.display_order  IS 'Sort order for display';

-- ── Lessons ───────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS lessons (
    id                      UUID                        NOT NULL DEFAULT gen_random_uuid(),
    category_id             UUID                        NOT NULL,
    title                   VARCHAR(200)                NOT NULL,
    slug                    VARCHAR(200)                NOT NULL,
    description             TEXT,
    markdown_content        TEXT,
    difficulty              VARCHAR(20)                 NOT NULL DEFAULT 'BEGINNER',
    estimated_reading_time  INTEGER                     NOT NULL DEFAULT 5,
    thumbnail               VARCHAR(500),
    published               BOOLEAN                     NOT NULL DEFAULT TRUE,
    display_order           INTEGER                     NOT NULL DEFAULT 0,
    created_at              TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_lessons               PRIMARY KEY (id),
    CONSTRAINT uq_lessons_slug          UNIQUE (slug),
    CONSTRAINT fk_lessons_category      FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE,
    CONSTRAINT chk_lessons_difficulty   CHECK (difficulty IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED')),
    CONSTRAINT chk_lessons_read_time    CHECK (estimated_reading_time > 0),
    CONSTRAINT chk_lessons_order        CHECK (display_order >= 0)
);

CREATE INDEX IF NOT EXISTS idx_lessons_slug         ON lessons (slug);
CREATE INDEX IF NOT EXISTS idx_lessons_category_id  ON lessons (category_id);
CREATE INDEX IF NOT EXISTS idx_lessons_published    ON lessons (published);
CREATE INDEX IF NOT EXISTS idx_lessons_difficulty   ON lessons (difficulty);
CREATE INDEX IF NOT EXISTS idx_lessons_cat_order    ON lessons (category_id, display_order);

CREATE TRIGGER trg_lessons_updated_at
    BEFORE UPDATE ON lessons
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  lessons                           IS 'Finance learning lessons with Markdown content';
COMMENT ON COLUMN lessons.slug                      IS 'URL-safe unique identifier';
COMMENT ON COLUMN lessons.markdown_content          IS 'Full lesson body in Markdown format';
COMMENT ON COLUMN lessons.difficulty                IS 'BEGINNER | INTERMEDIATE | ADVANCED';
COMMENT ON COLUMN lessons.estimated_reading_time    IS 'Estimated reading time in minutes';

-- ── Lesson Progress ───────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS lesson_progress (
    id                  UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id             UUID                        NOT NULL,
    lesson_id           UUID                        NOT NULL,
    progress_percentage INTEGER                     NOT NULL DEFAULT 0,
    completed           BOOLEAN                     NOT NULL DEFAULT FALSE,
    last_read_position  INTEGER                     NOT NULL DEFAULT 0,
    last_opened         TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    created_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_lesson_progress               PRIMARY KEY (id),
    CONSTRAINT uq_lesson_progress_user_lesson   UNIQUE (user_id, lesson_id),
    CONSTRAINT fk_lesson_progress_user          FOREIGN KEY (user_id)   REFERENCES users(id)   ON DELETE CASCADE,
    CONSTRAINT fk_lesson_progress_lesson        FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
    CONSTRAINT chk_progress_pct                 CHECK (progress_percentage >= 0 AND progress_percentage <= 100),
    CONSTRAINT chk_last_read_position           CHECK (last_read_position >= 0)
);

CREATE INDEX IF NOT EXISTS idx_lesson_progress_user_id   ON lesson_progress (user_id);
CREATE INDEX IF NOT EXISTS idx_lesson_progress_lesson_id ON lesson_progress (lesson_id);
CREATE INDEX IF NOT EXISTS idx_lesson_progress_completed ON lesson_progress (completed);

CREATE TRIGGER trg_lesson_progress_updated_at
    BEFORE UPDATE ON lesson_progress
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  lesson_progress                       IS 'Per-user lesson reading progress';
COMMENT ON COLUMN lesson_progress.progress_percentage   IS '0-100 scroll progress percentage';
COMMENT ON COLUMN lesson_progress.last_read_position    IS 'Scroll position in pixels';

-- ── Bookmarks ─────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS bookmarks (
    id          UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id     UUID                        NOT NULL,
    lesson_id   UUID                        NOT NULL,
    created_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_bookmarks              PRIMARY KEY (id),
    CONSTRAINT uq_bookmarks_user_lesson  UNIQUE (user_id, lesson_id),
    CONSTRAINT fk_bookmarks_user         FOREIGN KEY (user_id)   REFERENCES users(id)   ON DELETE CASCADE,
    CONSTRAINT fk_bookmarks_lesson       FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_bookmarks_user_id   ON bookmarks (user_id);
CREATE INDEX IF NOT EXISTS idx_bookmarks_lesson_id ON bookmarks (lesson_id);

CREATE TRIGGER trg_bookmarks_updated_at
    BEFORE UPDATE ON bookmarks
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE bookmarks IS 'User-saved lesson bookmarks';
