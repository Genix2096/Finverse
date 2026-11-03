-- FinVerse Phase 3: Seed Categories
-- Migration: V3__seed_categories.sql

INSERT INTO categories (id, name, slug, description, icon, color, display_order) VALUES
    (gen_random_uuid(), 'Personal Finance',     'personal-finance',     'Manage money, build good habits, and take control of your financial life.',    'Wallet',       '#FF6B35', 1),
    (gen_random_uuid(), 'Budgeting',            'budgeting',            'Create budgets that actually work and stop living paycheck to paycheck.',        'PieChart',     '#F59E0B', 2),
    (gen_random_uuid(), 'Saving',               'saving',               'Build savings habits that last and grow your wealth over time.',                 'PiggyBank',    '#10B981', 3),
    (gen_random_uuid(), 'Banking',              'banking',              'Understand bank accounts, interest rates, and how the banking system works.',    'Building2',    '#3B82F6', 4),
    (gen_random_uuid(), 'Stocks',               'stocks',               'Learn how to invest in the stock market and build a winning portfolio.',         'TrendingUp',   '#8B5CF6', 5),
    (gen_random_uuid(), 'Mutual Funds',         'mutual-funds',         'Discover the power of mutual funds and SIPs for long-term wealth creation.',    'BarChart3',    '#EC4899', 6),
    (gen_random_uuid(), 'ETFs',                 'etfs',                 'Explore exchange-traded funds as a low-cost, diversified investment vehicle.',   'Activity',     '#14B8A6', 7),
    (gen_random_uuid(), 'Bonds',                'bonds',                'Understand fixed-income instruments and how bonds fit in your portfolio.',       'ShieldCheck',  '#6366F1', 8),
    (gen_random_uuid(), 'Insurance',            'insurance',            'Protect yourself and your family with the right life and health coverage.',      'Shield',       '#0EA5E9', 9),
    (gen_random_uuid(), 'Taxation',             'taxation',             'Navigate Indian tax laws, deductions, and file your ITR with confidence.',      'FileText',     '#F97316', 10),
    (gen_random_uuid(), 'Loans',                'loans',                'Understand personal loans, home loans, and how to borrow responsibly.',         'CreditCard',   '#84CC16', 11),
    (gen_random_uuid(), 'Credit Score',         'credit-score',         'Build and maintain an excellent credit score to unlock better financial deals.', 'Star',         '#EAB308', 12),
    (gen_random_uuid(), 'Retirement Planning',  'retirement-planning',  'Start planning early and build the retirement corpus of your dreams.',           'Sunset',       '#A855F7', 13),
    (gen_random_uuid(), 'Emergency Fund',       'emergency-fund',       'Build a financial safety net that protects you when life throws surprises.',     'Umbrella',     '#06B6D4', 14),
    (gen_random_uuid(), 'Investing Basics',     'investing-basics',     'The complete beginner guide to investing — from zero to your first investment.', 'BookOpen',     '#22C55E', 15);
