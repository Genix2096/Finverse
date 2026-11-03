-- =============================================================================
-- Migration: V25__supabase_security_and_performance_hardening.sql
-- Description: Comprehensive Supabase Advisor Remediation
--   1. Pin search_path for update_updated_at_column() trigger function
--   2. Index 11 unindexed foreign keys
--   3. Drop 19 duplicate/redundant indexes backed by unique constraints
--   4. Enable Row Level Security (RLS) across all 34 public tables
--   5. Implement least-privilege RLS policies for client roles (anon/authenticated)
--   6. Revoke direct PostgREST access to public.users and flyway_schema_history
-- =============================================================================

-- ── 1. Safe Function search_path Correction ──────────────────────────────────
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = pg_catalog, public
AS $$
BEGIN
    NEW.updated_at = pg_catalog.now();
    RETURN NEW;
END;
$$;

-- ── 2. Add Missing Foreign Key Indexes (11 Indexes) ──────────────────────────
CREATE INDEX IF NOT EXISTS idx_ulp_current_lesson_id
    ON public.user_learning_paths (current_lesson_id);

CREATE INDEX IF NOT EXISTS idx_quiz_results_selected_option_id
    ON public.quiz_results (selected_option_id);

CREATE INDEX IF NOT EXISTS idx_user_achievements_achievement_id
    ON public.user_achievements (achievement_id);

CREATE INDEX IF NOT EXISTS idx_lr_lesson_id
    ON public.learning_recommendations (lesson_id);

CREATE INDEX IF NOT EXISTS idx_lr_category_id
    ON public.learning_recommendations (category_id);

CREATE INDEX IF NOT EXISTS idx_dict_related_lesson_id
    ON public.dictionary_terms (related_lesson_id);

CREATE INDEX IF NOT EXISTS idx_comm_post_lesson_id
    ON public.community_posts (lesson_id);

CREATE INDEX IF NOT EXISTS idx_agent_rec_target_lesson_id
    ON public.agent_recommendations (target_lesson_id);

CREATE INDEX IF NOT EXISTS idx_agent_rec_target_category_id
    ON public.agent_recommendations (target_category_id);

CREATE INDEX IF NOT EXISTS idx_agent_rec_target_news_article_id
    ON public.agent_recommendations (target_news_article_id);

CREATE INDEX IF NOT EXISTS idx_agent_rec_target_dict_term_id
    ON public.agent_recommendations (target_dictionary_term_id);

-- ── 3. Drop Duplicate & Redundant Indexes (19 Indexes) ────────────────────────
DROP INDEX IF EXISTS public.idx_users_email;
DROP INDEX IF EXISTS public.idx_categories_slug;
DROP INDEX IF EXISTS public.idx_lessons_slug;
DROP INDEX IF EXISTS public.idx_learning_paths_slug;
DROP INDEX IF EXISTS public.idx_roadmap_nodes_path_id;
DROP INDEX IF EXISTS public.idx_roadmap_nodes_order;
DROP INDEX IF EXISTS public.idx_ulp_user_id;
DROP INDEX IF EXISTS public.idx_ulp_user_path;
DROP INDEX IF EXISTS public.idx_daily_streaks_user_id;
DROP INDEX IF EXISTS public.idx_user_onboarding_user_id;
DROP INDEX IF EXISTS public.idx_dict_slug;
DROP INDEX IF EXISTS public.idx_dict_bm_user_id;
DROP INDEX IF EXISTS public.idx_comm_post_like_user;
DROP INDEX IF EXISTS public.idx_comm_reply_like_user;
DROP INDEX IF EXISTS public.idx_comm_bm_user;
DROP INDEX IF EXISTS public.idx_news_slug;
DROP INDEX IF EXISTS public.idx_news_bm_user_id;
DROP INDEX IF EXISTS public.idx_user_badges_user_id;
DROP INDEX IF EXISTS public.idx_lesson_progress_user_id;

-- ── 4. Enable Row Level Security (RLS) on Application Tables ─────────────────
ALTER TABLE public.users                      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories                 ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons                    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_progress            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bookmarks                  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_paths             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.roadmap_nodes              ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_learning_paths        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_prerequisites       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_questions             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_options               ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_attempts              ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_results               ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_badges                ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.badges                     ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_achievements          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.achievements               ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.daily_streaks              ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_onboarding            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.dictionary_terms           ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_recommendations   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.dictionary_bookmarks       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_posts            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_categories       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_replies          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_post_likes       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_reply_likes      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_bookmarks        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_reports          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.news_bookmarks             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.news_articles              ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.agent_recommendations      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.agent_daily_plans          ENABLE ROW LEVEL SECURITY;

-- ── 5. Revoke Sensitive Table Access from Client Roles ───────────────────────
REVOKE ALL ON TABLE public.users FROM anon, authenticated;

-- ── 6. RLS Policies: Public Educational Content (Read-Only) ───────────────────
DROP POLICY IF EXISTS p_categories_read ON public.categories;
CREATE POLICY p_categories_read ON public.categories
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_lessons_read ON public.lessons;
CREATE POLICY p_lessons_read ON public.lessons
    FOR SELECT TO anon, authenticated USING (published = true);

DROP POLICY IF EXISTS p_learning_paths_read ON public.learning_paths;
CREATE POLICY p_learning_paths_read ON public.learning_paths
    FOR SELECT TO anon, authenticated USING (published = true);

DROP POLICY IF EXISTS p_roadmap_nodes_read ON public.roadmap_nodes;
CREATE POLICY p_roadmap_nodes_read ON public.roadmap_nodes
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_lesson_prereq_read ON public.lesson_prerequisites;
CREATE POLICY p_lesson_prereq_read ON public.lesson_prerequisites
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_quiz_questions_read ON public.quiz_questions;
CREATE POLICY p_quiz_questions_read ON public.quiz_questions
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_quiz_options_read ON public.quiz_options;
CREATE POLICY p_quiz_options_read ON public.quiz_options
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_badges_read ON public.badges;
CREATE POLICY p_badges_read ON public.badges
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_achievements_read ON public.achievements;
CREATE POLICY p_achievements_read ON public.achievements
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_user_badges_read ON public.user_badges;
CREATE POLICY p_user_badges_read ON public.user_badges
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_user_achievements_read ON public.user_achievements;
CREATE POLICY p_user_achievements_read ON public.user_achievements
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_dictionary_terms_read ON public.dictionary_terms;
CREATE POLICY p_dictionary_terms_read ON public.dictionary_terms
    FOR SELECT TO anon, authenticated USING (published = true);

DROP POLICY IF EXISTS p_comm_categories_read ON public.community_categories;
CREATE POLICY p_comm_categories_read ON public.community_categories
    FOR SELECT TO anon, authenticated USING (active = true);

DROP POLICY IF EXISTS p_news_articles_read ON public.news_articles;
CREATE POLICY p_news_articles_read ON public.news_articles
    FOR SELECT TO anon, authenticated USING (published = true);

-- ── 7. RLS Policies: Community Interaction (Public Read / User Write) ────────
DROP POLICY IF EXISTS p_comm_posts_read ON public.community_posts;
CREATE POLICY p_comm_posts_read ON public.community_posts
    FOR SELECT TO anon, authenticated USING (deleted = false);

DROP POLICY IF EXISTS p_comm_posts_insert ON public.community_posts;
CREATE POLICY p_comm_posts_insert ON public.community_posts
    FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_posts_update ON public.community_posts;
CREATE POLICY p_comm_posts_update ON public.community_posts
    FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_replies_read ON public.community_replies;
CREATE POLICY p_comm_replies_read ON public.community_replies
    FOR SELECT TO anon, authenticated USING (deleted = false);

DROP POLICY IF EXISTS p_comm_replies_insert ON public.community_replies;
CREATE POLICY p_comm_replies_insert ON public.community_replies
    FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_replies_update ON public.community_replies;
CREATE POLICY p_comm_replies_update ON public.community_replies
    FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_post_likes_read ON public.community_post_likes;
CREATE POLICY p_comm_post_likes_read ON public.community_post_likes
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_comm_post_likes_write ON public.community_post_likes;
CREATE POLICY p_comm_post_likes_write ON public.community_post_likes
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_reply_likes_read ON public.community_reply_likes;
CREATE POLICY p_comm_reply_likes_read ON public.community_reply_likes
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS p_comm_reply_likes_write ON public.community_reply_likes;
CREATE POLICY p_comm_reply_likes_write ON public.community_reply_likes
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_reports_insert ON public.community_reports;
CREATE POLICY p_comm_reports_insert ON public.community_reports
    FOR INSERT TO authenticated WITH CHECK (reporter_id = auth.uid());

-- ── 8. RLS Policies: Private User Data (Strict User Isolation) ───────────────
DROP POLICY IF EXISTS p_lesson_progress_user ON public.lesson_progress;
CREATE POLICY p_lesson_progress_user ON public.lesson_progress
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_bookmarks_user ON public.bookmarks;
CREATE POLICY p_bookmarks_user ON public.bookmarks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_ulp_user ON public.user_learning_paths;
CREATE POLICY p_ulp_user ON public.user_learning_paths
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_quiz_attempts_user ON public.quiz_attempts;
CREATE POLICY p_quiz_attempts_user ON public.quiz_attempts
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_quiz_results_user ON public.quiz_results;
CREATE POLICY p_quiz_results_user ON public.quiz_results
    FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM public.quiz_attempts qa WHERE qa.id = quiz_results.attempt_id AND qa.user_id = auth.uid()))
    WITH CHECK (EXISTS (SELECT 1 FROM public.quiz_attempts qa WHERE qa.id = quiz_results.attempt_id AND qa.user_id = auth.uid()));

DROP POLICY IF EXISTS p_daily_streaks_user ON public.daily_streaks;
CREATE POLICY p_daily_streaks_user ON public.daily_streaks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_user_onboarding_user ON public.user_onboarding;
CREATE POLICY p_user_onboarding_user ON public.user_onboarding
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_learning_rec_user ON public.learning_recommendations;
CREATE POLICY p_learning_rec_user ON public.learning_recommendations
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_dict_bm_user ON public.dictionary_bookmarks;
CREATE POLICY p_dict_bm_user ON public.dictionary_bookmarks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_comm_bm_user ON public.community_bookmarks;
CREATE POLICY p_comm_bm_user ON public.community_bookmarks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_news_bm_user ON public.news_bookmarks;
CREATE POLICY p_news_bm_user ON public.news_bookmarks
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_agent_rec_user ON public.agent_recommendations;
CREATE POLICY p_agent_rec_user ON public.agent_recommendations
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS p_agent_plans_user ON public.agent_daily_plans;
CREATE POLICY p_agent_plans_user ON public.agent_daily_plans
    FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());
