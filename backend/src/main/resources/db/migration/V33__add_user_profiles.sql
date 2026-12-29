-- ============================================================================
-- Migration: V33__add_user_profiles.sql
-- Description: Usernames, avatars, active days, finished paths and pinned badges.
--
-- Context:
--   1. users gets a public username, a private date of birth and an avatar.
--      "username" here is the name shown in the forum. Logging in still uses the
--      email address, which the backend's getUsername() returns. In Java this
--      column is called "handle".
--   2. user_activity_days keeps one row per user per active day. Until now only
--      the current streak was stored, so a calendar could not be drawn.
--   3. user_learning_paths.completed_at existed but was never filled in.
--   4. user_badges can hold a pin position from 1 to 3.
--
-- Deployment note:
--   Usernames are required from now on, so a backend older than this migration
--   can no longer register new users.
--
-- Rollback guidance: docs/migrations/U33__rollback_user_profiles.sql
-- ============================================================================

-- ── 1. Profile columns ───────────────────────────────────────────────────────
ALTER TABLE public.users
    ADD COLUMN username            VARCHAR(20),
    ADD COLUMN username_changed_at TIMESTAMPTZ,
    ADD COLUMN date_of_birth       DATE,
    ADD COLUMN avatar_id           INTEGER,
    ADD COLUMN avatar_bg           VARCHAR(20) NOT NULL DEFAULT 'GREEN',
    ADD COLUMN selected_frame      VARCHAR(20),

    -- Only lowercase is allowed, which makes the unique rule ignore case
    ADD CONSTRAINT uq_users_username   UNIQUE (username),
    ADD CONSTRAINT chk_users_username  CHECK (username ~ '^[a-z0-9_]{3,20}$'),
    ADD CONSTRAINT chk_users_avatar_id CHECK (avatar_id BETWEEN 1 AND 10),
    ADD CONSTRAINT chk_users_avatar_bg CHECK (avatar_bg IN
        ('GREEN', 'MINT', 'TEAL', 'FOREST', 'BLUE', 'PEACH', 'MIST', 'SAGE')),
    ADD CONSTRAINT chk_users_frame     CHECK (selected_frame IN
        ('WEEK_FLAME', 'MONTH_FLAME', 'PATHFINDER', 'BULLSEYE', 'QUIZ_CHAMPION', 'SCHOLAR'));

COMMENT ON COLUMN public.users.username            IS 'Public name shown in the forum; not used for logging in';
COMMENT ON COLUMN public.users.username_changed_at IS 'Last change by the user; null if still the generated one';
COMMENT ON COLUMN public.users.date_of_birth       IS 'Optional and private: only ever returned to its owner';
COMMENT ON COLUMN public.users.avatar_id           IS 'Picture 1-10 in frontend/public/avatars';
COMMENT ON COLUMN public.users.avatar_bg           IS 'Background colour key, not a colour value';
COMMENT ON COLUMN public.users.selected_frame      IS 'Earned decoration around the avatar; null for none';

-- ── 2. Usernames and avatars for existing users ──────────────────────────────
-- The account that owns deleted users' posts (V32). Its name is reserved.
UPDATE public.users SET username = 'deleted_user', avatar_id = 1, avatar_bg = 'MIST'
WHERE id = '00000000-0000-0000-0000-000000000001';

-- First name without accents or symbols, plus 4 random digits: "Arjun" -> arjun4821.
-- UsernameService does the same for new sign-ups.
DO $$
DECLARE
    person    RECORD;
    base      TEXT;
    candidate TEXT;
    tries     INTEGER;
BEGIN
    FOR person IN SELECT id, first_name FROM public.users WHERE username IS NULL LOOP
        base := left(regexp_replace(lower(normalize(person.first_name, NFD)), '[^a-z0-9]', '', 'g'), 16);

        -- Nothing usable left (a name in another script, only digits), or a reserved word
        IF regexp_replace(base, '[0-9]', '', 'g') IN
            ('', 'admin', 'administrator', 'finverse', 'support', 'moderator', 'system', 'root', 'help', 'deleteduser')
        THEN
            base := 'learner';
        END IF;

        tries := 0;
        LOOP
            candidate := CASE
                WHEN tries < 50 THEN base || lpad(floor(random() * 10000)::int::text, 4, '0')
                -- Almost every 4-digit number for this name is taken
                ELSE left(base, 12) || lpad(floor(random() * 100000000)::int::text, 8, '0')
            END;
            EXIT WHEN NOT EXISTS (SELECT 1 FROM public.users WHERE username = candidate);
            tries := tries + 1;
        END LOOP;

        UPDATE public.users
        SET username = candidate, avatar_id = floor(random() * 10)::int + 1
        WHERE id = person.id;
    END LOOP;
END;
$$;

ALTER TABLE public.users
    ALTER COLUMN username  SET NOT NULL,
    ALTER COLUMN avatar_id SET NOT NULL;

-- ── 3. Active days ───────────────────────────────────────────────────────────
CREATE TABLE public.user_activity_days (
    user_id       UUID NOT NULL,
    activity_date DATE NOT NULL,

    CONSTRAINT pk_user_activity_days      PRIMARY KEY (user_id, activity_date),
    CONSTRAINT fk_user_activity_days_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

COMMENT ON TABLE public.user_activity_days IS 'One row per day on which a user finished a lesson or a quiz';

-- Same access rules as every other table (see V26): backend role only
ALTER TABLE public.user_activity_days ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.user_activity_days FROM PUBLIC, anon, authenticated;

-- The past days we can be sure of: days with a quiz, and the days of the latest
-- streak. Lesson-only days before that streak were never recorded.
INSERT INTO public.user_activity_days (user_id, activity_date)
SELECT user_id, completed_at::date FROM public.quiz_attempts
UNION
SELECT s.user_id, s.last_activity_date - days_ago
FROM public.daily_streaks s
CROSS JOIN LATERAL generate_series(0, s.current_streak - 1) AS days_ago
WHERE s.last_activity_date IS NOT NULL;

-- ── 4. Finished learning paths ───────────────────────────────────────────────
-- A path is finished when every lesson in it is. The exact day was not recorded,
-- so this uses the last time the user opened one of its lessons.
UPDATE public.user_learning_paths enrolled
SET completed_at = finished.last_opened, progress_percentage = 100
FROM (
    SELECT ulp.id, MAX(lp.last_opened) AS last_opened
    FROM public.user_learning_paths ulp
    JOIN public.roadmap_nodes node ON node.learning_path_id = ulp.learning_path_id
    LEFT JOIN public.lesson_progress lp
        ON lp.user_id = ulp.user_id AND lp.lesson_id = node.lesson_id AND lp.completed
    GROUP BY ulp.id
    HAVING COUNT(*) = COUNT(lp.id)
) finished
WHERE enrolled.id = finished.id AND enrolled.completed_at IS NULL;

-- ── 5. Pinned badges ─────────────────────────────────────────────────────────
ALTER TABLE public.user_badges
    ADD COLUMN pinned_position INTEGER,
    ADD CONSTRAINT chk_user_badges_pin CHECK (pinned_position BETWEEN 1 AND 3),
    ADD CONSTRAINT uq_user_badges_pin  UNIQUE (user_id, pinned_position);

COMMENT ON COLUMN public.user_badges.pinned_position IS 'Place 1-3 at the top of the profile; null if not pinned';
