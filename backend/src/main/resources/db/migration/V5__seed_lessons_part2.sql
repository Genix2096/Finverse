-- FinVerse Phase 3: Seed Lessons (Part 2 — Lessons 9-15)
-- Migration: V5__seed_lessons_part2.sql

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'insurance'),
  'Life Insurance: How Much Cover Do You Really Need?',
  'life-insurance-how-much-cover-you-need',
  'Cut through the confusion of LIC agents and online plans. Learn term insurance vs endowment, and calculate your ideal coverage.',
  $md$
# Life Insurance: How Much Cover Do You Really Need?

Insurance is bought out of love — for the people who depend on you financially. Yet most Indians are dangerously underinsured, or worse, paying for the wrong kind of insurance.

## Term Insurance: The Gold Standard

A term plan is pure life insurance. You pay a premium; if you die during the term, your family receives the sum assured. If you survive, you get nothing back — and that is perfectly fine.

**Why?** Because the low premium frees money for investing. A ₹1 crore term plan costs ₹12,000-18,000/year for a 30-year-old. The same ₹1 crore endowment plan costs ₹80,000+/year.

## How Much Cover Do You Need?

**Rule of Thumb:** 10-15x your annual income.

**Better Method — DIME Formula:**
- **D**ebt — all outstanding loans (home, car, personal)
- **I**ncome — 10 years of current annual income
- **M**ortgage — remaining home loan if not in Debt above
- **E**ducation — estimated cost of children's education

₹12 LPA income × 10 + ₹30L home loan + ₹20L education = **₹1.7 crore minimum cover**

## Endowment Plans: Why to Avoid Them

Traditional LIC endowment plans mix insurance and investment. The result: poor insurance coverage AND poor investment returns (4-6% IRR). Separate them — buy term for protection, mutual funds for growth.

## Key Riders to Consider

- **Critical Illness Rider** — lump sum on diagnosis of cancer, heart attack, etc.
- **Accidental Death Benefit** — additional payout on accidental death.
- **Waiver of Premium** — premiums waived if you become permanently disabled.

## Health Insurance

A separate health/mediclaim plan is non-negotiable. Medical inflation in India is 14% annually. A ₹5 lakh cover was sufficient in 2010; today ₹20-25 lakh is the minimum for a family.

## Key Takeaways

- Buy term insurance for pure life cover — avoid endowment and ULIPs.
- Get covered before 35 to lock in low premiums for life.
- Health insurance is equally important — do not rely solely on employer coverage.
  $md$,
  'BEGINNER', 8, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'taxation'),
  'Income Tax Basics: Understand Before You File',
  'income-tax-basics-understand-before-you-file',
  'Decode the Indian income tax system — slabs, deductions under 80C, HRA, and the new vs old regime choice that saves you thousands.',
  $md$
# Income Tax Basics: Understand Before You File

The income tax system seems complex but the fundamentals are straightforward. Understanding them can save you ₹30,000 – ₹1,50,000 or more every year.

## Income Tax Slabs (FY 2024-25)

### New Tax Regime (Default)
| Income Slab | Tax Rate |
|---|---|
| Up to ₹3 lakh | Nil |
| ₹3L – ₹7L | 5% |
| ₹7L – ₹10L | 10% |
| ₹10L – ₹12L | 15% |
| ₹12L – ₹15L | 20% |
| Above ₹15L | 30% |

*Rebate u/s 87A: Zero tax if total income ≤ ₹7 lakh.*

### Old Tax Regime
Lower rates but allows deductions under Sections 80C, 80D, HRA, etc. Better for those with significant investments and home loan.

## Key Deductions (Old Regime)

### Section 80C — ₹1.5 Lakh Limit
- PPF, ELSS funds, EPF contribution
- Life insurance premiums
- Home loan principal repayment
- Children's tuition fees

### Section 80D — Health Insurance
- ₹25,000 for self + family (₹50,000 if claiming for senior citizen parents)

### HRA — House Rent Allowance
If you live in a rented house, claim HRA exemption. Calculated as lowest of:
1. Actual HRA received
2. 40-50% of basic salary (50% for metro cities)
3. Actual rent paid minus 10% of basic salary

### Home Loan Benefits
- Section 24(b): ₹2 lakh deduction on home loan interest
- Section 80EEA: Additional ₹1.5 lakh for affordable housing

## Old vs New Regime: Which to Choose?

Choose **Old Regime** if your total eligible deductions exceed:
- **₹3.75 lakh** for income of ₹15L+
- **₹2.5 lakh** for income of ₹10L-15L

Otherwise, the **New Regime** is simpler and usually better.

## Key Takeaways

- File your ITR by July 31 (for non-audit cases) — late filing attracts penalties.
- Submit investment proofs to your employer by February to avoid excess TDS.
- Track all deductions year-round — do not scramble in March.
  $md$,
  'INTERMEDIATE', 9, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'loans'),
  'Personal Loans: Borrow Smart, Not Blind',
  'personal-loans-borrow-smart-not-blind',
  'When a personal loan makes sense, how interest is really calculated, and the hidden costs that make cheap loans expensive.',
  $md$
# Personal Loans: Borrow Smart, Not Blind

A personal loan is one of the most flexible — and most dangerous — financial products available. Used wisely, it can bridge a genuine gap. Used carelessly, it becomes a debt trap.

## What Is a Personal Loan?

An unsecured loan (no collateral required) typically offered by banks and NBFCs for 1-5 years. Interest rates range from 10% to 36% per annum depending on your credit score and lender.

## The Real Cost: Understanding APR

Banks advertise a flat rate but charge on reducing balance. Always ask for the **Effective Annual Rate (EAR)** or **APR**.

**Example:**
- Loan: ₹5,00,000 at 14% for 3 years
- EMI: ~₹17,090/month
- Total payment: ₹6,15,240
- Total interest paid: ₹1,15,240 (23% of principal!)

**Hidden charges to check:**
- Processing fee: 1-3% of loan amount
- Prepayment penalty: 2-5% of outstanding
- Late payment penalty: 2-3% per month

## When a Personal Loan Is Justified

✅ Medical emergency (better than selling investments)  
✅ Consolidating high-interest credit card debt (if rate is lower)  
✅ Essential home repair that cannot wait  

## When to Avoid a Personal Loan

❌ Buying consumer electronics, gadgets, or furniture  
❌ Funding a vacation or wedding  
❌ Investing in stocks or crypto  
❌ Paying off another personal loan (debt juggling)

## Loan vs Credit Card: Which Is Cheaper?

| Feature | Personal Loan | Credit Card EMI |
|---|---|---|
| Interest Rate | 10-18% | 13-20% |
| Tenure | 1-5 years | 3-24 months |
| Foreclosure | Penalty possible | Usually free |

## Improving Your Loan Terms

- A **CIBIL score above 750** gets you the best rates.
- Apply to your existing bank — they have your transaction history.
- Compare rates on Bankbazaar or PaisaBazaar before applying.
- Shorter tenure = less total interest, higher EMI.

## Key Takeaways

- Always calculate total cost of borrowing, not just EMI.
- An emergency fund eliminates the need for most personal loans.
- If you must borrow, compare at least 3-5 lenders before committing.
  $md$,
  'INTERMEDIATE', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'credit-score'),
  'How to Build and Protect Your CIBIL Score',
  'how-to-build-and-protect-cibil-score',
  'Your credit score is your financial passport. Learn how CIBIL scores are calculated, what damages them, and how to improve yours.',
  $md$
# How to Build and Protect Your CIBIL Score

Your CIBIL score is a 3-digit number (300-900) that determines whether banks trust you with their money. A score above 750 opens doors; below 650 closes them.

## How Your CIBIL Score Is Calculated

| Factor | Weight |
|---|---|
| Payment History (on-time payments) | 35% |
| Credit Utilization Ratio | 30% |
| Length of Credit History | 15% |
| Credit Mix (cards + loans) | 10% |
| New Credit Inquiries | 10% |

## What Damages Your Score

- **Late or missed EMI payments** — even one 30-day late payment drops score by 50-100 points.
- **High credit card utilization** — using more than 30% of your credit limit regularly.
- **Multiple loan applications in a short period** — each hard inquiry lowers score slightly.
- **Defaulting or settling a loan** — stays on record for 7 years and tanks your score severely.
- **Closing your oldest credit card** — reduces credit history length.

## What Builds Your Score

✅ Pay every EMI and credit card bill on the due date (or before)  
✅ Keep credit card utilization below 30% (ideally 10%)  
✅ Maintain a mix of secured (home loan) and unsecured (credit card) credit  
✅ Do not close old credit cards — use them once a month for a small purchase  
✅ Check your CIBIL report annually at cibil.com (one free report per year)

## Building Credit from Scratch

If you have no credit history:
1. Get a **secured credit card** (against FD as collateral).
2. Use it for small monthly purchases.
3. Pay the full bill every month.
4. After 12 months, apply for a regular unsecured card.

## Disputing Errors on Your Report

Errors in CIBIL reports are common — wrong loan amounts, accounts not belonging to you. Dispute them directly on cibil.com. Resolution takes 30-45 days but can significantly improve your score.

## Key Takeaways

- A 750+ CIBIL score saves lakhs in interest over your lifetime.
- Never miss an EMI — set standing instructions from your bank.
- Check your CIBIL report for free annually at cibil.com.
  $md$,
  'BEGINNER', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'retirement-planning'),
  'Why You Must Start Retirement Planning in Your 20s',
  'why-start-retirement-planning-in-20s',
  'Retirement feels distant at 25 — but the math shows that every decade of delay costs you crores. Here is how to start now.',
  $md$
# Why You Must Start Retirement Planning in Your 20s

The most powerful force in retirement planning is time. Start at 25 and retire comfortably on ₹30,000/year invested. Start at 35 and need ₹1,00,000+/year for the same corpus. That is the compounding gap.

## The Compounding Reality

| Start Age | Monthly Investment | At 12% CAGR | Corpus at 60 |
|---|---|---|---|
| 25 | ₹5,000 | 35 years | **₹1.76 crore** |
| 30 | ₹5,000 | 30 years | ₹99 lakh |
| 35 | ₹5,000 | 25 years | ₹53 lakh |
| 40 | ₹5,000 | 20 years | ₹27 lakh |

The person who starts at 25 ends up with 6.5x more than the person who starts at 40 — investing the same amount every month.

## How Much Do You Need to Retire?

**The 25x Rule (4% Withdrawal Rate):**  
Corpus needed = Annual retirement expenses × 25

If you need ₹60,000/month (₹7.2L/year) in retirement:  
**Required corpus = ₹7.2L × 25 = ₹1.8 crore** (in today's money)

Adjust for inflation (assume 6% annually) for future corpus requirement.

## Best Retirement Instruments in India

### EPF (Employee Provident Fund)
Mandatory for salaried employees. Both employer and employee contribute 12% of basic salary. Interest rate ~8.1% (FY24), tax-free on maturity after 5 years.

### PPF (Public Provident Fund)
₹500 to ₹1.5L per year. 15-year lock-in. Interest ~7.1% (FY24). EEE status — Exempt-Exempt-Exempt (contribution, interest, maturity all tax-free).

### NPS (National Pension System)
Market-linked pension scheme. Additional ₹50,000 deduction under Section 80CCD(1B) beyond 80C limit. Annuity at 60 provides monthly pension.

### ELSS Mutual Funds
Equity exposure with 3-year lock-in. Best long-term growth vehicle for the corpus building phase.

## Key Takeaways

- Start a retirement SIP today — even ₹2,000/month makes a massive difference.
- EPF + PPF + NPS gives you a solid tax-efficient retirement foundation.
- Increase SIP amount by 10% every year as your income grows (step-up SIP).
  $md$,
  'INTERMEDIATE', 8, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'emergency-fund'),
  'Building Your Emergency Fund: The Financial Safety Net',
  'building-your-emergency-fund',
  'An emergency fund is the foundation of financial security. Learn how much to save, where to keep it, and when to use it.',
  $md$
# Building Your Emergency Fund: The Financial Safety Net

Before you invest a single rupee in stocks or mutual funds, you need an emergency fund. It is the bedrock of every financial plan — without it, one unexpected event wipes out years of progress.

## What Is an Emergency Fund?

A dedicated pool of liquid cash reserved for genuine emergencies. It is not for vacations, shopping sales, or "great investment opportunities."

**Real emergencies:**
- Job loss or salary delay
- Medical hospitalization
- Critical car or home repair
- Family crisis requiring immediate travel

## How Much Do You Need?

**The Standard Formula:** 3-6 months of essential monthly expenses (not income).

| Life Situation | Recommended Fund |
|---|---|
| Single, no dependents, stable job | 3 months |
| Married, 1 income, children | 6 months |
| Self-employed or freelancer | 9-12 months |
| High job risk sector | 6-9 months |

**Example:** Essential expenses = ₹35,000/month → Emergency fund = ₹1,05,000 – ₹2,10,000

## Where to Keep Your Emergency Fund

The two requirements: **Safety + Liquidity**. Returns are secondary.

| Option | Accessibility | Returns | Best For |
|---|---|---|---|
| Savings account (SB) | Instant | 2.5-7% | First ₹50K |
| Liquid mutual fund | T+1 day | 5-7% | Bulk of fund |
| Overnight FD / Sweep-in | Instant | 4-6% | Alternative to SB |
| Fixed Deposit | 1-7 days (with penalty) | 6-8% | Stable portion |

**Avoid:** Stocks, equity mutual funds, real estate — these can lose value when you need money most.

## Building It Step by Step

1. **Set a target amount** — calculate your 3-month expense figure.
2. **Open a separate account** — do not mix with your regular account.
3. **Automate a monthly transfer** — ₹5,000-15,000/month until you reach the target.
4. **Replenish after use** — treat replenishment as a financial emergency.

## Key Takeaways

- Build your emergency fund before starting SIPs or stock investing.
- Keep it in a liquid fund or high-interest savings account — not stuffed under a mattress.
- Having 6 months of expenses saved eliminates 90% of financial anxiety.
  $md$,
  'BEGINNER', 7, true, 1
);

INSERT INTO lessons (id, category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, published, display_order)
VALUES (
  gen_random_uuid(),
  (SELECT id FROM categories WHERE slug = 'investing-basics'),
  'The Beginner''s Complete Guide to Investing',
  'beginners-complete-guide-to-investing',
  'Everything you need to know to make your first investment — asset classes, risk tolerance, diversification, and the right mindset.',
  $md$
# The Beginner's Complete Guide to Investing

Investing is simply putting money to work so it grows while you sleep. Every financially successful person invests — not because they are lucky or smart, but because they understand how it works.

## Why You Must Invest (Not Just Save)

Inflation in India averages 5-6% annually. Money in a savings account at 3.5% loses purchasing power every year.

**₹1,00,000 today = ₹74,000 in purchasing power after 10 years at 6% inflation.**

Investing in assets earning 10-15% annually grows ₹1,00,000 to ₹2,59,000 in 10 years at 10% CAGR.

## The Main Asset Classes

### Cash & Equivalents
Bank accounts, FDs, liquid funds. Safe but low-returning. Hold only your emergency fund + short-term goals here.

### Debt (Fixed Income)
Bonds, corporate FDs, debt mutual funds. Medium safety, medium returns (6-9%). Good for 1-5 year goals.

### Equity (Stocks)
Stocks and equity mutual funds. High volatility but highest long-term returns (12-15%). For 5+ year goals.

### Gold
Inflation hedge. 7-10% long-term returns. Keep 5-10% of portfolio as gold (ETF or SGB, not physical).

### Real Estate
Good long-term asset but illiquid. Only after building other asset classes. REITs offer liquid real estate exposure.

## Understanding Risk Tolerance

Ask yourself: **If my portfolio dropped 30% in 6 months, what would I do?**
- Sell everything → **Conservative** — stick to debt-heavy allocation
- Do nothing → **Moderate** — balanced equity + debt
- Buy more → **Aggressive** — high equity allocation is appropriate

## Asset Allocation by Age

A simple rule: **100 minus your age = equity percentage.**
- Age 25: 75% equity, 25% debt
- Age 40: 60% equity, 40% debt
- Age 55: 45% equity, 55% debt

## The Investing Mindset

1. **Start early** — time is your greatest asset.
2. **Stay consistent** — SIP beats timing the market every time.
3. **Ignore noise** — market falls are opportunities, not catastrophes.
4. **Think decades, not days** — wealth is built in years, not trades.
5. **Keep costs low** — expense ratios, brokerage, taxes eat returns.

## Your First Investment Action Plan

1. Open a Demat account on Zerodha or Groww.
2. Start a SIP of ₹1,000-5,000/month in a Nifty 50 index fund.
3. Build emergency fund simultaneously (liquid fund or savings account).
4. After 6 months, add a mid-cap or flexi-cap fund.
5. Review portfolio annually — rebalance if drift exceeds 5%.

## Key Takeaways

- Investing is not gambling when you understand what you own and why.
- Index funds and mutual fund SIPs are the best starting point for 99% of people.
- The investor who does simple things consistently beats the clever trader almost every time.
  $md$,
  'BEGINNER', 10, true, 1
);
