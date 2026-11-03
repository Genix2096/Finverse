-- ============================================================================
-- Migration: V26__supabase_security_followup.sql
-- Description: Hardening PostgREST attack surfaces for FinVerse.
--
-- Context:
--   FinVerse uses a centralized Spring Boot backend with custom JWT authentication.
--   The Spring Boot service connects as the privileged PostgreSQL user (or service role)
--   which bypasses RLS or has direct table access.
--   Supabase Auth is NOT used; therefore, PostgREST requests from 'anon' or
--   'authenticated' have auth.uid() = NULL.
--
-- Actions in V26:
--   1. Revoke public/PostgREST SELECT access to quiz evaluation metadata
--      (quiz_questions, quiz_options) to prevent answer exfiltration.
--   2. Revoke public/PostgREST access to private user milestones
--      (user_badges, user_achievements) to prevent user enumeration.
--   3. Restrict roadmap_nodes SELECT access to published nodes only.
--   4. Revoke direct INSERT/UPDATE/DELETE access via PostgREST for community
--      and recommendation tables (all mutations must pass through Spring Boot).
--   5. Drop non-functional auth.uid() PostgREST policies.
-- ============================================================================

-- 1. Quiz Security Hardening
-- Drop public SELECT policies and revoke PostgREST access so answer flags cannot be extracted.
DROP POLICY IF EXISTS quiz_options_select ON public.quiz_options;
DROP POLICY IF EXISTS quiz_questions_select ON public.quiz_questions;

REVOKE ALL ON TABLE public.quiz_options FROM anon, authenticated;
REVOKE ALL ON TABLE public.quiz_questions FROM anon, authenticated;

-- 2. User Badges & Achievements Privacy Hardening
-- Revoke direct PostgREST enumeration of user milestones.
DROP POLICY IF EXISTS user_badges_select ON public.user_badges;
DROP POLICY IF EXISTS user_achievements_select ON public.user_achievements;

REVOKE ALL ON TABLE public.user_badges FROM anon, authenticated;
REVOKE ALL ON TABLE public.user_achievements FROM anon, authenticated;

-- 3. Roadmap Nodes Published Filter
DROP POLICY IF EXISTS roadmap_nodes_select ON public.roadmap_nodes;
CREATE POLICY roadmap_nodes_select ON public.roadmap_nodes
    FOR SELECT TO anon, authenticated
    USING (is_published = true OR is_published IS NULL);

-- 4. Community Tables: Revoke Direct PostgREST Mutation Privileges
-- Remove write privileges from anon and authenticated roles.
REVOKE INSERT, UPDATE, DELETE ON TABLE public.community_posts FROM anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.community_replies FROM anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.community_post_likes FROM anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.community_reply_likes FROM anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.community_bookmarks FROM anon, authenticated;
REVOKE ALL ON TABLE public.community_reports FROM anon, authenticated;

-- Drop obsolete auth.uid() policies that are non-functional without Supabase Auth
DROP POLICY IF EXISTS community_posts_insert ON public.community_posts;
DROP POLICY IF EXISTS community_posts_update ON public.community_posts;
DROP POLICY IF EXISTS community_posts_delete ON public.community_posts;

DROP POLICY IF EXISTS community_replies_insert ON public.community_replies;
DROP POLICY IF EXISTS community_replies_update ON public.community_replies;
DROP POLICY IF EXISTS community_replies_delete ON public.community_replies;

DROP POLICY IF EXISTS community_post_likes_all ON public.community_post_likes;
DROP POLICY IF EXISTS community_reply_likes_all ON public.community_reply_likes;
DROP POLICY IF EXISTS community_bookmarks_all ON public.community_bookmarks;
DROP POLICY IF EXISTS community_reports_insert ON public.community_reports;

-- 5. AI & Personalization Tables: Revoke Direct PostgREST Access
REVOKE ALL ON TABLE public.learning_recommendations FROM anon, authenticated;
REVOKE ALL ON TABLE public.agent_recommendations FROM anon, authenticated;
REVOKE ALL ON TABLE public.agent_daily_plans FROM anon, authenticated;

DROP POLICY IF EXISTS learning_recommendations_all ON public.learning_recommendations;
DROP POLICY IF EXISTS agent_recommendations_all ON public.agent_recommendations;
DROP POLICY IF EXISTS agent_daily_plans_all ON public.agent_daily_plans;

-- Re-verify RLS is active on all affected tables
ALTER TABLE public.quiz_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_badges ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.roadmap_nodes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_replies ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_post_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_reply_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_bookmarks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_recommendations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.agent_recommendations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.agent_daily_plans ENABLE ROW LEVEL SECURITY;
