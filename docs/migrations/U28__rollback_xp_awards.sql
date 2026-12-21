-- ============================================================================
-- Rollback Migration: U28__rollback_xp_awards.sql
-- Description: Reverts V28__create_xp_awards.sql
--
-- WARNING: MANUAL, DESTRUCTIVE OPERATION. Never part of a normal deployment.
--   1. Back up the database first. The record of one-time community XP awards
--      is permanently deleted. XP totals in public.users are not changed.
--   2. Roll back the application first. Liking content and accepting replies
--      fail while the application expects this table.
-- ============================================================================

DROP TABLE IF EXISTS public.xp_awards;
