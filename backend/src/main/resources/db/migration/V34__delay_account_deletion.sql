-- ============================================================================
-- Migration: V34__delay_account_deletion.sql
-- Description: Accounts are erased 15 days after the user asks for it.
--
-- Context:
--   Until now an account was erased at once. From now on the request is only
--   recorded here. Logging in within 15 days clears it again; after that, a
--   background job erases the account (AccountDeletionService).
--
--   This is separate from is_active, which the user cannot undo by logging in.
--
-- Rollback guidance: docs/migrations/U34__rollback_delay_account_deletion.sql
-- ============================================================================

ALTER TABLE public.users ADD COLUMN deletion_requested_at TIMESTAMPTZ;

COMMENT ON COLUMN public.users.deletion_requested_at IS
    'When the user deleted the account; erased 15 days later unless they log in. Null for active accounts';

-- The job only looks for the few accounts that are waiting
CREATE INDEX idx_users_deletion_requested_at ON public.users (deletion_requested_at)
    WHERE deletion_requested_at IS NOT NULL;
