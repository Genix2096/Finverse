-- ============================================================================
-- Migration: V31__create_password_reset_tokens.sql
-- Description: Password reset links sent by email.
--
-- Context:
--   One row per user, so asking again replaces the earlier link. Only a hash
--   of the token is stored: reading this table does not let anyone reset a
--   password.
--
-- Rollback guidance: docs/migrations/U31__rollback_password_reset_tokens.sql
-- ============================================================================

CREATE TABLE public.password_reset_tokens (
    user_id    UUID        NOT NULL,
    token_hash CHAR(64)    NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,

    CONSTRAINT pk_password_reset_tokens      PRIMARY KEY (user_id),
    CONSTRAINT uq_password_reset_tokens_hash UNIQUE (token_hash),
    CONSTRAINT fk_password_reset_tokens_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

COMMENT ON COLUMN public.password_reset_tokens.token_hash IS 'SHA-256 of the token in the emailed link, in hex';

-- Same access rules as every other table (see V26): backend role only
ALTER TABLE public.password_reset_tokens ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.password_reset_tokens FROM PUBLIC, anon, authenticated;
