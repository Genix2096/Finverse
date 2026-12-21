-- ============================================================================
-- Migration: V30__create_user_sessions.sql
-- Description: One row per login, so that logging out cancels it.
--
-- Context:
--   A login token used to stay valid for up to 24 hours after logging out.
--   Each token now names a row here and only works while that row exists.
--   Logins made before this migration have no row, so everyone has to log in
--   once more after it is deployed.
--
-- Rollback guidance: docs/migrations/U30__rollback_user_sessions.sql
-- ============================================================================

CREATE TABLE public.user_sessions (
    id         UUID        NOT NULL,
    user_id    UUID        NOT NULL,
    created_at TIMESTAMPTZ NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,

    CONSTRAINT pk_user_sessions      PRIMARY KEY (id),
    CONSTRAINT fk_user_sessions_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

CREATE INDEX idx_user_sessions_user ON public.user_sessions (user_id);

COMMENT ON TABLE public.user_sessions IS 'Active logins, one per device; deleting a row signs that device out';

-- Same access rules as every other table (see V26): backend role only
ALTER TABLE public.user_sessions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.user_sessions FROM PUBLIC, anon, authenticated;
