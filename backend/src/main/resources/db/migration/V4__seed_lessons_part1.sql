-- FinVerse Phase 3: Seed Lessons (Part 1 — Lessons 1-8)
-- Migration: V4__seed_lessons_part1.sql

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'personal-finance'),
  'Introduction to Personal Finance',
  'introduction-to-personal-finance',
  'Learn the core principles of personal finance and why mastering money habits now is the single best investment you can make.',
  $md$
# Introduction to Personal Finance

Personal finance is the process of managing your money to achieve your financial goals. It covers budgeting, saving, investing, insurance, and tax planning — all the decisions that determine your financial future.

## Why Personal Finance Matters

Most people spend more time planning a vacation than planning their financial life. The result? Over 60% of Indians live paycheck to paycheck despite earning good salaries. Personal finance gives you a framework to break that cycle.

> **Key insight:** It is not how much you earn that matters — it is how much you keep and grow.

## The Five Pillars of Personal Finance

### 1. Income
Everything starts with income — your salary, freelance work, rental income, or business profits. Understanding your total income (gross vs. net) is the first step.

### 2. Spending
Track every rupee you spend. Most people are shocked when they see how much goes to subscriptions, dining out, and impulse purchases.

### 3. Saving
Aim to save at least 20% of your take-home income. The classic rule: **Pay yourself first** — automate your savings before spending.

### 4. Investing
Savings sitting in a bank account lose value to inflation. Investing in mutual funds, stocks, or bonds grows your wealth over time.

### 5. Protection
Insurance and an emergency fund protect your financial plan from unexpected events — job loss, medical emergencies, or car breakdowns.

## Where to Start

1. **Calculate your net worth** — assets minus liabilities.
2. **Track your spending** for 30 days using any free app.
3. **Set one financial goal** — an emergency fund, paying off debt, or starting a SIP.
4. **Automate one saving habit** — even ₹500/month is a start.

## Key Takeaways

- Personal finance is a skill you can learn — it is not about being good at math.
- Small consistent habits beat occasional large actions.
- Start today, not when you earn more. The best time to begin was yesterday. The second best time is now.
  $md$,
  'BEGINNER', 8, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'budgeting'),
  'How to Build a Budget That Works',
  'how-to-build-a-budget-that-works',
  'Stop guessing where your money goes. Learn how to create a zero-based or 50-30-20 budget that fits your Indian lifestyle.',
  $md$
# How to Build a Budget That Works

A budget is not a restriction — it is a permission slip to spend money guilt-free on things you care about. The problem is that most people create a budget once and abandon it within a week.

## The 50-30-20 Rule

The simplest budgeting framework for beginners:

| Category | Percentage | Example (₹50,000 salary) |
|---|---|---|
| **Needs** | 50% | ₹25,000 — rent, groceries, utilities |
| **Wants** | 30% | ₹15,000 — dining, streaming, shopping |
| **Savings** | 20% | ₹10,000 — emergency fund, SIP, goals |

## Zero-Based Budgeting

Every rupee gets a job. At the end of the month, income minus all allocations equals zero.

**Example:**
- Income: ₹60,000
- Rent: ₹18,000
- Groceries: ₹8,000
- Transport: ₹4,000
- Utilities: ₹3,000
- Entertainment: ₹5,000
- Savings: ₹12,000
- Investments: ₹10,000
- **Total: ₹60,000**

## Step-by-Step: Your First Budget

1. **List your monthly income** — after tax, PF deduction.
2. **List all fixed expenses** — rent, EMIs, insurance premiums.
3. **Estimate variable expenses** — groceries, transport, dining.
4. **Allocate savings first** — treat savings as a non-negotiable bill.
5. **Track and adjust weekly** — not just at month-end.

## Common Budgeting Mistakes

- **Forgetting irregular expenses** — annual insurance premiums, car servicing.
- **Not having a buffer category** — life is unpredictable; budget ₹2,000-5,000 for surprises.
- **Making the budget too tight** — deprivation leads to binge spending.

## Tools You Can Use

- **Walnut** or **Money Manager** apps for automatic tracking.
- A simple **Google Sheet** — customize it to your life.
- **Envelope method** — physical cash in envelopes for each category.

## Key Takeaways

- Review your budget every Sunday (5 minutes is enough).
- Adjust categories each month — your budget should evolve.
- A budget that works is one you actually stick to, not a perfect spreadsheet.
  $md$,
  'BEGINNER', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'saving'),
  'The Art of Saving: Strategies That Actually Work',
  'the-art-of-saving-strategies',
  'Discover proven saving strategies used by financially independent people — and how to implement them starting this month.',
  $md$
# The Art of Saving: Strategies That Actually Work

Saving money sounds simple. Spend less than you earn. Yet most people struggle with it every single month. The problem is not willpower — it is system design.

## Why Saving Is Hard

- **Lifestyle inflation** — as income grows, so does spending.
- **Present bias** — we value today's pleasure over tomorrow's security.
- **No clear goal** — saving "for the future" is too vague to be motivating.

## The Pay Yourself First Method

Set up an automatic transfer on salary day. Before you see the money, it moves to a savings account or investment.

**Before:** Earn → Spend → Save what's left (usually nothing)  
**After:** Earn → Save → Spend what's left (always something saved)

## Savings Goals Framework

| Goal Type | Timeline | Instrument |
|---|---|---|
| Emergency Fund | 3-6 months expenses | High-interest savings / liquid fund |
| Short-term (vacation, gadget) | 1-2 years | FD or RD |
| Medium-term (car, marriage) | 2-5 years | Debt mutual funds |
| Long-term (retirement, home) | 5+ years | Equity mutual funds, PPF |

## The Savings Rate That Changes Your Life

- **10% savings rate** — you will always be financially stressed.
- **20% savings rate** — stable, building a foundation.
- **30-40% savings rate** — on track for early financial freedom.
- **50%+ savings rate** — you are in the top 1% of savers.

## Practical Saving Hacks

1. **Save your raises** — when you get a 15% hike, increase SIP by 10%.
2. **The 48-hour rule** — wait 48 hours before any purchase above ₹2,000.
3. **Cash back stacking** — use credit cards for rewards but pay in full monthly.
4. **Cancel unused subscriptions** — most people overpay by ₹1,000-3,000/month.
5. **Cook one extra meal at home per week** — saves ₹500-2,000/month easily.

## Key Takeaways

- Automate savings — remove the decision from your willpower.
- Attach savings to specific goals for stronger motivation.
- Increasing your savings rate is the fastest path to financial freedom.
  $md$,
  'BEGINNER', 6, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'banking'),
  'Understanding Bank Accounts and Interest Rates',
  'understanding-bank-accounts-interest-rates',
  'Know the difference between savings, current, and fixed deposit accounts — and how to make your bank work harder for you.',
  $md$
# Understanding Bank Accounts and Interest Rates

Your bank account is probably the first financial product you ever used. Yet most people do not understand the full range of banking products available — and leave significant interest income on the table.

## Types of Bank Accounts in India

### Savings Account
The most common account type. RBI allows banks to offer variable interest rates (typically 2.5%-7% per annum). Money is liquid — you can withdraw anytime.

**Best for:** Emergency fund, monthly expenses, short-term cash needs.

### Current Account
Designed for businesses. No interest paid. Allows unlimited transactions and overdraft facilities.

**Best for:** Business owners, freelancers with high transaction volumes.

### Fixed Deposit (FD)
Money locked for a fixed period (7 days to 10 years) earning higher interest (6%-8% typically). Breaking FD early attracts a penalty.

**Best for:** Short-to-medium term goals, capital preservation.

### Recurring Deposit (RD)
Like an FD but you invest a fixed amount monthly. Interest is similar to FD. Good savings discipline enforcer.

**Best for:** Building a corpus over 1-3 years with regular contributions.

## How Interest Works

**Simple Interest:** Principal × Rate × Time  
**Compound Interest:** Earns interest on interest — much more powerful.

> ₹1,00,000 at 7% simple interest for 5 years = ₹1,35,000  
> ₹1,00,000 at 7% compound interest for 5 years = ₹1,40,255

## Maximizing Your Banking Returns

- **High-interest savings accounts** — Small Finance Banks offer 7-9% on savings accounts (DICGC insured up to ₹5 lakh).
- **Flexi FD / Sweep-in accounts** — automatic transfer of excess savings to FD while maintaining liquidity.
- **Laddering FDs** — spread FDs across different maturities so capital is always accessible.

## Banking Safety

The Deposit Insurance and Credit Guarantee Corporation (DICGC) insures deposits up to **₹5 lakh per bank** per depositor. Spread large amounts across banks if needed.

## Key Takeaways

- Never leave large amounts in a savings account earning only 2.5% when better options exist.
- FDs are safe but inflation can erode real returns — balance with other instruments.
- Always compare interest rates before opening an FD — differences of 1% on ₹5L = ₹5,000/year.
  $md$,
  'BEGINNER', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'stocks'),
  'Getting Started with Stock Market Investing',
  'getting-started-with-stock-market-investing',
  'Demystify the stock market. Learn how shares work, what the Sensex and Nifty mean, and how to make your first investment.',
  $md$
# Getting Started with Stock Market Investing

The Indian stock market has created extraordinary wealth for long-term investors. The Sensex went from 100 in 1979 to over 80,000 in 2024 — a 800x increase. Yet most people either fear it or treat it like a casino. The truth is somewhere in between.

## What Is a Stock?

When you buy a stock (also called a share or equity), you buy a small ownership stake in a company. If the company grows and profits, your stake becomes more valuable.

**Example:** If Infosys has 1 billion shares outstanding and you own 1,000 shares, you own 0.0001% of Infosys.

## Key Concepts

### BSE Sensex vs NSE Nifty 50
- **Sensex** — benchmark index of 30 large companies listed on Bombay Stock Exchange.
- **Nifty 50** — benchmark index of 50 large companies listed on National Stock Exchange.
- Both move together and represent the overall direction of Indian markets.

### Market Capitalization
Total value of all outstanding shares = Share Price × Number of Shares.

| Category | Market Cap |
|---|---|
| Large Cap | Above ₹20,000 crore |
| Mid Cap | ₹5,000 – ₹20,000 crore |
| Small Cap | Below ₹5,000 crore |

### P/E Ratio (Price-to-Earnings)
How much investors pay per rupee of company earnings. Lower P/E may indicate undervaluation. Higher P/E suggests growth expectations.

## How to Start Investing

1. **Open a Demat + Trading Account** — through Zerodha, Groww, or Upstox.
2. **Link your bank account** and complete KYC (Aadhaar + PAN).
3. **Start with index funds or ETFs** before picking individual stocks.
4. **Invest in businesses you understand** — avoid hot tips.
5. **Think long term** — 5+ years minimum for equity investments.

## Risks to Understand

- Stocks can fall 30-50% in bear markets.
- Individual company risks — poor management, accounting fraud.
- Market timing is nearly impossible even for professionals.

## Key Takeaways

- Equities beat almost every other asset class over 10+ year periods.
- Diversify across sectors and company sizes.
- The biggest risk in the stock market is not investing at all.
  $md$,
  'INTERMEDIATE', 9, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'mutual-funds'),
  'Mutual Funds Explained: From SIP to Returns',
  'mutual-funds-explained-sip-to-returns',
  'Learn how mutual funds pool money, how SIP works, the difference between equity and debt funds, and how to choose the right fund.',
  $md$
# Mutual Funds Explained: From SIP to Returns

Mutual funds are the most accessible and powerful wealth-building tool available to Indian retail investors. They combine professional management, diversification, and simplicity — making them ideal for beginners and experts alike.

## What Is a Mutual Fund?

A mutual fund pools money from thousands of investors and uses it to buy a diversified portfolio of stocks, bonds, or other assets. A professional fund manager makes the investment decisions.

**You invest ₹5,000 → Fund pools with others → Buys 50+ stocks → Your investment grows with the portfolio.**

## Types of Mutual Funds

### By Asset Class
| Type | Invests In | Risk | Returns |
|---|---|---|---|
| Equity Fund | Stocks | High | 12-15% long-term CAGR |
| Debt Fund | Bonds, FDs | Low-Medium | 6-9% |
| Hybrid Fund | Mix of both | Medium | 9-12% |
| Liquid Fund | Money market | Very Low | 4-6% |

### By Management Style
- **Active Funds** — fund manager picks stocks to beat the market. Higher fees (1-2% expense ratio).
- **Index Funds** — mirrors an index like Nifty 50. Very low fees (0.1-0.2% expense ratio).

## SIP: Systematic Investment Plan

SIP lets you invest a fixed amount monthly — as little as ₹500. You buy more units when markets are low (rupee-cost averaging) and fewer when markets are high.

**SIP = Habit + Discipline + Compounding**

₹5,000/month SIP for 20 years at 12% CAGR = **₹49.9 lakh** (invested only ₹12 lakh).

## How to Choose a Fund

1. **Define your goal and time horizon** — less than 3 years? Debt funds. More than 5 years? Equity funds.
2. **Match risk** — aggressive investors: small/mid cap. Conservative: large cap or hybrid.
3. **Check expense ratio** — lower is better. Index funds win here.
4. **Look at rolling returns** — not point-to-point returns which can be misleading.
5. **Invest via Direct plan** — saves 0.5-1% annually vs Regular plans.

## Key Takeaways

- Mutual funds are SEBI-regulated — your money is safe from fund house insolvency.
- SIP through Direct plans on Groww, Zerodha Coin, or MFcentral saves significant fees.
- ELSS (Equity Linked Savings Scheme) funds offer tax deduction under Section 80C.
  $md$,
  'BEGINNER', 9, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'etfs'),
  'ETFs: The Smart Investor''s Best Friend',
  'etfs-the-smart-investors-best-friend',
  'Understand what ETFs are, how they differ from mutual funds, and why low-cost index ETFs may be the best investment for most people.',
  $md$
# ETFs: The Smart Investor's Best Friend

Exchange-Traded Funds (ETFs) are one of the most significant financial innovations of the past few decades. Warren Buffett recommends them. John Bogle built a trillion-dollar empire on them. Here is why.

## What Is an ETF?

An ETF is a basket of securities (stocks, bonds, gold) that trades on a stock exchange like a regular share. Unlike mutual funds, you can buy and sell ETFs intraday at market prices.

**Popular ETFs in India:**
- **Nifty 50 ETF** (Nippon, HDFC, SBI) — tracks Nifty 50 index.
- **Gold ETF** — tracks domestic gold prices.
- **Nifty Next 50 ETF** — exposure to 51st to 100th largest companies.
- **Bharat Bond ETF** — invests in public sector bonds.

## ETF vs Mutual Fund: Key Differences

| Feature | ETF | Mutual Fund |
|---|---|---|
| Trading | Stock exchange, intraday | Once per day at NAV |
| Minimum investment | 1 unit (~₹200-300) | ₹500 (SIP) |
| Expense ratio | 0.05% – 0.20% | 0.10% – 2.00% |
| SIP facility | Not always available | Yes, widely available |
| Transparency | Real-time | Daily NAV only |

## Why ETFs Beat Most Active Funds

Over any 10-year period, 85-90% of actively managed equity funds underperform their benchmark index after fees. A Nifty 50 ETF with 0.05% expense ratio will outperform most funds simply by being cheap and consistent.

## How to Invest in ETFs

1. Open a Demat account (Zerodha, Upstox, Groww).
2. Search for your ETF by ticker (NIFTYBEES, GOLDBEES).
3. Buy during market hours (9:15 AM – 3:30 PM IST).
4. Review portfolio annually — rebalance if needed.

## Key Takeaways

- ETFs offer professional diversification at near-zero cost.
- Nifty 50 and Nifty Next 50 ETFs are excellent core portfolio holdings.
- Think of ETFs as the boring, reliable vehicle that wins the race over 20 years.
  $md$,
  'INTERMEDIATE', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'bonds'),
  'Bonds: The Safe Harbor of Your Portfolio',
  'bonds-the-safe-harbor-of-your-portfolio',
  'Understand how bonds work, the different types available in India, and how to use them to reduce portfolio risk.',
  $md$
# Bonds: The Safe Harbor of Your Portfolio

When the stock market crashes, bond investors sleep soundly. Bonds are the steady, reliable counterpart to volatile equities — and every investor should understand them.

## What Is a Bond?

A bond is a loan you give to a borrower (government or corporation). In return, they pay you **interest** (called a coupon) at regular intervals and return your **principal** at maturity.

**Example:** You buy an RBI bond for ₹1,00,000 at 7.5% annual interest for 7 years. You receive ₹7,500 every year and ₹1,00,000 back at the end.

## Types of Bonds in India

### Government Securities (G-Secs)
Issued by the Reserve Bank of India on behalf of the central government. Zero credit risk (the government cannot default on INR obligations).

- **RBI Floating Rate Savings Bond** — 7.35% (2024 rate), interest paid every 6 months.
- **Sovereign Gold Bonds (SGBs)** — gold-linked, 2.5% annual interest + gold price appreciation.

### State Development Loans (SDLs)
Bonds issued by state governments. Slightly higher yield than G-Secs, still very safe.

### Corporate Bonds
Issued by companies. Higher yield but higher credit risk. Rated by CRISIL, ICRA, CARE.

| Rating | Risk | Typical Yield (2024) |
|---|---|---|
| AAA | Very Low | 7-8% |
| AA | Low | 8-9% |
| A | Moderate | 9-11% |
| BBB and below | High | 11%+ |

## Bond Pricing: The Inverse Relationship

When interest rates rise, existing bond prices fall. When interest rates fall, bond prices rise.

> If you hold bonds to maturity, price fluctuations do not matter — you receive the full coupon and principal.

## How to Buy Bonds in India

- **RBI Retail Direct** — buy G-Secs directly from RBI with no intermediary.
- **Zerodha Coin / HDFC Securities** — for retail corporate bonds.
- **Debt mutual funds** — indirect exposure across a portfolio of bonds.

## Key Takeaways

- Government bonds are the safest investment in India.
- Bonds balance equity risk in your portfolio — classic 60% equity / 40% bonds allocation.
- Always check credit ratings before buying corporate bonds.
  $md$,
  'INTERMEDIATE', 8, true, 1
);
