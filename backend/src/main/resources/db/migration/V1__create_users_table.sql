-- FinVerse Phase 2: Initial Schema
-- Migration: V1__create_users_table.sql

CREATE TABLE IF NOT EXISTS users (
    id          UUID                        NOT NULL DEFAULT gen_random_uuid(),
    first_name  VARCHAR(100)                NOT NULL,
    last_name   VARCHAR(100)                NOT NULL,
    email       VARCHAR(255)                NOT NULL,
    password    VARCHAR(255)                NOT NULL,
    role        VARCHAR(20)                 NOT NULL DEFAULT 'USER',
    xp_points   INTEGER                     NOT NULL DEFAULT 0,
    level       INTEGER                     NOT NULL DEFAULT 1,
    is_active   BOOLEAN                     NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_users PRIMARY KEY (id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT chk_users_role CHECK (role IN ('USER', 'PREMIUM', 'ADMIN')),
    CONSTRAINT chk_users_xp CHECK (xp_points >= 0),
    CONSTRAINT chk_users_level CHECK (level >= 1)
);

-- ── Indexes ──────────────────────────────────────────────────────
CREATE INDEX IF NOT EXISTS idx_users_email ON users (email);
CREATE INDEX IF NOT EXISTS idx_users_role  ON users (role);

-- ── Auto-update updated_at trigger ───────────────────────────────
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ── Comments ─────────────────────────────────────────────────────
COMMENT ON TABLE  users             IS 'FinVerse user accounts';
COMMENT ON COLUMN users.id          IS 'UUID primary key, auto-generated';
COMMENT ON COLUMN users.first_name  IS 'User first name';
COMMENT ON COLUMN users.last_name   IS 'User last name';
COMMENT ON COLUMN users.email       IS 'Unique email address used for login';
COMMENT ON COLUMN users.password    IS 'BCrypt hashed password';
COMMENT ON COLUMN users.role        IS 'USER | PREMIUM | ADMIN';
COMMENT ON COLUMN users.xp_points   IS 'Experience points for gamification';
COMMENT ON COLUMN users.level       IS 'User level computed from XP';
