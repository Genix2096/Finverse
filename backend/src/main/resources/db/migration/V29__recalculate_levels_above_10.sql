-- ============================================================================
-- Migration: V29__recalculate_levels_above_10.sql
-- Description: Corrects the stored level of users who were stuck at level 10.
--
-- Context:
--   Levels stopped at 10 however much XP a user had. Level 11 starts at 4,900
--   XP and each later level takes 500 XP more, as in XpService.computeLevel.
--
-- Rollback guidance: none needed. The level is recalculated from xp_points
-- every time a user earns XP.
-- ============================================================================

UPDATE public.users
SET level = 10 + (xp_points - 4400) / 500
WHERE xp_points >= 4900;
