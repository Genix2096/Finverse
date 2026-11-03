-- FinVerse Phase 6: Seed Quiz Questions Part 2
-- Migration: V14__seed_quiz_questions_part2.sql
-- Covers remaining lessons (15–42): ~140 questions

-- ═══════════════════════════════════════════════════════════════
-- LESSON 15: beginners-complete-guide-to-investing
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='beginners-complete-guide-to-investing'),
    'What is the "Rule of 72" in investing?',
    'Divide 72 by your annual return rate to estimate years to double your money. At 12% returns, 72/12 = 6 years to double. A quick mental math tool.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Invest 72% of income each year','Divide 72 by annual return rate to find years to double money','Retire when your portfolio hits 72 lakhs','Keep 72% in equity and 28% in debt']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='beginners-complete-guide-to-investing'),
    'What is the risk-return tradeoff in investing?',
    'Higher potential returns always come with higher risk. Safe investments (FD, bonds) give lower returns. Risky investments (stocks) offer higher potential but also larger losses.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Risk and returns are unrelated','Higher risk generally means higher potential returns','Lower risk always means better returns','Only equity investments carry risk']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='beginners-complete-guide-to-investing'),
    'What is "asset allocation"?',
    'Asset allocation is distributing investments across different asset classes (equity, debt, gold, real estate) based on your risk tolerance, goals, and time horizon.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The total value of all your investments','Distributing investments across different asset classes','Allocating money only to stocks','How much your bank allocates to your FD']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='beginners-complete-guide-to-investing'),
    'What is the recommended equity allocation based on the "100 minus age" rule?',
    '"100 minus your age" gives your suggested equity percentage. A 30-year-old should hold 70% equity. As you age, reduce equity and increase safer assets.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Your age as a percentage','100 minus your age as equity %','Double your age in equity','Fixed 60% equity for everyone']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='beginners-complete-guide-to-investing'),
    'Which of the following is an example of a "passive" investment strategy?',
    'Passive investing tracks a market index (like Nifty 50) without trying to beat it. It involves lower costs and typically outperforms most active managers over the long term.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Picking individual stocks based on research','Investing in actively managed mutual funds','Buying a Nifty 50 index fund or ETF','Day trading based on technical charts']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 16: net-worth-your-financial-story
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='net-worth-your-financial-story'),
    'Which of the following is an ASSET in net worth calculation?',
    'Assets are things you own that have monetary value: cash, investments, property, EPF balance, gold. Loans, credit card balances, and mortgages are liabilities.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Credit card balance','Car loan outstanding','EPF balance and mutual fund investments','Unpaid electricity bill']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='net-worth-your-financial-story'),
    'How frequently should you review your net worth?',
    'Reviewing net worth quarterly or at minimum annually helps track financial progress, identify problems early, and stay motivated toward long-term goals.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only at retirement','Every 5 years','Quarterly or annually','Daily like a stock price']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='net-worth-your-financial-story'),
    'Rahul has ₹5L in savings, ₹3L in mutual funds, ₹10L home loan outstanding, and ₹2L personal loan. What is his net worth?',
    'Net worth = Assets − Liabilities = (₹5L + ₹3L) − (₹10L + ₹2L) = ₹8L − ₹12L = −₹4L. Negative net worth means liabilities exceed assets.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹8 lakh','₹4 lakh','−₹4 lakh','₹20 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='net-worth-your-financial-story'),
    'What is the fastest way to improve a negative net worth?',
    'Both reducing liabilities (paying off debt) and increasing assets (investing more) improve net worth. Focusing on high-interest debt first is typically most impactful.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only increase income','Only reduce liabilities (pay off debts)','Both increase assets AND reduce liabilities','Take more loans to invest']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='net-worth-your-financial-story'),
    'Should you include your primary residence as an asset in net worth?',
    'Yes, the current market value of your home is an asset. Subtract the outstanding mortgage to get the home equity portion of your net worth.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No — homes are liabilities','Yes — at current market value minus outstanding mortgage','Yes — at original purchase price','No — only investment assets count']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 17: financial-goals-targets-you-will-hit
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='financial-goals-targets-you-will-hit'),
    'What does SMART stand for in SMART goal-setting?',
    'SMART = Specific, Measurable, Achievable, Relevant, Time-bound. "Save ₹5 lakh for a car down payment in 2 years by saving ₹20,833/month" is a SMART goal.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Save More And Retire Tomorrow','Specific, Measurable, Achievable, Relevant, Time-bound','Simple, Meaningful, Aggressive, Realistic, Trackable','Savings, Maturity, Asset, Return, Tax']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='financial-goals-targets-you-will-hit'),
    'What is a "short-term financial goal"?',
    'Short-term goals are achievable within 1–3 years: emergency fund, vacation savings, gadget purchase. Medium-term: 3–7 years. Long-term: 7+ years (retirement, child education).',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Any goal costing under ₹10,000','A goal achievable within 1–3 years','Retirement savings','Buying a home in 15 years']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='financial-goals-targets-you-will-hit'),
    'When planning how much to save for a future goal, what must you account for?',
    'Future costs are higher than today due to inflation. A goal costing ₹10 lakh today will cost more in 10 years. Always inflation-adjust your target amount.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only the current cost of the goal','Inflation — future costs will be higher','Only your current income','The interest rate of your savings account']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='financial-goals-targets-you-will-hit'),
    'Why should you prioritise eliminating high-interest debt before investing?',
    'Paying 18% credit card interest while earning 12% returns means you lose 6% net. Eliminating high-interest debt first gives a guaranteed "return" equal to the interest rate.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Banks mandate debt clearance before investing','Debt interest is usually higher than investment returns','Tax laws prohibit investing with outstanding loans','Your credit score improves only after clearing all debt']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='financial-goals-targets-you-will-hit'),
    'Which investment vehicle is most appropriate for a goal 15+ years away?',
    'Long time horizons favour equity investments — short-term volatility is smoothed out and compounding maximises returns. FDs and bonds are better for shorter goals.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Bank fixed deposit','Savings account','Equity mutual fund or direct stocks','Post Office Monthly Income Scheme']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 18: psychology-of-money-bad-financial-decisions
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='psychology-of-money-bad-financial-decisions'),
    'What is "loss aversion" in behavioural finance?',
    'Loss aversion means the pain of losing money feels roughly twice as intense as the pleasure of gaining the same amount. This causes investors to sell at the wrong time.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Preferring investments with no loss history','Feeling losses more intensely than equivalent gains','Avoiding all risky investments','Only investing in "safe" government schemes']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='psychology-of-money-bad-financial-decisions'),
    'What is "herd mentality" in investing?',
    'Herd mentality is following the crowd — buying when everyone is buying, selling when everyone sells. This leads to buying at peaks and selling at bottoms.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Investing in cattle and livestock','Following the crowd without independent analysis','Only investing in large-cap stocks','Diversifying across many sectors']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='psychology-of-money-bad-financial-decisions'),
    'What is "confirmation bias" in investment decisions?',
    'Confirmation bias is seeking only information that supports your existing view and ignoring contradictory evidence. It leads to overconfidence and poor research.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Confirming your investment amount before buying','Only looking for information that supports your existing belief','Double-checking stock prices','Getting confirmation from your broker']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='psychology-of-money-bad-financial-decisions'),
    'What is the "sunk cost fallacy" in investing?',
    'Sunk cost fallacy = continuing to hold or invest in something because of money already spent/invested, rather than future prospects. "I''ve already lost ₹2L, I can''t sell now."',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Investing in value stocks that have sunk in price','Holding bad investments because of past money spent','The cost of sinking funds for emergencies','Buying stocks after they have fallen significantly']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='psychology-of-money-bad-financial-decisions'),
    'Which strategy best combats emotional investing decisions?',
    'Automating investments via SIP removes emotional decision-making. You invest the same amount regardless of market conditions, preventing panic selling and FOMO buying.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Watch market news daily','Automate investments via SIP to remove emotion from decisions','Consult astrology for market predictions','Buy only when markets feel right']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 19: expense-tracking-foundation-of-budgeting
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='expense-tracking-foundation-of-budgeting'),
    'What is the primary benefit of tracking expenses?',
    'Expense tracking reveals where money actually goes vs. where you think it goes. Most people are shocked to find significant spending on subscriptions, food, and impulse purchases.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['It increases your income','It reveals exactly where your money goes','It automatically reduces spending','It improves your credit score']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='expense-tracking-foundation-of-budgeting'),
    'What is a "subscription audit" and why is it useful?',
    'A subscription audit reviews all recurring charges (streaming, apps, gym, software) to identify and cancel unused subscriptions — often reveals ₹2,000–5,000 in monthly waste.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Reviewing your insurance policies annually','Auditing all recurring subscriptions to cancel unused ones','A government audit of your expenses','Tracking grocery subscription costs']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='expense-tracking-foundation-of-budgeting'),
    'What is the recommended method to track all expenses comprehensively?',
    'Going cashless (UPI, cards) automatically creates a digital record of every transaction. Combined with a budgeting app, this gives near-perfect expense visibility.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Use only cash to feel spending more acutely','Go cashless (UPI/cards) for automatic digital records','Write all expenses in a physical notebook','Ask your bank for a monthly statement only']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='expense-tracking-foundation-of-budgeting'),
    'What is "envelope budgeting" adapted for digital use?',
    'Digital envelope budgeting uses separate savings/spending accounts (like wallets) for different categories (groceries, entertainment, fuel). When the envelope is empty, spending stops.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Paying bills in cash envelopes only','Allocating funds to separate accounts/wallets by spending category','Saving receipts in physical envelopes','Using envelopes to store emergency cash']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='expense-tracking-foundation-of-budgeting'),
    'After tracking expenses for a month, you find you spend ₹8,000 on dining out. What is the most effective response?',
    'Analyse your dining patterns first, then set a realistic (not extreme) reduction target. Cutting from ₹8,000 to ₹4,000 is achievable; zero is unrealistic and leads to failure.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Immediately cut dining to zero','Ignore it since dining is a need','Analyse patterns and set a realistic reduction target','Increase income instead of cutting expenses']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 20: budget-variable-income-freelancers
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='budget-variable-income-freelancers'),
    'What is the "average income" budgeting method for freelancers?',
    'Average your last 6–12 months of income and budget based on that average. In high-income months, save the excess; in low-income months, draw from that buffer.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Budget only based on this month''s income','Use the average of last 6–12 months as your budget baseline','Set a fixed budget regardless of income','Never budget when income is variable']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='budget-variable-income-freelancers'),
    'Why should freelancers keep a larger emergency fund than salaried employees?',
    'Freelancers face income uncertainty — client delays, dry spells, project cancellations. A 6–12 month emergency fund vs. the 3–6 months for salaried employees provides crucial security.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Tax laws mandate it','Income is unpredictable — longer buffer needed for income gaps','Freelancers earn more so they can afford it','Banks offer better rates to freelancers']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='budget-variable-income-freelancers'),
    'What tax challenge is unique to freelancers in India?',
    'Freelancers must pay Advance Tax (quarterly instalments) since no TDS is deducted by clients for most freelance income. Failure attracts interest under Sections 234B and 234C.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They cannot claim 80C deductions','They must pay GST on all income','They must pay advance tax quarterly with no automatic TDS deduction','Freelance income is taxed at a higher rate']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='budget-variable-income-freelancers'),
    'What is the recommended percentage of freelance income to set aside for taxes?',
    'Setting aside 25–30% of income for taxes is prudent for freelancers in higher income brackets. This prevents scrambling during tax season and avoids advance tax shortfalls.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['5–10%','10–15%','25–30%','50%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='budget-variable-income-freelancers'),
    'What is the "profit-first" method for freelancers?',
    'Profit First reverses the normal equation. Instead of Revenue − Expenses = Profit, it uses Revenue − Profit = Expenses. You allocate profit first, then live on the remainder.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Investing in profitable stocks first','Allocating a fixed profit percentage before covering expenses','Only taking projects with highest profit margin','Saving profit at end of year after all expenses']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 21: anti-budget-simple-system-without-spreadsheets
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='anti-budget-simple-system-without-spreadsheets'),
    'What is the core principle of the "anti-budget" or "pay yourself first" system?',
    'The anti-budget: automate savings and investments first on payday, then spend the rest guilt-free. No tracking of individual expense categories needed.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Track every rupee in a spreadsheet','Automate savings/investments first, then spend the remainder freely','Spend freely and save whatever remains','Use only cash to control spending']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='anti-budget-simple-system-without-spreadsheets'),
    'Who is the anti-budget system best suited for?',
    'The anti-budget works best for people who find detailed tracking demotivating but are disciplined enough to automate savings. It simplifies personal finance without sacrificing results.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Only high-income earners','People who are bad at math','Those who want simplicity and hate tracking but can automate savings','People with variable income']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='anti-budget-simple-system-without-spreadsheets'),
    'In a "two-account system", what is the purpose of the second account?',
    'The two-account system uses Account 1 for fixed bills (rent, EMI, utilities) and Account 2 for variable spending. This separates obligations from discretionary spending automatically.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Emergency fund only','Investment account only','Separating fixed expenses from discretionary spending','Joint account with spouse']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='anti-budget-simple-system-without-spreadsheets'),
    'What is the biggest risk of the anti-budget system?',
    'Without expense tracking, you might overspend discretionary money and go into debt. The system requires spending discipline — if you overspend, the system fails.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['You save too much money','You may overspend discretionary money without realising it','Banks block accounts for anti-budget users','Investments are not tax-efficient']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='anti-budget-simple-system-without-spreadsheets'),
    'How much should ideally be automated on payday in an anti-budget system?',
    'Automating 20–30% of income toward savings and investments first ensures financial goals are met. The remaining 70–80% covers all living expenses.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['5% — keep most for expenses','20–30% toward savings/investments','50% — split equally','100% — live on credit cards']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 22: fixed-deposits-vs-recurring-deposits
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fixed-deposits-vs-recurring-deposits'),
    'What is the key difference between an FD and an RD?',
    'An FD requires a lump sum deposit at the start. An RD allows monthly contributions (like SIP for bank deposits). Both earn fixed interest rates.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['FDs have higher interest rates always','FD requires lump sum; RD accepts monthly contributions','RDs are riskier than FDs','FDs can only be opened at private banks']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fixed-deposits-vs-recurring-deposits'),
    'Senior citizens typically get what additional interest rate benefit on FDs?',
    'Most Indian banks offer senior citizens (60+ years) an additional 0.25%–0.50% interest over regular FD rates as a benefit for their savings.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No additional benefit','0.10%–0.15% extra','0.25%–0.50% extra','2%–3% extra']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fixed-deposits-vs-recurring-deposits'),
    'Is FD interest taxable in India?',
    'Yes, FD interest is fully taxable as "Income from Other Sources" at your applicable income tax slab rate. TDS is deducted at 10% if interest exceeds ₹40,000/year.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No — FD interest is tax-free','Yes — taxed at a flat 10%','Yes — taxed at your applicable income tax slab rate','Only principal gains are taxed']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fixed-deposits-vs-recurring-deposits'),
    'What is a "tax-saving FD" and what is its lock-in period?',
    'A 5-year tax-saving FD qualifies for Section 80C deduction (up to ₹1.5 lakh). The lock-in is strictly 5 years — no premature withdrawal unlike regular FDs.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['An FD exempt from all taxes with 1-year lock-in','An FD qualifying for 80C deduction with mandatory 5-year lock-in','An FD with special senior citizen rate','A PPF alternative with 15-year lock-in']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fixed-deposits-vs-recurring-deposits'),
    'When is breaking an FD before maturity advisable?',
    'Breaking an FD is worth it if the penalty (typically 0.5–1%) is less than the benefit — e.g., using the money to pay off a 15% personal loan while the FD earns only 7%.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Never — always wait for maturity','When you need money for any purchase','When the gain from using the money exceeds the break penalty','Only after 5 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 23: liquid-funds-smarter-emergency-fund
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='liquid-funds-smarter-emergency-fund'),
    'What types of securities do liquid mutual funds invest in?',
    'Liquid funds invest only in very short-term money market instruments — Treasury Bills, CDs, CPs, repo agreements — with maturity up to 91 days. This makes them ultra-low risk.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Long-term government bonds','Equity stocks for high returns','Short-term money market instruments (T-Bills, CDs) up to 91 days','Real estate investment trusts']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='liquid-funds-smarter-emergency-fund'),
    'How quickly can you redeem money from a liquid fund?',
    'SEBI mandates instant redemption of up to ₹50,000 or 90% of investment (whichever is lower) for liquid funds. Full redemption settles in T+1 business day.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['7 business days','T+3 days (3 business days)','Instant up to ₹50,000; T+1 for full amount','Only at month-end']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='liquid-funds-smarter-emergency-fund'),
    'How are gains from liquid funds taxed in India?',
    'Liquid fund gains (like all debt fund gains) are now taxed at the investor''s income tax slab rate regardless of holding period (post April 2023 rule change).',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Tax-free up to ₹1 lakh','10% flat regardless of holding period','At your income tax slab rate regardless of holding period','20% with indexation after 3 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='liquid-funds-smarter-emergency-fund'),
    'What return can you typically expect from liquid funds?',
    'Liquid funds typically return 5–7% p.a. (tied to repo rate) compared to savings accounts at 3–4%. Higher return with comparable liquidity makes them superior for emergency funds.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['1–2%','5–7% (tied to repo/short-term rates)','12–15%','Same as equity markets']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='liquid-funds-smarter-emergency-fund'),
    'What is the main risk of investing emergency funds in liquid mutual funds?',
    'Liquid funds are not fully risk-free — very rarely, a fund can experience NAV drops due to credit events (default by underlying securities). However, this risk is extremely low.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['You can lose all your money','NAV can rarely drop due to credit events in underlying securities','Lock-in of 3 years','RBI can seize the funds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 24: power-of-compounding-indias-most-underused-wealth-tool
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='power-of-compounding-indias-most-underused-wealth-tool'),
    'If you invest ₹10,000 at 12% annual return for 30 years, approximately what do you get?',
    '₹10,000 × (1.12)^30 ≈ ₹10,000 × 29.96 ≈ ₹3 lakh. This shows how compounding creates wealth — you invested ₹10,000 and got ₹3 lakh.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹46,000','₹1.5 lakh','₹3 lakh','₹50 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='power-of-compounding-indias-most-underused-wealth-tool'),
    'What is the "eighth wonder of the world" according to Albert Einstein?',
    'Einstein reportedly called compound interest the eighth wonder of the world. "He who understands it, earns it. He who doesn''t, pays it."',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Simple interest','Compound interest','Stock market returns','Mutual fund SIPs']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='power-of-compounding-indias-most-underused-wealth-tool'),
    'Two investors each invest ₹5,000/month at 12% return. Priya starts at 25, Rahul at 35. How much MORE does Priya accumulate by age 60?',
    'Priya invests for 35 years → ~₹3.24 crore. Rahul invests for 25 years → ~₹94 lakh. Priya gets ~2.3x more despite investing for only 10 extra years. Time is the key variable.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['About the same','Priya gets approximately 2–3x more wealth','Rahul gets more because he was more aggressive','Priya gets exactly 10% more']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='power-of-compounding-indias-most-underused-wealth-tool'),
    'What breaks the compounding chain and destroys wealth creation?',
    'Withdrawing investments before the goal, redeeming during market crashes, or stopping SIPs permanently breaks compounding. Consistency over long periods is what creates wealth.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Investing in equity instead of debt','Premature withdrawals and stopping investments early','Reinvesting dividends automatically','Diversifying across asset classes']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='power-of-compounding-indias-most-underused-wealth-tool'),
    'Which compounding frequency gives the HIGHEST effective annual return?',
    'More frequent compounding = higher effective yield. Daily compounding slightly beats monthly, which beats quarterly. Continuous compounding gives the theoretical maximum.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Annual compounding','Quarterly compounding','Monthly compounding','Daily compounding']),
       unnest(ARRAY[false, false, false, true]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 25: upi-neft-rtgs-imps-which-to-use
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='upi-neft-rtgs-imps-which-to-use'),
    'Which payment method in India is available 24x7x365 and settles instantly?',
    'UPI and IMPS both settle in real-time 24x7. NEFT settles in half-hourly batches. RTGS settles in real-time but only during bank working hours (Mon–Fri 7am–6pm).',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['NEFT — available only during banking hours','RTGS — instant but only during bank hours','UPI and IMPS — real-time 24x7','Cheque — takes 2 business days']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='upi-neft-rtgs-imps-which-to-use'),
    'What is the minimum transaction amount for RTGS in India?',
    'RTGS has a minimum transaction amount of ₹2 lakh. It is designed for high-value real-time transactions. For amounts below ₹2 lakh, use NEFT, IMPS, or UPI.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No minimum — all amounts allowed','₹50,000 minimum','₹2 lakh minimum','₹10 lakh minimum']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='upi-neft-rtgs-imps-which-to-use'),
    'What does UPI stand for?',
    'UPI = Unified Payments Interface. Developed by NPCI, it allows instant money transfer using a VPA (Virtual Payment Address) like yourname@upi without sharing bank account details.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Universal Payment Identifier','Unified Payments Interface','Unified Payments Index','Universal Payment Infrastructure']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='upi-neft-rtgs-imps-which-to-use'),
    'For sending ₹5 lakh urgently on a Sunday morning, which method should you use?',
    'RTGS does not work on Sundays. NEFT works 24x7 now but in batches. IMPS supports large amounts and works 24x7 in real-time — best choice for urgent weekend transfers.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['RTGS — fastest for large amounts','Cheque — guaranteed for large amounts','IMPS — real-time 24x7 with high limits','Wait till Monday for NEFT']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='upi-neft-rtgs-imps-which-to-use'),
    'What is the per-transaction UPI limit for most banks in India?',
    'NPCI sets the standard UPI per-transaction limit at ₹1 lakh. Some categories (payments to verified merchants, hospital, educational institutions) allow up to ₹5 lakh.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹10,000','₹50,000','₹1 lakh (₹5 lakh for specific categories)','₹25 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 26: credit-cards-rewards-without-debt
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='credit-cards-rewards-without-debt'),
    'What is the typical annual interest rate charged on credit card outstanding balances in India?',
    'Credit card interest in India ranges from 36%–42% p.a. (3%–3.5% per month). This is one of the most expensive forms of debt — always pay the full balance monthly.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['10%–15%','18%–24%','36%–42%','50%–60%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='credit-cards-rewards-without-debt'),
    'What happens if you pay only the "minimum due" on your credit card?',
    'Paying only the minimum keeps you out of default but you continue accruing 3%+ monthly interest on the remaining balance, which can take years and cost significantly more to clear.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Your interest is waived','Interest accrues on the remaining outstanding balance at ~36%+ p.a.','You get a grace period with no interest','The remaining amount is carried interest-free']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='credit-cards-rewards-without-debt'),
    'What is a credit card "grace period"?',
    'The grace period (typically 20–50 days) is the interest-free window between the statement date and payment due date. Pay in full by the due date and you pay zero interest.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A period where you can spend above your credit limit','The interest-free window between billing and payment due date','Time given to dispute incorrect charges','A penalty waiver for first-time late payment']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='credit-cards-rewards-without-debt'),
    'Which credit card reward type typically offers the best value?',
    'Cashback cards give straightforward percentage returns on spending. Travel rewards are valuable only if you frequently travel. Annual fee must always be justified by rewards earned.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Cards with highest credit limit','High-fee luxury cards always','Cashback or travel rewards cards that match your spending pattern','Cards with the most attractive welcome bonus']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='credit-cards-rewards-without-debt'),
    'What is "revolving credit" on a credit card?',
    'Revolving credit means carrying a balance from one month to the next — you revolve the debt rather than clearing it. This triggers high interest and should be avoided.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Automatic credit limit increases','Carrying a balance forward month to month with accruing interest','A loyalty programme that revolves rewards','Using the card for all 360 days']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 27: small-finance-banks-higher-interest-same-safety
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='small-finance-banks-higher-interest-same-safety'),
    'Who regulates Small Finance Banks (SFBs) in India?',
    'Small Finance Banks are regulated and licensed by the Reserve Bank of India (RBI), same as scheduled commercial banks. They must maintain CRR and SLR requirements.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['SEBI','IRDAI','Reserve Bank of India (RBI)','Ministry of Finance']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='small-finance-banks-higher-interest-same-safety'),
    'Are deposits in Small Finance Banks covered by DICGC insurance?',
    'Yes — deposits in RBI-licensed Small Finance Banks are covered by DICGC up to ₹5 lakh, exactly the same as deposits in large public and private sector banks.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No — SFBs have no deposit insurance','Yes — up to ₹5 lakh covered by DICGC','Only up to ₹1 lakh','Only savings accounts are covered, not FDs']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='small-finance-banks-higher-interest-same-safety'),
    'Why do Small Finance Banks offer higher interest rates than large banks?',
    'SFBs target underserved segments and need to attract deposits to fund their lending. Higher deposit rates help them compete with large banks for retail deposits.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are exempt from RBI regulations','They have no operating costs','They need to attract deposits to compete with large banks','The government subsidises their interest rates']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='small-finance-banks-higher-interest-same-safety'),
    'What is the prudent approach to using SFBs for savings?',
    'Keep under ₹5 lakh per bank (the DICGC limit) to remain fully insured. Spreading across 2–3 SFBs maximises both insurance coverage and the benefit of higher rates.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Move all your savings there for maximum interest','Keep under ₹5 lakh per bank to stay within DICGC cover','Avoid them entirely — they are risky','Invest only in FDs, not savings accounts']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='small-finance-banks-higher-interest-same-safety'),
    'Which of the following is an example of a Small Finance Bank in India?',
    'AU Small Finance Bank, Equitas, Jana, Ujjivan, and ESAF are all RBI-licensed Small Finance Banks. HDFC Bank and SBI are large scheduled commercial banks.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['HDFC Bank','State Bank of India','AU Small Finance Bank','Axis Bank']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 28: fundamental-analysis-read-company-financial-health
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fundamental-analysis-read-company-financial-health'),
    'Which financial statement shows a company''s revenues and expenses over a period?',
    'The Income Statement (Profit & Loss statement) shows revenue, expenses, and net profit/loss over a specific period (quarter or year). Balance sheet shows point-in-time position.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Balance Sheet','Cash Flow Statement','Income Statement (P&L)','Notes to Accounts']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fundamental-analysis-read-company-financial-health'),
    'What does a high Debt-to-Equity (D/E) ratio indicate?',
    'A high D/E ratio means the company relies heavily on borrowed money (debt) relative to shareholder equity. This increases financial risk — especially in rising interest rate environments.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['The company is financially very safe','The company is highly profitable','The company has significant debt relative to equity — higher financial risk','The company is growing fast']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fundamental-analysis-read-company-financial-health'),
    'What is EBITDA and why is it used in analysis?',
    'EBITDA = Earnings Before Interest, Tax, Depreciation, and Amortisation. It approximates operating cash flow and enables comparison across companies with different capital structures and tax environments.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A measure of total company assets','Operating profit before non-cash and financing charges — useful for cross-company comparison','A government tax assessment measure','The company''s total revenue']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fundamental-analysis-read-company-financial-health'),
    'What does a company''s "moat" mean in Warren Buffett''s terminology?',
    'An economic moat is a sustainable competitive advantage that protects a company''s profits from competitors — like a brand (Coke), network effect (Google), or cost advantage.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A physical asset like land or factory','The company headquarters location','Sustainable competitive advantage protecting profits','The company''s cash reserves']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='fundamental-analysis-read-company-financial-health'),
    'What is Return on Equity (ROE) and what is a healthy level?',
    'ROE = Net Profit / Shareholders'' Equity. It measures how efficiently management uses investor money to generate profit. ROE above 15–20% sustained over years indicates quality.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Revenue / Equity — healthy above 5%','Net Profit / Equity — healthy above 15–20%','Revenue / Debt — healthy below 1%','Net Profit / Revenue — healthy above 50%']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 29: diversification-portfolio-construction-india
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='diversification-portfolio-construction-india'),
    'What risk does diversification reduce but NOT eliminate?',
    'Diversification reduces unsystematic risk (company/sector-specific risk). It cannot reduce systematic risk (market-wide risk from recessions, interest rate changes, etc.).',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Systematic risk (market-wide risk)','Unsystematic risk (company-specific risk)','Inflation risk','All risk is eliminated']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='diversification-portfolio-construction-india'),
    'What is "rebalancing" a portfolio?',
    'Rebalancing restores your target asset allocation by selling assets that have grown above target and buying those below target. Done annually or when allocation drifts by 5%+.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Adding new investments every month','Selling all holdings and starting fresh','Restoring target asset allocation by buying/selling to rebalance weights','Tracking balance in all accounts']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='diversification-portfolio-construction-india'),
    'Which correlation between assets is most beneficial for portfolio diversification?',
    'Assets with low or negative correlation move independently or oppositely. When one falls, the other may rise — reducing overall portfolio volatility. Gold and equity often have negative correlation.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['High positive correlation (both rise and fall together)','Low or negative correlation (assets move independently or oppositely)','Zero return correlation','Same sector, different companies']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='diversification-portfolio-construction-india'),
    'What is "over-diversification" (di-worse-ification)?',
    'Adding too many assets reduces returns without meaningfully reducing risk. Beyond 20–25 stocks, incremental diversification benefit is minimal. More funds = average mediocrity.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Holding more than 2 asset classes','Holding so many assets that diversification reduces returns without reducing risk','Investing in 10 mutual funds instead of 2','Holding both equity and debt']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='diversification-portfolio-construction-india'),
    'A 30-year-old with moderate risk tolerance — which portfolio allocation is most appropriate?',
    'At 30 with long time horizon and moderate risk, 70% equity / 20% debt / 10% gold is balanced. This follows the "100 minus age" rule with some defensive allocation.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['100% equity for maximum growth','100% FDs for zero risk','70% equity, 20% debt, 10% gold','50% real estate, 50% gold']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 30: behavioral-traps-stock-investing
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='behavioral-traps-stock-investing'),
    'What is "FOMO" in investing and why is it dangerous?',
    'FOMO (Fear of Missing Out) drives investors to buy overvalued assets at peaks because others are making money. This typically results in buying high and selling low.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Fear Of Market Operations — broker manipulation','Fear Of Missing Out — chasing overvalued assets driven by others'' gains','Fear Of Major Outflows from mutual funds','A fundamental analysis metric']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='behavioral-traps-stock-investing'),
    'What is "anchoring bias" in stock market investing?',
    'Anchoring is fixing on a reference price (e.g., "I won''t sell below ₹500 since I bought at ₹500") and making decisions relative to that anchor rather than current fundamentals.',
    'ADVANCED', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Anchoring your portfolio to an index','Fixating on a reference price and making decisions relative to it','Keeping emergency funds anchored in FDs','Diversifying to anchor portfolio stability']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='behavioral-traps-stock-investing'),
    'Why do many retail investors panic-sell during market crashes?',
    'Loss aversion and recency bias cause investors to overweight recent losses and expect further decline. They forget that market corrections are temporary and long-term investors who stay invested recover.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They have information that markets will continue falling','Loss aversion makes losses feel more painful than equivalent gains — triggering emotional selling','They are acting on insider information','Their brokers mandate selling at 20% loss']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='behavioral-traps-stock-investing'),
    'What is the biggest wealth-destroying trap for individual stock pickers?',
    'Overconfidence — believing you can consistently beat the market — leads to concentrated bets and excessive trading. Most individual investors underperform simple index funds over 10+ years.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Investing in index funds','Overconfidence — believing you can consistently beat the market','Holding too much cash','Investing in blue-chip stocks']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='behavioral-traps-stock-investing'),
    'What is the best defence against most behavioural investing mistakes?',
    'An Investment Policy Statement (IPS) — a written plan with your goals, time horizon, asset allocation, and rules — acts as a rational anchor during emotional market periods.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Check your portfolio multiple times daily','Follow financial influencers on social media','Have a written investment plan to refer to during emotional market periods','Only invest in guaranteed return products']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 31: elss-funds-tax-saving-wealth-building
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='elss-funds-tax-saving-wealth-building'),
    'What does ELSS stand for?',
    'ELSS = Equity Linked Savings Scheme. These are diversified equity mutual funds that qualify for Section 80C tax deduction up to ₹1.5 lakh per year.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Equity Linked Savings Scheme','Enhanced Long-term Savings Scheme','Equity Loan Savings System','Exchange Listed Security Scheme']),
       unnest(ARRAY[true, false, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='elss-funds-tax-saving-wealth-building'),
    'What is the lock-in period for ELSS funds?',
    'ELSS funds have the shortest lock-in of 3 years among all Section 80C instruments. Compare: PPF has 15 years, NSC has 5 years, Tax-Saving FD has 5 years.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['1 year','3 years','5 years','15 years']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='elss-funds-tax-saving-wealth-building'),
    'How are ELSS gains taxed after the lock-in period?',
    'ELSS gains are classified as Long-Term Capital Gains (LTCG) since they are held for 3+ years. LTCG on equity above ₹1.25 lakh per year is taxed at 12.5% (from July 2024).',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Fully tax-free','Taxed at slab rate as income','LTCG — 12.5% on gains above ₹1.25 lakh per year (from July 2024)','30% flat tax']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='elss-funds-tax-saving-wealth-building'),
    'Why is ELSS generally preferred over PPF for young investors?',
    'ELSS invests in equity — historically delivering 12–15% over long periods vs. PPF''s ~7.1%. Although ELSS has higher risk, the superior returns significantly outperform PPF over 15+ years.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ELSS is risk-free like PPF','ELSS has no lock-in period','ELSS historically delivers higher equity returns than PPF''s fixed rate','ELSS guarantees returns; PPF does not']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='elss-funds-tax-saving-wealth-building'),
    'Can you invest in ELSS via SIP?',
    'Yes — ELSS via SIP is excellent. Each SIP instalment has its own 3-year lock-in from that instalment date, so the fund becomes partially liquid gradually rather than all at once.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No — ELSS requires lump sum only','Yes — and each SIP instalment has its own 3-year lock-in','Yes — and all instalments unlock together after 3 years','No — SIP is only for non-tax-saving funds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 32: mutual-fund-nav-aum-expense-ratios
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-fund-nav-aum-expense-ratios'),
    'What is AUM in mutual funds?',
    'AUM = Assets Under Management. It is the total market value of all assets managed by a mutual fund or fund house. Larger AUM indicates investor trust but can also reduce fund flexibility.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Annual Underwriting Margin','Assets Under Management — total value managed by a fund','Average Unit Market price','Authorised Utility Measure']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-fund-nav-aum-expense-ratios'),
    'A fund has AUM of ₹500 crore and expense ratio of 1.5%. What is the annual fee?',
    'Annual fee = AUM × expense ratio = ₹500 crore × 1.5% = ₹7.5 crore. This is deducted from the fund''s assets, reducing NAV growth. Seemingly small ratios compound to large absolute amounts.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹75 crore','₹7.5 crore','₹75 lakh','₹750 crore']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-fund-nav-aum-expense-ratios'),
    'What is the difference between Regular and Direct plan expense ratios?',
    'Regular plans include distributor commissions (0.5–1.5% extra). Direct plans skip the distributor and have lower expense ratios — 0.5–1.5% less than regular plans — leading to better returns.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are identical','Regular plans have lower expense ratios','Direct plans have lower expense ratios by removing distributor commission','Regular plans give better returns']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-fund-nav-aum-expense-ratios'),
    'Does a higher NAV mean a mutual fund is expensive to buy?',
    'No. NAV simply reflects accumulated performance. A fund with NAV ₹500 and another with NAV ₹10 are equally "cheap" or "expensive" — what matters is future performance potential.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Yes — always choose lower NAV funds','Yes — high NAV funds have already run up','No — NAV reflects historical growth; it does not indicate value','No — all NAVs are regulated by SEBI to be equal']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='mutual-fund-nav-aum-expense-ratios'),
    'SEBI caps expense ratios for equity mutual funds at what level (for the first ₹500 crore AUM slab)?',
    'SEBI''s TER (Total Expense Ratio) cap for equity funds on the first ₹500 crore AUM is 2.25%. Caps reduce as AUM grows. Large funds must be more cost-efficient.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['1%','1.5%','2.25%','3%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 33: debt-mutual-funds-complete-guide
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='debt-mutual-funds-complete-guide'),
    'What does a debt mutual fund primarily invest in?',
    'Debt mutual funds invest in fixed-income securities: government bonds, corporate bonds, treasury bills, CDs, CPs, and other money market instruments — not stocks.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Equity shares of companies','Fixed-income instruments like bonds and money market securities','Real estate and infrastructure','Commodities like gold and oil']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='debt-mutual-funds-complete-guide'),
    'What is "credit risk" in debt mutual funds?',
    'Credit risk is the risk that the bond issuer defaults on interest or principal payments. High-yield (junk) bonds carry more credit risk. Government bonds have zero credit risk.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Risk of the fund manager making poor decisions','Risk that the bond issuer defaults on payments','Risk of interest rate changes','Risk of currency fluctuation']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='debt-mutual-funds-complete-guide'),
    'Which category of debt fund is suitable for a 3-year investment horizon?',
    'Short-duration or medium-duration debt funds are appropriate for 2–4 year horizons. Liquid and overnight funds suit very short terms; long-duration funds suit 5+ year horizons.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Overnight fund (1-day maturity)','Liquid fund (up to 91 days)','Short or medium-duration debt fund (1–4 year maturity)','Long-duration gilt fund (10+ years)']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='debt-mutual-funds-complete-guide'),
    'What is "duration risk" (interest rate risk) in debt funds?',
    'Duration risk: when interest rates rise, existing bond prices fall, reducing NAV. Longer-duration funds are more sensitive. A 10-year bond falls more than a 1-year bond for the same rate move.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Risk of the fund closing after its planned duration','NAV declining when interest rates rise — more severe for longer-duration funds','Risk of early withdrawal penalty','Risk of currency changes in global debt funds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='debt-mutual-funds-complete-guide'),
    'How are debt mutual fund gains taxed in India (post April 2023)?',
    'Post April 2023, all debt mutual fund gains are taxed at the investor''s applicable income tax slab rate regardless of holding period — no indexation benefit remains.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['10% flat tax after 3 years','20% with indexation after 3 years','At your income tax slab rate regardless of holding period','Tax-free after 5 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 34: gold-etfs-sovereign-gold-bonds
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gold-etfs-sovereign-gold-bonds'),
    'What is the additional benefit of Sovereign Gold Bonds over physical gold?',
    'SGBs pay 2.5% annual interest on the nominal/face value in addition to gold price returns. Physical gold earns no income — only capital appreciation.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['SGBs are stored safely in your home','SGBs pay 2.5% annual interest on top of gold price returns','SGBs have zero capital gains tax always','SGBs can be converted to physical gold anytime']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gold-etfs-sovereign-gold-bonds'),
    'What is the tax treatment on SGB redemption at maturity (8 years)?',
    'Capital gains from SGBs redeemed at maturity (8 years) are completely exempt from tax. If sold before maturity on exchange, LTCG tax (20% with indexation after 3 years) applies.',
    'ADVANCED', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Taxed at 30%','Taxed at LTCG 20% rate','Capital gains exempt from tax at maturity','Taxed at slab rate']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gold-etfs-sovereign-gold-bonds'),
    'Why do financial planners recommend holding 5–10% gold in a portfolio?',
    'Gold acts as a hedge against inflation, currency depreciation, and geopolitical uncertainty. Its low/negative correlation with equity helps reduce overall portfolio volatility.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Gold always gives 20%+ annual returns','Gold hedges against inflation and has low correlation with equity','RBI mandates 10% gold in all portfolios','Gold pays regular dividends']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gold-etfs-sovereign-gold-bonds'),
    'What is a Gold ETF and how is it different from physical gold?',
    'Gold ETFs are exchange-traded funds that hold physical gold as underlying asset. They trade on stock exchanges, have no storage issues, no making charges, and have high liquidity.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ETFs that invest in gold mining company stocks','A gold fund with guaranteed returns','Exchange-traded fund backed by physical gold — traded on exchange, no storage hassle','Gold stored in an e-wallet']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gold-etfs-sovereign-gold-bonds'),
    'What is the lock-in period for Sovereign Gold Bonds?',
    'SGBs have an 8-year tenure. Premature exit is allowed after 5 years only on coupon payment dates. Early selling on exchange is possible but subject to market price and liquidity.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No lock-in — fully liquid','3 years','5 years (exit from year 5 on coupon date) / 8-year full term','10 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 35: nifty-50-index-investing-simplest-strategy
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='nifty-50-index-investing-simplest-strategy'),
    'What is the Nifty 50 index?',
    'Nifty 50 is India''s benchmark equity index comprising 50 of the largest and most liquid companies listed on NSE, representing ~65% of India''s total market capitalisation.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Top 50 mutual funds by performance','50 government bonds','Benchmark index of 50 largest NSE-listed companies by market cap','50 best-performing stocks of the year']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='nifty-50-index-investing-simplest-strategy'),
    'What is the historical approximate annual return of the Nifty 50 over 20+ years?',
    'Nifty 50 has delivered approximately 12–14% CAGR over 20+ year periods, significantly outperforming FDs and most active mutual funds over the long run.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['5%–7%','8%–9%','12%–14%','20%–25%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='nifty-50-index-investing-simplest-strategy'),
    'According to SPIVA India reports, what percentage of large-cap active funds underperform the Nifty 50 over 5+ years?',
    'SPIVA India data consistently shows that 70–80%+ of large-cap active funds underperform the Nifty 50 over 5-year periods. This justifies index investing for most retail investors.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Less than 30%','About 50%','70–80%+','Nearly 100%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='nifty-50-index-investing-simplest-strategy'),
    'What is the key advantage of Nifty 50 index funds over actively managed funds?',
    'Index funds have very low expense ratios (0.1–0.2% vs 0.5–2% for active funds) because no fund manager is needed. Lower costs compound to significantly better returns over decades.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Guaranteed positive returns every year','Higher returns than any active fund','Very low expense ratios resulting in better long-term returns','No risk of any capital loss']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='nifty-50-index-investing-simplest-strategy'),
    'What is the difference between a Nifty 50 index fund and a Nifty 50 ETF?',
    'Both track Nifty 50. Index funds: bought/sold at end-of-day NAV, no Demat needed, SIP-friendly. ETFs: traded throughout the day like stocks, need Demat, potentially lower expense ratio.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are identical products','Index fund tracks Nifty 100; ETF tracks Nifty 50','Index fund: end-of-day NAV, SIP-friendly; ETF: trades on exchange throughout day','ETFs always outperform index funds']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 36: sectoral-thematic-etfs-high-risk-high-reward
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='sectoral-thematic-etfs-high-risk-high-reward'),
    'What is a Sectoral ETF?',
    'A sectoral ETF tracks stocks within one specific industry sector — e.g., banking, IT, pharma, FMCG. Unlike diversified ETFs, all eggs are in one sector basket — higher concentration risk.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ETF tracking the entire Nifty 50','ETF investing only in government sector companies','ETF tracking stocks in a specific industry sector','ETF with 100+ stocks from all sectors']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='sectoral-thematic-etfs-high-risk-high-reward'),
    'Why are sectoral ETFs considered higher risk than diversified index ETFs?',
    'Sectoral ETFs lack diversification across sectors. A crisis in banking (credit default) or IT (US recession) hits the entire ETF portfolio — unlike Nifty 50 where other sectors cushion the fall.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They have higher expense ratios','They have lower liquidity on exchanges','Concentration in one sector means no cushion if that sector underperforms','They are not regulated by SEBI']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='sectoral-thematic-etfs-high-risk-high-reward'),
    'What is the recommended maximum allocation to sectoral/thematic ETFs for most retail investors?',
    'Financial advisors recommend limiting sectoral/thematic exposure to 10–20% of equity portfolio. The core should remain diversified (Nifty 50/Nifty 500 index funds).',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['0% — always avoid sectoral ETFs','10–20% as a satellite allocation','50% split equally between sectors','100% to maximise returns in the best sector']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='sectoral-thematic-etfs-high-risk-high-reward'),
    'What distinguishes a "thematic" ETF from a "sectoral" ETF?',
    'Sectoral ETFs focus on one industry (banking). Thematic ETFs span multiple sectors around a theme (digital India = IT + fintech + e-commerce). Thematic is slightly more diversified.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['They are identical','Sectoral spans multiple sectors; thematic focuses on one','Thematic spans multiple sectors around a macro theme; sectoral is one industry','Thematic ETFs only invest in international stocks']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='sectoral-thematic-etfs-high-risk-high-reward'),
    'Which investor profile is MOST suitable for sectoral ETFs?',
    'Sectoral ETFs suit experienced investors with a strong view on a sector, high risk tolerance, long time horizon, and who already have a diversified core portfolio.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['First-time investors starting their portfolio','Retirees looking for stable income','Experienced investors with high risk tolerance and a core diversified portfolio','People saving for a goal within 1 year']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 37: health-insurance-choose-right-plan-india
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='health-insurance-choose-right-plan-india'),
    'What is the recommended minimum health insurance cover in India today?',
    'Given medical inflation of 10–15% p.a. and rising treatment costs, a minimum of ₹10–15 lakh individual cover is recommended. A super top-up policy can cost-effectively enhance it.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹2 lakh is sufficient','₹5 lakh (standard employer cover)','₹10–15 lakh minimum','₹50 lakh is the only acceptable amount']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='health-insurance-choose-right-plan-india'),
    'What is a "waiting period" in health insurance?',
    'A waiting period is the time after policy inception during which certain claims are not covered. Pre-existing diseases often have a 2–4 year waiting period; specific diseases may have 1–2 years.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Time taken to process a claim','Period before policy coverage begins for certain conditions','Emergency ambulance waiting time','Time between premium payments']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='health-insurance-choose-right-plan-india'),
    'What is a "super top-up" health insurance plan?',
    'A super top-up plan covers hospitalisation expenses beyond the deductible threshold in aggregate over the policy year. It is cost-effective way to dramatically increase cover from ₹5L to ₹25–50L.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A premium policy for luxury hospitals','A plan covering OPD visits only','A top-up plan covering aggregate expenses beyond deductible for the year','A plan for pre-existing diseases only']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='health-insurance-choose-right-plan-india'),
    'Why should you NOT rely solely on your employer-provided health insurance?',
    'Employer health insurance: terminates when you change jobs/retire, may have low cover (₹3–5L), may exclude pre-existing conditions. Having personal cover ensures continuous protection.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Employer insurance charges very high premiums','It covers only accidents, not illnesses','It ends if you change jobs; cover may be insufficient; may have sub-limits','The government mandates personal insurance in addition']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='health-insurance-choose-right-plan-india'),
    'Under which section of the Income Tax Act can you claim health insurance premium deduction?',
    'Section 80D allows deduction for health insurance premiums — ₹25,000 for self/spouse/children; ₹50,000 if parents are senior citizens. Maximum total ₹75,000.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Section 80C','Section 80D','Section 80E','Section 24(b)']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 38: why-ulips-are-bad-deal-what-to-buy-instead
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-ulips-are-bad-deal-what-to-buy-instead'),
    'What does ULIP stand for?',
    'ULIP = Unit Linked Insurance Plan. It combines life insurance with investment (mutual fund-like). Premiums are split between insurance charges and investment units.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Unified Linked Investment Product','Unit Linked Insurance Plan','Universal Life Insurance Plan','Underwriter Linked Insurance Policy']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-ulips-are-bad-deal-what-to-buy-instead'),
    'Why do ULIPs typically underperform compared to "term + mutual fund" combination?',
    'ULIPs have very high charges (mortality charges, fund management charges, administration charges, premium allocation charges) in early years, significantly reducing investable corpus.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ULIPs are regulated differently by SEBI','High charges in early years severely reduce investable corpus','Mutual funds do not accept insurance customers','ULIPs guarantee returns unlike mutual funds']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-ulips-are-bad-deal-what-to-buy-instead'),
    'What is the lock-in period for ULIPs?',
    'ULIPs have a mandatory 5-year lock-in period. You cannot surrender or withdraw funds before 5 years without a penalty. After 5 years, partial withdrawal is allowed.',
    'BEGINNER', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['1 year','3 years','5 years','10 years']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-ulips-are-bad-deal-what-to-buy-instead'),
    'What is the "Buy Term, Invest the Rest" principle?',
    'Buy a pure term insurance plan (cheap) for life cover, and invest the premium difference in ELSS/index funds (higher returns). This consistently outperforms ULIPs over any long period.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Buy long-term FDs and invest rest in ULIPs','Buy term insurance for cover and invest premium savings in equity funds separately','Buy the most expensive insurance plan','Invest everything in mutual funds, skip insurance']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='why-ulips-are-bad-deal-what-to-buy-instead'),
    'If you already hold a ULIP, what should you do after the lock-in ends?',
    'After 5-year lock-in, evaluate performance vs. benchmark. If significantly underperforming, surrender and redirect proceeds to a term plan + equity mutual funds combination.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Continue always — commitment required','Add more premiums to boost growth','Review performance; if underperforming significantly, consider surrendering and switching','Hold for 30 years regardless']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 39: motor-home-insurance-protection-indians-skip
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='motor-home-insurance-protection-indians-skip'),
    'What motor insurance is mandatory by law in India for any vehicle on public roads?',
    'Third-party (TP) motor insurance is mandatory under the Motor Vehicles Act, 1988. It covers damage/injury to third parties. Comprehensive insurance is optional but strongly recommended.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Comprehensive insurance','Third-party (TP) liability insurance','Own damage insurance','Personal accident cover']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='motor-home-insurance-protection-indians-skip'),
    'What does comprehensive motor insurance cover that third-party insurance does NOT?',
    'Comprehensive insurance adds Own Damage (OD) cover — protecting your own vehicle from theft, fire, natural calamities, accidents. Third-party only covers damage you cause to others.',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Legal liability to third parties','Injuries to passengers in your car','Damage to your OWN vehicle (own damage cover)','Medical expenses for the driver only']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='motor-home-insurance-protection-indians-skip'),
    'What is "NCB" (No Claim Bonus) in motor insurance?',
    'NCB is a discount on Own Damage premium for every claim-free year. After 5 consecutive claim-free years, NCB can reach 50% discount — significant savings on renewal premiums.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['An extra charge for owning a new car','A bonus paid if you never cause an accident','Discount on OD premium for each claim-free year (up to 50% after 5 years)','A penalty for filing too many claims']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='motor-home-insurance-protection-indians-skip'),
    'What does a home insurance policy typically NOT cover?',
    'Standard home insurance covers structure damage (fire, earthquake, flood) and contents. It typically excludes: war, nuclear risk, wilful damage, and normal wear-and-tear.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Fire damage to the building structure','Theft of valuables','Earthquake damage','Normal wear-and-tear and wilful damage']),
       unnest(ARRAY[false, false, false, true]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='motor-home-insurance-protection-indians-skip'),
    'Why is home insurance considered highly underutilised in India?',
    'India''s home insurance penetration is very low (<5%) despite it being one of the most valuable protections. Reasons: low awareness, belief that rented/owned property is self-insured, perceived expensive.',
    'BEGINNER', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['It is too expensive for average households','Home insurance is banned in most Indian states','Low awareness and misconception that property is self-protected','Banks do not offer home insurance products']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 40: capital-gains-tax-india-stocks-mutual-funds-property
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='capital-gains-tax-india-stocks-mutual-funds-property'),
    'What is the STCG tax rate on equity shares and equity mutual funds in India (held < 1 year)?',
    'Short-Term Capital Gains (STCG) on equity shares and equity mutual funds held for less than 12 months is taxed at 20% (increased from 15% in the July 2024 Budget).',
    'ADVANCED', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['10%','15%','20%','30%']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='capital-gains-tax-india-stocks-mutual-funds-property'),
    'What is the LTCG tax exemption limit for equity in India per financial year?',
    'Long-Term Capital Gains from equity (held 12+ months) above ₹1.25 lakh per financial year are taxed at 12.5% (from July 2024 Budget). Gains up to ₹1.25 lakh are tax-free.',
    'ADVANCED', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['₹50,000','₹1 lakh','₹1.25 lakh','₹2 lakh']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='capital-gains-tax-india-stocks-mutual-funds-property'),
    'What is "tax harvesting" in the context of equity investments?',
    'Tax harvesting (LTCG harvesting) = selling equity investments each year to realise up to ₹1.25 lakh gain (tax-free) and immediately re-buying. Resets cost basis and avoids future tax.',
    'ADVANCED', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Avoiding taxes by hiding investment gains','Realising tax-free gains annually up to ₹1.25 lakh and reinvesting to reset cost basis','A government penalty for frequent trading','Investing only in tax-exempt instruments']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='capital-gains-tax-india-stocks-mutual-funds-property'),
    'For property sold after 2 years, what type of capital gain is it in India?',
    'Immovable property (land, house) held for 24+ months qualifies as Long-Term Capital Asset. LTCG is taxed at 12.5% without indexation (post July 2024 Budget) OR 20% with indexation.',
    'ADVANCED', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Short-term capital gain (STCG)','Long-term capital gain (LTCG) — held 24+ months','Ordinary income taxed at slab rate','Tax-free if it is your primary residence']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='capital-gains-tax-india-stocks-mutual-funds-property'),
    'Under Section 54, if you sell a house and buy another within 2 years, what happens to LTCG tax?',
    'Section 54 exemption: LTCG from selling a residential house is exempt from tax if reinvested in a new residential house within 1 year before or 2 years after sale (or construction within 3 years).',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Full LTCG tax is still payable','LTCG is exempt if reinvested in a new residential house within prescribed period','Only 50% of LTCG is exempt','LTCG is deferred for 10 years']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 41: gst-explained-how-it-affects-you
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gst-explained-how-it-affects-you'),
    'What does GST stand for?',
    'GST = Goods and Services Tax. Introduced in India on 1 July 2017, it replaced a complex patchwork of central and state indirect taxes with a unified "one nation, one tax" system.',
    'BEGINNER', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['General Services Tax','Goods and Services Tax','Government Standard Tax','Gross Sales Tax']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gst-explained-how-it-affects-you'),
    'Which of the following GST slabs applies to luxury and sin goods in India?',
    'GST slabs: 0% (essentials), 5% (basic necessities), 12% (standard goods), 18% (most goods/services), 28% (luxury and sin goods like cars, tobacco, aerated drinks).',
    'BEGINNER', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['5%','12%','18%','28%']),
       unnest(ARRAY[false, false, false, true]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gst-explained-how-it-affects-you'),
    'What is "Input Tax Credit" (ITC) under GST?',
    'ITC allows businesses to claim credit for GST paid on purchases/inputs against GST collected on sales. This avoids tax-on-tax (cascading effect) and makes GST a value-added tax.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A tax refund for individual consumers','Credit for GST paid on business inputs, offset against output GST liability','A discount on tax for small businesses','Interest earned on tax paid in advance']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gst-explained-how-it-affects-you'),
    'What GST rate applies to health insurance premiums in India?',
    'Health and life insurance premiums attract 18% GST. This adds ₹18 for every ₹100 of premium — making it important to factor GST into total insurance cost calculations.',
    'INTERMEDIATE', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['0% — health insurance is tax-free','5%','12%','18%']),
       unnest(ARRAY[false, false, false, true]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='gst-explained-how-it-affects-you'),
    'What is the Composition Scheme under GST?',
    'The Composition Scheme allows small businesses (turnover up to ₹1.5 crore) to pay GST at a fixed low rate (1–6%) on turnover without maintaining detailed records, simplifying compliance.',
    'ADVANCED', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['A scheme for large corporations to compose their taxes','A simplified GST scheme for small businesses with fixed low rate on turnover','A composition of multiple tax types into one','A scheme to avoid paying GST legally']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;

-- ═══════════════════════════════════════════════════════════════
-- LESSON 42: how-to-file-itr-step-by-step-guide
-- ═══════════════════════════════════════════════════════════════

WITH q1 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-file-itr-step-by-step-guide'),
    'What is Form 26AS?',
    'Form 26AS is a consolidated annual tax statement showing all TDS/TCS deducted on your income, advance taxes paid, and refunds received — your tax "credit statement" from the Income Tax Department.',
    'INTERMEDIATE', 10, 1) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Your employer''s tax filing','Annual consolidated tax statement showing TDS, advance tax, and refunds','A form to declare foreign assets','ITR form for business income']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q1;

WITH q2 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-file-itr-step-by-step-guide'),
    'Which ITR form is applicable for a salaried individual with income from one employer and interest income?',
    'ITR-1 (Sahaj) is for individuals with salary income, one house property, and other income (interest/dividends) up to ₹50 lakh total income. Simple 5-section form.',
    'INTERMEDIATE', 10, 2) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['ITR-1 (Sahaj)','ITR-2','ITR-3','ITR-4 (Sugam)']),
       unnest(ARRAY[true, false, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q2;

WITH q3 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-file-itr-step-by-step-guide'),
    'What is "belated return" filing?',
    'A belated return is filed after the original due date (31 July) but before 31 December of the assessment year. You can still file but with a late fee of ₹1,000–₹5,000 under Section 234F.',
    'INTERMEDIATE', 10, 3) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Filing ITR before 31 March','Filing ITR after the original due date but before 31 December','Filing ITR for previous years','Filing ITR with incorrect information']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q3;

WITH q4 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-file-itr-step-by-step-guide'),
    'What must you do after submitting your ITR online?',
    'After online submission, you must verify your ITR within 30 days using Aadhaar OTP, Net Banking, EVC, or sending signed ITR-V to CPC Bengaluru. Unverified returns are treated as not filed.',
    'BEGINNER', 10, 4) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['Nothing — submission is complete','Visit income tax office for physical submission','Verify it within 30 days via Aadhaar OTP or other methods','Pay the tax shown in computation sheet']),
       unnest(ARRAY[false, false, true, false]),
       unnest(ARRAY[1,2,3,4]) FROM q4;

WITH q5 AS (INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
  VALUES ((SELECT id FROM lessons WHERE slug='how-to-file-itr-step-by-step-guide'),
    'What is the penalty for NOT filing ITR if your income exceeds the basic exemption limit?',
    'Under Section 271F/234F, late filing fee: ₹1,000 if income ≤₹5 lakh; ₹5,000 if income >₹5 lakh. Additionally, interest under 234A (1% per month on unpaid tax) may apply.',
    'INTERMEDIATE', 10, 5) RETURNING id)
INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
SELECT id, unnest(ARRAY['No penalty if you pay all taxes due','Up to ₹5,000 late filing fee under Section 234F plus interest','Criminal prosecution immediately','Penalty equal to 50% of tax due']),
       unnest(ARRAY[false, true, false, false]),
       unnest(ARRAY[1,2,3,4]) FROM q5;
