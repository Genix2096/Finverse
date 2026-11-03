-- FinVerse Phase 6: Quiz & Gamification Schema
-- Migration: V10__create_gamification_schema.sql

-- ── Quiz Questions ────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS quiz_questions (
    id              UUID                        NOT NULL DEFAULT gen_random_uuid(),
    lesson_id       UUID                        NOT NULL,
    question_text   TEXT                        NOT NULL,
    explanation     TEXT,
    difficulty      VARCHAR(20)                 NOT NULL DEFAULT 'BEGINNER',
    points          INTEGER                     NOT NULL DEFAULT 10,
    display_order   INTEGER                     NOT NULL DEFAULT 0,
    created_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_quiz_questions            PRIMARY KEY (id),
    CONSTRAINT fk_quiz_questions_lesson     FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
    CONSTRAINT chk_quiz_questions_diff      CHECK (difficulty IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED')),
    CONSTRAINT chk_quiz_questions_points    CHECK (points > 0)
);

CREATE INDEX IF NOT EXISTS idx_quiz_questions_lesson_id  ON quiz_questions (lesson_id);
CREATE INDEX IF NOT EXISTS idx_quiz_questions_difficulty ON quiz_questions (difficulty);
CREATE INDEX IF NOT EXISTS idx_quiz_questions_order      ON quiz_questions (lesson_id, display_order);

CREATE TRIGGER trg_quiz_questions_updated_at
    BEFORE UPDATE ON quiz_questions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  quiz_questions                IS 'Multiple-choice quiz questions linked to lessons';
COMMENT ON COLUMN quiz_questions.explanation    IS 'Why the correct answer is correct — shown after answering';
COMMENT ON COLUMN quiz_questions.points         IS 'XP points awarded for a correct answer';

-- ── Quiz Options ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS quiz_options (
    id              UUID        NOT NULL DEFAULT gen_random_uuid(),
    question_id     UUID        NOT NULL,
    option_text     TEXT        NOT NULL,
    is_correct      BOOLEAN     NOT NULL DEFAULT FALSE,
    display_order   INTEGER     NOT NULL DEFAULT 0,
    created_at      TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_quiz_options              PRIMARY KEY (id),
    CONSTRAINT fk_quiz_options_question     FOREIGN KEY (question_id) REFERENCES quiz_questions(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_quiz_options_question_id ON quiz_options (question_id);
CREATE INDEX IF NOT EXISTS idx_quiz_options_order       ON quiz_options (question_id, display_order);

COMMENT ON TABLE  quiz_options              IS 'Answer choices for a quiz question (exactly 4 per question, exactly 1 correct)';
COMMENT ON COLUMN quiz_options.is_correct   IS 'True for exactly one option per question';

-- ── Quiz Attempts ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS quiz_attempts (
    id              UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id         UUID                        NOT NULL,
    lesson_id       UUID                        NOT NULL,
    score           INTEGER                     NOT NULL DEFAULT 0,
    max_score       INTEGER                     NOT NULL DEFAULT 0,
    correct_count   INTEGER                     NOT NULL DEFAULT 0,
    total_questions INTEGER                     NOT NULL DEFAULT 0,
    xp_awarded      INTEGER                     NOT NULL DEFAULT 0,
    passed          BOOLEAN                     NOT NULL DEFAULT FALSE,
    perfect_score   BOOLEAN                     NOT NULL DEFAULT FALSE,
    completed_at    TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    created_at      TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_quiz_attempts             PRIMARY KEY (id),
    CONSTRAINT fk_quiz_attempts_user        FOREIGN KEY (user_id)   REFERENCES users(id)   ON DELETE CASCADE,
    CONSTRAINT fk_quiz_attempts_lesson      FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
    CONSTRAINT chk_quiz_attempts_score      CHECK (score >= 0),
    CONSTRAINT chk_quiz_attempts_correct    CHECK (correct_count >= 0)
);

CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_id   ON quiz_attempts (user_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_lesson_id ON quiz_attempts (lesson_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_lesson ON quiz_attempts (user_id, lesson_id);

COMMENT ON TABLE  quiz_attempts                 IS 'Each time a user completes a quiz for a lesson';
COMMENT ON COLUMN quiz_attempts.score           IS 'Total points earned in this attempt';
COMMENT ON COLUMN quiz_attempts.passed          IS 'True if score >= 60% of max score';
COMMENT ON COLUMN quiz_attempts.perfect_score   IS 'True if all questions answered correctly';

-- ── Quiz Results (per-question breakdown) ─────────────────────────
CREATE TABLE IF NOT EXISTS quiz_results (
    id              UUID        NOT NULL DEFAULT gen_random_uuid(),
    attempt_id      UUID        NOT NULL,
    question_id     UUID        NOT NULL,
    selected_option_id UUID,
    is_correct      BOOLEAN     NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_quiz_results              PRIMARY KEY (id),
    CONSTRAINT fk_quiz_results_attempt      FOREIGN KEY (attempt_id)    REFERENCES quiz_attempts(id)  ON DELETE CASCADE,
    CONSTRAINT fk_quiz_results_question     FOREIGN KEY (question_id)   REFERENCES quiz_questions(id) ON DELETE CASCADE,
    CONSTRAINT fk_quiz_results_option       FOREIGN KEY (selected_option_id) REFERENCES quiz_options(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_quiz_results_attempt_id  ON quiz_results (attempt_id);
CREATE INDEX IF NOT EXISTS idx_quiz_results_question_id ON quiz_results (question_id);

COMMENT ON TABLE quiz_results IS 'Per-question result breakdown for each quiz attempt';

-- ── Badges ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS badges (
    id          UUID        NOT NULL DEFAULT gen_random_uuid(),
    code        VARCHAR(50) NOT NULL,
    name        VARCHAR(100) NOT NULL,
    description TEXT        NOT NULL,
    icon        VARCHAR(10),
    color       VARCHAR(20) NOT NULL DEFAULT '#FF6B35',
    created_at  TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_badges        PRIMARY KEY (id),
    CONSTRAINT uq_badges_code   UNIQUE (code)
);

COMMENT ON TABLE  badges        IS 'Achievement badges that users can earn';
COMMENT ON COLUMN badges.code   IS 'Unique machine-readable code e.g. FIRST_LESSON';
COMMENT ON COLUMN badges.icon   IS 'Emoji icon for display';

-- ── User Badges ───────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_badges (
    id          UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id     UUID                        NOT NULL,
    badge_id    UUID                        NOT NULL,
    earned_at   TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_user_badges               PRIMARY KEY (id),
    CONSTRAINT uq_user_badges_pair          UNIQUE (user_id, badge_id),
    CONSTRAINT fk_user_badges_user          FOREIGN KEY (user_id)  REFERENCES users(id)  ON DELETE CASCADE,
    CONSTRAINT fk_user_badges_badge         FOREIGN KEY (badge_id) REFERENCES badges(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_user_badges_user_id  ON user_badges (user_id);
CREATE INDEX IF NOT EXISTS idx_user_badges_badge_id ON user_badges (badge_id);

COMMENT ON TABLE user_badges IS 'Junction table tracking which badges each user has earned';

-- ── Achievements ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS achievements (
    id              UUID        NOT NULL DEFAULT gen_random_uuid(),
    code            VARCHAR(50) NOT NULL,
    name            VARCHAR(100) NOT NULL,
    description     TEXT        NOT NULL,
    icon            VARCHAR(10),
    xp_reward       INTEGER     NOT NULL DEFAULT 0,
    created_at      TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_achievements          PRIMARY KEY (id),
    CONSTRAINT uq_achievements_code     UNIQUE (code),
    CONSTRAINT chk_achievements_xp      CHECK (xp_reward >= 0)
);

COMMENT ON TABLE achievements IS 'One-time milestones users can unlock';

-- ── User Achievements ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_achievements (
    id              UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id         UUID                        NOT NULL,
    achievement_id  UUID                        NOT NULL,
    unlocked_at     TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_user_achievements             PRIMARY KEY (id),
    CONSTRAINT uq_user_achievements_pair        UNIQUE (user_id, achievement_id),
    CONSTRAINT fk_user_achievements_user        FOREIGN KEY (user_id)         REFERENCES users(id)        ON DELETE CASCADE,
    CONSTRAINT fk_user_achievements_achievement FOREIGN KEY (achievement_id)  REFERENCES achievements(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_user_achievements_user_id ON user_achievements (user_id);

COMMENT ON TABLE user_achievements IS 'Tracks which achievements each user has unlocked';

-- ── Daily Streaks ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS daily_streaks (
    id                  UUID                        NOT NULL DEFAULT gen_random_uuid(),
    user_id             UUID                        NOT NULL,
    current_streak      INTEGER                     NOT NULL DEFAULT 0,
    longest_streak      INTEGER                     NOT NULL DEFAULT 0,
    last_activity_date  DATE,
    created_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITH TIME ZONE    NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_daily_streaks         PRIMARY KEY (id),
    CONSTRAINT uq_daily_streaks_user    UNIQUE (user_id),
    CONSTRAINT fk_daily_streaks_user    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT chk_daily_streaks_cur    CHECK (current_streak >= 0),
    CONSTRAINT chk_daily_streaks_long   CHECK (longest_streak >= 0)
);

CREATE INDEX IF NOT EXISTS idx_daily_streaks_user_id ON daily_streaks (user_id);

CREATE TRIGGER trg_daily_streaks_updated_at
    BEFORE UPDATE ON daily_streaks
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

COMMENT ON TABLE  daily_streaks                     IS 'Per-user daily learning streak tracking';
COMMENT ON COLUMN daily_streaks.last_activity_date  IS 'Date of last lesson read or quiz completed (UTC date)';
