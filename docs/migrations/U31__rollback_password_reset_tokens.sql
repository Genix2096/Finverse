-- ============================================================================
-- Rollback Migration: U31__rollback_password_reset_tokens.sql
-- Description: Reverts V31__create_password_reset_tokens.sql
--
-- WARNING: MANUAL, DESTRUCTIVE OPERATION. Never part of a normal deployment.
--   1. Roll back the application first. Password resets fail while the
--      application expects this table.
--   2. Reset links that were already emailed stop working.
-- ============================================================================

DROP TABLE IF EXISTS public.password_reset_tokens;
