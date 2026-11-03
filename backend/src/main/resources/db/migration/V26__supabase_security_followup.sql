-- ============================================================================
-- Migration: V26__supabase_security_followup.sql
-- Description: Comprehensive PostgREST Lockdown, PUBLIC Privilege Remediation,
--              and Least-Privilege Policy Cleanup
--
-- Architectural Context & Verified Facts:
--   1. Centralized 3-Tier Architecture: Next.js frontend has zero direct
--      Supabase dependencies (no @supabase/supabase-js, no direct PostgREST,
--      no Supabase Storage, Realtime, or RPC). All application data operations
--      route exclusively through the Spring Boot backend REST endpoints.
--   2. Dedicated Privileged Backend Role: Spring Boot connects via JDBC using
--      the 'postgres' role (table owner). As table owner, 'postgres' possesses
--      full table/sequence/routine privileges and bypasses Row Level Security (RLS).
--   3. Supabase Auth is Not Used: The application issues and verifies custom JWT
--      tokens within Spring Boot. Incoming PostgREST requests carry auth.uid() = NULL.
--      All RLS policies checking (user_id = auth.uid()) are non-functional and dead.
--   4. PUBLIC Privilege Inheritance Risk: In PostgreSQL, newly created routines
--      grant EXECUTE to the PUBLIC pseudo-role by default. All database roles
--      (including anon and authenticated) inherit privileges granted to PUBLIC.
--      Revoking from PUBLIC, anon, and authenticated across tables, sequences,
--      and routines is required to completely eliminate the PostgREST attack surface.
--   5. Target Engine Compatibility (Verified): Live database version was verified
--      via `SHOW server_version;` as PostgreSQL 17.6. All syntax used herein
--      (routine privilege scoping, default ACL alterations, relation inspections,
--      and privilege evaluation functions) is fully compatible with PostgreSQL 17.6.
--   6. Execution-Role Authority Guidance: Executing `ALTER DEFAULT PRIVILEGES FOR
--      ROLE postgres` requires that the executing session role has sufficient
--      authority over target role 'postgres' (e.g. running directly as 'postgres'
--      itself, as a role with ADMIN OPTION on 'postgres', or as a superuser like
--      'supabase_admin'). Do not assume unverified client or service roles (such
--      as 'service_role') possess membership or authority over 'postgres'. Run this
--      script directly as role 'postgres' or via the Supabase Dashboard SQL Editor
--      which executes under administrative authority.
--   7. Threat Model Remediation:
--      - Revoke all existing table, sequence, and routine privileges in schema
--        public from PUBLIC, anon, and authenticated.
--      - Alter default privileges for role postgres globally (routines) and for
--        schema public (tables, sequences, functions).
--      - Drop all obsolete, vulnerable, and dead auth.uid() policies from V25.
--      - Ensure RLS remains active across all 33 application tables.
-- ============================================================================

-- ── 1. Revoke Table & Sequence Privileges from PUBLIC and Client Roles ───────
-- Revoke all table privileges (SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER)
-- on all existing tables in schema public from PUBLIC, anon, and authenticated.
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC, anon, authenticated;

-- Revoke all sequence privileges (USAGE, SELECT, UPDATE) on all existing sequences in public
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC, anon, authenticated;

-- ── 2. Revoke Routine Privileges from PUBLIC and Client Roles ────────────────
-- Revoke all privileges on all existing routines (functions and procedures) in schema
-- public from PUBLIC, anon, and authenticated. This closes PostgREST RPC endpoints.
-- The postgres owner role and superusers retain full execution rights.
REVOKE ALL ON ALL ROUTINES IN SCHEMA public FROM PUBLIC, anon, authenticated;

-- ── 3. Correct Default Privileges for Objects Created by 'postgres' ──────────
-- 3.1 Global Default Privileges (Routines):
-- Revoking on ROUTINES globally for role postgres ensures that future routines
-- created by postgres across any schema never grant execution rights to PUBLIC,
-- anon, or authenticated.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres
    REVOKE ALL ON ROUTINES FROM PUBLIC, anon, authenticated;

-- 3.2 Schema-Scoped Default Privileges (schema public):
-- Prevent future tables, sequences, and functions created by postgres in schema
-- public from automatically granting privileges to PUBLIC, anon, or authenticated.
-- Note: Existing schema-specific default ACL entries in pg_default_acl for public
-- are additive to global defaults; this explicit revocation clears those grants.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE ALL ON TABLES FROM PUBLIC, anon, authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE ALL ON SEQUENCES FROM PUBLIC, anon, authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC, anon, authenticated;

-- ── 4. Drop Obsolete, Vulnerable & Dead auth.uid() Policies ───────────────────
-- 4.1 Dead User-Specific Policies (auth.uid() = user_id):
-- Supabase Auth is not used; auth.uid() evaluates to NULL for all requests.
-- These policies are entirely non-functional and provide zero protection.
DROP POLICY IF EXISTS p_lesson_progress_user       ON public.lesson_progress;
DROP POLICY IF EXISTS p_bookmarks_user             ON public.bookmarks;
DROP POLICY IF EXISTS p_ulp_user                   ON public.user_learning_paths;
DROP POLICY IF EXISTS p_quiz_attempts_user         ON public.quiz_attempts;
DROP POLICY IF EXISTS p_quiz_results_user          ON public.quiz_results;
DROP POLICY IF EXISTS p_daily_streaks_user         ON public.daily_streaks;
DROP POLICY IF EXISTS p_user_onboarding_user       ON public.user_onboarding;
DROP POLICY IF EXISTS p_learning_rec_user          ON public.learning_recommendations;
DROP POLICY IF EXISTS p_dict_bm_user               ON public.dictionary_bookmarks;
DROP POLICY IF EXISTS p_comm_bm_user               ON public.community_bookmarks;
DROP POLICY IF EXISTS p_news_bm_user               ON public.news_bookmarks;
DROP POLICY IF EXISTS p_agent_rec_user             ON public.agent_recommendations;
DROP POLICY IF EXISTS p_agent_plans_user           ON public.agent_daily_plans;

-- Community write policies with auth.uid() checks:
DROP POLICY IF EXISTS p_comm_posts_insert          ON public.community_posts;
DROP POLICY IF EXISTS p_comm_posts_update          ON public.community_posts;
DROP POLICY IF EXISTS p_comm_replies_insert        ON public.community_replies;
DROP POLICY IF EXISTS p_comm_replies_update        ON public.community_replies;
DROP POLICY IF EXISTS p_comm_post_likes_write      ON public.community_post_likes;
DROP POLICY IF EXISTS p_comm_reply_likes_write     ON public.community_reply_likes;
DROP POLICY IF EXISTS p_comm_reports_insert        ON public.community_reports;

-- Legacy / un-prefixed policy aliases from earlier revisions:
DROP POLICY IF EXISTS community_posts_insert       ON public.community_posts;
DROP POLICY IF EXISTS community_posts_update       ON public.community_posts;
DROP POLICY IF EXISTS community_posts_delete       ON public.community_posts;
DROP POLICY IF EXISTS community_replies_insert     ON public.community_replies;
DROP POLICY IF EXISTS community_replies_update     ON public.community_replies;
DROP POLICY IF EXISTS community_replies_delete     ON public.community_replies;
DROP POLICY IF EXISTS community_post_likes_all     ON public.community_post_likes;
DROP POLICY IF EXISTS community_reply_likes_all    ON public.community_reply_likes;
DROP POLICY IF EXISTS community_bookmarks_all      ON public.community_bookmarks;
DROP POLICY IF EXISTS community_reports_insert     ON public.community_reports;
DROP POLICY IF EXISTS learning_recommendations_all ON public.learning_recommendations;
DROP POLICY IF EXISTS agent_recommendations_all    ON public.agent_recommendations;
DROP POLICY IF EXISTS agent_daily_plans_all        ON public.agent_daily_plans;

-- 4.2 Sensitive Data Exfiltration Policies:
-- In V25, these permitted public read access, exposing answer keys and milestone enumeration.
DROP POLICY IF EXISTS p_quiz_options_read          ON public.quiz_options;
DROP POLICY IF EXISTS quiz_options_select          ON public.quiz_options;
DROP POLICY IF EXISTS p_quiz_questions_read        ON public.quiz_questions;
DROP POLICY IF EXISTS quiz_questions_select        ON public.quiz_questions;
DROP POLICY IF EXISTS p_user_badges_read           ON public.user_badges;
DROP POLICY IF EXISTS user_badges_select           ON public.user_badges;
DROP POLICY IF EXISTS p_user_achievements_read     ON public.user_achievements;
DROP POLICY IF EXISTS user_achievements_select     ON public.user_achievements;

-- 4.3 General Educational & Community Read Policies:
-- Frontend accesses all educational and community data via Spring Boot REST controllers.
-- PostgREST direct access is revoked, so these policies are obsolete.
DROP POLICY IF EXISTS p_categories_read            ON public.categories;
DROP POLICY IF EXISTS p_lessons_read               ON public.lessons;
DROP POLICY IF EXISTS p_learning_paths_read        ON public.learning_paths;
DROP POLICY IF EXISTS p_roadmap_nodes_read         ON public.roadmap_nodes;
DROP POLICY IF EXISTS roadmap_nodes_select         ON public.roadmap_nodes;
DROP POLICY IF EXISTS p_lesson_prereq_read         ON public.lesson_prerequisites;
DROP POLICY IF EXISTS p_badges_read                ON public.badges;
DROP POLICY IF EXISTS p_achievements_read          ON public.achievements;
DROP POLICY IF EXISTS p_dictionary_terms_read      ON public.dictionary_terms;
DROP POLICY IF EXISTS p_comm_categories_read       ON public.community_categories;
DROP POLICY IF EXISTS p_news_articles_read         ON public.news_articles;
DROP POLICY IF EXISTS p_comm_posts_read            ON public.community_posts;
DROP POLICY IF EXISTS community_posts_select       ON public.community_posts;
DROP POLICY IF EXISTS p_comm_replies_read          ON public.community_replies;
DROP POLICY IF EXISTS community_replies_select     ON public.community_replies;
DROP POLICY IF EXISTS p_comm_post_likes_read       ON public.community_post_likes;
DROP POLICY IF EXISTS p_comm_reply_likes_read      ON public.community_reply_likes;

-- ── 5. Ensure Row Level Security (RLS) is Active on All 33 Tables ─────────────
-- With table grants revoked and RLS enabled without permissive policies, any client
-- request to PostgREST defaults to DENY ALL.
-- The backend role ('postgres') is table owner and bypasses RLS by default.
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

-- ============================================================================
-- POST-MIGRATION VERIFICATION (READ-ONLY)
-- Run these queries after applying V26 to independently verify security posture.
-- ============================================================================
/*
-- 1. Confirm RLS is active on all 33 application tables
SELECT tablename, rowsecurity AS rls_enabled
FROM pg_tables
WHERE schemaname = 'public'
  AND tablename IN (
    'users', 'categories', 'lessons', 'lesson_progress', 'bookmarks',
    'learning_paths', 'roadmap_nodes', 'user_learning_paths', 'lesson_prerequisites',
    'quiz_questions', 'quiz_options', 'quiz_attempts', 'quiz_results',
    'user_badges', 'badges', 'user_achievements', 'achievements',
    'daily_streaks', 'user_onboarding', 'dictionary_terms', 'learning_recommendations',
    'dictionary_bookmarks', 'community_posts', 'community_categories',
    'community_replies', 'community_post_likes', 'community_reply_likes',
    'community_bookmarks', 'community_reports', 'news_bookmarks',
    'news_articles', 'agent_recommendations', 'agent_daily_plans'
  )
ORDER BY tablename;
-- Expected output: Exactly 33 rows, each showing rls_enabled = true.
-- Failure interpretation: If any table shows rls_enabled = false, RLS was not successfully enabled.

-- 2. Confirm ZERO effective table/relation privileges for anon or authenticated (including PUBLIC inheritance)
-- Covers tables ('r'), partitioned tables ('p'), views ('v'), materialized views ('m'), and foreign tables ('f').
-- Tests all eight PostgreSQL 17 table privileges: SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER, MAINTAIN.
SELECT
    c.relname AS relation_name,
    CASE c.relkind
        WHEN 'r' THEN 'table'
        WHEN 'p' THEN 'partitioned table'
        WHEN 'v' THEN 'view'
        WHEN 'm' THEN 'materialized view'
        WHEN 'f' THEN 'foreign table'
        ELSE c.relkind::text
    END AS relation_type,
    r.role_name,
    p.privilege
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
CROSS JOIN (VALUES ('anon'), ('authenticated')) AS r(role_name)
CROSS JOIN (VALUES
    ('SELECT'),
    ('INSERT'),
    ('UPDATE'),
    ('DELETE'),
    ('TRUNCATE'),
    ('REFERENCES'),
    ('TRIGGER'),
    ('MAINTAIN')
) AS p(privilege)
WHERE n.nspname = 'public'
  AND c.relkind IN ('r', 'p', 'v', 'm', 'f')
  AND has_table_privilege(r.role_name, quote_ident(n.nspname) || '.' || quote_ident(c.relname), p.privilege)
ORDER BY c.relname, r.role_name, p.privilege;
-- Expected output: 0 rows.
-- Failure interpretation: Any row returned indicates that the specified role effectively
-- possesses that privilege on the relation (either directly, via group membership, or inherited from PUBLIC).

-- 3. Confirm ZERO effective sequence privileges for anon or authenticated (including PUBLIC inheritance)
-- Tests USAGE, SELECT, and UPDATE privileges on all sequences in schema public.
SELECT
    c.relname AS sequence_name,
    r.role_name,
    p.privilege
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
CROSS JOIN (VALUES ('anon'), ('authenticated')) AS r(role_name)
CROSS JOIN (VALUES ('USAGE'), ('SELECT'), ('UPDATE')) AS p(privilege)
WHERE n.nspname = 'public'
  AND c.relkind = 'S'
  AND has_sequence_privilege(r.role_name, quote_ident(n.nspname) || '.' || quote_ident(c.relname), p.privilege)
ORDER BY c.relname, r.role_name, p.privilege;
-- Expected output: 0 rows.
-- Failure interpretation: Any row returned indicates that the specified role can inspect or advance sequences.

-- 4. Confirm ZERO effective routine/function EXECUTE privileges for anon or authenticated (including PUBLIC inheritance)
-- Tests effective EXECUTE privileges on all routines (functions and procedures) in schema public.
SELECT
    n.nspname AS routine_schema,
    p.proname AS routine_name,
    pg_get_function_identity_arguments(p.oid) AS identity_arguments,
    r.role_name
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
CROSS JOIN (VALUES ('anon'), ('authenticated')) AS r(role_name)
WHERE n.nspname = 'public'
  AND has_function_privilege(r.role_name, p.oid, 'EXECUTE')
ORDER BY p.proname, r.role_name;
-- Expected output: 0 rows.
-- Failure interpretation: Any row returned indicates a routine callable via PostgREST RPC.

-- 5. Inspect default privileges for role postgres
-- Confirms default ACLs for objects created by postgres in public (and globally) revoke grants from PUBLIC, anon, and authenticated.
SELECT
    pg_get_userbyid(defaclrole) AS target_role,
    COALESCE(nspname, '(global)') AS schema_scope,
    CASE defaclobjtype
        WHEN 'r' THEN 'table'
        WHEN 'S' THEN 'sequence'
        WHEN 'f' THEN 'function/routine'
        WHEN 'T' THEN 'type'
        ELSE defaclobjtype::text
    END AS object_type,
    defaclacl AS default_privileges
FROM pg_default_acl d
LEFT JOIN pg_namespace n ON n.oid = d.defaclnamespace
WHERE pg_get_userbyid(defaclrole) = 'postgres'
ORDER BY schema_scope, object_type;
-- Expected output: defaclrole = 'postgres' entries for tables, sequences, and routines showing no grants to PUBLIC, anon, or authenticated.

-- 6. Report remaining policies in schema public
SELECT
    schemaname,
    tablename,
    policyname,
    roles,
    cmd,
    qual AS using_expression,
    with_check AS with_check_expression
FROM pg_policies
WHERE schemaname = 'public'
ORDER BY tablename, policyname;
-- Report interpretation:
-- Reports all active RLS policies in schema public.
-- If only V25 policies existed, dropping them above should leave 0 rows for application tables.
-- If any rows are returned:
--   1. Confirm whether the remaining policy was intentionally created outside of migrations.
--   2. Verify that it does not grant unintended access to client roles (anon, authenticated, or PUBLIC).
--   3. Verify whether it relies on auth.uid() (which will be NULL for PostgREST requests).
*/
