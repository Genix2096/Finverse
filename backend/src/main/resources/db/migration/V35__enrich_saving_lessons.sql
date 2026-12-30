-- ============================================================
-- FinVerse — V35: Longer Saving lessons, with visuals
--
-- * Rewrites the 6 Saving lessons. Slugs and ids stay the same, so links,
--   bookmarks and progress are kept.
-- * Adds 3 lessons, puts the category in teaching order, and gives every
--   Saving lesson 5 quiz questions about its own content.
--
-- Blocks marked ```visual hold JSON that the lesson page draws. The format is
-- described in frontend/lib/lesson-visuals.ts.
--
-- Rates and tax rules were checked in December 2026.
-- Rollback guidance: docs/migrations/U35__rollback_enrich_saving_lessons.sql
-- ============================================================

-- ── 1. The Art of Saving ──────────────────────────────────────────

UPDATE lessons SET
  description = 'Build a saving system that works on its own: pay yourself first, give every rupee a goal, and save part of each raise.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Saving sounds simple: spend less than you earn. Yet many people with good salaries reach the last week of the month with nothing left. The reason is rarely laziness. It is that saving is usually the last thing to happen, after rent, food, shopping and weekends have all taken their share.

This lesson shows you how to turn that around, so that saving happens first and needs no willpower.

## Why saving feels hard

Three things work against you every month.

- **Today feels more real than tomorrow.** A dinner tonight is easy to picture. Money for a problem three years away is not. Psychologists call this *present bias*.
- **Spending grows with income.** You get a raise, then a better phone, then a bigger flat. This is *lifestyle inflation*. Your salary went up, but the amount left over did not.
- **"Saving for the future" is too vague.** A goal with no name, amount or date is easy to skip.

Notice that none of these is about maths. That is why the answer is a system, not more discipline.

## Pay yourself first

Most people follow this order: earn, spend, then save whatever is left. The trouble is that there is usually nothing left.

Paying yourself first swaps the last two steps. On salary day, an automatic transfer moves your savings to a separate account. You then live on the rest.

```visual
{"type":"flow","title":"What happens on salary day","steps":[{"title":"Salary arrives","text":"₹60,000 reaches your main account on the 1st."},{"title":"Savings leave first","text":"₹12,000 moves out automatically on the 2nd."},{"title":"You spend the rest","text":"₹48,000 covers bills, food and fun, with no guilt."}],"caption":"The transfer happens before you have a chance to spend the money."}
```

A separate account matters. If savings sit beside your spending money, your balance looks bigger than it is and you will use it.

## How much should you save?

A common starting point is **20% of your take-home pay**. Treat it as a direction, not a pass mark. If rent and loans take most of your income, 5% is a real beginning. If you live with your parents, you may manage 40%.

What matters most is your *savings rate*: the share of your income that you keep.

> Savings rate = amount saved ÷ take-home pay × 100

Someone saving ₹12,000 from ₹60,000 has a savings rate of 20%. Someone saving ₹15,000 from ₹1,50,000 saves more rupees, but only 10%. The first person is building a stronger habit.

Here is what different rates become for a take-home pay of ₹60,000 over five years.

```visual
{"type":"bar","title":"Savings after 5 years on ₹60,000 a month","unit":"inr","x":["Save 10%","Save 20%","Save 30%"],"xLabel":"Savings rate","series":[{"name":"Total saved","values":[426341,852681,1279022]}],"caption":"Assumes the money earns 6.5% a year before tax and the salary never changes."}
```

## Give every rupee a job

Money with a purpose is harder to spend on something else. Sort your goals by when you need the money, because time decides where it should be kept.

| When you need it | Examples | Where it can wait |
|---|---|---|
| Any day | Emergency fund | Savings account, sweep-in deposit |
| Within 1 year | Insurance premium, festival, trip | Recurring deposit, short fixed deposit |
| 1 to 3 years | Course fees, wedding, two-wheeler | Fixed deposits |
| 3 to 5 years | Car, home down payment | Fixed deposits, debt funds |
| More than 5 years | Retirement, a child's education | PPF, equity funds |

The rule behind the table is simple: **money you need soon should not be somewhere its value can fall.** Money you will not touch for many years can accept ups and downs in return for more growth.

If you have no emergency fund yet, make that your first goal. Without one, every surprise bill breaks the rest of your plan.

## Worked example: Asha's raise

Asha takes home ₹60,000 and saves ₹12,000. She gets a raise of ₹6,000.

- **Option A:** she upgrades her lifestyle and spends all of it. She still saves ₹12,000, so her savings rate *falls* from 20% to about 18%.
- **Option B:** she saves half of the raise. She now saves ₹15,000 from ₹66,000, which is about 23%. She also has ₹3,000 more to enjoy every month.

In Option B her life still gets better. She simply never gets used to spending the other half. Saving part of each raise is the least painful way to save more, because you are not giving up anything you already have.

## Small habits that help

1. **Wait 48 hours before unplanned purchases.** Choose a limit, say ₹2,000. Many wants fade in two days.
2. **Check subscriptions twice a year.** Cancel what you have not used in the last month. You can always come back.
3. **Move windfalls the same day.** Send at least half of a bonus, refund or gift to a goal before it blends into your spending.
4. **Rename your accounts.** "Goa trip" is harder to raid than "Savings 2". Many banking apps allow this.

## Questions people ask

**What if my income changes every month?** Save a percentage instead of a fixed amount. If you decide on 15%, then a ₹40,000 month saves ₹6,000 and a ₹70,000 month saves ₹10,500. Move the money on the day each payment arrives. In good months, try to build up one month of expenses, so that a slow month does not force you to stop.

**Should I save or repay my loan first?** Look at the interest rate. A credit card or an instant app loan usually costs far more than any savings product pays, so clear it first. A home loan or education loan costs much less. With those, you can keep paying the normal instalment and save at the same time.

**My family depends on my salary. How can I save?** Start by treating the money you send home as a fixed bill, like rent. Then save a small share of what remains, even ₹500. A small fund protects your family as much as it protects you, because one hospital visit will not turn into a loan.

## Common mistakes

- **Starting too big.** Saving 40% for one month and then giving up is worse than saving 10% for years.
- **Saving while carrying card debt.** Card interest is often above 36% a year. No savings product pays anything close, so keep a small emergency buffer and clear the card first.
- **Saving only by cutting.** There is a floor to how little you can spend. Raising your income and keeping part of the increase has no such limit.
- **Never looking at the plan again.** Review the transfer amount whenever your pay or your rent changes.

## Try this today

Open your banking app and set up one automatic transfer for the day after your next salary. Choose an amount so small that you will not miss it. Increase it by a little every three months.

## Key takeaways

- Save first and spend what is left, not the other way round.
- Automate the transfer, and keep savings away from your spending account.
- Track your savings rate, not only the rupee amount.
- Match each goal to a place that suits how soon you need the money.
- Save part of every raise before you get used to spending it.
$md$
WHERE slug = 'the-art-of-saving-strategies';

-- ── 2. Sinking Funds (new) ────────────────────────────────────────

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'saving'),
  'Sinking Funds: Save for Big Bills Before They Arrive',
  'sinking-funds-save-for-planned-expenses',
  'Insurance, festivals, school fees and trips are not surprises. Learn to split them into small monthly amounts so they never hurt.',
  $md$
Your car insurance is due every June. Diwali comes every year. The school asks for fees each April. None of these is a surprise, yet they often feel like emergencies because the whole amount lands in a single month.

A **sinking fund** fixes this. You take a bill you know is coming, divide it by the months you have left, and put that much aside every month. When the bill arrives, the money is already there.

## Sinking fund or emergency fund?

People often mix these up, and then use one for the other.

| | Sinking fund | Emergency fund |
|---|---|---|
| **Purpose** | Costs you expect | Costs you cannot predict |
| **Examples** | Insurance, trips, gifts, a new phone | Job loss, hospital bill, urgent repair |
| **Size** | The exact cost of the item | Several months of essential expenses |
| **What happens to it** | Spent on purpose, then refilled | Left alone unless something goes wrong |

If you pay for a holiday from your emergency fund, you have no protection when a real emergency comes. Keeping the two apart protects both.

## How to build one

```visual
{"type":"flow","title":"From big bill to small habit","steps":[{"title":"List the bills","text":"Write down every cost that comes once or twice a year."},{"title":"Divide by the months","text":"Cost ÷ months left = what to save each month."},{"title":"Automate it","text":"Move the total on salary day to a separate account."}]}
```

The best way to find these costs is to scroll through the last twelve months of your bank statement. Look for anything that does not appear every month. Most people find more than they expect:

- Insurance premiums for health, life and vehicles
- Festival shopping, gifts and weddings
- School or tuition fees, books and uniforms
- Vehicle servicing and tyres
- Annual subscriptions and memberships
- Travel to your home town
- Replacing a phone, laptop or appliance

## Worked example: Meera's year

Meera takes home ₹55,000 a month. Her statement shows three yearly costs.

| Item | Cost | Saved each month |
|---|---|---|
| Insurance premiums | ₹12,000 | ₹1,000 |
| Festival gifts and clothes | ₹18,000 | ₹1,500 |
| Family trip | ₹30,000 | ₹2,500 |
| **Total** | **₹60,000** | **₹5,000** |

```visual
{"type":"share","title":"Where Meera's ₹5,000 a month goes","unit":"inr","parts":[{"name":"Family trip","value":2500},{"name":"Festival gifts and clothes","value":1500},{"name":"Insurance premiums","value":1000}]}
```

Before this, Meera paid for the trip with her credit card and took four months to clear it, with interest. Now the same trip costs her exactly ₹30,000 and she returns home with no bill waiting.

She does not need three bank accounts. One account and a simple note of how much belongs to each goal is enough. If your bank app lets you create separate pots or goals, use those.

## Work out your own number

Move the sliders to match something you are planning for.

```visual
{"type":"calculator","name":"goal","title":"How much should I set aside each month?","caption":"Assumes you save at the start of each month and interest is added monthly. Tax on the interest is not included."}
```

Try changing only the interest rate. Over a year or less, it hardly matters. ₹60,000 in twelve months needs ₹5,000 a month with no interest at all, and about ₹4,830 at 6.5%. For short goals, **regular saving does nearly all the work**, so do not take risks to chase a higher return.

## Where to keep the money

Pick a place where the value cannot fall and the money is ready on time.

- **Needed within 3 months:** a separate savings account.
- **Needed in 6 to 12 months:** a recurring deposit that matures just before the bill. Most banks offer them from six months upwards.
- **Needed in 1 to 3 years:** a recurring deposit, or fixed deposits for lump sums.

Shares and equity funds are not suitable here. They can drop just when the school fees are due, and the school will not wait for the market to recover.

## What if you are starting late?

Suppose it is March and an ₹18,000 premium is due in June. Three months means ₹6,000 a month, which may be too much. You have a few honest options:

1. Save what you can now, and cover the gap by cutting something for one month.
2. Ask whether the bill can be paid in parts. Check the total first, because paying monthly or quarterly often costs a little more.
3. Pay it this once, then start next year's fund the very next month. You will have twelve months instead of three.

The first year is always the hardest. After that, every bill you pay is followed by a full year to prepare for the next one.

## Questions people ask

**Should I pay off debt before starting a sinking fund?** Do both, but keep the fund small. If you put everything into your card bill and nothing aside for the insurance premium, the premium will go straight back on the card. Cover the bills you cannot avoid, and send the rest to the debt.

**What if I need less than I saved?** Leave the extra in the fund. It gives you a head start on next year. If the goal was a one-time purchase, move what is left to your emergency fund or to the next goal on your list.

**Can I use a "no-cost EMI" instead?** An EMI splits the cost *after* you buy, while a sinking fund splits it *before*. With the fund, you can still change your mind, wait for a sale, or bargain with the full amount in hand. "No-cost" plans may also include a processing fee, or make you give up a discount you would have received for paying at once. Compare the total amount paid, not the monthly figure.

**What about a big goal, such as a car?** The method is the same, only longer. A ₹3,00,000 down payment in three years needs about ₹7,530 a month at 6.5%. Doing the sum early tells you whether the date is realistic, while you still have time to change it.

## Common mistakes

- **Forgetting price rises.** If the premium was ₹12,000 this year, plan for perhaps ₹13,000 next year. Adding 5% to 10% is a sensible cushion.
- **Making too many funds.** Ten tiny funds are tiring to track. Group small items into one called "yearly bills".
- **Stopping after the bill is paid.** The month after is the best time to begin again.
- **Borrowing from the fund.** If you do take money out, write down when you will put it back.

## Try this today

Find three costs from the past year that did not come monthly. Add them up and divide by twelve. That single number is what those "surprises" really cost you every month.

## Key takeaways

- A sinking fund is for costs you know about. An emergency fund is for costs you do not.
- Divide the cost by the months left, then automate the transfer.
- For goals under a year, steady saving matters far more than the interest rate.
- Keep the money somewhere safe that is ready before the due date.
- Start the next fund the month after the bill is paid.
$md$,
  'BEGINNER', 6, 2, TRUE
);

-- ── 3. The Power of Compounding ───────────────────────────────────

UPDATE lessons SET
  description = 'See how interest earns its own interest, why starting early beats saving more, and how the same force makes debt grow.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
Plant a mango tree and the first few years are disappointing. Then the tree grows branches, the branches grow more branches, and one summer there is more fruit than you can eat. Money that is left alone behaves in much the same way. The reason is **compounding**: your returns start earning returns of their own.

## Interest on interest

Imagine you put ₹1,00,000 somewhere that earns 10% a year.

- **Year 1:** you earn ₹10,000. You now have ₹1,10,000.
- **Year 2:** you earn 10% of ₹1,10,000, which is ₹11,000. You now have ₹1,21,000.
- **Year 3:** you earn ₹12,100. You now have ₹1,33,100.

You did nothing new, but the interest went up each year. That is because last year's interest stayed in and became part of the amount that earns.

If you had taken the ₹10,000 out and spent it every year, you would earn exactly ₹10,000 forever. That is called **simple interest**. The gap between the two starts small and then becomes enormous. After 30 years, simple interest gives ₹4,00,000 in total. Compounding gives ₹17,44,940.

## See it for yourself

```visual
{"type":"calculator","name":"compounding","title":"Watch the gap open up","caption":"Interest is added once a year. Real returns change from year to year, and tax and inflation are not included."}
```

Try three things:

1. Set the time to 5 years. The two lines almost touch.
2. Slide it slowly to 30 years. Watch how the top line bends upwards.
3. Return to 20 years and raise the rate by 2%. A small change in rate makes a large difference when there is plenty of time.

## The formula, in plain words

You do not need to memorise this, but it helps to see where the growth comes from.

$$\text{Final amount} = \text{Starting amount} \times (1 + \text{rate})^{\text{years}}$$

The years sit up high as a *power*. The rate and the starting amount matter, but time is the part that multiplies again and again. That is why time is your strongest tool, and why it is the one thing you cannot buy later.

## The Rule of 72

There is a shortcut for estimating how long money takes to double. Divide 72 by the yearly return.

| Yearly return | Roughly doubles in |
|---|---|
| 4% | 18 years |
| 6% | 12 years |
| 8% | 9 years |
| 12% | 6 years |

The same trick works for prices. If inflation is 6%, prices double in about 12 years. Your savings must at least keep up with that to hold their value.

## Worked example: Priya and Ravi

Both save ₹5,000 a month and both earn 10% a year. The only difference is *when*.

- **Priya** saves from age 22 to 32, then stops completely. She puts in ₹6 lakh.
- **Ravi** starts at 32 and saves until 62. He puts in ₹18 lakh.

```visual
{"type":"bar","title":"Priya saved for 10 years, Ravi for 30","unit":"inr","x":["Priya (started at 22)","Ravi (started at 32)"],"series":[{"name":"Money put in","values":[600000,1800000]},{"name":"Value at 62","values":[20487275,11396627]}],"caption":"Assumes a steady 10% a year, added monthly. No real investment grows this smoothly."}
```

Priya put in one third of the money and ended up with about ₹2.05 crore. Ravi has about ₹1.14 crore. Her money simply had ten more years to grow.

This is not a reason to feel bad if you are 35 or 45. It is a reason not to wait until next year. Ravi still turned ₹18 lakh into more than ₹1 crore.

## What does waiting cost you?

Set your own age and a monthly amount. Then see what a delay really costs.

```visual
{"type":"calculator","name":"delay","title":"The price of starting later","caption":"Compares starting today with waiting, saving the same amount each month until 60."}
```

Most people are surprised that the money lost is many times larger than the deposits they skipped. The early deposits are the ones with the longest time to grow.

## How often interest is added

Interest can be added yearly, quarterly, monthly or even daily. More often is slightly better, because each addition starts earning sooner. For ₹1,00,000 at 8% for 5 years:

| Interest added | Final amount |
|---|---|
| Yearly | ₹1,46,933 |
| Quarterly | ₹1,48,595 |
| Monthly | ₹1,48,985 |
| Daily | ₹1,49,176 |

The difference between yearly and daily is only about ₹2,200. The rate and the number of years matter far more, so do not choose a product just because it says "daily compounding".

## Compounding can work against you

The same force grows your debts. Many credit cards charge around 3.5% a month. If you owe ₹50,000 and pay nothing for a year, you will owe about **₹75,550**, before any late fees or taxes.

```visual
{"type":"line","title":"₹50,000 left unpaid at 3.5% a month","unit":"inr","x":["0","12","24","36"],"xLabel":"Month","series":[{"name":"Amount you owe","values":[50000,75553,114166,172513]}],"caption":"Late fees and GST would make the real amount higher."}
```

This is why clearing expensive debt comes before most investing. Paying off a debt at 40% is like earning a sure 40%.

## What helps compounding, and what stops it

Compounding needs three things: something that earns, time, and being left alone. In daily life, that means a few simple choices.

- **Choose growth over payouts** when you do not need the income. A cumulative fixed deposit and the "growth" option of a mutual fund both keep the earnings inside. A payout option sends them to you, and they are usually spent.
- **Reinvest when something matures.** When a deposit ends, the money often sits in a savings account for months. That is a pause in the growth. Decide where it will go before the date arrives.
- **Keep costs low.** A yearly fee compounds as well, but in the wrong direction. ₹1,00,000 growing at 10% for 30 years becomes ₹17.4 lakh. At 9%, after a 1% fee, it becomes only ₹13.3 lakh.
- **Have an emergency fund.** It may not look like part of compounding, but it is what stops you from breaking a long-term investment when the scooter needs repairs.

## Questions people ask

**Do share prices really compound?** Not in a neat line. A share fund may rise 25% one year and fall 15% the next. Over long periods the growth has built on itself, but no one can promise the rate. That is why the examples here use a steady number only to show the idea.

**I am already 40. Is it too late?** No. Twenty years is still a long time. ₹1,00,000 at 7% becomes about ₹3.87 lakh in 20 years. You may need to save a larger amount each month than a 25-year-old, and the calculator above will show you how much a further delay costs.

## Common mistakes

- **Taking the interest out.** Each withdrawal removes the amount and everything it would have earned later.
- **Waiting for a bigger salary.** ₹1,000 a month now teaches the habit and gets time on your side.
- **Chasing very high returns.** A large loss undoes years of growth. A fall of 50% needs a rise of 100% just to get back to the start.
- **Forgetting inflation and tax.** A big number in 30 years will buy less than it does today.

## Key takeaways

- Compounding means your returns earn returns of their own.
- Time matters more than any other part, so start early and leave the money alone.
- Divide 72 by the return to estimate how many years it takes to double.
- How often interest is added matters much less than the rate and the years.
- Expensive debt compounds too. Clear it first.
$md$
WHERE slug = 'power-of-compounding-indias-most-underused-wealth-tool';

-- ── 4. Fixed Deposits vs Recurring Deposits ───────────────────────

UPDATE lessons SET
  description = 'FD for a lump sum, RD for monthly saving. See how each earns interest, what tax you pay, and why the same rate gives different amounts.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
Fixed deposits and recurring deposits are where many Indian families begin saving. Both are easy to open, both promise a rate in advance, and both are offered by nearly every bank and post office. So which one should you use?

The short answer: **it depends on whether you already have the money.**

## The basic difference

| Your situation | What fits |
|---|---|
| You have a lump sum, such as a bonus or a matured deposit | Fixed deposit (FD) |
| You save a fixed amount from each salary | Recurring deposit (RD) |
| You have both | An FD for what you hold, and an RD for what comes next |

With a **fixed deposit**, you hand over one amount for a set time, from 7 days to 10 years. The rate is locked on the day you open it. Even if rates fall next month, yours does not change.

With a **recurring deposit**, you agree to pay in a fixed amount every month, usually for 6 months to 10 years. The rate is locked on the first day for every instalment. It is close to a savings habit with a promise attached.

## The same rate does not mean the same interest

Here is something many savers miss. Suppose a bank offers 6.5% on both, and you put ₹1,20,000 into each over one year.

```visual
{"type":"bar","title":"Interest on ₹1,20,000 after one year at 6.5%","unit":"inr","x":["FD, all on day one","RD, ₹10,000 a month"],"series":[{"name":"Interest earned","values":[7992,4286]}],"caption":"Interest is added every quarter, as most banks do. Before tax."}
```

The FD earns nearly twice as much. The bank is not cheating you. In the FD, all your money works for the full twelve months. In the RD, the first ₹10,000 works for twelve months, but the last ₹10,000 works for only one. On average, your money is there for about half the year.

This does **not** make an FD better. If you do not have ₹1,20,000 today, the FD is not an option. The fair comparison for an RD is leaving each month's savings in your bank account at a much lower rate.

## Choosing how you receive the interest

FDs come in two styles.

- **Cumulative:** interest is added back and paid at the end. This gives you compounding, so choose it if you do not need the money yet.
- **Payout:** interest is sent to your account every month or quarter. Retired people often use this for regular income. The total earned is lower because nothing is added back.

## How the interest is taxed

FD and RD interest is added to your income and taxed at your slab rate. You must report it every year, even on a cumulative deposit that has not paid out yet.

Banks also deduct tax in advance, called **TDS**, when your interest from that bank crosses a limit in a financial year:

| Who | TDS starts above | Rate |
|---|---|---|
| Below 60 | ₹50,000 | 10% |
| 60 and above | ₹1,00,000 | 10% |

If the bank does not have your PAN, the rate is 20%.

Two points save people from trouble:

- **TDS is not your final tax.** If you are in the 30% slab, you owe the difference. If you owe no tax at all, you can claim the TDS back in your return.
- **No TDS does not mean no tax.** Interest of ₹45,000 has no TDS, but it is still taxable income.

If your tax for the whole year will be zero, you can give the bank **Form 121** so that it does not deduct TDS. It replaced the older Forms 15G and 15H from April 2026.

## The tax-saving FD

A special five-year FD counts towards the deduction of up to ₹1.5 lakh a year under section 123 of the Income-tax Act, 2025, which most people still call by its old name, 80C. There are two catches:

- The deduction is only available in the **old tax regime**.
- The money is **locked for five years**. You cannot break it early or borrow against it.

If you have chosen the new regime, this FD gives you no tax benefit, so a normal FD is more flexible.

## Is your deposit safe?

Bank deposits, including FDs and RDs, are insured by DICGC, which is owned by the Reserve Bank of India. The cover is up to **₹5 lakh per person per bank**. That includes your principal *and* interest, across all your accounts and branches of that bank.

Company fixed deposits are different. They often pay more, but they have no such insurance. If the company fails, you could lose your money.

## Worked example: Farhan's plan

Farhan receives a ₹2,00,000 bonus and can also save ₹5,000 a month. His sister's wedding is in two years.

- He puts the bonus in a two-year FD at 6.5%. It grows to about **₹2,27,528**.
- He starts a two-year RD of ₹5,000. It grows to about **₹1,28,425**, of which ₹1,20,000 is his own money.
- Together he will have about **₹3,55,950** before tax, on a date he knows in advance.

He used both because he had both kinds of money.

## Questions people ask

**Can I take my money out early?** Usually yes. The bank pays interest for the time you stayed, less a penalty that is often 0.5% to 1%. If you need cash only for a short time, ask about a loan or overdraft against the FD instead. It normally costs a little more than your FD rate, and the deposit stays unbroken.

## Common mistakes

- **Missing RD instalments.** Most banks charge a small penalty, and may close the account after several misses. Choose an amount you can manage in a bad month.
- **Letting an FD renew by itself.** Many renew automatically for the same period at whatever the rate is that day. Set a reminder a week before it matures.
- **Choosing only by the highest rate.** Check that it is a bank, that your total stays within ₹5 lakh, and that the rate is for *your* period and age.
- **Using them for goals decades away.** After tax, deposits may barely keep up with rising prices.

## Try this today

Look at your savings account balance. Subtract one month of expenses. If what is left has been sitting there for months, compare it with your bank's one-year FD rate. In December 2026, large banks paid roughly 2.5% on savings accounts and 6.5% on a one-year FD.

## Key takeaways

- Use an FD for money you have now, and an RD for money you save monthly.
- At the same rate, an RD earns less because each instalment has less time.
- Interest is taxed at your slab rate, whether or not TDS was deducted.
- Tax-saving FDs help only in the old regime, and lock your money for five years.
- Deposits are insured up to ₹5 lakh per person per bank, including interest.
$md$
WHERE slug = 'fixed-deposits-vs-recurring-deposits';

-- ── 5. Small savings schemes (new) ────────────────────────────────

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'saving'),
  'Government Small Savings Schemes: PPF, NSC, SCSS and More',
  'government-small-savings-schemes-guide',
  'A plain guide to the schemes sold at post offices and banks: who each one is for, how long your money is locked, and how it is taxed.',
  $md$
Walk into any post office and you will see a poster full of short names: PPF, NSC, SCSS, KVP, SSY. They sound complicated, but each was designed for a particular kind of saver. Once you know who each one is for, choosing becomes easy.

## What makes them different from bank deposits

These are called **small savings schemes**. When you use one, you are lending to the Government of India, which promises to pay you back. That has three effects.

- **Safety does not depend on a bank.** The ₹5 lakh insurance limit that applies to bank deposits is not the ceiling here, because the government itself stands behind the money.
- **Rates are set by the government.** They are reviewed every three months, and may stay the same for years.
- **Rules are strict.** Most have limits on how much you can put in and when you can take it out.

## The main schemes at a glance

These rates are for October to December 2026.

| Scheme | Rate | Locked for | Best suited to |
|---|---|---|---|
| **PPF** (Public Provident Fund) | 7.1% | 15 years | Long-term, tax-free saving |
| **SSY** (Sukanya Samriddhi) | 8.2% | Until the girl is about 21 | A daughter under 10 |
| **SCSS** (Senior Citizens) | 8.2% | 5 years | Regular income after 60 |
| **NSC** (National Savings Certificate) | 7.7% | 5 years | A lump sum with no monthly income |
| **MIS** (Monthly Income) | 7.4% | 5 years | Monthly income at any age |
| **KVP** (Kisan Vikas Patra) | 7.5% | 115 months to double | A lump sum you can leave alone |
| **Post office RD** | 6.7% | 5 years | Small monthly saving, from ₹100 |

```visual
{"type":"bar","title":"Interest rates, October to December 2026","unit":"percent","x":["PPF","SSY","SCSS","NSC","MIS","KVP","RD"],"series":[{"name":"Yearly rate","values":[7.1,8.2,8.2,7.7,7.4,7.5,6.7]}],"caption":"Rates are reviewed every quarter, so check the current figure before you invest."}
```

For NSC, SCSS, MIS and KVP, the rate on the day you invest stays with you until maturity. For PPF and SSY, the rate can change every quarter and applies to your whole balance.

## The highest rate is not always the best

Look at PPF. At 7.1%, it seems weaker than NSC at 7.7%. But PPF interest is **tax-free**, while NSC interest is taxed at your slab rate.

```visual
{"type":"bar","title":"What you keep after tax, in the 30% slab","unit":"percent","x":["PPF","NSC","SCSS","MIS"],"series":[{"name":"Before tax","values":[7.1,7.7,8.2,7.4]},{"name":"After tax","values":[7.1,5.3,5.64,5.09]}],"caption":"Tax of 31.2%, which is 30% plus 4% cess. If you pay no tax, before and after are the same."}
```

For someone in the 30% slab, PPF leaves more than any of the others here. For a retired person who pays no tax, SCSS at 8.2% wins easily. **The best scheme depends on your tax slab, not only on the poster.**

## A closer look at three of them

### PPF: slow, steady and tax-free

You can put in from ₹500 to ₹1.5 lakh in a financial year. The account runs for 15 years and can be extended in blocks of five. Part of the money can be withdrawn from the seventh financial year.

If you put in ₹60,000 every April for 15 years at 7.1%, you will have about **₹16.27 lakh**. Of that, ₹9 lakh is yours and ₹7.27 lakh is tax-free interest.

One useful detail: interest for each month is worked out on the lowest balance between the 5th and the end of the month. A deposit made **on or before the 5th** earns interest for that month. One made on the 6th does not.

### Sukanya Samriddhi: for a daughter

A parent or guardian can open it for a girl **under 10**. You can put in ₹250 to ₹1.5 lakh a year, for the first 15 years. The account matures 21 years after opening, and part of it can be used for her education after she turns 18. The interest is tax-free.

### SCSS: income after 60

People aged 60 and above can invest up to ₹30 lakh in total. Some who retire earlier may also qualify. Interest is paid every quarter. On ₹15 lakh at 8.2%, that is **₹30,750 every three months**. The interest is taxable.

## What about the tax deduction?

Money put into PPF, SSY, NSC and SCSS counts towards the ₹1.5 lakh yearly deduction under section 123, known for many years as 80C. This is only for people in the **old tax regime**. In the new regime you get no deduction, but PPF and SSY interest remains tax-free.

## Worked example: three people, three choices

- **Lakshmi, 63, retired.** She pays no tax and needs income. SCSS gives her a high rate and a payment every quarter.
- **Imran, 30, in the 30% slab.** He wants a safe base for retirement. PPF suits him because nothing is lost to tax and he does not need the money for years.
- **Sunita, 34, with a daughter aged 4.** She opens an SSY account for college costs, and keeps shorter goals in bank deposits.

None of them picked the "best" scheme. Each picked the one that matched their need.

## Questions people ask

**Where do I open one?** Any post office offers them. Many banks also offer PPF, SSY and SCSS. You will need your PAN, your Aadhaar and a photograph. If you already use a bank's app, check there first, because some let you open a PPF account online.

**Can I have two PPF accounts?** No. One person may hold only one, whether at a bank or a post office. You can open one for a child, but the ₹1.5 lakh yearly limit covers both your account and the child's together.

## Common mistakes

- **Locking up money you may need.** Build your emergency fund first. Leaving early usually costs interest, and is sometimes not allowed at all.
- **Forgetting the yearly minimum.** A PPF or SSY account becomes inactive if you miss it. You can revive it, but there is a small fee.
- **Trusting old numbers.** Relatives may remember PPF at 12%. Always check the current rate at the post office, or on the National Savings Institute website.
- **Keeping everything here.** These schemes are safe, but over 20 or 30 years they may only slightly beat rising prices. Many people hold some growth investments as well.

## Try this today

Write down one goal, its date and your tax slab. Then use the table to find the scheme that fits all three. If none does, that is a useful answer too.

## Key takeaways

- Small savings schemes are backed by the Government of India.
- Compare what you keep *after tax*, not the advertised rate.
- PPF and SSY interest is tax-free. NSC, SCSS, MIS and KVP interest is taxable.
- Deposit in PPF on or before the 5th to earn that month's interest.
- Check the lock-in before the rate. A good rate does not help if you need the money early.
$md$,
  'BEGINNER', 6, 5, TRUE
);

-- ── 6. Real return (new) ──────────────────────────────────────────

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'saving'),
  'Real Return: What Your Savings Earn After Tax and Inflation',
  'real-return-after-tax-and-inflation',
  'Your balance can grow while its buying power shrinks. Learn to work out what a savings rate is really worth to you.',
  $md$
Your bank statement says your money grew by 6.5% this year. But you paid tax on the interest, and your groceries, rent and bus fares all cost more than last year. Are you actually richer?

To find out, you need one number that banks do not advertise: your **real return**.

## Two things that eat your interest

Every savings rate passes through two filters before it becomes useful to you.

```visual
{"type":"flow","title":"From advertised rate to real return","steps":[{"title":"Advertised rate","text":"6.5% on a fixed deposit."},{"title":"Take away tax","text":"In the 20% slab, about 5.15% is left."},{"title":"Take away inflation","text":"If prices rise 6%, you are about 0.8% behind."}]}
```

**Tax** comes first. Interest on bank deposits is added to your income and taxed at your slab rate, plus a 4% cess on the tax. So a 20% slab really means 20.8%.

**Inflation** comes next. This is the yearly rise in prices. In November 2026, India's consumer inflation was about 6.2%. It changes a lot. In some recent years it was below 4%.

What is left is the real return: how much *more stuff* your money can buy than it could a year ago.

## How to work it out

Step one is to remove tax:

$$\text{After tax} = \text{Interest} \times (1 - \text{Tax rate})$$

For 6.5% and a tax rate of 20.8%, that is 6.5 × 0.792 = **5.15%**.

Step two is to remove inflation. For a quick estimate, just subtract:

> 5.15% − 6% ≈ −0.85%

The exact way is to divide instead of subtract:

$$\text{Real return} = \frac{1 + \text{After tax}}{1 + \text{Inflation}} - 1$$

That gives **−0.80%**. For everyday decisions the quick version is close enough.

## Try your own numbers

```visual
{"type":"calculator","name":"real-return","title":"What is this rate really worth to me?","caption":"The tax slider includes the 4% cess. Slabs of 5%, 20% and 30% are 5.2%, 20.8% and 31.2%."}
```

Two things to try:

- Leave the rate alone and move **tax** from zero to 31.2%. The same deposit is worth very different amounts to different people.
- Now bring **inflation** down to 4%. A deposit that was losing ground starts to gain.

## The same deposit, three different people

All three hold an FD at 6.5% while prices rise by 6%.

```visual
{"type":"bar","title":"Real return on a 6.5% FD when inflation is 6%","unit":"percent","x":["Pays no tax","20% slab","30% slab"],"series":[{"name":"Real return","values":[0.47,-0.8,-1.44]}],"caption":"Bars below zero mean the money buys less than it did a year ago."}
```

Only the person who pays no tax gains anything. The person in the 30% slab sees the balance rise from ₹1,00,000 to about ₹1,04,470 in a year. But the things that cost ₹1,00,000 last year now cost ₹1,06,000.

## Worked example: ten years in an FD

Neha is in the 30% slab. She keeps ₹1,00,000 in FDs at 6.5% for ten years, and inflation stays at 6%.

- After tax, her money grows at about 4.47% a year, to **₹1,54,881**.
- Something that costs ₹1,00,000 today will cost **₹1,79,085**.

```visual
{"type":"line","title":"Neha's savings against rising prices","unit":"inr","x":["0","2","4","6","8","10"],"xLabel":"Year","series":[{"name":"Her FD after tax","values":[100000,109144,119124,130017,141906,154881]},{"name":"Cost of the same shopping","values":[100000,112360,126248,141852,159385,179085]}],"caption":"Assumes 4.47% after tax and 6% inflation every year."}
```

She gained almost ₹55,000 and still fell behind by over ₹24,000. Nothing went wrong with the deposit. It did exactly what it promised.

What if she had kept the cash at home? In ten years, ₹1,00,000 would buy only what about **₹55,800** buys today. The FD lost some ground, but doing nothing would have lost far more.

## So are FDs bad?

No. This is the most common wrong lesson to take from real returns.

Different money has different jobs. For your emergency fund, or fees due in eight months, the job is **to be there**. Losing 1% to inflation is a fair price for knowing the amount will not drop by 20% the week you need it.

Real return matters most when time is long:

| When you need the money | What matters most |
|---|---|
| Under 1 year | Safety and quick access |
| 1 to 5 years | Safety first, then after-tax return |
| Over 10 years | Beating inflation |

For goals more than ten years away, falling behind each year adds up. That is why long-term plans usually include some investments that can grow faster, such as equity funds. They can also fall sharply, so they need time to recover.

## Ways to improve your real return

1. **Use tax-free options for long goals.** PPF interest is not taxed. At 7.1% with 6% inflation, that is a real gain of about 1% a year for every slab.
2. **Do not leave large sums in a savings account.** At 2.5% with 6% inflation, you lose more than 3% of its value each year.
3. **Compare after-tax rates.** 7.1% tax-free beats 7.7% taxed at 30%, which leaves only 5.3%.
4. **Claim what you are allowed.** Check whether your tax regime gives you any deduction on interest, especially if you are over 60.
5. **Pay off expensive loans.** Avoiding 14% interest is better than any deposit.

## Find your own inflation

The national figure is an average across thousands of prices. Your life is not average. To get a rough idea of your own inflation, try this once a year:

1. Pick ten things you pay for regularly, such as rent, milk, cooking gas, school fees, mobile data and bus or fuel costs.
2. Write down what each cost a year ago. Old bills, bank messages and delivery apps make this quick.
3. Add up both lists and compare the totals.

If last year's total was ₹32,000 and this year's is ₹34,400, your costs rose by 7.5%. That is the rate your savings have to beat, whatever the news says. Rent and school fees often rise in one jump, so a single year can look unusual. Two or three years together give a fairer picture.

## Questions people ask

**Does a negative real return mean I lost money?** Not in rupees. Your balance is higher than before. You lost some *buying power*, which means the same balance fills a smaller shopping basket.

**When interest rates rise, does my real return rise too?** Not always. Rates often go up *because* prices are rising quickly. A 7.5% deposit with 7% inflation is worse for you than a 6% deposit with 3% inflation.

## Common mistakes

- **Comparing rates from different times.** "We used to get 9%" ignores that prices were often rising by 8% or more in those years.
- **Using the national figure as your own.** If most of your money goes on rent, school fees and medicine, your own inflation may be higher.
- **Moving safe money into risky places.** A poor real return on an emergency fund is not a problem to fix.

## Key takeaways

- Real return is what is left after both tax and inflation.
- A growing balance can still buy less every year.
- The same deposit gives different real returns to people in different tax slabs.
- For short goals, safety matters more than beating inflation.
- For goals over ten years away, beating inflation becomes the main job.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

-- ── 7. Liquid funds ───────────────────────────────────────────────

UPDATE lessons SET
  description = 'What a liquid fund holds, how fast you can get your money, what can go wrong, and how to use one beside your savings account.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
An emergency fund has one job: to be there when you need it. That usually means a savings account, where money is instant but earns very little. A **liquid fund** is one way to earn more on the part you are unlikely to need tonight.

It is not a bank account, though. Before you move any money, you should know what is inside it and what can go wrong.

## What is a liquid fund?

A liquid fund is a type of mutual fund. It collects money from many people and lends it for very short periods, up to **91 days**. The borrowers are usually:

- The Government of India, through **treasury bills**
- Banks, through **certificates of deposit**
- Large companies, through **commercial paper**

```visual
{"type":"flow","title":"Where your money goes","steps":[{"title":"You invest","text":"Your money joins that of thousands of others."},{"title":"The fund lends it","text":"To the government, banks and companies for up to 91 days."},{"title":"Interest comes back","text":"The value of each unit rises a little nearly every day."}]}
```

Because these loans end so soon, a change in interest rates hardly affects their value. That is why a liquid fund's value tends to climb in a smooth line, unlike a share fund that jumps up and down.

## Liquid fund or savings account?

| | Savings account | Liquid fund |
|---|---|---|
| **Typical return in 2026** | About 2.5% at large banks | Roughly 6% to 6.5%, not promised |
| **Getting your money** | Instantly | Usually the next working day |
| **Insurance** | Up to ₹5 lakh per bank | None |
| **Can the value fall?** | No | Rarely, but yes |
| **Tax** | Your slab rate, each year | Your slab rate, only when you sell |

The last row is a small advantage. In a fixed deposit you owe tax on interest every year. In a liquid fund you owe it only when you take money out.

There is one more detail. Sell within **seven days** of investing and you pay a tiny exit fee. It starts at 0.0070% and falls to zero from the seventh day. On ₹1,00,000 that is ₹7 at most.

## How quickly can you get the money?

There are two routes.

1. **Normal withdrawal.** Ask before the fund's cut-off time on a working day and the money usually reaches your bank the next working day. Ask on a Friday evening before a holiday weekend and it could take several days.
2. **Instant access.** Some funds will send up to **₹50,000 a day, or 90% of your investment, whichever is lower**, within minutes. Funds are allowed to offer this, but they do not have to. They can also pause it.

Test this *before* an emergency. Withdraw a small amount once and see how long it takes to arrive.

## What can go wrong?

Liquid funds are among the calmer kinds of mutual fund, but they are not risk-free.

- **A borrower may not repay.** This is called credit risk. In 2018, when the finance group IL&FS missed its payments, some liquid funds that had lent to it lost value.
- **Many people may leave at once.** In March 2020, during the first weeks of Covid, some liquid funds dipped for a few days as large investors rushed for cash.
- **The return can change.** It follows short-term interest rates. When the Reserve Bank cuts rates, your return falls soon after.

Rules have been tightened since then. Funds must now keep a share of their money in cash and government paper. Still, "low risk" and "no risk" are different things.

## A sensible way to use one

Think of your emergency fund in two layers.

```visual
{"type":"share","title":"One way to split a ₹3,00,000 emergency fund","unit":"inr","parts":[{"name":"Savings account: instant","value":100000},{"name":"Liquid fund or sweep-in deposit: within a few days","value":200000}],"caption":"An example for someone who spends ₹50,000 a month. Your split may differ."}
```

- **First layer: one to two months of expenses in a bank account.** This covers a hospital deposit at midnight or a lost wallet.
- **Second layer: the rest in something slightly slower that pays more.** This covers a job loss, where you need money over months, not minutes.

If you prefer never to see the value fall, use a sweep-in deposit or a fixed deposit you can break. That is a perfectly good choice.

## Worked example: is it worth the effort?

Karan has ₹3,00,000 for emergencies, all in a savings account at 2.5%. He moves ₹2,00,000 to a liquid fund that returns 6.4% over the year.

- In the savings account, ₹2,00,000 would earn ₹5,000.
- In the liquid fund, it earns about ₹12,800.
- The difference is **₹7,800 before tax**.

That is useful, though not life-changing. For someone with only ₹40,000 saved, the gain would be around ₹1,500 a year. In that case, keeping everything in the bank and concentrating on saving more is the better use of time.

## How to choose one

You do not need the fund that did best last year. In this category a higher return often means the manager took more risk. Look for:

1. **What it holds.** The fund's monthly factsheet lists this. A larger share in treasury bills and top-rated (A1+) paper is safer.
2. **Size and spread.** Avoid a fund where one company makes up a big part.
3. **Low cost.** Direct plans charge less than regular plans. When returns are around 6%, small fees matter.
4. **Instant access**, if you want it.

You will need to complete KYC with your PAN and Aadhaar before your first investment.

## Questions people ask

**Is a liquid fund the same as a debt fund?** It is one kind of debt fund, and one of the calmest. Other debt funds lend for years instead of days. Their value can fall noticeably when interest rates rise, so they are not a replacement for an emergency fund.

**Can I set up a monthly investment?** Yes. Many people build the second layer this way, moving a fixed amount on salary day until it reaches the size they want.

## Common mistakes

- **Moving everything.** Keep some money in the bank. A fund cannot pay a hospital at 2 a.m. on a Sunday.
- **Treating the past return as a promise.** Unlike a fixed deposit, nothing is guaranteed.
- **Leaving out your family.** Add a nominee, and make sure someone you trust knows the account exists.
- **Keeping long-term money here.** After tax, liquid funds may only roughly match inflation.

## Key takeaways

- Liquid funds lend for up to 91 days to the government, banks and companies.
- They usually pay more than a savings account, but nothing is guaranteed or insured.
- Money normally arrives the next working day, so keep an instant layer in the bank.
- Gains are taxed at your slab rate when you sell.
- Choose for safety of holdings and low cost, not for last year's top return.
$md$
WHERE slug = 'liquid-funds-smarter-emergency-fund';

-- ── 8. FD laddering ───────────────────────────────────────────────

UPDATE lessons SET
  title = 'FD Laddering: Earn More Without Locking Everything Away',
  description = 'Split one big deposit into several that mature in turn, so some money is always close and one early withdrawal does not cost you much.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
You have ₹4,00,000 to keep safe. A longer deposit often pays more, but what if you need some of it next year? A short deposit keeps you flexible, but what if rates fall and you must renew at a lower one?

You do not have to choose. **FD laddering** gives you a bit of both.

If you are new to fixed deposits, read *Fixed Deposits vs Recurring Deposits* first. This lesson builds on it.

## The trouble with one big FD

Suppose you put the full ₹4,00,000 into a single four-year FD at 6.5%. Fourteen months later your father needs a small operation and you must find ₹80,000.

If your bank only lets you close the whole deposit, all ₹4,00,000 stops earning the promised rate. Banks usually pay you the rate for the time you actually stayed, less a penalty of 0.5% to 1%. You needed one fifth of the money, but you paid the penalty on all of it.

Some banks allow part of an FD to be withdrawn. Ask about this before you open one.

## How a ladder works

Split the money into equal parts and give each a different end date.

```visual
{"type":"timeline","title":"A four-step ladder with ₹4,00,000","unitLabel":"Year","rows":[{"name":"FD 1: ₹1,00,000","start":0,"end":1,"note":"first to mature"},{"name":"FD 2: ₹1,00,000","start":0,"end":2},{"name":"FD 3: ₹1,00,000","start":0,"end":3},{"name":"FD 4: ₹1,00,000","start":0,"end":4,"note":"last to mature"}],"caption":"One deposit becomes free every year, with no penalty."}
```

After one year, FD 1 matures. If you need the money, take it. If not, open a new **four-year** FD with it. The next year, do the same with FD 2.

```visual
{"type":"timeline","title":"The same ladder after two renewals","unitLabel":"Year","rows":[{"name":"FD 3","start":0,"end":3},{"name":"FD 4","start":0,"end":4},{"name":"FD 1, renewed","start":1,"end":5,"note":"four-year rate"},{"name":"FD 2, renewed","start":2,"end":6,"note":"four-year rate"}],"caption":"Once FD 3 is renewed too, every deposit is a four-year one, yet one still matures each year."}
```

This is the clever part. Once the ladder is running, all your money earns the longer-term rate, but you are never more than twelve months from the next maturity.

## Three problems it solves

**1. Access.** One part comes free every year without a penalty.

**2. Smaller penalties.** If you must break something early, you break one small FD and leave the rest alone.

**3. Changing rates.** Nobody knows where rates will go. In December 2026 the Reserve Bank raised its main rate to 6%, and several banks raised FD rates soon after. Someone who had locked everything for five years a month earlier missed it. With a ladder, part of your money is always about to be renewed, so you catch some of any rise. If rates fall, your longer FDs still hold the older, higher rate.

A ladder does not promise the best result. It makes sure you avoid the worst one.

## Worked example: what breaking an FD costs

Anil and Bina each have ₹4,00,000 at 6.5% and each need ₹80,000 after 14 months. Their bank charges a 1% penalty and closes deposits in full.

- **Anil has one big FD.** He would have earned ₹31,250 by then. With the penalty he gets ₹26,322. He loses **₹4,928**.
- **Bina has a ladder.** Her first FD matured two months ago. If she kept that ₹1,00,000 in her savings account, she pays **no penalty**. If she had already renewed it, she breaks only one of the others and loses **₹1,233**.

```visual
{"type":"bar","title":"Interest lost by withdrawing early","unit":"inr","x":["One FD of ₹4,00,000","One step of the ladder"],"series":[{"name":"Interest lost","values":[4928,1233]}],"caption":"Assumes the same 6.5% for every period and a 1% penalty. Rates and penalties differ between banks."}
```

## Building your own

1. **Decide the total.** Leave out your instant emergency money. That belongs in a savings account.
2. **Choose the number of steps.** Three to five is enough. More becomes a chore.
3. **Choose the gap.** One year suits most people. Use three or six months if you may need the money sooner.
4. **Turn off automatic renewal**, or make sure it renews for the period you want. Many banks renew for the *original* period, which would turn your four-year step back into a one-year one.
5. **Put the dates in your calendar.** Set each reminder a week early.

You can also build a ladder slowly. Open one FD every three months from your savings, and within a year you will have four steps.

## Spreading across banks

Deposit insurance from DICGC covers up to **₹5 lakh per person per bank**, counting principal and interest together. Suresh has ₹8,00,000, so he uses two banks and keeps ₹4,00,000 in each. This leaves space for interest to build up without crossing the limit.

This matters most with smaller banks, which often pay higher rates. Different branches of the same bank count as one bank.

## Do not forget tax

A ladder does not change how interest is taxed. All of it is added to your income at your slab rate, each year. Banks deduct 10% TDS once interest from that bank crosses ₹50,000 in a year, or ₹1,00,000 if you are 60 or older.

Splitting across banks may mean that no single bank deducts TDS. You still owe the tax, so add up the interest from all of them when you file your return.

## Questions people ask

**Do longer FDs always pay more?** No. Sometimes a two-year FD pays more than a five-year one, and banks often promote an odd period such as 444 days at a special rate. Look at your bank's rate chart before choosing the steps. If the longest step pays less, a shorter ladder of one, two and three years may suit you better.

**Can I build a ladder with my monthly savings?** Yes. Save in a recurring deposit for a year. When it matures, use that lump sum as the first step. Do the same each year and the ladder builds itself.

**Should each step be the same size?** It does not have to be. If you know that a ₹1,50,000 fee is due in two years, make the two-year step bigger. Equal steps are simply the easiest choice when you do not know what you will need.

## When a ladder is not the answer

- **You know the exact date.** If fees are due in 18 months, use one 18-month FD.
- **The amount is small.** Splitting ₹20,000 into four is more work than it is worth.
- **The goal is ten or more years away.** After tax and inflation, FDs may not grow enough.
- **You need it any day.** Keep that part in a savings or sweep-in account.

## Key takeaways

- Split a lump sum into several FDs that mature one after another.
- Renew each one for the longest period to keep the ladder going.
- One part is free every year, and an early withdrawal affects only one step.
- A ladder protects you from locking everything at the wrong rate.
- Keep each bank under ₹5 lakh, including interest, and watch the renewal settings.
$md$
WHERE slug = 'fixed-deposits-recurring-deposits-and-laddering';

-- ── 9. Parking short-term money ───────────────────────────────────

UPDATE lessons SET
  title = 'Parking Short-Term Money: Sweep-In, Overnight, Liquid and Arbitrage',
  description = 'Compare four places for money you need within two years, and see how your tax slab changes which one leaves you with the most.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
You have sold a flat and will buy another in a year. Or your bonus has arrived and the advance tax is due in three months. Large sums that are only passing through need somewhere to wait. They should be safe and easy to reach, and they should not lose too much to tax.

This lesson compares four options. It assumes you already know what a liquid fund is. If not, read *Liquid Funds: The Smarter Emergency Fund Vehicle* first.

## The four options

### 1. Sweep-in accounts

A **sweep-in**, or auto-sweep, account joins a savings account to fixed deposits. You set a threshold. Anything above it moves into an FD by itself. When you spend more than your savings balance, the bank breaks just enough of the FD to cover it.

```visual
{"type":"flow","title":"How a sweep-in account behaves","steps":[{"title":"Balance goes above the threshold","text":"₹1,20,000 with a ₹50,000 threshold: ₹70,000 moves to an FD."},{"title":"You pay a ₹60,000 bill","text":"Your savings balance covers ₹50,000."},{"title":"The bank breaks ₹10,000","text":"The other ₹60,000 keeps earning the FD rate."}]}
```

It is the simplest option and it has deposit insurance. Check three details with your bank:

- **The threshold.** At some large banks it is ₹50,000.
- **Which deposit breaks first.** Many break the newest one, so your older ones keep growing.
- **The penalty.** The part that is broken may earn a lower rate, and very short stays may earn nothing extra.

### 2. Overnight funds

These mutual funds lend money for **one working day** at a time, against government securities. With loans that short, almost nothing can go wrong. They usually return slightly less than liquid funds. They suit very large sums for a few days or weeks.

### 3. Liquid funds

These lend for up to **91 days** to the government, banks and companies. They usually pay a little more than overnight funds, with slightly more risk. They suit one to six months.

### 4. Arbitrage funds

These are different. An arbitrage fund buys a share in the normal market and, at the same moment, agrees to sell it at a slightly higher price in the futures market.

Say a share costs ₹1,000 today and the futures price for the end of the month is ₹1,005. The fund buys at one price and locks in the other. Whether the share later rises or falls, the fund keeps the ₹5 difference, less its costs.

So it holds shares without betting on them. The return is similar to a liquid fund. What changes is **the tax**.

## Why tax changes the answer

| Option | How gains are taxed |
|---|---|
| Sweep-in and FD | Slab rate, every year |
| Overnight and liquid funds | Slab rate, when you sell |
| Arbitrage funds, held up to 12 months | 20% |
| Arbitrage funds, held over 12 months | 12.5%, only on gains above ₹1.25 lakh a year |

A 4% cess is added to each. The ₹1.25 lakh limit is shared with your *other* long-term gains from shares and equity funds in the same year.

## Worked example: Priya's ₹10,00,000

Priya is in the 30% slab and is keeping ₹10,00,000 for a home renovation. To keep the comparison fair, suppose every option earns the same 6.5% a year.

**If she needs it in 14 months,** each option earns about ₹75,833 before tax.

- FD or liquid fund: tax at 31.2% takes ₹23,660. She keeps **₹52,173**.
- Arbitrage fund: the gain is long-term and below ₹1.25 lakh. If she has no other such gains, tax is zero. She keeps **₹75,833**.

**If she needs it in 11 months,** each earns about ₹59,583.

- FD or liquid fund: she keeps **₹40,993**.
- Arbitrage fund: tax at 20.8% takes ₹12,393. She keeps **₹47,190**.

```visual
{"type":"bar","title":"What Priya keeps after tax on ₹10,00,000","unit":"inr","x":["After 11 months","After 14 months"],"series":[{"name":"FD or liquid fund","values":[40993,52173]},{"name":"Arbitrage fund","values":[47190,75833]}],"caption":"Assumes 6.5% a year from every option, the 30% slab and no other long-term gains. Real returns will differ."}
```

Waiting two more months to cross one year made a large difference, because the tax rules changed at that point.

### The same choice for someone else

Now take Rohit, who earns much less and pays 5% tax. On the 11-month plan:

- FD or liquid fund: tax is 5.2% of ₹59,583, about ₹3,098. He keeps **₹56,485**.
- Arbitrage fund: tax is still 20.8%. He keeps **₹47,190**.

For Rohit the arbitrage fund is *worse* by over ₹9,000. There is no single best option. It depends on your slab and your dates.

## What the comparison hides

**Arbitrage funds do not rise in a straight line.** They can have a flat or slightly negative week, or even a month, when price gaps narrow. Do not use them for money you need within about three months.

**Leaving takes longer.** Money from an arbitrage fund usually takes a few working days. Many also charge an exit fee if you leave within about a month. A sweep-in account has neither problem.

**Funds are not insured.** Only bank deposits have the ₹5 lakh cover. For ₹10,00,000 in one bank, half would be above the limit.

**Tax rules change.** The rates for shares changed in 2024, and the rules for debt funds changed in 2023. Check the current ones before moving a large sum.

## Choosing in three questions

```visual
{"type":"flow","title":"Narrow it down","steps":[{"title":"When do I need it?","text":"Any day: sweep-in. Days or weeks: overnight. One to six months: liquid."},{"title":"What is my slab?","text":"At 5% or less, stay with deposits or liquid funds. At 30%, compare arbitrage."},{"title":"Can I wait a year?","text":"If yes, and your slab is high, arbitrage may leave you with more."}]}
```

If the difference comes to a few hundred rupees, choose the simplest. Your time and peace of mind are worth something too.

## Questions people ask

**Can I use more than one?** Yes, and for large sums it often makes sense. Someone with ₹10,00,000 might keep ₹1,00,000 in a sweep-in account for surprises and put the rest where the dates and tax fit best. Splitting also limits the harm if one choice turns out badly.

**Does the slab include my salary?** Yes. Interest is added on top of your salary, so a large one-time gain can push part of your income into a higher slab. Work out the tax for the whole year, not for the gain alone.

## Common mistakes

- **Comparing returns before tax.** At a high slab, the order can change completely.
- **Forgetting other gains.** If you have already used the ₹1.25 lakh limit by selling shares, the zero-tax result disappears.
- **Selling days too early.** Selling at 11 months and 28 days gives you the short-term rate. Check the exact date.
- **Using equity funds because "arbitrage is also equity".** They share a tax rule, not a risk level. A normal equity fund can lose 30% in a bad year.

## Key takeaways

- Sweep-in accounts are the simplest, and they are insured up to ₹5 lakh per bank.
- Overnight funds suit days, and liquid funds suit months.
- Arbitrage funds earn similar returns but are taxed like equity.
- High-slab savers may keep more with arbitrage. Low-slab savers usually keep less.
- Compare what is left after tax, on the exact date you need the money.
$md$
WHERE slug = 'liquid-funds-and-sweep-in-accounts';

-- ── Quizzes ───────────────────────────────────────────────────────
-- Existing questions are changed in place, never deleted, so past attempts
-- and their results are kept.

CREATE FUNCTION pg_temp.set_question(
    p_slug TEXT, p_order INTEGER, p_difficulty TEXT, p_question TEXT, p_explanation TEXT,
    p_correct INTEGER, p_options TEXT[]
) RETURNS VOID LANGUAGE plpgsql AS $fn$
DECLARE
    v_lesson   UUID;
    v_question UUID;
BEGIN
    SELECT id INTO STRICT v_lesson FROM lessons WHERE slug = p_slug;

    SELECT id INTO v_question FROM quiz_questions
    WHERE lesson_id = v_lesson AND display_order = p_order;

    IF v_question IS NULL THEN
        INSERT INTO quiz_questions (lesson_id, question_text, explanation, difficulty, points, display_order)
        VALUES (v_lesson, p_question, p_explanation, p_difficulty, 10, p_order)
        RETURNING id INTO v_question;
    ELSE
        UPDATE quiz_questions
        SET question_text = p_question, explanation = p_explanation, difficulty = p_difficulty
        WHERE id = v_question;
    END IF;

    FOR i IN 1 .. array_length(p_options, 1) LOOP
        UPDATE quiz_options SET option_text = p_options[i], is_correct = (i = p_correct)
        WHERE question_id = v_question AND display_order = i;
        IF NOT FOUND THEN
            INSERT INTO quiz_options (question_id, option_text, is_correct, display_order)
            VALUES (v_question, p_options[i], i = p_correct, i);
        END IF;
    END LOOP;
END;
$fn$;

DO $quiz$
DECLARE
    s TEXT;
BEGIN
    s := 'the-art-of-saving-strategies';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does "pay yourself first" mean?',
        'Savings move out on salary day, before you spend. You then live on what is left, so saving never depends on having money over at the end of the month.',
        3, ARRAY['Spend on things you enjoy before paying bills', 'Pay off your friends before your bank', 'Move your savings out before you start spending', 'Save whatever is left at the end of the month']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Ravi takes home ₹50,000 and saves ₹7,500. What is his savings rate?',
        '₹7,500 ÷ ₹50,000 × 100 = 15%.',
        2, ARRAY['7.5%', '15%', '20%', '42.5%']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Asha saves ₹12,000 from ₹60,000. She gets a ₹6,000 raise and spends all of it. What happens to her savings rate?',
        'She still saves ₹12,000, but from ₹66,000. That is about 18%, down from 20%. This is how lifestyle inflation works.',
        4, ARRAY['It rises to 30%', 'It stays at 20%', 'It rises to 22%', 'It falls to about 18%']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'You need money for a course in ten months. Which place suits it best?',
        'Money needed within a year should not be somewhere its value can fall, and must be free in time. A short deposit does both.',
        1, ARRAY['A recurring or fixed deposit that ends before the fees are due', 'An equity fund, because it may grow faster', 'A PPF account with a 15-year term', 'A five-year tax-saving FD']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why is it better to keep savings in a separate account?',
        'When savings sit beside spending money, the balance looks bigger than it is, and it is easy to use by accident.',
        2, ARRAY['Separate accounts always pay higher interest', 'You are less likely to spend it without noticing', 'It removes all tax on the interest', 'Banks do not allow savings in a salary account']);

    s := 'sinking-funds-save-for-planned-expenses';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which of these should be paid from a sinking fund, not an emergency fund?',
        'The insurance premium comes every year, so you can plan for it. The others cannot be predicted.',
        3, ARRAY['A sudden hospital stay', 'Losing your job', 'Your yearly car insurance premium', 'A burst water pipe']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A ₹24,000 school fee is due in 8 months. Without counting interest, how much should you save each month?',
        '₹24,000 ÷ 8 months = ₹3,000 a month.',
        1, ARRAY['₹3,000', '₹2,000', '₹2,400', '₹4,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'For a goal less than a year away, what matters most?',
        'Over a short time, interest adds very little. ₹60,000 in a year needs ₹5,000 a month with no interest and about ₹4,830 at 6.5%.',
        4, ARRAY['Finding the highest interest rate', 'Choosing an equity fund', 'Picking a daily compounding account', 'Saving the planned amount every month']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'You have just paid your insurance premium from its sinking fund. What should you do next?',
        'Starting straight away gives you a full twelve months to prepare for the next one.',
        2, ARRAY['Close the fund', 'Start saving for next year''s premium the next month', 'Move the emergency fund into it', 'Wait until two months before the next premium']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'This year''s premium was ₹12,000. Why plan for about ₹13,000 next year?',
        'Prices tend to rise. Adding 5% to 10% means a small increase does not leave you short.',
        1, ARRAY['Costs usually rise, so a cushion avoids a shortfall', 'Insurers must raise prices by law', 'To earn more interest', 'To cover income tax on the fund']);

    s := 'power-of-compounding-indias-most-underused-wealth-tool';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is compounding?',
        'Returns stay in and become part of the amount that earns, so each year''s return is larger than the last.',
        2, ARRAY['Earning the same interest every year', 'Earning returns on your past returns', 'Splitting money between several banks', 'Getting a bonus rate for large deposits']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Using the Rule of 72, about how long does money take to double at 8% a year?',
        '72 ÷ 8 = 9 years.',
        3, ARRAY['6 years', '8 years', '9 years', '12 years']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Priya saves ₹5,000 a month from 22 to 32 and stops. Ravi saves ₹5,000 a month from 32 to 62. Both earn 10% a year. Who has more at 62?',
        'Priya put in ₹6 lakh against Ravi''s ₹18 lakh, but her money had ten more years to grow. She ends with about ₹2.05 crore, and he has about ₹1.14 crore.',
        1, ARRAY['Priya, because her money had more time to grow', 'Ravi, because he put in three times as much', 'They have the same amount', 'Ravi, because he saved until the end']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which change usually adds the most to a long-term investment?',
        'Time multiplies the growth again and again. Adding interest daily instead of yearly makes only a small difference.',
        4, ARRAY['Interest added daily instead of yearly', 'Interest added monthly instead of quarterly', 'Checking the balance more often', 'Leaving the money invested for more years']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You owe ₹50,000 on a card at 3.5% a month and pay nothing for a year. About how much do you owe, before fees?',
        'Interest is charged on the interest too: ₹50,000 × 1.035¹² is about ₹75,550.',
        3, ARRAY['₹51,750', '₹67,500', '₹75,550', '₹1,00,000']);

    s := 'fixed-deposits-vs-recurring-deposits';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which situation suits a recurring deposit?',
        'An RD takes a fixed amount every month. A lump sum you already have belongs in an FD.',
        2, ARRAY['You received a ₹2,00,000 bonus today', 'You can save ₹5,000 from each salary', 'You need monthly income from your savings', 'You want to invest once and forget it']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'An FD and an RD both pay 6.5%. You put ₹1,20,000 into each over a year. Why does the RD earn less?',
        'In the FD, all the money earns for twelve months. In the RD, the last instalment earns for only one month.',
        4, ARRAY['Banks hide a fee in RDs', 'RD interest is taxed twice', 'RD rates are cut every month', 'Later instalments have less time to earn interest']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You are 35 and earned ₹45,000 in FD interest from one bank this year. No TDS was deducted. What is true?',
        'TDS for people below 60 starts only above ₹50,000 a year, but the interest is taxable at your slab rate either way.',
        3, ARRAY['The interest is tax-free', 'The bank made a mistake', 'You must still report it as income', 'You owe a flat 10%']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'How much of your money in one bank does DICGC insurance cover?',
        'The cover is ₹5 lakh per person per bank, counting principal and interest across all branches.',
        1, ARRAY['Up to ₹5 lakh, including interest', 'Up to ₹5 lakh for each account', 'Up to ₹5 lakh, plus all the interest', 'The full amount']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Who gets a tax deduction from a five-year tax-saving FD?',
        'The deduction of up to ₹1.5 lakh under section 123 (earlier 80C) is available only in the old tax regime.',
        4, ARRAY['Everyone', 'Only people over 60', 'Only people in the new tax regime', 'Only people in the old tax regime']);

    s := 'government-small-savings-schemes-guide';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who promises to repay money put into small savings schemes such as PPF and NSC?',
        'You are lending to the Government of India, so the ₹5 lakh bank insurance limit is not the ceiling.',
        1, ARRAY['The Government of India', 'The bank where you opened the account', 'DICGC, up to ₹5 lakh', 'SEBI']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'NSC pays 7.7% and PPF pays 7.1%. Why might someone in the 30% slab keep more with PPF?',
        'PPF interest is tax-free. After 31.2% tax, NSC''s 7.7% leaves only about 5.3%.',
        3, ARRAY['PPF rates never change', 'NSC charges a yearly fee', 'PPF interest is not taxed, but NSC interest is', 'PPF has a shorter lock-in']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which scheme is meant for regular income after the age of 60?',
        'The Senior Citizens'' Savings Scheme pays interest every quarter.',
        2, ARRAY['PPF', 'SCSS', 'KVP', 'SSY']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'By which date should you deposit in PPF to earn interest for that month?',
        'Interest uses the lowest balance between the 5th and the end of the month, so the money must be there by the 5th.',
        4, ARRAY['The 1st', 'The 10th', 'The last day', 'The 5th']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'What should you have in place before locking money away for five years or more?',
        'Leaving these schemes early costs interest and is sometimes not allowed, so you need money you can reach first.',
        2, ARRAY['A credit card with a high limit', 'An emergency fund you can reach', 'A home loan', 'A second PPF account']);

    s := 'real-return-after-tax-and-inflation';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does "real return" tell you?',
        'It is what remains after tax and rising prices: the change in what your money can buy.',
        3, ARRAY['The rate printed on the deposit receipt', 'The interest before tax', 'How much more or less your money can buy', 'The bank''s profit on your deposit']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'An FD pays 7%. Your tax rate on the interest is 20.8%. About what is your after-tax return?',
        '7 × (1 − 0.208) = 5.54%.',
        1, ARRAY['5.5%', '6.8%', '4.9%', '7.0%']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Your savings earn 5% after tax and prices rise by 6%. What is happening?',
        'The balance grows, but prices grow faster. You can buy about 1% less than a year ago.',
        4, ARRAY['You are about 11% better off', 'You are about 1% better off', 'Nothing changes', 'Your balance grows, but it buys about 1% less']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your emergency fund has a slightly negative real return. What should you do?',
        'An emergency fund''s job is to be there. A small loss to inflation is a fair price for safety and quick access.',
        2, ARRAY['Move it all into equity funds', 'Accept it, because safety and access matter more here', 'Lock it into a 15-year scheme', 'Spend it before prices rise']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Two people hold the same 6.5% FD. Why can their real returns differ?',
        'The interest is taxed at each person''s slab rate, so the same deposit leaves them with different amounts.',
        1, ARRAY['They may be in different tax slabs', 'Banks pay people different inflation', 'One of them opened it online', 'Inflation applies only to high incomes']);

    s := 'liquid-funds-smarter-emergency-fund';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What do liquid funds mainly do with your money?',
        'They lend it for up to 91 days to the government, banks and large companies.',
        2, ARRAY['Buy shares of growing companies', 'Lend it for up to 91 days', 'Buy gold and property', 'Keep it as cash in a bank locker']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You ask for a normal withdrawal from a liquid fund on a working day, before the cut-off time. When does the money usually arrive?',
        'It usually arrives the next working day. Some funds also offer instant access, up to ₹50,000 a day or 90% of your investment, whichever is lower.',
        3, ARRAY['After 91 days', 'After seven working days', 'The next working day', 'Only at the end of the month']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'How are gains from a liquid fund bought today taxed?',
        'They are taxed at your slab rate, however long you hold the fund, and only when you sell.',
        1, ARRAY['At your slab rate, when you sell', 'Tax-free after one year', 'At a flat 10%', 'At 12.5% after 12 months']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which statement about safety is correct?',
        'A borrower may fail to repay, and mutual funds have no deposit insurance. Losses have been rare, but they have happened.',
        4, ARRAY['They are insured up to ₹5 lakh', 'The government repays any loss', 'Their value can never fall', 'Their value can fall if a borrower does not repay']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Why keep part of your emergency fund in a savings account?',
        'A fund may take a working day or longer. Some emergencies need money within minutes.',
        2, ARRAY['It always earns more than a liquid fund', 'Some emergencies need money at once', 'Liquid funds accept only small amounts', 'The law requires it']);

    s := 'fixed-deposits-recurring-deposits-and-laddering';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is an FD ladder?',
        'You split a lump sum into several FDs with different end dates, so one matures at regular intervals.',
        3, ARRAY['One FD whose rate rises every year', 'Several loans against one FD', 'Several FDs that mature one after another', 'An FD that turns into shares']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'In a four-year ladder, your one-year FD matures and you do not need the money. What keeps the ladder going?',
        'Renewing for four years puts it at the far end. Over time every deposit earns the four-year rate, and one still matures each year.',
        4, ARRAY['Renew it for one year', 'Move it to a savings account', 'Add it to the FD that matures next', 'Renew it for four years']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You need ₹80,000 early. Why does a ladder usually cost less than one big FD?',
        'You break only one small deposit, so the penalty applies to that part alone.',
        1, ARRAY['Only one small deposit is broken', 'Ladders have no penalties by law', 'The bank pays the penalty', 'Ladders always earn a higher rate']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Suresh has ₹8,00,000 for deposits. How can he keep all of it insured?',
        'Cover is ₹5 lakh per person per bank, including interest. ₹4,00,000 in each of two banks leaves space for interest.',
        2, ARRAY['Open two FDs at one bank', 'Put ₹4,00,000 in each of two banks', 'Use two branches of one bank', 'Put ₹8,00,000 in the largest bank']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Interest rates rise after you build a ladder. What happens?',
        'Part of the ladder matures soon and is renewed at the new rate. The rest keeps its old rate until it matures.',
        3, ARRAY['All your FDs move to the new rate', 'You lose your principal', 'Deposits that mature soon can be renewed at the higher rate', 'You must close every FD']);

    s := 'liquid-funds-and-sweep-in-accounts';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does a sweep-in account do when you spend more than your savings balance?',
        'It breaks just enough of the linked deposit to cover the payment. The rest keeps earning the FD rate.',
        1, ARRAY['Breaks only as much of the linked FD as you need', 'Closes all your FDs', 'Gives you a personal loan', 'Rejects the payment']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'How does an arbitrage fund earn its return?',
        'It buys a share and agrees to sell it at a higher futures price at the same moment, so it does not depend on the share rising.',
        3, ARRAY['By predicting which shares will rise', 'By lending overnight to the government', 'By locking in the gap between a share''s market price and its futures price', 'By holding fixed deposits']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'Priya is in the 30% slab, has no other long-term gains, and makes ₹75,833 in an arbitrage fund held for 14 months. How much tax does she pay on it?',
        'After 12 months the gain is long-term. It is below the ₹1.25 lakh yearly limit, so no tax is due.',
        2, ARRAY['31.2% of the gain', 'Nothing', '20.8% of the gain', '12.5% of the gain']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Rohit pays 5% tax and needs his money in 11 months. Which is likely to leave him with more, if returns are equal?',
        'An arbitrage gain under 12 months is taxed at 20% whatever his slab is. A liquid fund or FD is taxed at his 5% rate.',
        4, ARRAY['An arbitrage fund, because it is taxed like equity', 'Both leave the same', 'A small-company equity fund', 'A liquid fund or FD, because his slab rate is low']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which option suits money you may need on any day, including holidays?',
        'A sweep-in account is part of your bank account, so you can pay from it at any time. Funds take at least a working day in most cases.',
        1, ARRAY['A sweep-in account', 'An arbitrage fund', 'A five-year tax-saving FD', 'A liquid fund without instant access']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
