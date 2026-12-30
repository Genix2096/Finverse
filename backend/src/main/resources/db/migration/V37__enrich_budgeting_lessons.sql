-- ============================================================
-- FinVerse — V37: Longer budgeting lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'budgeting'),
  'Understanding Your Payslip: From Package to Pocket',
  'understanding-your-payslip',
  'Read every line of a payslip, see why less arrives than you expected, and learn which numbers to check each month.',
  $md$
Meghna signs an offer for ₹7,20,000 a year. She divides by twelve, plans for ₹60,000 a month, and receives ₹51,800. Her first thought is that somebody has made a mistake.

Nobody has. But unless you can read a payslip, you cannot tell the difference between a normal deduction and a real error. You also cannot build a budget, because every budget starts with the amount that truly arrives.

## Three different numbers

| Name | What it means | Meghna |
|---|---|---|
| **CTC** (cost to company) | Everything the employer spends on you | ₹60,000 |
| **Gross pay** | What you earn before deductions | ₹55,000 |
| **Net or take-home pay** | What reaches your bank | ₹51,800 |

Always budget with the third one.

```visual
{"type":"flow","title":"From package to pocket","steps":[{"title":"CTC ₹60,000","text":"Take away ₹5,000 of employer costs."},{"title":"Gross ₹55,000","text":"Take away ₹3,200 of your deductions."},{"title":"Take-home ₹51,800","text":"This is the number to plan with."}]}
```

The ₹5,000 between CTC and gross is made of the employer's provident fund share (₹3,000), money set aside for gratuity (₹1,200) and group insurance (₹800). It is a real benefit, but you cannot pay rent with it.

## The earnings side

- **Basic pay** is the core of your salary. Provident fund and gratuity are linked to it, so it matters more than it looks.
- **House rent allowance (HRA)** helps with rent. It can reduce tax for people in the old tax system who pay rent.
- **Special allowance** is usually whatever is left to reach the agreed total.
- **Variable pay or bonus** depends on results. It may be paid monthly, quarterly or once a year.
- **Reimbursements** repay money you have spent for work, such as travel or phone bills.

India's new labour codes, in force since November 2025, changed what counts as "wages". Broadly, if the excluded allowances add up to more than half of the pay, the extra is treated as wages too. For some people this means a larger provident fund deduction and slightly lower take-home pay, with more saved for later.

## The deductions side

- **EPF:** usually 12% of your PF wages. Your employer adds a matching share, part of which goes to a pension scheme. In September 2026 the wage limit for compulsory EPF rose from ₹15,000 to ₹25,000. If your deduction is based on that limit, it is 12% of ₹25,000, which is ₹3,000.
- **Professional tax:** a small state tax, up to ₹2,500 a year. Some states do not charge it.
- **Income tax (TDS):** the employer estimates your tax for the year and deducts a part each month.
- **Others:** a salary advance, a canteen charge, or extra health cover for your parents.

Here is Meghna's payslip.

| Earnings | | Deductions | |
|---|---|---|---|
| Basic | ₹27,500 | EPF (12% of ₹25,000) | ₹3,000 |
| HRA | ₹11,000 | Professional tax | ₹200 |
| Special allowance | ₹16,500 | Income tax | ₹0 |
| **Gross** | **₹55,000** | **Total** | **₹3,200** |

Her income tax is zero because she uses the new tax system, where no tax is due on ordinary income up to ₹12 lakh a year in 2026-27. Someone who earns more would see a figure there.

## Is EPF a loss?

It feels like one, but it is your own money. ₹3,000 leaves Meghna's pay and at least part of her employer's ₹3,000 joins it. So she is already saving for retirement before she has lifted a finger.

When you work out how much you save, count EPF. Meghna saves ₹3,000 before the salary even arrives. If she also moves ₹7,000 to savings, she keeps ₹10,000 from pay of ₹55,000, or about 18%.

You can see your balance on the EPFO website or in the UMANG app, using your **UAN**, a 12-digit number printed on most payslips. It stays the same for your whole working life.

## Why did my pay change this month?

When a payslip looks different, check these before you worry:

1. **Unpaid leave.** The days are often listed as "LOP", meaning loss of pay.
2. **Tax catching up.** Employers often deduct more between January and March, when they ask for proof of your investments and rent.
3. **A bonus.** Tax on it is usually taken at once, so the amount that arrives is smaller than announced.
4. **A new deduction**, such as extra insurance or an advance you took.
5. **Arrears.** A late raise may be paid for several months together.

If none of these explains it, write to the payroll team and mention the exact line. "My EPF deduction rose from ₹1,800 to ₹3,000 in September. Could you confirm why?" will get a much faster answer than "My salary is wrong".

## Worked example: comparing two offers

Joel has two offers.

- **Company A:** ₹8,40,000 CTC, including a ₹1,20,000 yearly bonus that depends on targets.
- **Company B:** ₹7,80,000 CTC, with no variable pay.

A looks better by ₹60,000. But without the bonus, A pays ₹7,20,000. Joel asks what share of the bonus was actually paid in the last two years, and hears "around 40%". That is ₹48,000, which makes A worth about ₹7,68,000. Company B is slightly higher and much more certain.

Then Joel looks at the rest: health cover for parents, travel cost, notice period and working hours. A package is more than one number.

**Questions to ask before you accept an offer:**

- What will the monthly take-home pay be?
- How much is variable, and what was paid last year?
- Who does the health insurance cover?
- Is there a joining bonus that must be returned if I leave early?

## Documents to keep

Save every payslip as a PDF. Banks ask for the latest three when you want a loan, and a new employer may ask as well. Also keep your appointment letter, each raise letter, and the yearly tax certificate from your employer. If you leave a job, download everything first, because your login will stop working.

## Common mistakes

- **Budgeting with the CTC.** The gap between hope and reality usually ends up on a credit card.
- **Treating the bonus as normal pay.** Plan without it, and enjoy it if it comes.
- **Ignoring a wrong name or date of birth in EPF records.** It delays withdrawals for months. Fix it while you are still employed.
- **Never opening the payslip.** Errors are simple to correct in the same month and tiring a year later.

## Try this today

Open your latest payslip and find three numbers: gross pay, total deductions and net pay. Check that the first minus the second equals the third, and that the third matches your bank statement.

## Key takeaways

- CTC is what you cost. Net pay is what you can spend.
- EPF is your own saving, so count it.
- Expect changes around bonuses and at the end of the tax year.
- Compare job offers by take-home pay and by certainty, not by the biggest number.
- Keep every payslip, and question a wrong line quickly.
$md$,
  'BEGINNER', 6, 1, TRUE
);

UPDATE lessons SET
  title = 'Expense Tracking: The Foundation of Every Good Budget',
  description = 'Find out where your money really goes in 30 days, using a method simple enough that you will finish it.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
Ask someone what they spend on food delivery and they will give you a number. Then open their app and look. The real figure is nearly always higher, because we remember the big meals and forget the many small ones.

Tracking is not a punishment or a lifelong duty. It is a short investigation. For one month you become a detective in your own bank account, and what you find makes every later decision easier.

## What tracking is for

You want answers to three questions:

1. How much do I spend in a normal month?
2. Which spending do I value, and which would I not miss?
3. What surprises me?

Notice what is missing: "How do I stop spending?" That comes later, if it is needed at all. During the tracking month, **change nothing**. If you behave specially because you are being watched, the results will not be true.

## Pick one method

| Method | Effort | Good for | Weak spot |
|---|---|---|---|
| Read your bank statement once a week | 15 minutes a week | People who pay by UPI or card | Cash is invisible |
| Write each payment in a phone note | A few seconds each time | People who use cash often | Easy to forget |
| Use a tracking app | Little, after setup | People who like charts | Needs access to your data |

All three work. The best one is the one you will still be doing in the third week.

If you choose an app, be careful with permissions. Some read your text messages or ask for a bank login. Never give any app your net banking password or a PIN. A plain spreadsheet knows less about you, which can be an advantage.

## Use only four groups

Beginners often create twenty-five categories and give up by day six. Start with four:

- **Must:** rent, groceries, power, school fees, travel to work, medicines, instalments
- **Nice:** eating out, shopping, streaming, trips, gifts
- **Future:** savings, investments, extra loan repayment
- **Mystery:** anything you cannot explain

The Mystery group is the most useful of all. Your aim is to make it shrink every week.

## A 30-day plan

```visual
{"type":"flow","title":"Four short sessions","steps":[{"title":"Day 1","text":"Note your balance. Decide on a method."},{"title":"Days 7, 14, 21","text":"15 minutes to sort the week into four groups."},{"title":"Day 30","text":"Add up each group."},{"title":"Day 31","text":"Circle one thing to change."}]}
```

If you miss a few days, do not start again. Use the statement to fill in what you can, put the rest under Mystery and carry on. A record that is 90% complete is good enough.

**Handling cash.** When you withdraw ₹2,000, do not write "ATM ₹2,000" and stop there. Keep a note of what it becomes. If that is too much work, count the cash in your wallet every Sunday and record the difference as one line.

**UPI notes.** Most payment apps let you add a short message. Typing "lunch" or "auto" takes two seconds, and saves you from staring at "Paid to Ramesh K" three weeks later.

## Worked example: Devika's month

Devika takes home ₹52,000 and believes she saves "around ₹8,000". Her tracking shows this.

| Group | Her guess | What she found |
|---|---|---|
| Must | ₹30,000 | ₹29,600 |
| Nice | ₹14,000 | ₹18,900 |
| Future | ₹8,000 | ₹2,000 |
| Mystery | ₹0 | ₹1,500 |

The big bills were almost exactly as she expected. Everything that went wrong was in the small things. She looks more closely and finds four habits.

```visual
{"type":"bar","title":"Four habits that added up","unit":"inr","x":["Food apps","Autos","Online orders","Unused apps"],"series":[{"name":"Per month","values":[4480,2600,2350,1150]}],"caption":"Food delivery, late-night autos, small online orders and unused subscriptions. Together these cost ₹10,580 in one month."}
```

Food delivery was fourteen orders at about ₹320 each. No single order felt expensive.

Devika does not cut all four. She likes the autos, because they let her stay late with friends and get home safely. She cancels the subscriptions, halves the food delivery, and leaves the rest alone. That gives back ₹3,390 a month, or more than ₹40,000 a year. She did not give up anything she cared about.

## Turn small costs into yearly ones

A cost that repeats is best judged by the year.

> Monthly cost × 12, or weekly cost × 52

A ₹199 subscription is ₹2,388 a year. A ₹150 snack three times a week is ₹23,400 a year. This does not mean you must stop. It means you can ask whether a year of it is worth more to you than whatever else that money could do.

## What to look for on day 31

- **Forgotten renewals.** Search your statement for the same amount on the same date each month. Check your UPI app and card for active autopay mandates.
- **Bank charges.** Low balance fees, card fees and SMS charges can often be avoided.
- **Pairs.** Two music apps, or two insurance policies for the same thing.
- **Triggers.** Do the Mystery and Nice amounts jump on certain days or after certain events? Many people overspend on Fridays or in the week after payday.
- **Good spending.** Note what made you happy. You will want to protect it.

## How long should you track?

One full month gives a first picture. Two or three are better, because no month is typical: there is a wedding, a festival or an illness in most of them. After that you can stop detailed tracking and simply check totals once a month. Repeat the full exercise once a year, or when your life changes.

## Questions people ask

**We share expenses at home. Do I track everything?** Track what leaves your own accounts, and note which part is shared. If both of you do it, compare the lists over a cup of tea and not during an argument.

**How do I record splitting a bill?** Record only your own share. If you paid ₹1,200 and three friends returned ₹300 each, your cost is ₹300.

**Is a credit card purchase counted now, or when I pay the bill?** Count it on the day you buy. The bill payment is not a new expense. Counting both would double it.

## Common mistakes

- **Counting transfers as spending.** Moving money to your own savings belongs under Future.
- **Judging yourself daily.** Guilt makes people stop looking.
- **Waiting for the first of the month.** Any day is a good first day.
- **Tracking and never reviewing.** The value is in day 31.

## Try this today

Open your statement for the last seven days and sort every line into Must, Nice, Future or Mystery. It will take about ten minutes, and you will probably find one surprise.

## Key takeaways

- Track to learn, not to judge, and change nothing in the first month.
- Four groups are enough.
- Small repeated costs hide better than large bills.
- Multiply by twelve to see what a habit really costs.
- Choose one or two things to change, and keep what you enjoy.
$md$
WHERE slug = 'expense-tracking-foundation-of-budgeting';

UPDATE lessons SET
  title = 'How to Build a Budget That Works',
  description = 'Use the 50-30-20 guide as a starting point, bend it to fit your life, and build a budget you will still be using in six months.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
Most budgets die within a few weeks. They usually do not die because the person was careless. They die because the budget was written for an imaginary person who never gets invited to weddings, never feels tired and never orders pizza.

A budget that works is a plan for the real you. It tells your money where to go before the month begins, and it leaves room for being human.

## Start with 50-30-20

This popular guide splits take-home pay into three parts. For ₹50,000:

```visual
{"type":"share","title":"50-30-20 on ₹50,000 a month","unit":"inr","parts":[{"name":"Needs (50%)","value":25000},{"name":"Wants (30%)","value":15000},{"name":"Savings and debt (20%)","value":10000}]}
```

- **Needs** keep life running: rent, groceries, power, basic phone and internet, transport, insurance, school fees and the minimum on your loans.
- **Wants** make life enjoyable: eating out, films, hobbies, a better phone, holidays.
- **Savings and debt** build your future: emergency fund, investments and extra loan payments.

The hard cases are items that are both. You need food, but not restaurant food. You need a phone, but not this year's model. Split them honestly: the basic version is a need, and the upgrade is a want.

## Bend it to fit your life

In a big city, rent alone may take 35% of your pay. That does not mean you have failed. The percentages are a compass and not a law.

| Situation | Needs | Wants | Savings |
|---|---|---|---|
| Living with parents | 30% | 25% | 45% |
| Typical starting point | 50% | 30% | 20% |
| High rent or young children | 65% | 20% | 15% |
| Clearing card debt | 55% | 15% | 30% |

If your needs take more than 70%, trimming coffee will not fix it. You have a large-cost problem, usually housing, transport or loans. The lesson on the big three costs in this category deals with it.

## Build yours in five steps

```visual
{"type":"flow","title":"Your first budget in 30 minutes","steps":[{"title":"Income","text":"Write down take-home pay."},{"title":"Fixed bills","text":"Rent, instalments, fees, insurance."},{"title":"Savings","text":"Choose an amount and treat it as a bill."},{"title":"Flexible costs","text":"Groceries, travel, fun."},{"title":"Cushion","text":"Leave 3% to 5% without a label."}]}
```

**Step 1: Income.** Use the amount that reaches your account. If it varies, use a low month.

**Step 2: Fixed bills.** These are the same every month. Add yearly bills too, divided by twelve. A ₹24,000 insurance premium is ₹2,000 a month, even if you pay it only once.

**Step 3: Savings.** Decide this *before* the fun part. If you leave it until last, it becomes whatever is left, which is often nothing.

**Step 4: Flexible costs.** Use real figures from your last two bank statements. If you spent ₹9,000 on groceries, do not write ₹5,000 because it looks nicer.

**Step 5: Cushion.** Something unexpected happens every month. A cushion of ₹2,000 turns it from a crisis into a line in the plan.

## Worked example: Ritu's first budget

Ritu takes home ₹50,000 in Pune and shares a flat.

| Item | Amount | Group |
|---|---|---|
| Rent and maintenance | ₹14,000 | Need |
| Groceries and gas | ₹6,000 | Need |
| Travel to work | ₹3,000 | Need |
| Phone, internet, power | ₹2,000 | Need |
| Yearly bills ÷ 12 | ₹2,000 | Need |
| Eating out and films | ₹6,000 | Want |
| Shopping and hobbies | ₹4,000 | Want |
| Money for trips | ₹2,500 | Want |
| Emergency fund | ₹5,000 | Saving |
| Investments | ₹3,500 | Saving |
| Cushion | ₹2,000 | Cushion |
| **Total** | **₹50,000** | |

Needs are ₹27,000 (54%), wants ₹12,500 (25%), savings ₹8,500 (17%) and the cushion is 4%. It is not exactly 50-30-20, and it does not need to be. It adds up, it is based on facts, and it includes films.

In the first month Ritu spends ₹8,200 on eating out instead of ₹6,000. Is the budget broken? No. She uses the ₹2,000 cushion and takes ₹200 from shopping. The total still holds. **Moving money between lines is part of budgeting, not cheating.**

## The first three months

- **Month 1 is a guess.** Expect to be wrong on several lines.
- **Month 2 is a correction.** Change the lines that were unrealistic.
- **Month 3 begins to feel normal.**

Many people stop in month 1 because the numbers did not match. That is like throwing away a new pair of shoes because they felt stiff on the first day.

## A ten-minute weekly check

Choose a fixed time, such as Sunday evening. Look at three things:

1. How much is left in each flexible group?
2. Which bills are coming next week?
3. Do I need to move money from one line to another?

Ten minutes a week prevents the unpleasant surprise on the 25th.

## Which kind of budget suits you?

50-30-20 is only one approach. If tracking bores you, try the *anti-budget*, where savings leave first and the rest is free. If money disappears and you cannot tell where, *zero-based budgeting* gives every rupee a job. If your income jumps around, there is a separate lesson for that. All of them are in this category. Try one for two months before you change.

## Questions people ask

**Where do loan instalments belong?** The required instalment is a need. Anything extra you pay counts as savings, because it improves your future.

**Is money I send to my parents a need?** If they depend on it, yes. Treat it as a fixed bill.

**What about festivals and weddings?** Work out a yearly total and divide by twelve. Diwali is not an emergency. It is on the calendar.

**Should I use a spreadsheet or paper?** Whichever you will open next week.

**What if I have nothing left for savings?** Start with ₹500 and write it into the plan anyway. Then look for one cost you can lower. A small line that exists is easier to grow than a large one you keep postponing.

## Common mistakes

- **Making it too tight.** A budget with no fun lasts about as long as a crash diet.
- **Forgetting yearly bills**, which then wreck one month after another.
- **Budgeting for the person you want to be.** Use your real figures first and improve slowly.
- **Not telling your family.** If others spend from the same money, they need to know the plan.
- **Never updating it.** New rent or a raise means a new budget.

## Try this today

Write down your take-home pay and your fixed bills. Subtract one from the other. The result is the money you actually get to decide about. Knowing that one number is half of a budget.

## Key takeaways

- A budget is a plan for the coming month, made before the money is spent.
- 50-30-20 is a starting point. Change it to match your rent, family and debts.
- Put savings in before wants, and include yearly bills.
- Keep a small cushion, and move money between lines when needed.
- Give it three months before you judge it.
$md$
WHERE slug = 'how-to-build-a-budget-that-works';

UPDATE lessons SET
  title = 'The Anti-Budget: A Simple System Without Spreadsheets',
  description = 'Automate what matters, spend the rest freely, and never categorise a cup of tea again. Learn when it works and when it does not.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
Some people love a colourful spreadsheet. Others would rather clean the bathroom. If you have tried to budget three times and stopped each time, the problem may not be you. It may be the method.

The **anti-budget** needs one decision and almost no tracking. You choose how much to keep, make it leave automatically, and then spend what remains without guilt.

## How it works

```visual
{"type":"flow","title":"One payday, three moves","steps":[{"title":"Salary arrives","text":"₹60,000 on the 1st"},{"title":"The future leaves","text":"₹14,000 moves to savings and investments on the 2nd"},{"title":"Bills leave","text":"₹21,000 for rent and utilities by the 5th"},{"title":"The rest is yours","text":"₹25,000 to spend as you like"}]}
```

After the 5th, whatever is in your spending account is free. Dinner, shoes, a cricket ticket: nobody asks for a category. When the money is finished, you stop until next month.

A normal budget controls every line and hopes that savings survive. The anti-budget protects savings and lets everything else sort itself out.

## Why it suits so many people

- **Fewer decisions.** You decide once, not forty times a month.
- **No guilt.** The important things have already happened, so you can enjoy the rest.
- **No willpower.** Money that has already left cannot tempt you.
- **It survives busy weeks.** There is nothing to update.

## Setting it up

**Step 1: Choose your number.** Add what you want for each goal. For example: ₹5,000 for the emergency fund, ₹6,000 for retirement and ₹3,000 for a trip make ₹14,000. If you are not sure, begin with 10% of your take-home pay and raise it later.

**Step 2: Separate the accounts.** You need two, or better three:

| Account | What it is for | Tip |
|---|---|---|
| **Bills** | Salary arrives here. Rent, utilities, instalments and transfers leave from here | Keep a small extra balance |
| **Spending** | Your free money for the month | Link UPI and your debit card to this one |
| **Savings** | Emergency fund and goals | No card, no UPI |

**Step 3: Automate.** Set standing instructions for the day after payday, not for the 20th. Set up autopay for regular bills.

**Step 4: Move the free amount.** Send ₹25,000 to the spending account. From now on, that balance is the only figure you need to look at.

## Make it last the whole month

The weak point is simple: some people spend it all by the 15th. Two small tricks help.

**Pay yourself weekly.** ₹25,000 a month is about ₹5,770 a week. Ask your bank to move that amount every Monday instead of the full sum on the 5th. A mistake then costs you a few dull days and not half a month.

**Use the date test.** On the 10th, about one third of the month has passed. If more than a third of the money has gone, slow down a little. On ₹25,000, you should still have about ₹16,700 on the 10th.

```visual
{"type":"line","title":"Is my spending money on course?","unit":"inr","x":["Day 1","Day 5","Day 10","Day 15","Day 20","Day 25","Day 30"],"series":[{"name":"Steady pace","values":[25000,20833,16667,12500,8333,4167,0]},{"name":"Too fast","values":[25000,17500,11000,6000,2500,500,0]}],"caption":"An example with ₹25,000. Staying near the first line avoids an empty last week."}
```

## Worked example: Arun changes method

Arun takes home ₹60,000. He once kept a budget with 22 categories, lasted eleven days and felt bad about it for a year. His savings were whatever remained, about ₹4,000 in a good month.

He switches to the anti-budget. He is nervous about ₹14,000, so he starts with ₹8,000. For two months nothing dramatic happens. In the third he raises it to ₹11,000, and in the sixth to ₹14,000.

In the first year he saves:

- Months 1 and 2: 2 × ₹8,000 = ₹16,000
- Months 3 to 5: 3 × ₹11,000 = ₹33,000
- Months 6 to 12: 7 × ₹14,000 = ₹98,000

That is **₹1,47,000**, compared with less than ₹48,000 before. He has no idea how much he spent on coffee, and it does not matter.

## When it does not work

Be honest about these situations, because another method will serve you better:

- **You carry card debt.** Money that feels free is not really free while interest at 40% is running. Make a detailed plan until the debt is gone.
- **Your income changes a lot.** A fixed transfer can bounce in a poor month. Use the variable income method first, and add this on top.
- **There is hardly any money left after bills.** If only ₹4,000 remains, you need to look at the big costs in detail.
- **You share money with someone who does not know the plan.**

## Watch for silent growth

Because you do not track, one thing can slip past you: fixed bills that grow. A new subscription here, an EMI there, and the free amount shrinks. Twice a year, look at everything that leaves the bills account automatically. Cancel what you no longer use.

Also raise your savings each time your pay rises. If you get ₹5,000 more, increase the transfer by ₹2,500 in the same week. You will never miss money that you have not yet got used to.

## Questions people ask

**What about yearly bills?** Add them up, divide by twelve, and include that amount in the automatic transfer to a separate pot. If you skip this, a ₹15,000 premium will swallow most of one month's fun.

**What if money is left at the end of the month?** Well done. Keep half for next month's fun, and send half to a goal.

**What if I run out early?** Try not to take from savings. Eat at home, see friends for free, and note what happened. If it occurs three months in a row, your automatic amount is probably too high. Lower it a little. A smaller amount that stays is better than a bigger one that keeps coming back.

**Can I use a credit card with this method?** Yes, but only if you treat it as spending money that has already gone. Otherwise the balance in your account will look larger than it really is.

## Common mistakes

- **Beginning too high**, and then pulling money back every month.
- **Leaving savings one tap away** in the same app.
- **Setting transfers for the end of the month.**
- **Forgetting yearly costs.**

## Try this today

Set up one automatic transfer for the day after your next payday. That single action is most of the anti-budget. Everything else is fine-tuning.

## Key takeaways

- Decide what to keep, automate it, and spend the rest freely.
- Separate accounts do the work that a spreadsheet would do.
- A weekly allowance stops you from running out early.
- Include yearly bills, and check fixed costs twice a year.
- Choose another method if you have costly debt or an unsteady income.
$md$
WHERE slug = 'anti-budget-simple-system-without-spreadsheets';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'budgeting'),
  'Cutting the Big Three: Housing, Transport and Food',
  'cut-the-big-three-costs',
  'Three costs take most of a typical budget. See why one decision here beats a year of skipping coffee.',
  $md$
Advice about saving money loves small things. Skip the coffee. Carry a water bottle. It is not wrong, but it is tiring, because you must win the same small battle every day.

Most household money goes to just three places: **housing, transport and food**. One good decision about any of them can save more than a hundred small sacrifices, and you only have to make it once.

## See the difference

Deepak takes home ₹60,000. He gives up his daily ₹50 coffee and saves ₹1,500 a month. It is annoying, and he misses it.

Now look at his three big costs:

| Cost | Now | Share of pay |
|---|---|---|
| Rent and maintenance | ₹20,000 | 33% |
| Cabs and fuel | ₹9,000 | 15% |
| Food, in and out | ₹13,000 | 22% |
| **Total** | **₹42,000** | **70%** |

A cut of 10% here is ₹4,200 a month, nearly three times the coffee. That is where to look.

## Housing: the one that sets everything else

Rent or a home loan is usually the largest cost, and it also decides your travel, your groceries and even your social life.

**A useful guide:** keep rent near 30% of your take-home pay. In expensive cities this is hard. If you are at 45%, everything else in your budget will feel tight, however careful you are.

Ways to lower it:

1. **Share.** A flat for ₹28,000 shared by two costs ₹14,000 each. Internet, cook and gas are shared as well.
2. **Move a little.** Two metro stops further out can cost 20% less. Add the extra travel before you decide.
3. **Negotiate.** A good tenant who pays on time is worth something. Ask for a smaller rise in return for a longer agreement. The worst answer is no.
4. **Check the total.** A lower rent with ₹4,000 maintenance and a power backup charge may not be cheaper.

Moving also costs money: packing, a deposit, perhaps a broker. Divide that by the monthly saving. If a move costs ₹25,000 and saves ₹6,000 a month, it pays for itself in a little over four months.

## Transport: count the whole cost

Most people compare the fare with petrol. The true cost of your own vehicle is much larger:

> Monthly cost = instalment + fuel + insurance + servicing + parking + loss in value

Take a car with an instalment of ₹12,000, fuel at ₹5,000, insurance and service at ₹2,500, and parking at ₹1,500. That is ₹21,000 a month before the car loses any value. If you drive it on weekends only, about eight days a month, each day costs more than ₹2,600.

This does not mean that cars are bad. Families, elderly parents and late shifts may need one. But compare honestly with the alternatives:

- a metro or bus pass, plus cabs when it is late or raining
- a two-wheeler
- sharing rides with colleagues
- working from home one or two days a week, if your job allows

## Food: save without eating badly

Food is where small habits do add up, because you eat three times a day.

- **Plan five dinners a week.** Most delivery orders happen because nobody knew what to cook at 8 p.m.
- **Shop with a list**, after eating and not before.
- **Look at the price per kilo**, not the price per packet. The bigger pack is often cheaper, but only if you finish it.
- **Cook once, eat twice.** Make extra dal or curry and freeze it.
- **Keep eating out as a treat.** Two meals you look forward to are better than ten you do not remember.

A meal delivered to your door often costs two or three times as much as the same dish made at home, after fees, packing and tips.

Do not cut the quality of basic food, milk, fruit or clean water. Saving money by eating badly only moves the cost to the doctor.

## Worked example: Deepak's three changes

Deepak makes one decision for each cost.

- **Housing:** a colleague takes the second room. His share falls from ₹20,000 to ₹14,000.
- **Transport:** a metro pass on weekdays, with cabs only at night. ₹9,000 becomes ₹5,500.
- **Food:** a shared cook on weekdays, and restaurants on Saturdays. ₹13,000 becomes ₹10,500.

```visual
{"type":"bar","title":"Before and after three decisions","unit":"inr","x":["Housing","Transport","Food"],"series":[{"name":"Before","values":[20000,9000,13000]},{"name":"After","values":[14000,5500,10500]}]}
```

The three costs fall from ₹42,000 to ₹30,000. Deepak keeps **₹12,000 more every month**, or ₹1,44,000 a year. And he has his coffee back.

Not every change was free. He has less privacy, and must agree with a flatmate about dishes. Every saving has a price in comfort or time. The question is whether you would pay ₹6,000 a month for that privacy. Some people would, and that is a fair answer too.

## Decide with a simple test

```visual
{"type":"flow","title":"Is this change worth it?","steps":[{"title":"Monthly saving","text":"How much, honestly?"},{"title":"One-time cost","text":"Moving, deposit, equipment"},{"title":"Months to recover","text":"Cost ÷ saving"},{"title":"Effect on life","text":"Time, safety, health, family"}],"caption":"If it takes less than six months to recover and life stays good, it is usually worth doing."}
```

**Safety is not a place to save.** A well-lit area, a helmet, a safe ride home at night and a licensed gas connection are worth their price.

## If you cannot change the big three

Sometimes a lease runs for another eight months, or your children's school fixes where you live. Then do two things. Put the date in your calendar when the choice opens again. And look at the next tier: phone and internet plans, insurance compared at renewal, power use, and loans that could be moved to a lower rate.

Raising income also counts. ₹5,000 more a month has the same effect as ₹5,000 less spent, and there is no lower limit to run into.

## Questions people ask

**Is buying a home better than renting?** It depends on how long you will stay, the price compared with rent, and your savings. Do not buy only because "rent is wasted money". Interest, repairs and maintenance are costs too.

**My family will not agree to changes.** Begin with one, for one month, and show the result in rupees. A figure on the fridge persuades better than a lecture.

## Common mistakes

- **Fighting the small costs first** and running out of energy before reaching the large ones.
- **Moving far away for cheap rent** and losing two hours a day.
- **Buying in bulk and throwing it away.**
- **Letting the saving vanish.** Move the ₹12,000 to a goal on payday, or it will become other spending.

## Try this today

Add up last month's housing, transport and food. Divide by your take-home pay. If it is above 60%, choose one of the three and write down a single decision that would lower it.

## Key takeaways

- Housing, transport and food usually take more than half of a budget.
- One large decision beats many small sacrifices.
- Compare total costs, including deposits, parking and time.
- Never save on safety, health or basic food.
- Send the money you free up to a goal, automatically.
$md$,
  'BEGINNER', 6, 5, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'budgeting'),
  'A Family Budget for the Whole Year',
  'family-budget-for-the-whole-year',
  'School fees, festivals, insurance and parents: plan a household''s year month by month so that no single month hurts.',
  $md$
A single person can keep a budget in their head. A family cannot. There are school fees in April, a wedding in May, new shoes in June, insurance in July and Diwali in the autumn. Each month has a reason to be "not a normal month". After a while you notice that normal months do not exist.

A family budget therefore needs a longer view. This lesson shows you how to plan **twelve months at once** and turn a bumpy year into even monthly amounts.

## First, list the people

Before the money, write down who depends on it: adults, children, parents, perhaps a sibling who is studying. For each person, ask what will change this year. Someone starts school. Someone needs an operation. Someone retires.

A budget that forgets a person will be broken by that person's first bill.

## Then draw the year

Take twelve boxes and write in every cost that does not come monthly. Last year's bank statement will remind you.

| Month | What is due | Amount |
|---|---|---|
| April | School fees, books, uniforms | ₹72,000 |
| July | Health and vehicle insurance | ₹36,000 |
| October | Festival clothes, gifts, sweets | ₹30,000 |
| December | Trip to grandparents | ₹42,000 |
| **Total** | | **₹1,80,000** |

```visual
{"type":"bar","title":"The bumps in one family's year","unit":"inr","x":["Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","Jan","Feb","Mar"],"series":[{"name":"Due that month","values":[72000,0,0,36000,0,0,30000,0,42000,0,0,0]}],"caption":"Setting aside ₹15,000 every month covers all four."}
```

₹1,80,000 ÷ 12 = **₹15,000 a month**. That is the true cost of these "special" events. A family that does not know this figure will believe it has ₹15,000 more than it does, and will meet every April with a credit card.

If the first big bill is close, you will not have saved enough yet. Start with what the first bill needs and spread the rest over the remaining months.

## Worked example: the Fernandes family

Maria and Joseph have two children and help Joseph's parents. Together they take home ₹1,10,000 a month.

| Line | Per month |
|---|---|
| Home, food, power, travel, tuition | ₹50,000 |
| Yearly bills pot | ₹15,000 |
| Joseph's parents | ₹8,000 |
| Eating out and family outings | ₹9,000 |
| Personal money, ₹4,000 each | ₹8,000 |
| Savings and investments | ₹20,000 |
| **Total** | **₹1,10,000** |

Several choices here are worth copying.

**The yearly pot has its own account.** On the day after payday, ₹15,000 leaves. When the school asks for ₹72,000, the money comes from the pot, and April's groceries are not affected.

**Support for parents is a fixed line.** Nobody has to ask, and nobody feels guilty.

**Each adult has personal money.** Joseph buys cricket gear. Maria takes a pottery class. Neither needs to explain.

**Savings are a line, not a leftover.** ₹20,000 is about 18% of their income.

## Food for four

Groceries are the family cost that changes most. A few habits help:

- Agree on a weekly amount instead of a monthly one. It is easier to feel.
- Let one person shop, or share one list. Two people shopping separately buy two of everything.
- Plan for guests. If relatives visit often, that is a cost and not a surprise.
- Look at what you throw away. If you bin ₹150 of food a week, that is ₹7,800 a year.

## Children and money

You do not need to hide money from children, and you should not frighten them with it either. Choose words that fit their age:

- **Ages 5 to 8:** let them choose between two things. "We can buy one of these today."
- **Ages 9 to 12:** give a small weekly amount. Let them spend it badly and learn while mistakes cost only ₹50.
- **Teenagers:** show them one real bill. Let them plan the food for a family outing with a fixed amount.

"We cannot afford it" can sound scary. "We are choosing to spend on the trip instead" teaches that money is about choices.

## When children's costs grow

School costs often rise faster than other prices. If fees go up 10% each year, ₹72,000 becomes about ₹79,200 next year and ₹87,120 the year after. Add the rise to your plan each January, before the school announces it. Compare this with your own pay rise. If fees grow faster than your income for many years, talk about it early, not in the week the bill arrives.

## If one income stops

Families with two incomes often commit both of them. Then a job loss, a new baby or an ill parent leads straight to debt. Try this test:

> Could we pay our essentials on one salary?

If the answer is no, that is a warning and not a failure. Build a larger emergency fund, and be slow to take on any new instalment that needs both salaries. For the Fernandes family, essentials, the yearly pot and the parents come to ₹73,000. If one of them earns ₹60,000, they would be short by ₹13,000 a month. A six-month emergency plan therefore needs at least ₹78,000 for this one risk, plus a reserve in case both are affected.

## Festivals and social pressure

Weddings, functions and gifts are part of belonging. They can also break a budget. Decide a yearly total for gifts and functions, and write down the amounts you give so that you can be consistent. It is fine to give a warm message and a smaller envelope. People who care for you do not check.

## A yearly family meeting

```visual
{"type":"flow","title":"One hour every January","steps":[{"title":"Look back","text":"What went well? What hurt?"},{"title":"Fill the calendar","text":"Every fee, premium, trip and function."},{"title":"Divide by twelve","text":"Set the new monthly transfer."},{"title":"Choose one joy","text":"Something the whole family looks forward to."}]}
```

Do not skip the last step. A plan made only of duties will not be followed. When everybody knows that the trip in December is paid for by eating at home on most Fridays, Friday dinner feels different.

## Questions people ask

**We cannot save ₹15,000 for yearly bills.** Then the year holds more than your income can carry. Look at the list again. Which item can be smaller, moved or dropped? It is better to decide this in January than to find out in October.

**Who should manage it?** One person can run it, but both adults should be able to open the accounts and explain the plan.

**Should children know our income?** Many parents share it when children are in their late teens. Before that, talking about choices is enough.

## Common mistakes

- **Planning month by month** and being surprised each April.
- **Using the emergency fund for school fees.** Fees are planned.
- **Leaving no personal money** for either adult, which leads to secrets.
- **Making promises to children** before looking at the calendar.

## Try this today

Draw twelve boxes. Fill in every yearly cost you can remember, add them up and divide by twelve. Compare the result with what you set aside now.

## Key takeaways

- Plan a family's money by the year, not by the month.
- Add up irregular costs, divide by twelve and move that amount to a separate pot.
- Give support for parents, and personal money for each adult, their own lines.
- Test whether you could manage on one salary.
- Include one thing that everybody enjoys.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Zero-Based and Envelope Budgeting: Give Every Rupee a Job',
  description = 'A hands-on method for people who wonder where the money went. Assign every rupee before the month begins and use envelopes to stay on track.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
"I earn enough. I am not extravagant. So where does it go?" If that sounds like you, the leak is probably money without a job. It is not rent and it is not savings. It just sits in the account looking available until it is gone.

**Zero-based budgeting** closes this gap. Before the month starts, you give every rupee a task, until nothing is left without one.

## The idea

$$\text{Income} - \text{Everything assigned} = 0$$

Zero does not mean that you spend everything. Savings, investments and loan payments are jobs too. It means there is **no unassigned money**. Your account may still hold ₹40,000. But you know what each rupee is there for.

## Zero-based or 50-30-20?

| | 50-30-20 | Zero-based |
|---|---|---|
| **Detail** | Three broad groups | Every line |
| **Time** | Minutes a month | About 30 minutes, then short check-ins |
| **Best for** | People already in control | Tight months, debt, big goals, mystery spending |
| **Risk** | Leaks go unnoticed | Can feel like too much work |

You do not have to use it forever. Many people use it for six months to fix a problem, and then change to something lighter.

## Build it in five passes

Go through your income in this order, and subtract as you go.

1. **Safety and essentials:** home, food, power, transport, medicines, minimum loan payments.
2. **Yearly bills:** one twelfth of insurance, fees and festivals.
3. **The future:** emergency fund, investments, extra debt payments.
4. **Life:** eating out, clothes, hobbies, gifts.
5. **The rest:** whatever is still unassigned gets a job now. If you have assigned too much, go back and reduce something.

The order protects you. If money runs short, it runs short in step 4 and not in step 1.

## Worked example: Ananya's ₹75,000

| Job | Amount |
|---|---|
| Rent | ₹18,000 |
| Groceries | ₹8,000 |
| Utilities and internet | ₹3,000 |
| Parents' health insurance (yearly ÷ 12) | ₹3,000 |
| Investments | ₹18,000 |
| Emergency fund | ₹10,000 |
| Eating out | ₹5,000 |
| Transport | ₹4,000 |
| Shopping and personal care | ₹6,000 |
| **Total** | **₹75,000** |
| **Left without a job** | **₹0** |

```visual
{"type":"share","title":"Ananya's month in three parts","unit":"inr","parts":[{"name":"Essentials","value":32000},{"name":"Future","value":28000},{"name":"Everyday envelopes","value":15000}]}
```

Before this, Ananya invested ₹18,000 and thought that was all she could manage. When she assigned every rupee, she found ₹10,000 a month that had been slipping away without a name. It now builds her emergency fund.

## Envelopes: the part that keeps you honest

A plan on paper does not stop you at the till. Envelopes do.

In the original version, you put cash into paper envelopes marked "Groceries", "Eating out" and so on. When one is empty, that kind of spending stops until next month. You can see and feel the limit.

You only need envelopes for costs that **change**, usually three to five of them. Rent does not need one.

### Doing it digitally

Most of us pay by phone now, so pick one of these:

- **A separate account for everyday envelopes.** Ananya moves ₹15,000 into it on the 1st and links UPI to it. Its balance is her limit.
- **Pots or goals inside a banking app**, if your bank offers them.
- **A note on your phone.** Write the starting amounts and subtract as you spend.
- **Cash for one problem area only.** If restaurants are your weakness, take out ₹5,000 for them and leave the rest digital.

```visual
{"type":"flow","title":"When an envelope runs out","steps":[{"title":"Pause","text":"Eating out is at ₹0 on the 22nd."},{"title":"Choose","text":"Stop until the 1st, or move money from another envelope."},{"title":"Write it down","text":"₹800 from shopping to eating out."},{"title":"Learn","text":"If it happens every month, change the plan."}]}
```

Moving money between envelopes is allowed. What matters is that you do it **on purpose** and that something else gets smaller. If the money always comes from the emergency fund, that is a warning.

## The first month will be wrong

You will forget something: a birthday, a doctor's visit, a school trip. That is why it helps to have an envelope called **"Things I forgot"**, with ₹1,500 or ₹2,000 in it. After three months you will know your real costs, and you can make it smaller.

Do not copy last month's plan without thinking either. The word *zero-based* means that each month starts from zero. Does this month have five weekends? A festival? A wedding? Plan for the month in front of you.

## Living on last month's income

Here is a goal worth working towards. Slowly build up one full month of expenses in your account. Then you can plan April with the money you earned in March. You no longer wait for payday, and a delayed salary is not a disaster. It takes most people six months to a year. Zero-based budgeting makes it possible, because you can give "next month" an envelope of its own.

## Zero-based budgeting and debt

This method is especially strong for clearing loans. Give the most expensive loan its own line, *larger* than the minimum. In the example, if Ananya had a card balance of ₹60,000, she could point the ₹10,000 at it. After about seven months, including interest at 3.5% a month, it would be gone. Then the same line moves to the emergency fund. The money already has a habit of leaving.

## Questions people ask

**What if I am paid twice a month?** Make two small plans. Match each payment with the bills that fall due before the next one.

**What if I earn extra?** Give it a job on the same day, before it blends in. Decide your split in advance, for example 70% to goals and 30% to fun.

**My partner hates this.** Use envelopes only for shared costs, and let each person have a personal amount with no tracking.

**Is it worth the time?** Half an hour a month to find a few thousand rupees is a good hourly rate. If you find nothing after three months, use a simpler method.

## Common mistakes

- **Reading "zero" as "spend it all".** Saving is the most important job on the list.
- **Too many envelopes.** Twenty lines are tiring. Group them.
- **Forgetting yearly bills**, which then empty the other envelopes.
- **Planning after the month has begun.** Do it on the last day of the month before.
- **Making it a secret test of willpower.** If a limit fails every month, the limit is wrong.

## Try this today

Take your next salary amount and write jobs beside it until nothing is left. Do it quickly and roughly. Then look at the lines you hesitated over. That is where your unassigned money has been living.

## Key takeaways

- Every rupee gets a job before the month begins, and saving is a job.
- Assign essentials first, then yearly bills, then the future, then fun.
- Use envelopes for the few costs that change.
- Moving money between envelopes is fine when you do it deliberately.
- Use the method for as long as it helps, then simplify.
$md$
WHERE slug = 'zero-based-and-envelope-budgeting';

UPDATE lessons SET
  title = 'Budgeting When Your Income Changes Every Month',
  description = 'For freelancers, shop owners, drivers and anyone on commission: pay yourself a steady salary from an unsteady income.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
A salaried friend asks how much you earn. You laugh. Last month it was ₹90,000. The month before, ₹35,000. Next month depends on a client who has not answered your last three messages.

An uneven income is not a problem in itself. The problem is **living** unevenly: feeling rich in May and borrowing in July. The solution is to separate the day money comes in from the day you spend it.

## The idea: become your own employer

A company does not pay staff more in a good sales month and nothing in a bad one. It keeps a reserve and pays a steady salary. You can do the same with two accounts.

```visual
{"type":"flow","title":"Smooth an uneven income","steps":[{"title":"All income lands in Account 1","text":"Good months and bad months"},{"title":"You are paid a fixed amount","text":"The same date, the same sum"},{"title":"Account 2 is for living","text":"Rent, food, fun, savings"},{"title":"The rest waits","text":"It pays you in slow months"}]}
```

## Step 1: Know your essentials

Add up what one month must include: rent, food, power, transport, medicines, instalments, school fees, insurance and one twelfth of the yearly bills. Call this your **base**. If your steady salary cannot cover the base, no system will work until either the costs fall or the income rises.

## Step 2: Look at twelve months of income

Here is what Zoya, a make-up artist, received last year after paying for materials and travel, and after putting money aside for tax.

| Apr | May | Jun | Jul | Aug | Sep |
|---|---|---|---|---|---|
| ₹40,000 | ₹65,000 | ₹55,000 | ₹80,000 | ₹30,000 | ₹70,000 |

| Oct | Nov | Dec | Jan | Feb | Mar |
|---|---|---|---|---|---|
| ₹45,000 | ₹90,000 | ₹35,000 | ₹60,000 | ₹75,000 | ₹50,000 |

The total is ₹6,95,000, so the average is about ₹57,900 a month. Zoya must not pay herself the average. If she did, one weak year would empty the account, and nothing would be left for growth.

## Step 3: Choose your salary

A careful figure is **70% to 80% of your average**, as long as it covers your base. For Zoya, 78% of ₹57,900 is about **₹45,000**. Her base is ₹34,000, so ₹45,000 leaves room for saving and fun.

If you are just starting and have no history, use your lowest month so far, and look again after six months.

## Step 4: Build a starting reserve

The system needs some water in the tank. Aim for one month of salary first, then two or three. Until you have it, keep your life close to the base and let good months fill the account.

Zoya began the year with one month, ₹45,000, in Account 1. This is what happened next.

```visual
{"type":"line","title":"Uneven income, steady salary","unit":"inr","x":["Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","Jan","Feb","Mar"],"series":[{"name":"Income received","values":[40000,65000,55000,80000,30000,70000,45000,90000,35000,60000,75000,50000]},{"name":"Salary paid","values":[45000,45000,45000,45000,45000,45000,45000,45000,45000,45000,45000,45000]}]}
```

In April, August and December she earned less than ₹45,000. She was paid in full anyway. The reserve covered the gap. By the end of March it had grown from ₹45,000 to **₹2,00,000**, because good months were not spent as they arrived.

## Step 5: Decide what the surplus does

A growing reserve is tempting. Agree on the rules now, while you are calm:

1. **Up to three months of salary:** leave it alone. This is your shock absorber.
2. **Above that, once a quarter:** move the extra to goals such as an emergency fund, investments or a better machine.
3. **Once a year:** if your average has risen, give yourself a raise.

Zoya's three months would be ₹1,35,000. In March she can move ₹65,000 to her goals.

## Reserve or emergency fund?

You need both, because they do different work. The **reserve** handles normal ups and downs of your trade. You will use it often. The **emergency fund** is for illness, an accident or a long loss of work. You hope never to touch it.

People with uneven incomes usually need a larger emergency fund than salaried people: six to twelve months of the base. Nobody pays you sick leave.

## Tax: money that was never yours

No employer deducts tax for you, so some of every payment may belong to the government. Move a share to a **separate tax account** on the day you are paid. How much depends on your total income and type of work. The advanced lesson in this category explains how to estimate it. If you also collect GST from clients, that part is not your income at all.

## When a bad month comes

Even with a system, some periods are hard. Decide your order now:

| Stage | What to do |
|---|---|
| Income is low, reserve is healthy | Carry on as normal |
| Reserve is under one month | Cut wants, chase unpaid invoices |
| Reserve is empty | Live on the base, pause investments, call clients |
| Essentials are at risk | Use the emergency fund, and speak to lenders before you miss a payment |

Having this list saves you from panicking in the first stage and from pretending in the third.

## Make income less uneven

Budgeting handles the swings. You can also make them smaller:

- Ask for **an advance** of 30% to 50% before you begin a job.
- Offer regular clients a **monthly arrangement** at a fair price.
- Send invoices on the day you finish, not at the end of the month.
- Do not let one client become more than half of your income.
- Know your season. If weddings pay from November to February, plan for a quiet monsoon.

## Questions people ask

**My income comes daily, as a driver or shopkeeper.** Do the same thing each week. Put all earnings in one place, and take a fixed weekly amount for the house. Keep fuel or stock money separate.

**What if one large payment arrives after months of nothing?** Do not count it as one month of income. Divide it by the months it has to cover.

**Can I still invest every month?** Yes. Make the investment part of your salary, not something from Account 1. Choose an amount that you could manage even in a weak year.

## Common mistakes

- **Raising your lifestyle after one good month.**
- **Counting money before it arrives.** An unpaid invoice does not buy groceries.
- **Using one account for everything**, so that you cannot tell a good month from a borrowed one.
- **Forgetting tax** until the notice comes.

## Try this today

Write down what you received in each of the last six months. Circle the lowest. Could you live on that amount? If you could, you already have your first salary figure.

## Key takeaways

- Separate the account that receives income from the one you live on.
- Pay yourself a fixed salary of about 70% to 80% of your average.
- Build a reserve of up to three months, then move the surplus to goals.
- Keep a separate emergency fund, larger than a salaried person's.
- Put tax money aside on the day each payment arrives.
$md$
WHERE slug = 'budget-variable-income-freelancers';

UPDATE lessons SET
  title = 'Running a One-Person Business: Pricing, Tax Money and Late Payments',
  description = 'For freelancers who already smooth their income: set a price that covers everything, reserve the right amount for tax, and deal with clients who pay late.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
A client offers Kabir ₹60,000 for a project. It sounds generous. Then Kabir adds up three weeks of work, software, two unpaid revision rounds, tax and the six weeks it took to be paid. Per hour, it was less than he earned in his last job.

The lesson on variable income shows how to pay yourself a steady salary. This one deals with the business behind it: **what to charge, what to put aside, and how to get paid**. The examples use a designer, but the method suits any solo professional.

## Use three accounts

```visual
{"type":"flow","title":"Every payment takes the same path","steps":[{"title":"Business account","text":"All client money arrives here."},{"title":"Tax account","text":"GST and income tax leave on the same day."},{"title":"Business costs","text":"Software, equipment, accountant."},{"title":"Personal account","text":"Your fixed monthly salary."}]}
```

Keeping them apart makes your tax return simpler, shows whether the business really earns money, and stops you from spending what belongs to someone else.

## Work out your price from the bottom up

Many freelancers copy a friend's rate. Begin with what you need instead.

| Per month | Kabir |
|---|---|
| Salary he wants to pay himself | ₹65,000 |
| Business costs | ₹15,000 |
| Set aside for tax | ₹10,000 |
| Reserve for slow months | ₹10,000 |
| **Must earn** | **₹1,00,000** |

Now count **billable** hours. A full-time month has about 160 working hours, but emails, proposals, accounts and learning are not paid. Many solo workers can bill only about half. For Kabir that is 80 hours.

> Lowest hourly rate = amount needed ÷ billable hours

₹1,00,000 ÷ 80 = **₹1,250 an hour**.

If a project will honestly take 60 hours, its floor is ₹75,000. The offer of ₹60,000 was a loss, and Kabir can now see it before he says yes. He may still accept for a good reason, such as a client he wants to keep, but it will be a decision and not an accident.

Your floor is not your price. If your work brings a client a lot of value, charge more.

## Put aside money for income tax

Freelancers are taxed on **profit**: what you receive minus business costs. Add your other income, then apply the slabs. In the new tax system for 2026-27, the rates are:

| Yearly income | Rate |
|---|---|
| Up to ₹4 lakh | Nil |
| ₹4 to 8 lakh | 5% |
| ₹8 to 12 lakh | 10% |
| ₹12 to 16 lakh | 15% |
| ₹16 to 20 lakh | 20% |
| ₹20 to 24 lakh | 25% |
| Above ₹24 lakh | 30% |

If your ordinary income is ₹12 lakh or less, a rebate brings the tax to zero. Above that, the slabs apply and 4% cess is added. The old rule of thumb "keep 30% of everything" is therefore too much for many people, while "I will see in March" is too little.

**Example.** Kabir expects ₹18 lakh from clients and ₹3 lakh in costs, so his profit is ₹15 lakh.

- 5% on ₹4 lakh = ₹20,000
- 10% on ₹4 lakh = ₹40,000
- 15% on ₹3 lakh = ₹45,000
- Total ₹1,05,000, plus 4% cess = **₹1,09,200**

Divided by his ₹18 lakh of receipts, that is about 6%. Setting aside 8% of each payment gives him a margin. Repeat this estimate every quarter, because a good year moves you into higher slabs.

Some listed professions can use a simpler "presumptive" method, in which half of the receipts are treated as profit. Whether your work is on that list is not always obvious. An hour with an accountant is money well spent here.

## Advance tax

If your tax for the year will be ₹10,000 or more after TDS, you are expected to pay it in parts and not in one go. The usual dates are 15 June, 15 September, 15 December and 15 March. By those dates you should have paid 15%, 45%, 75% and 100%. Missing them leads to interest.

Check your **TDS** too. Clients may deduct tax before paying you. It is not lost: it counts towards your bill. Compare your invoices with your tax statement on the income tax website twice a year.

## GST

If your yearly receipts from services go above ₹20 lakh, you generally need to register for GST. The limit is lower in some states. Some people register earlier because business clients prefer it.

Suppose you charge ₹1,00,000 and add 18% GST. The client pays ₹1,18,000. **The ₹18,000 is not yours.** Move it to the tax account the same day. Spending it is the most common way in which a growing freelancer gets into trouble.

If you have foreign clients, the rules for exports are different and often helpful. Ask an accountant before your first invoice.

## Getting paid on time

Late payment is a cash problem even when business is good. If you earn ₹1,00,000 a month and clients take 60 days, ₹2,00,000 of your money is always sitting with someone else.

**Before the work**
- Agree in writing on the scope, price, number of revisions and payment dates. An email is far better than a phone call.
- Take an advance of 30% to 50%.
- Split long projects into stages, and be paid for each.

**After the work**
- Send the invoice the same day, with a due date and your bank details.
- Remind politely three days before the date, on the date and a week later.
- Stop new work if an old invoice is long overdue.

Small businesses registered on the government's **Udyam** portal have extra protection. Buyers are expected to pay them within 45 days at most, and there is an official system, MSME Samadhaan, for complaints. Registration is free.

## Plan for being away

You have no paid leave, sick pay, office insurance or EPF. Add them yourself:

- **Health insurance** in your own name
- **Cover for accident or disability**, because your income depends on your ability to work
- **Retirement saving** that leaves automatically, through NPS, PPF or funds
- **Holidays**, built into your price. If you plan to work eleven months, divide the yearly target by eleven.

## Questions people ask

**Should I give discounts for "exposure"?** Exposure does not pay rent. If you want the work for your portfolio, do it for a fixed small scope, and say so in writing.

**When should I raise my price?** When you are fully booked, or once a year. Tell existing clients a month in advance. If nobody ever says you are too expensive, you may be too cheap.

**Do I need a current account?** Banks may ask for one if you make many business transactions. At the very least, use a separate savings account for client money.

## Common mistakes

- **Pricing by the hour you hope for** and not the hours you can bill.
- **Mixing GST with income.**
- **Depending on one client**, who then sets all the terms.
- **Keeping bills in a shoebox.** Photograph each receipt on the day you get it.

## Try this today

Work out your floor. Add your salary, costs, tax and reserve, and divide by the hours you can really bill. Compare it with your last three projects.

## Key takeaways

- Your lowest rate comes from your needs divided by billable hours.
- Estimate tax on profit with the current slabs, and update it every quarter.
- GST you collect belongs to the government, so move it at once.
- Advances, stages and quick invoices prevent most payment problems.
- Pay for your own insurance, retirement and holidays through your price.
$md$
WHERE slug = 'budgeting-for-irregular-income-and-freelancers';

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
    s := 'understanding-your-payslip';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which figure should a monthly budget start with?',
        'Net pay is what reaches your bank account after all deductions.',
        2, ARRAY['CTC', 'Net pay', 'Gross pay', 'Basic pay']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Gross pay is ₹48,000. Deductions are EPF ₹2,400, professional tax ₹200 and income tax ₹900. What is the net pay?',
        'Deductions add up to ₹3,500. ₹48,000 − ₹3,500 = ₹44,500.',
        1, ARRAY['₹44,500', '₹45,400', '₹51,500', '₹44,700']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why should you count EPF as part of your savings?',
        'Your share, and much of your employer''s share, goes into an account in your name.',
        4, ARRAY['It is a tax that is returned every March', 'It is a loan from your employer', 'It pays for your health insurance', 'It is your own money, kept for later']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Take-home pay often falls between January and March. What is the most likely reason?',
        'Employers check your tax proofs near the end of the tax year and deduct whatever is still due.',
        3, ARRAY['Banks charge more at the end of the year', 'EPF rates double in those months', 'The employer is adjusting income tax for the year', 'Basic pay is always reduced in January']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'An offer of ₹10,00,000 includes ₹2,00,000 variable pay, and last year half of it was paid. What is a careful estimate of its value?',
        '₹8,00,000 fixed plus half of ₹2,00,000 is ₹9,00,000. Variable pay is never certain.',
        2, ARRAY['₹10,00,000', '₹9,00,000', '₹8,00,000', '₹12,00,000']);

    s := 'expense-tracking-foundation-of-budgeting';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'During the first tracking month, what should you do about your spending?',
        'The aim is to see your normal pattern. Decisions come after you have the facts.',
        4, ARRAY['Cut everything that is not essential', 'Spend only in cash', 'Stop using your bank account', 'Leave it as it is, so the results are true']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A snack costs ₹120 and you buy it three times a week. About how much is that in a year?',
        '₹120 × 3 = ₹360 a week. ₹360 × 52 = ₹18,720.',
        3, ARRAY['₹4,320', '₹6,240', '₹18,720', '₹1,440']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You buy shoes with a credit card in May and pay the bill in June. When should you record the expense?',
        'The cost belongs to the day you bought them. Paying the bill is not a second expense.',
        2, ARRAY['In June, once', 'In May, once', 'In both months', 'Only if you pay interest']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You paid ₹2,000 for dinner and four friends each returned ₹400. What should you write down?',
        '₹2,000 − ₹1,600 returned = ₹400, which is your own share.',
        1, ARRAY['₹400', '₹2,000', '₹1,600', 'Nothing']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which request from a tracking app should you refuse?',
        'No budgeting tool needs your password or PIN. Sharing them puts your money at risk.',
        4, ARRAY['Your monthly budget amount', 'Your preferred categories', 'Permission to send you a reminder', 'Your net banking password']);

    s := 'how-to-build-a-budget-that-works';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Using 50-30-20 on ₹70,000, how much goes to savings and debt?',
        '20% of ₹70,000 is ₹14,000.',
        2, ARRAY['₹20,000', '₹14,000', '₹21,000', '₹35,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Your yearly insurance is ₹18,000. How should it appear in a monthly budget?',
        '₹18,000 ÷ 12 = ₹1,500. Spreading it out keeps one month from breaking.',
        1, ARRAY['As ₹1,500 every month', 'As ₹18,000 in the month it is due', 'Not at all, because it is yearly', 'As part of the cushion']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You go ₹1,000 over your eating-out line. What is the best response?',
        'The total matters most. Adjusting between lines keeps the plan alive.',
        4, ARRAY['Give up budgeting until next year', 'Pay for it with a loan', 'Leave it out of the record', 'Move ₹1,000 from another line or the cushion']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Priyanka''s needs take 72% of her pay. Where should she look first?',
        'When needs are that high, only the largest costs can change the picture.',
        3, ARRAY['Tea and snacks', 'Phone apps', 'Housing, transport and loans', 'Birthday gifts']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Why should savings be decided before wants?',
        'Treating savings as a bill protects them from everyday spending.',
        2, ARRAY['Because wants are not allowed in a budget', 'Otherwise they become whatever is left, which is often nothing', 'Because banks require it', 'Because savings must always be exactly 20%']);

    s := 'anti-budget-simple-system-without-spreadsheets';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the first thing that happens in an anti-budget?',
        'Savings and goals are protected first. Whatever remains after bills is free to spend.',
        4, ARRAY['Every purchase gets a category', 'You cut all spending on wants', 'You wait to see what is left on the 30th', 'Savings leave automatically after payday']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Take-home pay is ₹50,000. Savings are ₹10,000 and bills are ₹22,000. How much can you spend freely?',
        '₹50,000 − ₹10,000 − ₹22,000 = ₹18,000.',
        3, ARRAY['₹28,000', '₹40,000', '₹18,000', '₹12,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'For whom is the anti-budget a poor choice?',
        'Costly debt needs a detailed plan. Money that feels free should be clearing the debt.',
        2, ARRAY['Someone with a steady salary', 'Someone paying 40% interest on card debt', 'Someone who dislikes tracking', 'Someone who already pays bills automatically']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You often run out of spending money by the 18th. What is a good first fix?',
        'A weekly allowance limits the damage of a fast week, and keeps savings untouched.',
        1, ARRAY['Move the money in weekly parts', 'Take it from the emergency fund', 'Use a credit card for the last ten days', 'Stop all automatic savings forever']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What can grow unnoticed when you do not track spending?',
        'These leave quietly each month and shrink your free amount, so review them twice a year.',
        4, ARRAY['Your salary', 'Your emergency fund', 'The interest on your savings', 'Automatic bills and subscriptions']);

    s := 'cut-the-big-three-costs';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which change will usually save the most?',
        'Sharing halves the rent, saving ₹12,000 a month. The others save a few hundred rupees.',
        2, ARRAY['Skipping a ₹40 tea on workdays', 'Sharing a ₹24,000 flat with one more person', 'Cancelling one ₹199 subscription', 'Switching off one light']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Moving costs ₹30,000 in total and lowers rent by ₹5,000 a month. How long until the move has paid for itself?',
        '₹30,000 ÷ ₹5,000 = 6 months. After that the saving is yours.',
        1, ARRAY['6 months', '5 months', '12 months', '30 months']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which list gives the truest cost of owning a car?',
        'Fuel is only one part. Insurance, repairs, parking and falling value often cost more.',
        4, ARRAY['Fuel only', 'Instalment and fuel', 'The price on the showroom board', 'Instalment, fuel, insurance, servicing, parking and loss in value']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which saving does the lesson warn against?',
        'Safety, health and basic food are not places to save.',
        3, ARRAY['Planning dinners for the week', 'Comparing prices per kilo', 'Taking an unsafe route home at night to avoid a fare', 'Asking the landlord for a smaller rise']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Deepak frees ₹12,000 a month. What should he do so that it lasts?',
        'Money without a job is usually spent. Automating it turns the change into real savings.',
        2, ARRAY['Leave it in his spending account', 'Send it to a goal automatically on payday', 'Upgrade his phone every year', 'Wait until the end of the year and see']);

    s := 'family-budget-for-the-whole-year';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A family''s irregular costs are ₹60,000 in April, ₹24,000 in August and ₹36,000 in November. How much should it set aside each month?',
        'The total is ₹1,20,000. Divided by 12, that is ₹10,000 a month.',
        4, ARRAY['₹12,000', '₹40,000', '₹5,000', '₹10,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Where should the money for yearly school fees come from?',
        'Fees are expected, so they can be planned. The emergency fund is for the unexpected.',
        3, ARRAY['The emergency fund', 'A personal loan', 'A separate pot filled every month', 'The credit card, paid over several months']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why does each adult get some personal money?',
        'A small amount with no questions asked makes the shared plan easier to keep.',
        2, ARRAY['It lowers the family''s tax', 'It gives freedom and avoids arguments or secrets', 'It replaces the emergency fund', 'It must be spent on the children']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'School fees of ₹50,000 rise by 10% a year. What will they be in two years?',
        '₹50,000 × 1.10 = ₹55,000, and ₹55,000 × 1.10 = ₹60,500.',
        1, ARRAY['₹60,500', '₹60,000', '₹55,000', '₹70,000']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A couple cannot pay for essentials on one salary. What is the most sensible step?',
        'If both incomes are already committed, losing one leads to debt. A buffer gives you time.',
        4, ARRAY['Take a loan now while both are earning', 'Stop paying for insurance', 'Ignore it, because both have jobs', 'Build a larger emergency fund and avoid new instalments']);

    s := 'zero-based-and-envelope-budgeting';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does "zero" mean in zero-based budgeting?',
        'Saving and investing count as jobs, so the account can still hold plenty of money.',
        2, ARRAY['The bank balance must be ₹0', 'No money is left without a purpose', 'You save nothing', 'You have no debt']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Income is ₹60,000. You have assigned ₹52,500. What comes next?',
        'Unassigned money tends to disappear. Send it to a goal, a debt or a named envelope.',
        1, ARRAY['Give the remaining ₹7,500 a job', 'Leave it for whatever happens', 'Reduce your savings by ₹7,500', 'Nothing, because the plan is complete']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which cost suits an envelope best?',
        'Envelopes limit costs that change from week to week. Fixed bills do not need them.',
        4, ARRAY['Rent', 'A loan instalment', 'An insurance premium', 'Eating out']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your eating-out envelope is empty on the 20th, but a friend is visiting. What fits the method?',
        'Moving money on purpose keeps the total under control. Something else gets smaller.',
        3, ARRAY['Pay by credit card and forget about it', 'Take it from the emergency fund', 'Move a set amount from another envelope and note it', 'Stop budgeting for this month']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'In which order should you assign money?',
        'If money runs short, it should run short in the least important place.',
        2, ARRAY['Fun, future, essentials, yearly bills', 'Essentials, yearly bills, future, fun', 'Future, fun, yearly bills, essentials', 'Yearly bills, fun, essentials, future']);

    s := 'budget-variable-income-freelancers';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why should you not pay yourself your full average income?',
        'A salary below the average keeps some money back for slow months and for growth.',
        4, ARRAY['The bank does not allow it', 'It would increase your tax rate', 'Averages are always wrong', 'A weaker year would drain the reserve']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your average income is ₹80,000 a month and your base is ₹45,000. Which salary fits the method?',
        '70% to 80% of ₹80,000 is ₹56,000 to ₹64,000. ₹60,000 also covers the base.',
        3, ARRAY['₹80,000', '₹95,000', '₹60,000', '₹30,000']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What is the income reserve for?',
        'It smooths normal ups and downs. A separate emergency fund covers illness and long gaps.',
        2, ARRAY['Buying shares', 'Paying your salary in slow months', 'Paying hospital bills only', 'Treating yourself after a good month']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'The reserve starts at ₹40,000. This month you receive ₹25,000 and pay yourself ₹38,000. What is left?',
        '₹40,000 + ₹25,000 − ₹38,000 = ₹27,000.',
        1, ARRAY['₹27,000', '₹53,000', '₹13,000', '₹65,000']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which step makes a freelancer''s income less uneven?',
        'An advance brings money in earlier and reduces the risk of a client who pays late.',
        4, ARRAY['Working for only one client', 'Sending invoices once a year', 'Spending more in good months', 'Asking for part of the payment before starting']);

    s := 'budgeting-for-irregular-income-and-freelancers';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'You need ₹90,000 a month and can bill 75 hours. What is your lowest hourly rate?',
        '₹90,000 ÷ 75 = ₹1,200. Dividing by all working hours would give a rate that is too low.',
        2, ARRAY['₹563', '₹1,200', '₹900', '₹675']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You invoice ₹50,000 plus 18% GST and receive ₹59,000. How much of it is yours before income tax?',
        'The ₹9,000 of GST is collected for the government. Move it to the tax account at once.',
        1, ARRAY['₹50,000', '₹59,000', '₹41,000', '₹9,000']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'A freelancer receives ₹20 lakh and has ₹5 lakh of business costs. On what amount is income tax worked out?',
        'Tax is on profit, which is receipts minus business costs. Other income is then added.',
        4, ARRAY['₹20 lakh', '₹25 lakh', '₹5 lakh', '₹15 lakh']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'By 15 December, how much of the year''s advance tax should normally be paid?',
        'The usual steps are 15% by June, 45% by September, 75% by December and 100% by March.',
        3, ARRAY['15%', '45%', '75%', '100%']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which step best protects you from a client who does not pay for a long project?',
        'Stages limit how much unpaid work you can lose, and an advance shows that the client is serious.',
        2, ARRAY['A single invoice at the very end', 'An advance and payments at agreed stages', 'A verbal agreement', 'A large discount']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
