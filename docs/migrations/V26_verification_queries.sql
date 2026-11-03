-- ============================================================================
-- Verification Queries: V26_verification_queries.sql
-- Description: Run these queries to verify that PostgREST privileges and policies
--              match the hardened state after applying V26.
-- ============================================================================

-- 1. Check table grants for 'anon' and 'authenticated' roles
-- (quiz_options, quiz_questions, user_badges, user_achievements, community_reports,
--  agent_recommendations, agent_daily_plans, learning_recommendations should have NO rows)
SELECT grantee, table_schema, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('anon', 'authenticated')
  AND table_schema = 'public'
  AND table_name IN (
    'quiz_options',
    'quiz_questions',
    'user_badges',
    'user_achievements',
    'community_reports',
    'agent_recommendations',
    'agent_daily_plans',
    'learning_recommendations'
  )
ORDER BY table_name, grantee, privilege_type;

-- 2. Verify community mutation privileges are revoked from anon and authenticated
-- (Only SELECT privileges should remain on public read tables like community_posts, community_replies)
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('anon', 'authenticated')
  AND table_schema = 'public'
  AND table_name IN ('community_posts', 'community_replies', 'community_post_likes', 'community_reply_likes', 'community_bookmarks')
  AND privilege_type IN ('INSERT', 'UPDATE', 'DELETE')
ORDER BY table_name, grantee, privilege_type;

-- 3. Verify roadmap_nodes policy enforces publication status
SELECT tablename, policyname, roles, cmd, qual
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename = 'roadmap_nodes';

-- 4. Verify RLS is enabled on all tables
SELECT tablename, rowsecurity
FROM pg_tables
WHERE schemaname = 'public'
  AND tablename IN (
    'quiz_options', 'quiz_questions', 'user_badges', 'user_achievements',
    'roadmap_nodes', 'community_posts', 'community_replies', 'community_post_likes',
    'community_reply_likes', 'community_bookmarks', 'community_reports',
    'learning_recommendations', 'agent_recommendations', 'agent_daily_plans'
  );
