-- ============================================================
-- FinVerse — V20: Update Agent Schema (Phase 11 Enhancements)
-- Adds description and expires_at columns to agent_recommendations
-- ============================================================

ALTER TABLE agent_recommendations
    ADD COLUMN IF NOT EXISTS description TEXT,
    ADD COLUMN IF NOT EXISTS expires_at  TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_agent_rec_expires_at
    ON agent_recommendations(expires_at)
    WHERE status IN ('PENDING', 'VIEWED');
