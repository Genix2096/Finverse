-- FinVerse Phase 6: Seed Quiz Questions Part 1
-- Migration: V13__seed_quiz_questions_part1.sql
-- Covers lessons 1–21 (~105 questions, 5 per lesson)
-- Each question block: INSERT question, then INSERT 4 options (exactly 1 correct)

-- ═══════════════════════════════════════════════════════════════
-- LESSON 1: introduction-to-personal-finance
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='introduction-to-personal-finance'),
    'Which of the following is NOT one of the five pillars of personal finance?',
    'The five pillars are: Income, Spending, Saving, Investing, and Protection. Borrowing is a financial activity but not a pillar.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Income', 'Spending', 'Borrowing', 'Investing']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='introduction-to-personal-finance'),
    'What percentage of take-home income is the classic minimum savings target?',
    'The widely-recommended rule is to save at least 20% of your take-home income before spending on discretionary items.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['10%', '15%', '20%', '30%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='introduction-to-personal-finance'),
    'What does "Pay Yourself First" mean in personal finance?',
    'Pay Yourself First means automating savings before you have a chance to spend the money — treating your savings like a non-negotiable bill.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Pay your bills before buying luxuries','Automate savings before spending','Invest in yourself by buying courses','Pay off loans first each month']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='introduction-to-personal-finance'),
    'Why do savings in a regular savings account lose real value over time?',
    'Inflation erodes purchasing power. If inflation is 6% and your savings account gives 3.5%, your money loses real value at approximately 2.5% per year.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Banks charge hidden fees','The government taxes savings','Inflation reduces purchasing power','Savings accounts have withdrawal limits']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='introduction-to-personal-finance'),
    'What is the formula to calculate net worth?',
    'Net worth = Total Assets − Total Liabilities. Assets include cash, investments, property. Liabilities include loans and debts.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Income − Expenses','Savings − Investments','Assets − Liabilities','Revenue − Costs']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 2: how-to-build-a-budget-that-works
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-a-budget-that-works'),
    'In the 50/30/20 budgeting rule, what does the 30% represent?',
    'The 50/30/20 rule allocates 50% to needs, 30% to wants (discretionary spending), and 20% to savings and debt repayment.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Savings','Needs','Wants','Investments']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-a-budget-that-works'),
    'Which type of expense remains constant every month regardless of usage?',
    'Fixed expenses (rent, EMI, insurance premiums) do not change month to month. Variable expenses fluctuate based on usage or choice.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Variable expense','Discretionary expense','Fixed expense','Impulse expense']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-a-budget-that-works'),
    'What is a "sinking fund"?',
    'A sinking fund is a dedicated savings pool for a specific future expense (e.g., holiday, phone upgrade), preventing it from disrupting your regular budget.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Emergency fund for job loss','Money set aside for a specific planned expense','Fund that shrinks over time due to inflation','Savings locked in an FD']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-a-budget-that-works'),
    'What is the main advantage of zero-based budgeting?',
    'Zero-based budgeting gives every rupee a job — income minus all assigned categories equals zero — ensuring conscious spending decisions on all money.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['You spend nothing','Every rupee is assigned a purpose','You never exceed your income','It works only for high earners']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-a-budget-that-works'),
    'Which of the following is a NEED, not a WANT?',
    'Needs are essential for survival and basic functioning — rent, groceries, utilities, EMIs. Streaming services, dining out, and vacations are wants.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Netflix subscription','Dining out every weekend','Rent for your home','Annual vacation']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 3: the-art-of-saving-strategies
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='the-art-of-saving-strategies'),
    'What is the primary benefit of automating your savings?',
    'Automation removes the temptation to spend money before saving it. By setting up auto-debit on payday, savings happen before you can decide otherwise.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['You earn higher interest','You save more than you plan','You remove the temptation to spend before saving','Banks offer discounts for auto-savings']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='the-art-of-saving-strategies'),
    'Which savings strategy involves increasing your savings rate by 1% every 6 months?',
    'The "Save More Tomorrow" strategy gradually increases savings in small increments tied to income growth, making the increase psychologically easier.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Zero-based savings','The 52-week challenge','Save More Tomorrow','The avalanche method']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='the-art-of-saving-strategies'),
    'If you save ₹1,000 in week 1 and increase by ₹1,000 each week for 52 weeks, how much will you save in week 52?',
    'In the 52-week challenge, week 52 contributes ₹52,000. Total savings = ₹1,000 + ₹2,000 + ... + ₹52,000 = ₹1,378,000.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹50,000','₹52,000','₹1,000','₹26,000']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='the-art-of-saving-strategies'),
    'What does "lifestyle inflation" mean and why is it dangerous?',
    'Lifestyle inflation is increasing spending as income rises, keeping savings rates flat. Dangerous because it means higher income never translates to more savings.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Rising prices due to inflation','Spending more as income rises, reducing savings','Investing in lifestyle businesses','Tracking all living expenses']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='the-art-of-saving-strategies'),
    'Which account is best suited for short-term savings goals (under 1 year)?',
    'High-yield savings accounts or liquid mutual funds are ideal for short-term goals — they offer better returns than regular savings accounts with easy liquidity.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['PPF account','ELSS mutual fund','High-yield savings account or liquid fund','Fixed deposit locked for 5 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 4: building-your-emergency-fund
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='building-your-emergency-fund'),
    'What is the recommended size of an emergency fund?',
    '3–6 months of essential monthly expenses is the standard recommendation. People with variable income or dependents should target 6–12 months.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['1 month of salary','3–6 months of essential expenses','12 months of total income','₹1 lakh regardless of income']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='building-your-emergency-fund'),
    'Where should you ideally keep your emergency fund?',
    'Emergency funds should be liquid and easily accessible — savings accounts or liquid mutual funds are ideal. Stock market investments are too volatile.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Equity mutual funds for higher returns','Fixed deposits locked for 5 years','Liquid savings account or liquid mutual fund','Real estate for appreciation']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='building-your-emergency-fund'),
    'Which of the following is a legitimate reason to use your emergency fund?',
    'Emergency funds cover genuine unexpected essential expenses — job loss, medical emergencies, urgent repairs. Vacations and new phones are not emergencies.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Booking a vacation you planned','Buying the latest smartphone','Sudden medical expense not covered by insurance','Investing in a hot stock tip']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='building-your-emergency-fund'),
    'What should you do after using money from your emergency fund?',
    'After using the emergency fund, you should rebuild it as a priority — treat it like any other financial goal and replenish it before resuming other investments.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Leave it depleted and invest elsewhere','Immediately rebuild it as a top priority','Take a personal loan to refill it','Close the account and start over']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='building-your-emergency-fund'),
    'Why is a liquid mutual fund often better than a savings account for an emergency fund?',
    'Liquid mutual funds typically offer 5–7% returns vs. 3–4% for savings accounts, while maintaining near-instant liquidity (T+1 redemption for up to ₹50,000).',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are insured by DICGC up to ₹5 lakh','They offer higher returns with comparable liquidity','They have zero risk of losing principal','They cannot be used for emergencies']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 5: understanding-bank-accounts-interest-rates
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='understanding-bank-accounts-interest-rates'),
    'What is the typical interest rate on a regular savings account in India?',
    'Most major Indian banks offer 2.5%–4% p.a. on savings accounts. Small finance banks sometimes offer up to 7%, but carry slightly higher risk.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['0.5%–1%','2.5%–4%','8%–10%','12%–15%']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='understanding-bank-accounts-interest-rates'),
    'Up to what amount are bank deposits insured by DICGC in India?',
    'The Deposit Insurance and Credit Guarantee Corporation (DICGC) insures bank deposits up to ₹5 lakh per depositor per bank.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹1 lakh','₹2 lakh','₹5 lakh','₹10 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='understanding-bank-accounts-interest-rates'),
    'What type of account is best for daily transactions and bill payments?',
    'Current accounts or savings accounts are used for daily transactions. Current accounts have no interest but unlimited transactions — ideal for businesses.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Fixed Deposit','Recurring Deposit','Savings or Current Account','Demat Account']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='understanding-bank-accounts-interest-rates'),
    'What is the difference between simple interest and compound interest?',
    'Simple interest is calculated only on the principal. Compound interest is calculated on principal + previously earned interest, making your money grow faster.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are the same thing','Simple interest grows faster','Compound interest earns interest on interest','Simple interest is only for loans']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='understanding-bank-accounts-interest-rates'),
    'A fixed deposit paying 7% p.a. for 2 years — what happens to the interest earned?',
    'In cumulative FDs, interest is compounded quarterly and paid at maturity. In non-cumulative FDs, interest is paid monthly/quarterly. The principal stays locked.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Credited to savings account monthly','Added to principal and compounded (cumulative FD)','Paid as a lump sum on day 1','Kept by the bank as service fee']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 6: getting-started-with-stock-market-investing
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='getting-started-with-stock-market-investing'),
    'What is a stock (share)?',
    'A stock represents fractional ownership in a company. When you buy shares, you become a partial owner and are entitled to dividends and capital appreciation.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A loan given to a company','Partial ownership in a company','A guaranteed investment from the government','A type of bank account']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='getting-started-with-stock-market-investing'),
    'What does a Demat account do?',
    'A Demat (dematerialised) account holds your shares in electronic form, replacing physical share certificates. You need both a Demat and a trading account to buy/sell stocks.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Stores your cash for stock purchases','Holds your shares in electronic form','Calculates your tax on gains','Provides insurance for your stocks']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='getting-started-with-stock-market-investing'),
    'What is the BSE Sensex?',
    'The BSE Sensex (Sensitive Index) is a benchmark index of the 30 largest and most actively traded companies on the Bombay Stock Exchange.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A government bond scheme','An index of the top 30 companies on BSE','A mutual fund for beginners','An insurance product for stock investors']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='getting-started-with-stock-market-investing'),
    'What is a "bull market"?',
    'A bull market is a period of rising stock prices (typically 20%+ gains). A bear market is the opposite — prices falling 20% or more from recent highs.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A market where only large stocks can be traded','A period of falling stock prices','A period of generally rising stock prices','A market open 24 hours']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='getting-started-with-stock-market-investing'),
    'What does P/E ratio measure?',
    'Price-to-Earnings ratio = Stock Price / Earnings Per Share. It tells you how much investors are willing to pay for ₹1 of a company''s earnings.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Profit to expenses','Price to earnings — how much you pay per rupee of profit','Performance to effort ratio','Portfolio to equity ratio']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 7: mutual-funds-explained-sip-to-returns
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-funds-explained-sip-to-returns'),
    'What is a mutual fund?',
    'A mutual fund pools money from many investors and invests it in a diversified portfolio of securities (stocks, bonds, etc.) managed by a professional fund manager.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A type of bank fixed deposit','A pooled investment vehicle managed by professionals','A government savings scheme','An insurance product']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-funds-explained-sip-to-returns'),
    'What does NAV stand for in mutual funds?',
    'NAV = Net Asset Value — the per-unit price of a mutual fund. It is calculated daily as (Total assets − liabilities) / Total units outstanding.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Net Annual Value','Net Asset Value','Normal Allocation Volume','New Account Value']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-funds-explained-sip-to-returns'),
    'How does a Systematic Investment Plan (SIP) reduce investment risk?',
    'SIP uses rupee-cost averaging — you buy more units when prices are low and fewer when prices are high. Over time, this averages out your purchase cost.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['It locks in a fixed return each month','It uses rupee-cost averaging to reduce timing risk','It guarantees no loss of principal','It invests only in government securities']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-funds-explained-sip-to-returns'),
    'What is an expense ratio in a mutual fund?',
    'Expense ratio is the annual fee a fund charges as a percentage of AUM. A 1% expense ratio on ₹1 lakh = ₹1,000/year. Lower is better for investors.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The ratio of gains to expenses','Annual fee charged as % of fund assets','Percentage of income taxed on fund gains','Ratio of equity to debt in the fund']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-funds-explained-sip-to-returns'),
    'What is the minimum KYC requirement before investing in mutual funds in India?',
    'SEBI mandates KYC (Know Your Customer) compliance — PAN card, Aadhaar, and address proof — before investing. This is a one-time process across all AMCs.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only an Aadhaar card','PAN card, Aadhaar, and address proof (one-time KYC)','A minimum investment of ₹10,000','A registered broker account only']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 8: etfs-the-smart-investors-best-friend
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='etfs-the-smart-investors-best-friend'),
    'What is the main difference between an ETF and a regular mutual fund?',
    'ETFs trade on stock exchanges like shares throughout the day at market prices. Regular open-ended mutual funds are bought/sold at end-of-day NAV only.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ETFs have higher expense ratios','ETFs trade on stock exchanges throughout the day','ETFs only invest in government bonds','ETFs require a minimum ₹1 lakh investment']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='etfs-the-smart-investors-best-friend'),
    'What does a Nifty 50 ETF track?',
    'A Nifty 50 ETF tracks the Nifty 50 index — India''s top 50 companies by market capitalisation. It gives you diversified exposure to India''s largest companies.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The top 50 bonds in India','The performance of the top 50 Indian companies by market cap','50 international stocks','India''s top 50 mutual funds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='etfs-the-smart-investors-best-friend'),
    'Why are ETFs generally considered more tax-efficient than actively managed funds?',
    'ETFs typically have lower portfolio turnover (buying/selling) than active funds, generating fewer capital gains distributions — reducing taxable events.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The government exempts ETFs from all taxes','Lower turnover means fewer taxable capital gains events','ETF profits are taxed at 0%','ETFs only hold tax-free bonds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='etfs-the-smart-investors-best-friend'),
    'What is a "tracking error" in the context of ETFs?',
    'Tracking error measures how closely an ETF follows its benchmark index. A lower tracking error means the ETF is doing a better job replicating the index.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Errors in buying and selling the wrong stocks','The difference between ETF returns and its benchmark index returns','The transaction fee charged by the exchange','The time delay in NAV calculation']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='etfs-the-smart-investors-best-friend'),
    'Which account do you need to invest in ETFs in India?',
    'ETFs trade on stock exchanges, so you need a Demat account + trading account (like a brokerage) plus a linked bank account. Unlike mutual funds, direct bank purchase is not possible.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only a bank savings account','A Demat + trading account with a broker','A PPF account','A direct mutual fund account with an AMC']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 9: bonds-the-safe-harbor-of-your-portfolio
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='bonds-the-safe-harbor-of-your-portfolio'),
    'What is a bond?',
    'A bond is a debt instrument where you lend money to an issuer (government or company) in exchange for regular interest payments (coupon) and return of principal at maturity.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Equity ownership in a company','A debt instrument where you lend money for regular interest','A type of mutual fund','A government insurance policy']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='bonds-the-safe-harbor-of-your-portfolio'),
    'What is the inverse relationship between bond prices and interest rates?',
    'When interest rates rise, new bonds offer higher yields, making existing lower-yield bonds less attractive — so their prices fall. This is a fundamental bond principle.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Rising rates increase bond prices','Falling rates decrease bond prices','Rising rates decrease bond prices','Interest rates do not affect bond prices']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='bonds-the-safe-harbor-of-your-portfolio'),
    'Which bond type is considered the safest in India?',
    'Government of India bonds (G-Secs / Sovereign bonds) are the safest because they are backed by the full faith and credit of the Indian government — zero default risk.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Corporate bonds from large companies','Government of India sovereign bonds','High-yield (junk) bonds','Foreign currency bonds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='bonds-the-safe-harbor-of-your-portfolio'),
    'What does a bond''s "coupon rate" represent?',
    'The coupon rate is the annual interest rate paid on a bond''s face value. A 7% coupon on a ₹1,000 bond pays ₹70/year to the bondholder.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The discount offered at purchase','The annual interest rate paid on the bond''s face value','The penalty for early exit','The bond''s credit rating']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='bonds-the-safe-harbor-of-your-portfolio'),
    'What is a Sovereign Gold Bond (SGB)?',
    'SGBs are government-issued bonds denominated in grams of gold. They pay 2.5% annual interest AND give returns linked to gold prices — better than physical gold.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A gold ETF traded on NSE','Government bond denominated in gold grams with 2.5% annual interest','Physical gold stored in RBI vaults','A mutual fund investing in gold mining companies']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 10: life-insurance-how-much-cover-you-need
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='life-insurance-how-much-cover-you-need'),
    'What is the primary purpose of life insurance?',
    'Life insurance provides financial protection for dependents (family) in case of the policyholder''s death. It replaces lost income and covers outstanding liabilities.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['To grow wealth over time','To provide financial protection for dependents upon death','To save on income tax only','To insure your property']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='life-insurance-how-much-cover-you-need'),
    'How much life cover is typically recommended using the income replacement rule?',
    'The standard thumb rule is 10–15 times your annual income as life cover. A person earning ₹10 lakh/year should ideally have ₹1–1.5 crore in cover.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['2–3 times annual income','5 times annual income','10–15 times annual income','Your total net worth']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='life-insurance-how-much-cover-you-need'),
    'Why is a term plan generally preferred over a ULIP for pure life cover?',
    'Term plans provide pure life cover at very low premiums. ULIPs mix insurance with investment, resulting in inadequate cover and poor investment returns due to high charges.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Term plans pay returns if you survive','Term plans are cheaper and provide higher cover for pure protection','ULIPs are banned by IRDAI','ULIPs give negative returns']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='life-insurance-how-much-cover-you-need'),
    'What does "sum assured" mean in a life insurance policy?',
    'Sum assured is the guaranteed amount the insurer will pay to the beneficiary upon the policyholder''s death. It is the coverage amount chosen at policy inception.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The total premium you pay over the policy term','The guaranteed death benefit paid to the nominee','The surrender value if you exit early','The bonus accrued over time']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='life-insurance-how-much-cover-you-need'),
    'At what life stage should you INCREASE your life insurance cover?',
    'Key trigger events for reviewing/increasing cover: marriage, having children, taking a home loan, significant income increase. These increase financial dependents and liabilities.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['After retirement','When children become financially independent','When you get married and have dependants','When you pay off all loans']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 11: income-tax-basics-understand-before-you-file
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='income-tax-basics-understand-before-you-file'),
    'In the new tax regime (FY 2024-25), income up to what amount is tax-free?',
    'Under the new tax regime, with the ₹25,000 rebate under Section 87A, individuals with total income up to ₹7 lakh pay zero tax.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹2.5 lakh','₹5 lakh','₹7 lakh','₹10 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='income-tax-basics-understand-before-you-file'),
    'What is TDS?',
    'TDS (Tax Deducted at Source) is tax deducted by the payer before crediting income to the recipient. For example, your employer deducts TDS from your salary before paying you.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Tax paid when you file your ITR','Tax Deducted at Source by the payer before payment','A special tax for high earners','Tax paid on fixed deposits only']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='income-tax-basics-understand-before-you-file'),
    'Section 80C allows deductions up to what maximum amount per year?',
    'Section 80C allows deductions up to ₹1.5 lakh per financial year for investments in PPF, ELSS, LIC premium, EPF, NSC, home loan principal repayment, etc.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹50,000','₹1 lakh','₹1.5 lakh','₹2 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='income-tax-basics-understand-before-you-file'),
    'What is the due date for filing ITR for salaried individuals (no audit required) in India?',
    'For salaried individuals with no audit requirement, the ITR filing deadline is 31 July of the assessment year (i.e., 31 July 2025 for FY 2024-25).',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['31 March of the same financial year','30 June of the assessment year','31 July of the assessment year','31 December of the assessment year']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='income-tax-basics-understand-before-you-file'),
    'What is the standard deduction available to salaried employees in India?',
    'Salaried employees get a flat ₹50,000 standard deduction from gross salary without needing to submit any bills or proofs. This is available in both old and new regimes.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹25,000','₹50,000','₹75,000','₹1 lakh']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 12: personal-loans-borrow-smart-not-blind
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='personal-loans-borrow-smart-not-blind'),
    'What is the typical interest rate range for personal loans in India?',
    'Personal loans in India typically carry interest rates of 10%–24% p.a. depending on the lender, credit score, and loan amount. They are unsecured, hence higher rates.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['3%–6%','7%–9%','10%–24%','25%–36%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='personal-loans-borrow-smart-not-blind'),
    'What is the Debt-to-Income (DTI) ratio and what is a healthy level?',
    'DTI = Total monthly EMIs / Monthly gross income. A DTI under 40% is generally considered manageable. Above 50% signals financial stress.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Total debt divided by total assets — healthy below 20%','Total monthly EMIs divided by monthly income — healthy below 40%','Annual loan amount divided by annual income','Loan interest divided by loan principal']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='personal-loans-borrow-smart-not-blind'),
    'For which of these is it advisable to take a personal loan?',
    'A medical emergency is a legitimate reason for a personal loan when you have no other options. Vacations, gadgets, and EMIs for eating out are poor reasons to borrow.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Buying the latest smartphone','An overseas vacation','A medical emergency with no other funding','Buying new furniture for aesthetic reasons']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='personal-loans-borrow-smart-not-blind'),
    'What does "prepayment penalty" mean in a loan?',
    'A prepayment penalty is a fee charged by lenders if you pay off your loan early. It compensates the lender for interest income they would have received.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Penalty for missing an EMI','Fee for paying off the loan earlier than agreed','Charge for changing the loan tenure','Tax on loan interest payments']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='personal-loans-borrow-smart-not-blind'),
    'Which strategy is most effective to reduce total interest paid on a loan?',
    'Making extra payments toward the principal reduces the outstanding balance faster, reducing total interest charged over the loan tenure significantly.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Pay only the minimum EMI each month','Make extra payments toward the principal','Pay only the interest component','Switch to a longer tenure to reduce EMI']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 13: how-to-build-and-protect-cibil-score
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-and-protect-cibil-score'),
    'What CIBIL score range is generally considered "good" for loan eligibility?',
    'CIBIL scores range from 300–900. A score of 750 or above is considered good and typically gets you the best interest rates and easy loan approvals.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['300–499','500–649','650–749','750–900']),
       unnest(ARRAY[false, false, false, true]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-and-protect-cibil-score'),
    'Which factor has the MOST impact on your CIBIL score?',
    'Payment history (on-time EMI and credit card payments) has the highest weightage (~35%) in credit score calculation. Even one missed payment can significantly lower your score.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Number of credit cards you own','Credit utilisation ratio','Payment history (timely EMI and bill payments)','Length of credit history']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-and-protect-cibil-score'),
    'What credit utilisation ratio is recommended to maintain a good credit score?',
    'Keeping credit utilisation below 30% (using less than 30% of your total credit limit) is recommended. Higher utilisation signals financial stress to lenders.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Below 30%','Between 50–70%','Exactly 50%','Above 80% to show activity']),
       unnest(ARRAY[true, false, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-and-protect-cibil-score'),
    'How does a "hard inquiry" affect your credit score?',
    'Each hard inquiry (when a lender checks your credit for a loan/card application) temporarily lowers your score by 5–10 points. Multiple inquiries in short time can signal financial stress.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['It has no effect','It improves your score temporarily','It slightly lowers your score temporarily','It permanently damages your score']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-build-and-protect-cibil-score'),
    'What is the fastest way to start building a credit history if you have none?',
    'A secured credit card (backed by an FD) is the most accessible way to start building credit with no prior history. The FD acts as collateral, making approval nearly guaranteed.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Take a large personal loan immediately','Apply for multiple credit cards at once','Get a secured credit card backed by a fixed deposit','Ask a friend to add you as primary cardholder']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 14: why-start-retirement-planning-in-20s
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-start-retirement-planning-in-20s'),
    'Why does starting retirement savings at 25 yield significantly more than starting at 35?',
    'Compounding is exponential — money invested at 25 has 10 extra years to compound. ₹1,000 at 12% for 35 years = ₹52,800 vs. ₹1,000 at 12% for 25 years = ₹17,000.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Tax rates are lower for younger people','Compounding exponentially grows money over longer periods','Banks offer better rates to young investors','Government subsidises early retirement savings']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-start-retirement-planning-in-20s'),
    'What does EPF stand for and who contributes to it?',
    'EPF = Employee Provident Fund. Both employee (12% of basic salary) and employer (12% of basic salary — 8.33% to EPS, 3.67% to EPF) contribute monthly.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Employee Pension Fund — only employee contributes','Employee Provident Fund — both employer and employee contribute','Enhanced Pension Formula — government contributes','Early Planning Fund — only employer contributes']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-start-retirement-planning-in-20s'),
    'What is the "25x rule" for retirement planning?',
    'The 25x rule states you need 25 times your annual expenses as your retirement corpus. Combined with the 4% safe withdrawal rate, this corpus theoretically lasts 30+ years.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Save 25% of income each month','You need 25 times your annual expenses as your retirement corpus','Retire at 25 if you save enough','Invest in 25 different assets']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-start-retirement-planning-in-20s'),
    'What is the National Pension System (NPS)?',
    'NPS is a government-regulated, voluntary retirement savings scheme available to all Indian citizens. It invests in a mix of equity, corporate bonds, and government securities.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A fixed deposit for retirees','A government insurance for old-age','A voluntary pension scheme investing in equity and bonds','A mutual fund scheme for government employees only']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-start-retirement-planning-in-20s'),
    'What additional tax deduction can you claim under Section 80CCD(1B) for NPS contributions?',
    'Section 80CCD(1B) allows an additional ₹50,000 deduction for NPS contributions over and above the ₹1.5 lakh limit under Section 80C — saving up to ₹15,600 in tax.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹25,000','₹50,000','₹1 lakh','₹1.5 lakh']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;
