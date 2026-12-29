-- ============================================================================
-- Rollback Migration: U34__rollback_delay_account_deletion.sql
-- Description: Reverts V34__delay_account_deletion.sql
--
-- WARNING: MANUAL OPERATION. Never part of a normal deployment.
--   1. Roll back the application first. It cannot load users without this
--      column.
--   2. Accounts that are waiting to be erased become normal accounts again, and
--      their forum posts show the username again. List them first, so that the
--      requests of these users are not lost:
--        SELECT id, deletion_requested_at FROM public.users
--        WHERE deletion_requested_at IS NOT NULL;
-- ============================================================================

DROP INDEX IF EXISTS public.idx_users_deletion_requested_at;

ALTER TABLE public.users DROP COLUMN IF EXISTS deletion_requested_at;
