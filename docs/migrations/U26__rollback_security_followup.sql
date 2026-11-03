-- ============================================================================
-- Rollback Migration: U26__rollback_security_followup.sql
-- Description: Conservative rollback script for V26__supabase_security_followup.sql
--
-- Security & Architecture Context:
--   FinVerse utilizes a centralized Spring Boot backend with custom JWT authentication.
--   Direct database access for application workflows operates via the Spring Boot
--   connection pool. Client requests through Supabase PostgREST (anon / authenticated)
--   have auth.uid() = NULL unless Supabase Auth is explicitly enabled.
--
-- Rollback Strategy & Limitations:
--   1. Strict Least Privilege: Blind 'GRANT ALL' is prohibited. Grants are restricted
--      to exact operations (SELECT, INSERT, UPDATE, DELETE) per table role.
--   2. Quiz Answer Protection: quiz_options contains 'is_correct'. Restoring unrestricted
--      public access allows answer key extraction via PostgREST. Under this conservative
--      rollback, educational question content (quiz_questions) can be read, but
--      quiz_options remains protected. Spring Boot continues to serve sanitized quizzes.
--   3. Privacy Preservation: user_badges and user_achievements represent private user
--      milestone data. They are NOT exposed via public USING (true) select to anon.
--   4. Idempotency: All policy alterations drop existing policies before re-creation
--      to prevent 'policy already exists' errors.
-- ============================================================================

-- ── 1. Roadmap Nodes: Revert Published Filter to V25 Baseline ─────────────────
DROP POLICY IF EXISTS roadmap_nodes_select ON public.roadmap_nodes;
DROP POLICY IF EXISTS p_roadmap_nodes_read ON public.roadmap_nodes;

GRANT SELECT ON TABLE public.roadmap_nodes TO anon, authenticated;

CREATE POLICY p_roadmap_nodes_read ON public.roadmap_nodes
    FOR SELECT TO anon, authenticated
    USING (true);

-- ── 2. Quiz Content: Conservative Rollback ───────────────────────────────────
-- Revert quiz_questions to public curriculum read.
-- NOTE: quiz_options answer keys (is_correct) remain protected from anon enumeration.
DROP POLICY IF EXISTS quiz_questions_select ON public.quiz_questions;
DROP POLICY IF EXISTS p_quiz_questions_read ON public.quiz_questions;

GRANT SELECT ON TABLE public.quiz_questions TO anon, authenticated;

CREATE POLICY p_quiz_questions_read ON public.quiz_questions
    FOR SELECT TO anon, authenticated
    USING (true);

-- Ensure quiz_options does NOT expose answers to anon; maintain RLS
DROP POLICY IF EXISTS quiz_options_select ON public.quiz_options;
DROP POLICY IF EXISTS p_quiz_options_read ON public.quiz_options;
REVOKE ALL ON TABLE public.quiz_options FROM anon;

-- ── 3. User Milestones: Privacy-Preserving Scoped Rollback ────────────────────
-- Do not expose user milestones to anonymous enumeration.
DROP POLICY IF EXISTS user_badges_select ON public.user_badges;
DROP POLICY IF EXISTS p_user_badges_read ON public.user_badges;
REVOKE ALL ON TABLE public.user_badges FROM anon;

DROP POLICY IF EXISTS user_achievements_select ON public.user_achievements;
DROP POLICY IF EXISTS p_user_achievements_read ON public.user_achievements;
REVOKE ALL ON TABLE public.user_achievements FROM anon;

-- ── 4. Community Tables: Restore V25 Least-Privilege Grants & Policies ────────
-- Public read access for community content (anon and authenticated):
GRANT SELECT ON TABLE public.community_posts TO anon, authenticated;
GRANT SELECT ON TABLE public.community_replies TO anon, authenticated;
GRANT SELECT ON TABLE public.community_post_likes TO anon, authenticated;
GRANT SELECT ON TABLE public.community_reply_likes TO anon, authenticated;

-- Scoped mutation privileges for authenticated role only (NEVER anon; NEVER GRANT ALL):
GRANT INSERT, UPDATE ON TABLE public.community_posts TO authenticated;
GRANT INSERT, UPDATE ON TABLE public.community_replies TO authenticated;
GRANT INSERT, DELETE ON TABLE public.community_post_likes TO authenticated;
GRANT INSERT, DELETE ON TABLE public.community_reply_likes TO authenticated;
GRANT SELECT, INSERT, DELETE ON TABLE public.community_bookmarks TO authenticated;
GRANT INSERT ON TABLE public.community_reports TO authenticated;

-- Restore V25 community RLS policies idempotently:
DROP POLICY IF EXISTS community_posts_insert ON public.community_posts;
DROP POLICY IF EXISTS p_comm_posts_insert ON public.community_posts;
CREATE POLICY p_comm_posts_insert ON public.community_posts
    FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_posts_update ON public.community_posts;
DROP POLICY IF EXISTS p_comm_posts_update ON public.community_posts;
CREATE POLICY p_comm_posts_update ON public.community_posts
    FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_replies_insert ON public.community_replies;
DROP POLICY IF EXISTS p_comm_replies_insert ON public.community_replies;
CREATE POLICY p_comm_replies_insert ON public.community_replies
    FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_replies_update ON public.community_replies;
DROP POLICY IF EXISTS p_comm_replies_update ON public.community_replies;
CREATE POLICY p_comm_replies_update ON public.community_replies
    FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_post_likes_all ON public.community_post_likes;
DROP POLICY IF EXISTS p_comm_post_likes_write ON public.community_post_likes;
CREATE POLICY p_comm_post_likes_write ON public.community_post_likes
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_reply_likes_all ON public.community_reply_likes;
DROP POLICY IF EXISTS p_comm_reply_likes_write ON public.community_reply_likes;
CREATE POLICY p_comm_reply_likes_write ON public.community_reply_likes
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_bookmarks_all ON public.community_bookmarks;
DROP POLICY IF EXISTS p_comm_bm_user ON public.community_bookmarks;
CREATE POLICY p_comm_bm_user ON public.community_bookmarks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS community_reports_insert ON public.community_reports;
DROP POLICY IF EXISTS p_comm_reports_insert ON public.community_reports;
CREATE POLICY p_comm_reports_insert ON public.community_reports
    FOR INSERT TO authenticated WITH CHECK (reporter_id = auth.uid());

-- ── 5. AI Recommendations & Plans: Restore V25 Scoped Policies ────────────────
-- Grant to authenticated only (NEVER anon; NEVER GRANT ALL):
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.learning_recommendations TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.agent_recommendations TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.agent_daily_plans TO authenticated;

DROP POLICY IF EXISTS learning_recommendations_all ON public.learning_recommendations;
DROP POLICY IF EXISTS p_learning_rec_user ON public.learning_recommendations;
CREATE POLICY p_learning_rec_user ON public.learning_recommendations
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS agent_recommendations_all ON public.agent_recommendations;
DROP POLICY IF EXISTS p_agent_rec_user ON public.agent_recommendations;
CREATE POLICY p_agent_rec_user ON public.agent_recommendations
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS agent_daily_plans_all ON public.agent_daily_plans;
DROP POLICY IF EXISTS p_agent_plans_user ON public.agent_daily_plans;
CREATE POLICY p_agent_plans_user ON public.agent_daily_plans
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

-- ── 6. Ensure Row Level Security Remains Enabled Across All Tables ────────────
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
