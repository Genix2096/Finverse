-- ============================================================================
-- Rollback Migration: U27__rollback_user_legal_consent.sql
-- Description: Reverts changes made by V27__add_user_legal_consent.sql
-- ============================================================================

ALTER TABLE public.users
    DROP COLUMN IF EXISTS terms_accepted,
    DROP COLUMN IF EXISTS privacy_accepted,
    DROP COLUMN IF EXISTS consent_timestamp,
    DROP COLUMN IF EXISTS policy_version;
