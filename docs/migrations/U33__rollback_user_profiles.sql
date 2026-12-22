-- ============================================================================
-- Rollback Migration: U33__rollback_user_profiles.sql
-- Description: Reverts V33__add_user_profiles.sql
--
-- WARNING: MANUAL, DESTRUCTIVE OPERATION. Never part of a normal deployment.
--   1. Roll back the application first. It cannot load users without these
--      columns.
--   2. This permanently deletes every username, date of birth, avatar choice,
--      badge pin and recorded active day. Streaks, XP and badges are kept.
--   3. Completion dates of learning paths are kept, because the column is older
--      than V33 and earlier versions of the application can read it.
-- ============================================================================

ALTER TABLE public.user_badges DROP COLUMN IF EXISTS pinned_position;

DROP TABLE IF EXISTS public.user_activity_days;

ALTER TABLE public.users
    DROP COLUMN IF EXISTS username,
    DROP COLUMN IF EXISTS username_changed_at,
    DROP COLUMN IF EXISTS date_of_birth,
    DROP COLUMN IF EXISTS avatar_id,
    DROP COLUMN IF EXISTS avatar_bg,
    DROP COLUMN IF EXISTS selected_frame;
