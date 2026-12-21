-- ============================================================================
-- Rollback Migration: U30__rollback_user_sessions.sql
-- Description: Reverts V30__create_user_sessions.sql
--
-- WARNING: MANUAL, DESTRUCTIVE OPERATION. Never part of a normal deployment.
--   1. Roll back the application first. Nobody can log in while the
--      application expects this table.
--   2. Everyone is signed out. No other data is affected.
-- ============================================================================

DROP TABLE IF EXISTS public.user_sessions;
