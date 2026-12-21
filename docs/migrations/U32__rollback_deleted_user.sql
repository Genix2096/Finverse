-- ============================================================================
-- Rollback Migration: U32__rollback_deleted_user.sql
-- Description: Reverts V32__create_deleted_user.sql
--
-- WARNING: MANUAL, DESTRUCTIVE OPERATION. Never part of a normal deployment.
--   1. Roll back the application first. Deleting an account fails while the
--      application expects this row.
--   2. This permanently deletes every post and reply left by deleted users,
--      and all replies to those posts, including other people's. Keep the row
--      if any exist: it does no harm.
-- ============================================================================

DELETE FROM public.users WHERE id = '00000000-0000-0000-0000-000000000001';
