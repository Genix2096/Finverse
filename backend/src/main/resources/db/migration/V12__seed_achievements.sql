-- FinVerse Phase 6: Seed Achievements
-- Migration: V12__seed_achievements.sql

INSERT INTO achievements (id, code, name, description, icon, xp_reward) VALUES
    -- Lesson achievements
    ('c0000000-0000-0000-0000-000000000001', 'COMPLETE_FIRST_LESSON',       'First Lesson Completed',       'You read and completed your first lesson on FinVerse.',                        '📖', 25),
    ('c0000000-0000-0000-0000-000000000002', 'COMPLETE_5_LESSONS',          'Read 5 Lessons',               'Completed 5 lessons — a strong start to your financial journey.',              '📚', 50),
    ('c0000000-0000-0000-0000-000000000003', 'COMPLETE_10_LESSONS',         'Read 10 Lessons',              'Completed 10 lessons — you are committed to learning.',                        '🎯', 100),
    ('c0000000-0000-0000-0000-000000000004', 'COMPLETE_25_LESSONS',         'Read 25 Lessons',              'Completed 25 lessons — remarkable dedication!',                                '🎓', 250),
    ('c0000000-0000-0000-0000-000000000005', 'COMPLETE_ALL_BEGINNER',       'Beginner Graduate',            'Completed all beginner-level lessons on the platform.',                        '🌱', 200),
    ('c0000000-0000-0000-0000-000000000006', 'COMPLETE_ALL_INTERMEDIATE',   'Intermediate Graduate',        'Completed all intermediate-level lessons — you are halfway to mastery.',       '🌿', 500),
    ('c0000000-0000-0000-0000-000000000007', 'COMPLETE_ALL_LESSONS',        'All Lessons Complete',         'Finished every lesson on FinVerse — the ultimate achievement!',                '🏆', 1000),

    -- Quiz achievements
    ('c0000000-0000-0000-0000-000000000008', 'COMPLETE_FIRST_QUIZ',         'First Quiz Complete',          'Completed your first quiz and tested your financial knowledge.',                '🎯', 25),
    ('c0000000-0000-0000-0000-000000000009', 'PASS_FIRST_QUIZ',             'First Quiz Passed',            'Passed your first quiz with at least 60% — well done!',                       '✅', 50),
    ('c0000000-0000-0000-0000-000000000010', 'PERFECT_SCORE_FIRST',         'First Perfect Score',          'Got 100% on a quiz for the first time — flawless performance!',                '💯', 100),
    ('c0000000-0000-0000-0000-000000000011', 'COMPLETE_10_QUIZZES',         '10 Quizzes Completed',         'Completed 10 quizzes — you are serious about testing your knowledge.',         '🧠', 150),
    ('c0000000-0000-0000-0000-000000000012', 'PASS_10_QUIZZES',             '10 Quizzes Passed',            'Passed 10 quizzes — consistently excellent performance.',                      '🌟', 200),
    ('c0000000-0000-0000-0000-000000000013', 'PERFECT_SCORE_5',             '5 Perfect Scores',             'Achieved 100% on 5 different quizzes — truly exceptional.',                    '⭐', 300),

    -- Streak achievements
    ('c0000000-0000-0000-0000-000000000014', 'STREAK_3_DAYS',               '3-Day Streak',                 'Learned for 3 consecutive days — habit is forming!',                          '🔥', 30),
    ('c0000000-0000-0000-0000-000000000015', 'STREAK_7_DAYS',               '7-Day Streak',                 'Learned for 7 consecutive days — one full week of growth!',                   '💪', 75),
    ('c0000000-0000-0000-0000-000000000016', 'STREAK_14_DAYS',              '14-Day Streak',                'Maintained a 14-day learning streak — you are consistent.',                    '⚡', 150),
    ('c0000000-0000-0000-0000-000000000017', 'STREAK_30_DAYS',              '30-Day Streak',                'Learned every day for 30 days — extraordinary discipline!',                    '🌙', 500),

    -- Learning path achievements
    ('c0000000-0000-0000-0000-000000000018', 'COMPLETE_PERSONAL_FINANCE_PATH', 'Personal Finance Path Done', 'Completed the Personal Finance Fundamentals learning path.',                  '💰', 300),
    ('c0000000-0000-0000-0000-000000000019', 'COMPLETE_INVESTING_PATH',     'Investing Path Done',          'Completed the Investing for Beginners learning path.',                         '📈', 400),
    ('c0000000-0000-0000-0000-000000000020', 'COMPLETE_ANY_PATH',           'Path Completed',               'Completed your first learning path end-to-end.',                               '🗺️', 200),

    -- XP & Level achievements
    ('c0000000-0000-0000-0000-000000000021', 'REACH_LEVEL_5',               'Reached Level 5',              'Levelled up to Level 5 — you are no longer a beginner!',                      '🏅', 0),
    ('c0000000-0000-0000-0000-000000000022', 'REACH_LEVEL_10',              'Reached Level 10',             'Levelled up to Level 10 — impressive financial education!',                   '🥈', 0),
    ('c0000000-0000-0000-0000-000000000023', 'EARN_1000_XP',                'Earn 1,000 XP',                'Accumulated 1,000 XP points — your knowledge is growing.',                    '💎', 0),
    ('c0000000-0000-0000-0000-000000000024', 'EARN_5000_XP',                'Earn 5,000 XP',                'Accumulated 5,000 XP — a true dedication to financial mastery.',               '🚀', 0),

    -- Domain achievements
    ('c0000000-0000-0000-0000-000000000025', 'MASTER_BUDGETING',            'Budgeting Mastered',           'Completed all budgeting lessons and quizzes.',                                 '📊', 150),
    ('c0000000-0000-0000-0000-000000000026', 'MASTER_INVESTING',            'Investing Mastered',           'Completed all investing lessons and quizzes.',                                 '📈', 200),
    ('c0000000-0000-0000-0000-000000000027', 'MASTER_TAXATION',             'Taxation Mastered',            'Completed all taxation lessons and quizzes.',                                  '📋', 200);
