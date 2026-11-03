-- ============================================================================
-- Rollback Migration: U26__rollback_security_followup.sql
-- Description: Reverts changes made by V26__supabase_security_followup.sql
-- Restores V25 baseline grants and policies.
-- ============================================================================

-- 1. Restore Quiz Grants and Select Policies
GRANT SELECT ON TABLE public.quiz_options TO anon, authenticated;
GRANT SELECT ON TABLE public.quiz_questions TO anon, authenticated;

CREATE POLICY quiz_options_select ON public.quiz_options FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY quiz_questions_select ON public.quiz_questions FOR SELECT TO anon, authenticated USING (true);

-- 2. Restore User Badges and Achievements Select Policies
GRANT SELECT ON TABLE public.user_badges TO anon, authenticated;
GRANT SELECT ON TABLE public.user_achievements TO anon, authenticated;

CREATE POLICY user_badges_select ON public.user_badges FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY user_achievements_select ON public.user_achievements FOR SELECT TO anon, authenticated USING (true);

-- 3. Restore Unrestricted Roadmap Nodes Select Policy
DROP POLICY IF EXISTS roadmap_nodes_select ON public.roadmap_nodes;
CREATE POLICY roadmap_nodes_select ON public.roadmap_nodes FOR SELECT TO anon, authenticated USING (true);

-- 4. Restore Community Grants and V25 Policies
GRANT ALL ON TABLE public.community_posts TO anon, authenticated;
GRANT ALL ON TABLE public.community_replies TO anon, authenticated;
GRANT ALL ON TABLE public.community_post_likes TO anon, authenticated;
GRANT ALL ON TABLE public.community_reply_likes TO anon, authenticated;
GRANT ALL ON TABLE public.community_bookmarks TO anon, authenticated;
GRANT ALL ON TABLE public.community_reports TO anon, authenticated;

CREATE POLICY community_posts_insert ON public.community_posts FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
CREATE POLICY community_posts_update ON public.community_posts FOR UPDATE TO authenticated USING (auth.uid() = user_id);
CREATE POLICY community_posts_delete ON public.community_posts FOR DELETE TO authenticated USING (auth.uid() = user_id);

CREATE POLICY community_replies_insert ON public.community_replies FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
CREATE POLICY community_replies_update ON public.community_replies FOR UPDATE TO authenticated USING (auth.uid() = user_id);
CREATE POLICY community_replies_delete ON public.community_replies FOR DELETE TO authenticated USING (auth.uid() = user_id);

CREATE POLICY community_post_likes_all ON public.community_post_likes FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY community_reply_likes_all ON public.community_reply_likes FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY community_bookmarks_all ON public.community_bookmarks FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY community_reports_insert ON public.community_reports FOR INSERT TO authenticated WITH CHECK (auth.uid() = reported_by);

-- 5. Restore Recommendations Grants and Policies
GRANT ALL ON TABLE public.learning_recommendations TO anon, authenticated;
GRANT ALL ON TABLE public.agent_recommendations TO anon, authenticated;
GRANT ALL ON TABLE public.agent_daily_plans TO anon, authenticated;

CREATE POLICY learning_recommendations_all ON public.learning_recommendations FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY agent_recommendations_all ON public.agent_recommendations FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY agent_daily_plans_all ON public.agent_daily_plans FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
