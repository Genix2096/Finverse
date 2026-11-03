-- FinVerse Phase 6: Seed Badges
-- Migration: V11__seed_badges.sql

INSERT INTO badges (id, code, name, description, icon, color) VALUES
    -- Learning milestones
    ('b0000000-0000-0000-0000-000000000001', 'FIRST_LESSON',       'First Step',           'Completed your very first lesson on FinVerse.',                                         '📖', '#FF6B35'),
    ('b0000000-0000-0000-0000-000000000002', 'LESSON_5',           'Getting Warmed Up',    'Completed 5 lessons — you are building momentum!',                                     '🔥', '#F59E0B'),
    ('b0000000-0000-0000-0000-000000000003', 'LESSON_10',          'Dedicated Learner',    'Completed 10 lessons — your financial knowledge is growing.',                          '📚', '#10B981'),
    ('b0000000-0000-0000-0000-000000000004', 'LESSON_25',          'Finance Scholar',      'Completed 25 lessons — impressive dedication to financial learning.',                   '🎓', '#3B82F6'),
    ('b0000000-0000-0000-0000-000000000005', 'LESSON_ALL',         'Finance Champion',     'Completed ALL lessons — you are a true FinVerse champion!',                            '🏆', '#F59E0B'),

    -- Quiz badges
    ('b0000000-0000-0000-0000-000000000006', 'FIRST_QUIZ',         'Quiz Rookie',          'Completed your first quiz. Every expert started somewhere!',                           '🎯', '#8B5CF6'),
    ('b0000000-0000-0000-0000-000000000007', 'QUIZ_5',             'Quiz Enthusiast',      'Completed 5 quizzes — you love being tested!',                                         '🧠', '#6366F1'),
    ('b0000000-0000-0000-0000-000000000008', 'QUIZ_MASTER',        'Quiz Master',          'Completed 20 quizzes — you are relentless in testing your knowledge.',                 '⚡', '#EC4899'),
    ('b0000000-0000-0000-0000-000000000009', 'PERFECT_SCORE',      'Perfectionist',        'Scored 100% on a quiz — flawless!',                                                    '💯', '#F59E0B'),
    ('b0000000-0000-0000-0000-000000000010', 'PERFECT_SCORE_5',    'Ace Student',          'Scored 100% on 5 quizzes — you are exceptionally sharp.',                              '🌟', '#22C55E'),

    -- Streak badges
    ('b0000000-0000-0000-0000-000000000011', 'STREAK_3',           'On a Roll',            'Maintained a 3-day learning streak. Keep it going!',                                   '🔥', '#F97316'),
    ('b0000000-0000-0000-0000-000000000012', 'STREAK_7',           '7-Day Warrior',        'Maintained a 7-day learning streak — one full week of consistency!',                   '⚔️', '#EF4444'),
    ('b0000000-0000-0000-0000-000000000013', 'STREAK_30',          'Monthly Mastermind',   'Maintained a 30-day learning streak — phenomenal discipline!',                         '🌙', '#A855F7'),

    -- Domain badges
    ('b0000000-0000-0000-0000-000000000014', 'BUDGETING_EXPERT',   'Budgeting Expert',     'Completed all lessons in the Budgeting category.',                                     '💰', '#F59E0B'),
    ('b0000000-0000-0000-0000-000000000015', 'INVESTOR',           'Investor',             'Completed all lessons in the Stocks or ETFs category.',                                '📈', '#22C55E'),
    ('b0000000-0000-0000-0000-000000000016', 'MUTUAL_FUND_EXPLORER','Mutual Fund Explorer', 'Completed all lessons in the Mutual Funds category.',                                 '🥧', '#EC4899'),
    ('b0000000-0000-0000-0000-000000000017', 'TAX_WIZARD',         'Tax Wizard',           'Completed all lessons in the Taxation category.',                                      '📋', '#F97316'),
    ('b0000000-0000-0000-0000-000000000018', 'INSURANCE_GUARDIAN', 'Insurance Guardian',   'Completed all lessons in the Insurance category.',                                     '🛡️', '#0EA5E9'),
    ('b0000000-0000-0000-0000-000000000019', 'RETIREMENT_PLANNER', 'Retirement Planner',   'Completed all lessons in the Retirement Planning category.',                          '🌅', '#A855F7'),

    -- XP milestones
    ('b0000000-0000-0000-0000-000000000020', 'XP_500',             'Rising Star',          'Earned your first 500 XP — you are on your way!',                                     '⭐', '#F59E0B'),
    ('b0000000-0000-0000-0000-000000000021', 'XP_2000',            'Knowledge Seeker',     'Earned 2,000 XP — your financial expertise is real.',                                  '💎', '#3B82F6'),
    ('b0000000-0000-0000-0000-000000000022', 'XP_5000',            'Wealth Builder',       'Earned 5,000 XP — you have invested heavily in your financial education.',             '🚀', '#8B5CF6'),

    -- Level badges
    ('b0000000-0000-0000-0000-000000000023', 'LEVEL_5',            'Apprentice',           'Reached Level 5 — you are no longer a beginner!',                                     '🏅', '#10B981'),
    ('b0000000-0000-0000-0000-000000000024', 'LEVEL_10',           'Proficient',           'Reached Level 10 — real financial expertise is showing.',                              '🥈', '#3B82F6'),
    ('b0000000-0000-0000-0000-000000000025', 'LEVEL_20',           'Finance Expert',       'Reached Level 20 — you are among the top financial learners.',                         '🥇', '#F59E0B');
