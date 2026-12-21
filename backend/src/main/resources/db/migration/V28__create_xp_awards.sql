-- ============================================================================
-- Migration: V28__create_xp_awards.sql
-- Description: Records community XP that may only be awarded once.
--
-- Context:
--   Accepting the same reply again, or unliking and re-liking, used to award
--   XP every time. Each award is now recorded here, and the unique constraint
--   makes a repeat impossible. Rows are kept when a like is removed.
--
-- Rollback guidance: docs/migrations/U28__rollback_xp_awards.sql
-- ============================================================================

CREATE TABLE public.xp_awards (
    id           UUID        NOT NULL DEFAULT gen_random_uuid(),
    award_type   VARCHAR(30) NOT NULL,
    source_id    UUID        NOT NULL,
    actor_id     UUID        NOT NULL,
    recipient_id UUID        NOT NULL,
    xp           INTEGER     NOT NULL,
    created_at   TIMESTAMP   NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_xp_awards           PRIMARY KEY (id),
    CONSTRAINT fk_xp_awards_actor     FOREIGN KEY (actor_id)     REFERENCES public.users(id) ON DELETE CASCADE,
    CONSTRAINT fk_xp_awards_recipient FOREIGN KEY (recipient_id) REFERENCES public.users(id) ON DELETE CASCADE,
    CONSTRAINT uq_xp_awards_once      UNIQUE (award_type, source_id, actor_id),
    CONSTRAINT chk_xp_awards_type     CHECK (award_type IN ('REPLY_ACCEPTED', 'POST_LIKED', 'REPLY_LIKED')),
    CONSTRAINT chk_xp_awards_xp       CHECK (xp > 0)
);

CREATE INDEX idx_xp_awards_actor     ON public.xp_awards (actor_id);
CREATE INDEX idx_xp_awards_recipient ON public.xp_awards (recipient_id);

COMMENT ON TABLE  public.xp_awards           IS 'Community XP already awarded, so that it is never awarded twice';
COMMENT ON COLUMN public.xp_awards.source_id IS 'The post or reply that was liked or accepted';
COMMENT ON COLUMN public.xp_awards.actor_id  IS 'The user who liked or accepted it';

-- Same access rules as every other table (see V26): backend role only
ALTER TABLE public.xp_awards ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.xp_awards FROM PUBLIC, anon, authenticated;

-- ── Backfill: XP that has already been awarded ───────────────────────────────
INSERT INTO public.xp_awards (award_type, source_id, actor_id, recipient_id, xp)
SELECT 'REPLY_ACCEPTED', r.id, p.user_id, r.user_id, 20
FROM public.community_replies r
JOIN public.community_posts p ON p.id = r.post_id
WHERE r.accepted = TRUE;

INSERT INTO public.xp_awards (award_type, source_id, actor_id, recipient_id, xp)
SELECT 'POST_LIKED', p.id, l.user_id, p.user_id, 2
FROM public.community_post_likes l
JOIN public.community_posts p ON p.id = l.post_id;

INSERT INTO public.xp_awards (award_type, source_id, actor_id, recipient_id, xp)
SELECT 'REPLY_LIKED', r.id, l.user_id, r.user_id, 2
FROM public.community_reply_likes l
JOIN public.community_replies r ON r.id = l.reply_id;
