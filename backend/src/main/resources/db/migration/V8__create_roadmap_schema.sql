-- FinVerse Phase 5: Learning Roadmap Schema
-- Migration: V8__create_roadmap_schema.sql
-- NOTE: update_updated_at_column() function already exists from V1

-- ── Learning Paths ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS learning_paths (
    id          UUID                        NOT NULL DEFAULT gen_random_uuid(),
    title       VARCHAR(200)                NOT NULL,
    slug        VARCHAR(200)                NOT NULL,
    description TEXT,
    icon        VARCHAR(50),
    color       VARCHAR(20),
    published   BOOLEAN                     NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_learning_paths        PRIMARY KEY (id),
    CONSTRAINT uq_learning_paths_slug   UNIQUE (slug)
);

CREATE INDEX IF NOT EXISTS idx_learning_paths_slug      ON learning_paths (slug);
CREATE INDEX IF NOT EXISTS idx_learning_paths_published ON learning_paths (published);

CREATE TRIGGER trg_learning_paths_updated_at
    BEFORE UPDATE ON learning_paths
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  learning_paths             IS 'Curated learning paths that group lessons into a structured journey';
COMMENT ON COLUMN learning_paths.slug        IS 'URL-safe unique identifier';
COMMENT ON COLUMN learning_paths.icon        IS 'Lucide icon name';
COMMENT ON COLUMN learning_paths.published   IS 'Only published paths are visible to users';

-- ── Roadmap Nodes ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS roadmap_nodes (
    id                          UUID        NOT NULL DEFAULT gen_random_uuid(),
    learning_path_id            UUID        NOT NULL,
    lesson_id                   UUID        NOT NULL,
    display_order               INTEGER     NOT NULL DEFAULT 0,
    node_title                  VARCHAR(200),
    node_description            TEXT,
    estimated_completion_time   INTEGER     NOT NULL DEFAULT 5,
    required                    BOOLEAN     NOT NULL DEFAULT TRUE,
    created_at                  TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_roadmap_nodes                 PRIMARY KEY (id),
    CONSTRAINT uq_roadmap_nodes_path_lesson     UNIQUE (learning_path_id, lesson_id),
    CONSTRAINT uq_roadmap_nodes_path_order      UNIQUE (learning_path_id, display_order),
    CONSTRAINT fk_roadmap_nodes_path            FOREIGN KEY (learning_path_id) REFERENCES learning_paths(id) ON DELETE CASCADE,
    CONSTRAINT fk_roadmap_nodes_lesson          FOREIGN KEY (lesson_id)        REFERENCES lessons(id)        ON DELETE CASCADE,
    CONSTRAINT chk_roadmap_nodes_order          CHECK (display_order >= 0),
    CONSTRAINT chk_roadmap_nodes_est_time       CHECK (estimated_completion_time > 0)
);

CREATE INDEX IF NOT EXISTS idx_roadmap_nodes_path_id    ON roadmap_nodes (learning_path_id);
CREATE INDEX IF NOT EXISTS idx_roadmap_nodes_lesson_id  ON roadmap_nodes (lesson_id);
CREATE INDEX IF NOT EXISTS idx_roadmap_nodes_order      ON roadmap_nodes (learning_path_id, display_order);

COMMENT ON TABLE  roadmap_nodes                             IS 'Ordered lesson nodes within a learning path';
COMMENT ON COLUMN roadmap_nodes.display_order               IS 'Position of node in the roadmap (0-based)';
COMMENT ON COLUMN roadmap_nodes.estimated_completion_time   IS 'Estimated time to complete this node in minutes';
COMMENT ON COLUMN roadmap_nodes.required                    IS 'Whether this node must be completed to unlock subsequent nodes';

-- ── User Learning Paths ────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_learning_paths (
    id                  UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id             UUID                        NOT NULL,
    learning_path_id    UUID                        NOT NULL,
    started_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    completed_at        TIMESTAMP WITH TIME ZONE,
    current_lesson_id   UUID,
    progress_percentage INTEGER                     NOT NULL DEFAULT 0,
    created_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_user_learning_paths               PRIMARY KEY (id),
    CONSTRAINT uq_user_learning_paths_user_path     UNIQUE (user_id, learning_path_id),
    CONSTRAINT fk_ulp_user                          FOREIGN KEY (user_id)           REFERENCES users(id)          ON DELETE CASCADE,
    CONSTRAINT fk_ulp_path                          FOREIGN KEY (learning_path_id)  REFERENCES learning_paths(id) ON DELETE CASCADE,
    CONSTRAINT fk_ulp_current_lesson                FOREIGN KEY (current_lesson_id) REFERENCES lessons(id)        ON DELETE SET NULL,
    CONSTRAINT chk_ulp_progress                     CHECK (progress_percentage >= 0 AND progress_percentage <= 100)
);

CREATE INDEX IF NOT EXISTS idx_ulp_user_id          ON user_learning_paths (user_id);
CREATE INDEX IF NOT EXISTS idx_ulp_path_id          ON user_learning_paths (learning_path_id);
CREATE INDEX IF NOT EXISTS idx_ulp_user_path        ON user_learning_paths (user_id, learning_path_id);

CREATE TRIGGER trg_user_learning_paths_updated_at
    BEFORE UPDATE ON user_learning_paths
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  user_learning_paths                       IS 'Tracks which learning paths a user has enrolled in';
COMMENT ON COLUMN user_learning_paths.progress_percentage   IS '0-100 calculated from completed nodes / total nodes';
COMMENT ON COLUMN user_learning_paths.current_lesson_id     IS 'The lesson the user should continue from';

-- ── Lesson Prerequisites ───────────────────────────────────────────
CREATE TABLE IF NOT EXISTS lesson_prerequisites (
    id                  UUID    NOT NULL DEFAULT gen_random_uuid(),
    lesson_id           UUID    NOT NULL,
    required_lesson_id  UUID    NOT NULL,
    created_at          TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_lesson_prerequisites              PRIMARY KEY (id),
    CONSTRAINT uq_lesson_prerequisites_pair         UNIQUE (lesson_id, required_lesson_id),
    CONSTRAINT fk_lp_lesson                         FOREIGN KEY (lesson_id)          REFERENCES lessons(id) ON DELETE CASCADE,
    CONSTRAINT fk_lp_required_lesson                FOREIGN KEY (required_lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
    CONSTRAINT chk_lp_no_self_reference             CHECK (lesson_id != required_lesson_id)
);

CREATE INDEX IF NOT EXISTS idx_lesson_prerequisites_lesson_id   ON lesson_prerequisites (lesson_id);
CREATE INDEX IF NOT EXISTS idx_lesson_prerequisites_required_id ON lesson_prerequisites (required_lesson_id);

COMMENT ON TABLE  lesson_prerequisites                  IS 'Defines which lessons must be completed before a lesson becomes available';
COMMENT ON COLUMN lesson_prerequisites.required_lesson_id IS 'The lesson that must be completed first';
