-- FinVerse Phase 5: Seed Learning Paths & Roadmap Nodes
-- Migration: V9__seed_learning_paths.sql

-- ── 1. Insert Learning Paths ───────────────────────────────────────

INSERT INTO learning_paths (id, title, slug, description, icon, color, published) VALUES
    ('a1000000-0000-0000-0000-000000000001', 'Personal Finance Fundamentals',  'personal-finance-fundamentals',  'Master the essentials of money management — budgeting, saving, banking, and building your financial foundation.',           'Wallet',       '#FF6B35', true),
    ('a1000000-0000-0000-0000-000000000002', 'Investing for Beginners',         'investing-for-beginners',         'Go from zero to your first investment. Understand stocks, mutual funds, ETFs, and the power of compounding.',               'TrendingUp',   '#22C55E', true),
    ('a1000000-0000-0000-0000-000000000003', 'Stock Market Mastery',            'stock-market-mastery',            'Deep-dive into stock analysis, portfolio construction, and avoiding the behavioral traps that ruin returns.',              'BarChart3',    '#8B5CF6', true),
    ('a1000000-0000-0000-0000-000000000004', 'Mutual Fund Investor',            'mutual-fund-investor',            'Everything you need to choose, track, and optimise mutual funds — from SIPs to ELSS to debt funds.',                     'PieChart',     '#EC4899', true),
    ('a1000000-0000-0000-0000-000000000005', 'Retirement Planning',             'retirement-planning',             'Build your retirement corpus early and confidently with EPF, NPS, and long-term investment strategies.',                  'Sunset',       '#A855F7', true),
    ('a1000000-0000-0000-0000-000000000006', 'Tax Planning',                    'tax-planning',                    'Navigate Indian tax laws, save with deductions, and file your ITR without fear or confusion.',                          'FileText',     '#F97316', true),
    ('a1000000-0000-0000-0000-000000000007', 'Insurance Essentials',            'insurance-essentials',            'Protect yourself and your family with life, health, motor, and home insurance — and avoid the traps.',                  'Shield',       '#0EA5E9', true);

-- ── 2. Personal Finance Fundamentals ──────────────────────────────
-- Slug order: introduction -> budgeting -> saving -> emergency-fund -> banking -> net-worth -> financial-goals -> psychology

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'introduction-to-personal-finance'),           1,  'Money Basics',               'Start your journey with the core pillars of personal finance.',                8,   true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'how-to-build-a-budget-that-works'),            2,  'Budgeting',                  'Build a budget that fits your life and actually sticks.',                       10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'the-art-of-saving-strategies'),                3,  'Smart Saving',               'Saving strategies that compound your wealth over time.',                        9,   true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'building-your-emergency-fund'),                 4,  'Emergency Fund',             'Build the safety net that protects everything else.',                           8,   true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'understanding-bank-accounts-interest-rates'),   5,  'Banking',                    'Master bank accounts, interest rates, and digital payment tools.',              10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'expense-tracking-foundation-of-budgeting'),     6,  'Expense Tracking',           'Track every rupee to find hidden leaks in your budget.',                        8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'net-worth-your-financial-story'),               7,  'Net Worth',                  'Calculate and grow your net worth — your true financial report card.',          9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'financial-goals-targets-you-will-hit'),         8,  'Financial Goals',            'Set goals that motivate and a roadmap that achieves them.',                     8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'psychology-of-money-bad-financial-decisions'),  9,  'Money Psychology',           'Understand the mental biases that sabotage your financial decisions.',           10,  false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'upi-neft-rtgs-imps-which-to-use'),              10, 'Digital Payments',           'Master UPI, NEFT, RTGS, and IMPS — choose the right tool every time.',         8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'how-to-build-and-protect-cibil-score'),         11, 'Credit Score',               'Build an excellent CIBIL score and keep it there.',                             9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000001', (SELECT id FROM lessons WHERE slug = 'credit-cards-rewards-without-debt'),            12, 'Credit Cards',               'Use credit cards strategically — earn rewards without falling into debt.',      9,   false);

-- ── 3. Investing for Beginners ─────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'beginners-complete-guide-to-investing'),        1,  'Investing Basics',           'The complete beginner guide — from zero to your first investment.',             12,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'power-of-compounding-indias-most-underused-wealth-tool'), 2, 'Power of Compounding', 'India''s most underused wealth tool — make time work for you.',              10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns'),        3,  'Mutual Funds',               'Understand mutual funds, SIPs, and how to pick the right one.',                10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'getting-started-with-stock-market-investing'),  4,  'Stock Market',               'Get started in the stock market with confidence.',                              12,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'etfs-the-smart-investors-best-friend'),         5,  'ETFs',                       'Low-cost, diversified ETFs — the smart investor''s best friend.',              10,  false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'bonds-the-safe-harbor-of-your-portfolio'),      6,  'Bonds',                      'Fixed-income instruments that balance your portfolio.',                         9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'fixed-deposits-vs-recurring-deposits'),         7,  'FDs & RDs',                  'When to use fixed deposits and recurring deposits in your strategy.',           9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'liquid-funds-smarter-emergency-fund'),          8,  'Liquid Funds',               'A smarter way to park your emergency fund.',                                    8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000002', (SELECT id FROM lessons WHERE slug = 'diversification-portfolio-construction-india'), 9,  'Diversification',            'Build a balanced, diversified portfolio for long-term growth.',                 10,  false);

-- ── 4. Stock Market Mastery ────────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'getting-started-with-stock-market-investing'),  1,  'Stock Market Intro',         'How the stock market works and how to get started.',                            12,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'fundamental-analysis-read-company-financial-health'), 2, 'Fundamental Analysis', 'Read balance sheets, P&L, and cash flows to value companies.',                  15,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'diversification-portfolio-construction-india'), 3,  'Portfolio Construction',     'Build a diversified Indian portfolio that survives market cycles.',              10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'behavioral-traps-stock-investing'),             4,  'Behavioral Traps',           'Overcome the mental biases that destroy stock market returns.',                  10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'nifty-50-index-investing-simplest-strategy'),   5,  'Index Investing',            'Why Nifty 50 index funds beat most actively managed funds.',                    9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000003', (SELECT id FROM lessons WHERE slug = 'sectoral-thematic-etfs-high-risk-high-reward'), 6,  'Sectoral ETFs',              'Sectoral and thematic ETFs — high risk, potentially high reward.',              9,   false);

-- ── 5. Mutual Fund Investor ────────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns'),        1,  'Mutual Funds 101',           'Everything you need to know about mutual funds and SIPs.',                      10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'mutual-fund-nav-aum-expense-ratios'),           2,  'NAV, AUM & Fees',            'Decode NAV, AUM, expense ratios, and exit loads.',                              10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'elss-funds-tax-saving-wealth-building'),        3,  'ELSS Funds',                 'Tax-saving mutual funds that also build long-term wealth.',                     10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'debt-mutual-funds-complete-guide'),             4,  'Debt Mutual Funds',          'How debt mutual funds work and when to use them.',                              10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'liquid-funds-smarter-emergency-fund'),          5,  'Liquid Funds',               'Park your emergency corpus smarter with liquid funds.',                         8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000004', (SELECT id FROM lessons WHERE slug = 'gold-etfs-sovereign-gold-bonds'),               6,  'Gold ETFs & SGBs',           'Digital gold via ETFs and Sovereign Gold Bonds — the right way.',              10,  false);

-- ── 6. Retirement Planning ─────────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'why-start-retirement-planning-in-20s'),         1,  'Start Early',                'Why starting retirement planning in your 20s changes everything.',               10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'power-of-compounding-indias-most-underused-wealth-tool'), 2, 'Compounding Magic', 'How compounding builds a retirement corpus you never thought possible.',         10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'beginners-complete-guide-to-investing'),        3,  'Invest to Retire',           'The fundamentals of investing every retirement planner must know.',             12,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns'),        4,  'SIP for Retirement',         'Using SIPs in equity mutual funds to build your retirement corpus.',            10,  false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'elss-funds-tax-saving-wealth-building'),        5,  'ELSS Tax Saving',            'Build wealth while saving tax under Section 80C with ELSS.',                   10,  false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'bonds-the-safe-harbor-of-your-portfolio'),      6,  'Safe Bonds',                 'The role of bonds and fixed-income in a retirement portfolio.',                 9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'building-your-emergency-fund'),                 7,  'Emergency Buffer',           'Why a solid emergency fund is the foundation of any retirement plan.',          8,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000005', (SELECT id FROM lessons WHERE slug = 'capital-gains-tax-india-stocks-mutual-funds-property'), 8, 'Tax on Returns', 'Understand capital gains tax on your retirement investments.',                   10,  false);

-- ── 7. Tax Planning ────────────────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000006', (SELECT id FROM lessons WHERE slug = 'income-tax-basics-understand-before-you-file'), 1, 'Income Tax Basics',          'Understand India''s income tax slabs, deductions, and exemptions.',             10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000006', (SELECT id FROM lessons WHERE slug = 'how-to-file-itr-step-by-step-guide'),           2,  'File Your ITR',              'Step-by-step guide to filing your ITR correctly and on time.',                  12,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000006', (SELECT id FROM lessons WHERE slug = 'elss-funds-tax-saving-wealth-building'),        3,  'ELSS — Save Tax & Grow',    'Beat tax legally with ELSS funds while building long-term wealth.',            10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000006', (SELECT id FROM lessons WHERE slug = 'capital-gains-tax-india-stocks-mutual-funds-property'), 4, 'Capital Gains Tax', 'How STCG and LTCG apply to stocks, mutual funds, and property.',                10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000006', (SELECT id FROM lessons WHERE slug = 'gst-explained-how-it-affects-you'),             5,  'GST Demystified',            'How GST affects your daily spending and business income.',                      9,   false);

-- ── 8. Insurance Essentials ────────────────────────────────────────

INSERT INTO roadmap_nodes (id, learning_path_id, lesson_id, display_order, node_title, node_description, estimated_completion_time, required) VALUES
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000007', (SELECT id FROM lessons WHERE slug = 'life-insurance-how-much-cover-you-need'),       1,  'Life Insurance',             'How much life cover you really need and how to get it cheap.',                  10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000007', (SELECT id FROM lessons WHERE slug = 'health-insurance-choose-right-plan-india'),     2,  'Health Insurance',           'Choose the right health plan for you and your family in India.',                10,  true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000007', (SELECT id FROM lessons WHERE slug = 'why-ulips-are-bad-deal-what-to-buy-instead'),   3,  'Avoid ULIPs',                'Why ULIPs are a bad deal and what you should buy instead.',                     9,   true),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000007', (SELECT id FROM lessons WHERE slug = 'motor-home-insurance-protection-indians-skip'), 4,  'Motor & Home Insurance',     'The insurance most Indians skip — motor, home, and assets.',                   9,   false),
    (gen_random_uuid(), 'a1000000-0000-0000-0000-000000000007', (SELECT id FROM lessons WHERE slug = 'building-your-emergency-fund'),                 5,  'Emergency Fund First',       'Your insurance backup plan — an emergency fund before all else.',               8,   false);

-- ── 9. Seed Lesson Prerequisites ──────────────────────────────────
-- Personal Finance Fundamentals chain: each lesson requires the previous

INSERT INTO lesson_prerequisites (id, lesson_id, required_lesson_id) VALUES
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'how-to-build-a-budget-that-works'),
     (SELECT id FROM lessons WHERE slug = 'introduction-to-personal-finance')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'the-art-of-saving-strategies'),
     (SELECT id FROM lessons WHERE slug = 'how-to-build-a-budget-that-works')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'building-your-emergency-fund'),
     (SELECT id FROM lessons WHERE slug = 'the-art-of-saving-strategies')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'understanding-bank-accounts-interest-rates'),
     (SELECT id FROM lessons WHERE slug = 'building-your-emergency-fund')),
    -- Investing chain
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'power-of-compounding-indias-most-underused-wealth-tool'),
     (SELECT id FROM lessons WHERE slug = 'beginners-complete-guide-to-investing')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns'),
     (SELECT id FROM lessons WHERE slug = 'power-of-compounding-indias-most-underused-wealth-tool')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'getting-started-with-stock-market-investing'),
     (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns')),
    -- Stock Mastery chain
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'fundamental-analysis-read-company-financial-health'),
     (SELECT id FROM lessons WHERE slug = 'getting-started-with-stock-market-investing')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'diversification-portfolio-construction-india'),
     (SELECT id FROM lessons WHERE slug = 'fundamental-analysis-read-company-financial-health')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'behavioral-traps-stock-investing'),
     (SELECT id FROM lessons WHERE slug = 'diversification-portfolio-construction-india')),
    -- Mutual Fund chain
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'mutual-fund-nav-aum-expense-ratios'),
     (SELECT id FROM lessons WHERE slug = 'mutual-funds-explained-sip-to-returns')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'elss-funds-tax-saving-wealth-building'),
     (SELECT id FROM lessons WHERE slug = 'mutual-fund-nav-aum-expense-ratios')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'debt-mutual-funds-complete-guide'),
     (SELECT id FROM lessons WHERE slug = 'elss-funds-tax-saving-wealth-building')),
    -- Tax chain
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'how-to-file-itr-step-by-step-guide'),
     (SELECT id FROM lessons WHERE slug = 'income-tax-basics-understand-before-you-file')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'capital-gains-tax-india-stocks-mutual-funds-property'),
     (SELECT id FROM lessons WHERE slug = 'how-to-file-itr-step-by-step-guide')),
    -- Insurance chain
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'health-insurance-choose-right-plan-india'),
     (SELECT id FROM lessons WHERE slug = 'life-insurance-how-much-cover-you-need')),
    (gen_random_uuid(),
     (SELECT id FROM lessons WHERE slug = 'why-ulips-are-bad-deal-what-to-buy-instead'),
     (SELECT id FROM lessons WHERE slug = 'health-insurance-choose-right-plan-india'));
