-- ============================================================================
-- Rollback guidance for V35__enrich_saving_lessons.sql
--
-- Hides the 3 new lessons and restores the old order and titles. Nothing is
-- deleted, because deleting a lesson would also delete people's progress,
-- bookmarks and quiz attempts for it.
--
-- The old lesson text is not repeated here. To restore it, copy the
-- markdown_content, description, difficulty and estimated_reading_time of each
-- slug from V4, V6 and V21. The old quiz questions are in V13, V14 and V24.
-- Questions 4 and 5 did not exist before V35 for the two V21 lessons.
--
-- Apply this as a new forward migration, not by editing V35.
-- ============================================================================

UPDATE lessons SET published = FALSE WHERE slug IN (
    'sinking-funds-save-for-planned-expenses',
    'government-small-savings-schemes-guide',
    'real-return-after-tax-and-inflation'
);

UPDATE lessons l SET display_order = v.display_order
FROM (VALUES
    ('the-art-of-saving-strategies', 1),
    ('fixed-deposits-vs-recurring-deposits', 2),
    ('liquid-funds-smarter-emergency-fund', 3),
    ('power-of-compounding-indias-most-underused-wealth-tool', 4),
    ('fixed-deposits-recurring-deposits-and-laddering', 5),
    ('liquid-funds-and-sweep-in-accounts', 6)
) AS v(slug, display_order)
WHERE l.slug = v.slug;

UPDATE lessons SET title = 'Fixed Deposits, Recurring Deposits, and FD Laddering'
WHERE slug = 'fixed-deposits-recurring-deposits-and-laddering';

UPDATE lessons SET title = 'Liquid Funds, Overnight Funds, and Sweep-In Accounts'
WHERE slug = 'liquid-funds-and-sweep-in-accounts';
