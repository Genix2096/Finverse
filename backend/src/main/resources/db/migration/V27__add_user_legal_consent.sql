-- ============================================================================
-- Migration: V27__add_user_legal_consent.sql
-- Description: Adds mandatory legal acceptance tracking to public.users
--
-- Context:
--   Users must accept Terms and Conditions and acknowledge the Privacy Policy
--   upon registration. This migration adds columns to persist the consent status,
--   audit timestamp, and policy version.
-- ============================================================================

ALTER TABLE public.users
    ADD COLUMN IF NOT EXISTS terms_accepted BOOLEAN NOT NULL DEFAULT FALSE,
    ADD COLUMN IF NOT EXISTS privacy_accepted BOOLEAN NOT NULL DEFAULT FALSE,
    ADD COLUMN IF NOT EXISTS consent_timestamp TIMESTAMP WITH TIME ZONE,
    ADD COLUMN IF NOT EXISTS policy_version VARCHAR(20) DEFAULT '1.0';

COMMENT ON COLUMN public.users.terms_accepted IS 'True if user explicitly agreed to Terms and Conditions at registration';
COMMENT ON COLUMN public.users.privacy_accepted IS 'True if user explicitly acknowledged Privacy Policy at registration';
COMMENT ON COLUMN public.users.consent_timestamp IS 'UTC timestamp when legal consent was recorded';
COMMENT ON COLUMN public.users.policy_version IS 'Version of policies agreed to (e.g., 1.0)';
