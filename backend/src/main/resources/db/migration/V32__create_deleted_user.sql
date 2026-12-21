-- ============================================================================
-- Migration: V32__create_deleted_user.sql
-- Description: The account that owns the posts and replies of deleted users.
--
-- Context:
--   Deleting a user row also deletes everything that points to it, including
--   other people's replies to that user's posts. Before an account is deleted,
--   its posts and replies are moved to this row instead. Nobody can log in to
--   it: it is inactive and its password is not a valid hash.
--
-- Rollback guidance: docs/migrations/U32__rollback_deleted_user.sql
-- ============================================================================

INSERT INTO public.users (id, first_name, last_name, email, password, role, is_active)
VALUES ('00000000-0000-0000-0000-000000000001', 'Deleted', 'user', 'deleted-user@finverse.invalid', '!', 'USER', FALSE);
