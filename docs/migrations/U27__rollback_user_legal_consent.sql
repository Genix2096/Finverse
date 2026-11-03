-- ============================================================================
-- Rollback Migration: U27__rollback_user_legal_consent.sql
-- Description: Reverts changes made by V27__add_user_legal_consent.sql
--
-- WARNING: DESTRUCTIVE MANUAL ROLLBACK OPERATION
-- ----------------------------------------------------------------------------
-- 1. DATA LOSS WARNING:
--    Executing this migration permanently deletes the columns:
--      - terms_accepted
--      - privacy_accepted
--      - consent_timestamp
--      - policy_version
--    ALL historical user consent audit trails and timestamps will be IRREVOCABLY
--    PURGED from the database.
--
-- 2. MANDATORY DATABASE BACKUP:
--    Perform a full database backup before running this script to preserve
--    historical compliance records.
--
-- 3. APPLICATION COMPATIBILITY & ROLLBACK ORDER:
--    The application User entity maps these columns as persistent JPA fields.
--    You MUST roll back the application code to a version that does not require
--    these columns BEFORE executing this migration; otherwise, all user-related
--    queries and registrations will fail with missing-column SQL errors.
--
-- 4. OPERATIONAL SCOPE:
--    This script is a manual, emergency rollback operation and is NEVER part of
--    the normal deployment lifecycle.
-- ============================================================================

ALTER TABLE public.users
    DROP COLUMN IF EXISTS terms_accepted,
    DROP COLUMN IF EXISTS privacy_accepted,
    DROP COLUMN IF EXISTS consent_timestamp,
    DROP COLUMN IF EXISTS policy_version;
