-- ============================================================
-- FinVerse — V36: Longer personal finance lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Introduction to Personal Finance',
  description = 'The five parts of your money life, how they fit together, and the first steps to take whatever you earn.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Nobody hands you a manual with your first salary. You learn to read, to do sums and perhaps to code, yet the skill you will use every day for the rest of your life is left for you to work out alone. That skill is **personal finance**: deciding what to do with the money that passes through your hands.

It is less mysterious than it sounds. Almost every money decision belongs to one of five areas, and this lesson walks through them.

## The five parts of your money life

| Part | The question it answers |
|---|---|
| **Income** | How much really reaches me? |
| **Spending** | Where does it go? |
| **Saving** | What do I keep for the next few years? |
| **Investing** | What do I grow for the far future? |
| **Protection** | What happens if something goes wrong? |

### Income

The number that matters is your **take-home pay**, not the figure in your offer letter. Provident fund, professional tax and income tax may leave before the salary reaches you. If you freelance or run a shop, take-home pay is what is left after business costs and money set aside for tax.

### Spending

Spending is the part you control most from day to day. The aim is not to spend as little as possible. It is to spend on purpose: more on what you value, less on what you would not miss.

### Saving

Saving is money kept safe for things you need within the next few years, plus a reserve for emergencies. Here safety matters more than growth.

### Investing

Investing is money put to work for goals many years away, such as retirement. Its value will move up and down. In exchange, it has a better chance of growing faster than prices do.

### Protection

Insurance and an emergency fund stop one bad month from undoing years of effort. This part is boring until the day it is the only part that matters.

## The parts depend on each other

Think of a table. A good salary with careless spending leaves nothing to save. Careful saving with no protection can vanish in one hospital stay. Clever investing with no emergency fund means selling at the worst time.

That is why the *order* of your steps matters as much as the steps themselves.

```visual
{"type":"flow","title":"A sensible order for most people","steps":[{"title":"See","text":"Know your take-home pay and where it goes."},{"title":"Protect","text":"Small emergency buffer, health cover, clear costly debt."},{"title":"Save","text":"Grow the emergency fund and near goals."},{"title":"Invest","text":"Put long-term money to work."}],"caption":"You can overlap the steps, but skipping the early ones makes the later ones fragile."}
```

## Worked example: Kiran's month

Kiran takes home ₹45,000. For one month Kiran writes down every payment, without changing anything. The result:

- **Needs** (rent share, food, transport, phone, money sent home): ₹24,000
- **Wants** (eating out, shopping, streaming, trips): ₹17,500
- **Kept**: ₹3,500

Nothing here is shocking. But Kiran had guessed "about ₹10,000 on fun", and the real figure was much higher. Most of the gap was food delivery and small online orders.

Kiran does not ban anything. Two delivery orders a week become one, and three unused subscriptions go. Kiran then sets an automatic transfer for the day after salary day. The next month looks like this.

```visual
{"type":"share","title":"Kiran's ₹45,000 after one small change","unit":"inr","parts":[{"name":"Needs","value":24000},{"name":"Wants","value":12000},{"name":"Kept for the future","value":9000}]}
```

Kiran now keeps 20% of take-home pay instead of about 8%, and still spends ₹12,000 a month on things that are fun. Over a year that is ₹1,08,000 kept instead of ₹42,000.

The lesson is not that everyone should keep 20%. It is that **looking came first**. Kiran could not fix a leak that nobody had measured.

## How much is "enough" for each part?

There is no perfect split. A person paying rent in Mumbai and a person living with parents in Madurai cannot follow the same percentages. Treat popular rules as starting points and adjust.

What you can compare fairly is yourself with yourself. Ask every few months:

1. Is the share I keep rising, falling or stuck?
2. Do I owe less than I did six months ago?
3. If my income stopped tomorrow, how many weeks could I manage?

If those answers slowly improve, you are doing well, whatever your friends earn.

## Words you will meet often

- **Asset:** something you own that has value, such as a deposit, gold or a flat.
- **Liability:** something you owe, such as a loan or a card bill.
- **Net worth:** everything you own minus everything you owe.
- **Inflation:** the general rise in prices, which slowly reduces what your money can buy.
- **Liquidity:** how quickly you can turn something into cash without losing value.
- **Return:** what your money earns, usually shown as a percentage each year.

You do not need to memorise these. You will meet each one again in its own lesson.

## Questions people ask

**I earn very little. Is this for me?** Yes, and it matters more. A person with a small income has less room for a costly mistake, such as a loan at a very high rate. The habits also stay with you when your income grows.

**Do I need to be good at maths?** No. Most of it is adding, subtracting and percentages, and a phone does those. The harder part is patience.

**Do I need an app?** No. A notebook works, and so does a simple spreadsheet. An app helps only if you open it.

**Should I start investing straight away?** Not if you have card debt or no emergency money. Paying off a card that charges 3.5% a month is a better deal than almost any investment.

## Common mistakes

- **Waiting for a bigger salary.** Spending usually rises along with income, so the "right time" keeps moving.
- **Starting with investing tips.** People ask which share to buy before they know what they spend.
- **Copying someone else's plan.** A colleague's choices fit their age, family and debts, not yours.
- **Treating one bad month as failure.** Festivals and weddings happen. Return to the plan the following month.
- **Never talking about it.** Money silence at home leads to surprises, and rarely to good ones.

## Try this today

Open your bank app and look at the last 30 days. Put each payment into one of three groups: needs, wants or kept. Do not judge anything yet. Just write down the three totals.

## Key takeaways

- Personal finance has five parts: income, spending, saving, investing and protection.
- Work with your take-home pay, not the figure in your offer letter.
- See and protect first, then save, then invest.
- Compare your numbers with your own past, not with other people.
- Small changes you repeat every month beat one big effort.
$md$
WHERE slug = 'introduction-to-personal-finance';

UPDATE lessons SET
  title = 'Net Worth: The One Number That Tells Your Financial Story',
  description = 'Work out what you own minus what you owe, avoid the usual counting mistakes, and watch the number move year by year.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
Two neighbours meet at the lift. One drives a new car and earns ₹2 lakh a month. The other rides a ten-year-old scooter and earns ₹60,000. Who is richer?

You cannot tell. Income shows how much water flows from the tap. **Net worth** shows how much is in the tank. The first neighbour may owe the bank for the car, the flat and last month's holiday. The second may owe nothing at all.

## The sum

> Net worth = everything you own − everything you owe

What you own are your **assets**. What you owe are your **liabilities**. That is the whole idea. The care lies in counting honestly.

## What to count as an asset

| Asset | Value to write down |
|---|---|
| Savings accounts, fixed and recurring deposits | Today's balance |
| EPF, PPF, NPS | Balance in your latest statement |
| Mutual funds, shares, bonds | Today's market value |
| Gold | Today's price for the metal, without making charges |
| House or land | A cautious sale price, not a hopeful one |
| Car or two-wheeler | What a buyer would pay today |
| Money a friend owes you | Only if you truly expect it back |

Leave out furniture, clothes, phones and kitchen items. They matter to you, but you would get very little for them.

A term insurance policy has no value here either. It protects your family, but it is not savings.

## What to count as a liability

- Home, car, education and personal loans: the **amount still owed**, not the monthly instalment
- Credit card balance, including purchases already turned into EMIs
- "Pay later" balances
- Gold loans
- Money borrowed from family and friends

The outstanding amount is shown in your loan account or its latest statement. For a home loan, many people are surprised by how slowly it falls in the first years.

## Worked example: Divya, age 27

| Divya owns | | Divya owes | |
|---|---|---|---|
| Savings account | ₹85,000 | Education loan | ₹3,40,000 |
| EPF | ₹1,60,000 | Credit card | ₹25,000 |
| Mutual funds | ₹1,10,000 | | |
| Gold chain | ₹70,000 | | |
| Scooter | ₹35,000 | | |
| **Total** | **₹4,60,000** | **Total** | **₹3,65,000** |

Divya's net worth is ₹4,60,000 − ₹3,65,000 = **₹95,000**.

It sounds small next to a salary of ₹55,000 a month. But two years ago the number was below zero. The direction tells you far more than the size.

## A number below zero is a starting point

Many people begin their working life with an education loan and very little else. Their net worth is negative, and that is normal.

Here is someone who starts with a ₹6,00,000 loan at 9%, repaid over five years with an instalment of about ₹12,455. They also save ₹8,000 a month. Once the loan ends, they save the old instalment as well.

```visual
{"type":"line","title":"From minus ₹6 lakh to plus ₹8.7 lakh","unit":"inr","x":["0","1","2","3","4","5","6"],"xLabel":"Years since starting work","series":[{"name":"Net worth","values":[-600000,-401361,-186222,46811,299252,572743,867637]}],"caption":"Assumes savings earn 7% a year and the loan costs 9%. Real results will vary."}
```

The line crosses zero before year three, long before the loan is finished. Two things push it up at once: savings grow and the loan shrinks. **Paying off debt raises your net worth just as surely as saving does.**

## What moves the number

1. **Money you keep.** Each rupee saved adds a rupee.
2. **Debt you repay.** The part of an instalment that reduces the loan adds to net worth. The interest part does not.
3. **Changes in value.** Shares, gold and property rise and fall without you doing anything.
4. **Things that lose value.** A new car may lose a fifth of its price in the first year.

The first two are under your control. When you review your number, look at them first. A year in which markets fell but you saved well is a good year.

## Buying something: does net worth change?

Suppose you buy a ₹90,000 scooter from your savings. On the day you buy it, your bank balance falls by ₹90,000 and you own a scooter. After a year the scooter may fetch ₹70,000. Your net worth has dropped by ₹20,000, and that is the real cost of owning it so far, besides fuel and insurance.

Now suppose you spend ₹90,000 on a holiday. All of it leaves your net worth at once. That does not make the holiday wrong. It simply means you should choose it with open eyes.

## How often should you check?

Twice a year is enough. Pick two dates that are easy to remember, such as 1 April and 1 October. Use the same list and the same way of valuing things each time, or the comparison means nothing.

Checking every week is a mistake. Markets move daily, and you will react to noise.

Write the total, the date and one line about what changed: "Finished card EMI" or "Bought laptop". In five years, that page will be the story of your money.

## Are you on track for your age?

You will find tables online that say you should own one year of income by 30 and four by 40. Be careful with them. They are often built for other countries, and they ignore education loans, family support and late starts.

A better test is your own trend. If your net worth rises each year by more than you would expect from luck, your habits are working.

## Questions people ask

**Should I count my parents' house?** No, unless it is legally yours. An expected inheritance is not an asset.

**Should I include the home I live in?** Yes, but also note the figure without it. You cannot spend your bedroom wall in an emergency.

**Do my spouse and I count together?** You can do both. A shared total shows the household's strength. Separate totals show what each person holds in their own name.

## Common mistakes

- **Writing the purchase price** of a car or a phone instead of today's value.
- **Leaving out small debts.** Three pay-later balances can add up to a month's salary.
- **Using a hopeful price for property.** A flat is worth what a buyer pays, after costs.
- **Comparing with others.** You see their purchases, not their loans.

## Try this today

Take one sheet of paper and draw a line down the middle. List what you own on the left and what you owe on the right. Rough numbers are fine. Write today's date at the top and keep it.

## Key takeaways

- Net worth is what you own minus what you owe.
- Use today's realistic values, and count every debt.
- A negative number is common early in life. The direction matters most.
- Saving and repaying debt both raise it.
- Check it twice a year, the same way each time.
$md$
WHERE slug = 'net-worth-your-financial-story';

UPDATE lessons SET
  title = 'Financial Goals: How to Set Targets You Will Actually Hit',
  description = 'Turn wishes into amounts and dates, put them in order, and fit several goals into one salary.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
"I should save more" is not a goal. It has no finish line, so you can never reach it, and no first step, so you never begin. Compare it with "₹90,000 for the Leh trip by June next year". You can work with that one. You can divide it, automate it and tick it off.

This lesson turns wishes into goals you can plan for, and then fits them into a single salary.

## Three questions for every goal

1. **What exactly is it?** "A laptop for freelance design work", not "gadgets".
2. **How much will it cost?** Look up a real price today, then allow for a rise.
3. **When do I need the money?** A month and a year, not "soon".

With an amount and a date, the monthly figure follows.

> Monthly amount = cost ÷ months left

₹90,000 in 18 months is ₹5,000 a month. If that is not possible, you have learned something useful while there is still time. You can move the date, shrink the plan or find extra income.

## Remember that prices rise

A course that costs ₹5,00,000 today will probably cost more by the time you join. If fees rise 8% a year, the same course costs about **₹7,34,700** in five years. Planning for ₹5,00,000 would leave you more than ₹2 lakh short.

For goals under a year, you can ignore this. For anything longer, raise the target.

## Sort by time

The date decides where the money should wait. The less time you have, the less your money can afford to fall.

| Time left | Examples | What matters most |
|---|---|---|
| Under 3 years | Trip, laptop, exam fees, festival | Safety. Use savings accounts and deposits |
| 3 to 7 years | Home down payment, wedding, car | Mostly safety, with a little growth |
| Over 7 years | Retirement, a young child's degree | Growth, because there is time to recover from falls |

A goal moves up this table as the years pass. Money for a degree that is 15 years away can accept ups and downs. When the degree is two years away, it should already be somewhere safe.

## Which goal comes first?

Most people have five goals and money for two. Use this order as a guide.

1. **A small safety buffer**, perhaps one month of expenses.
2. **Costly debt**, such as card balances and app loans.
3. **A full emergency fund.**
4. **Retirement**, even a small amount. No bank will lend you money for it later.
5. **Everything else**, in the order you care about it.

Notice that children's education comes after retirement. It feels wrong to many parents. But a student can get an education loan, while a retired person cannot borrow for groceries. Looking after your old age is also a gift to your children.

## Worked example: Farhan's three goals

Farhan can set aside ₹20,000 a month. Three things matter:

| Goal | Amount | Time | Per month |
|---|---|---|---|
| Emergency fund | ₹1,20,000 | 12 months | ₹10,000 |
| Laptop for work | ₹60,000 | 12 months | ₹5,000 |
| Retirement | Ongoing | 30 years | ₹5,000 |

The total is exactly ₹20,000, so all three can run together. After twelve months the first two are finished and ₹15,000 a month becomes free. Farhan has already decided what it will do next: ₹10,000 towards a down payment over the next four years, and ₹5,000 more for retirement.

```visual
{"type":"timeline","title":"Farhan's goals over five years","unitLabel":"Year","rows":[{"name":"Emergency fund","start":0,"end":1,"note":"₹10,000 a month"},{"name":"Laptop","start":0,"end":1,"note":"₹5,000 a month"},{"name":"Retirement","start":0,"end":5,"note":"₹5,000, then ₹10,000"},{"name":"Down payment","start":1,"end":5,"note":"₹10,000 a month"}],"caption":"When a goal ends, its money moves straight to the next one."}
```

This last step is where many plans fail. The laptop is bought, the ₹5,000 a month has no job, and within weeks it is part of everyday spending. **Decide the next goal before the current one ends.**

## Plan your own goal

```visual
{"type":"calculator","name":"goal","title":"What would my goal need each month?","caption":"Assumes you save at the start of each month and interest is added monthly. Tax on the interest is not included."}
```

Try your most important goal. If the monthly amount looks too high, move the time slider before you give up. An extra six months often makes a hard goal comfortable.

## Make it hard to forget

- **Name the money.** A separate account or deposit called "Leh, June" is hard to raid.
- **Automate the transfer** for the day after your salary arrives.
- **Mark the halfway point.** A small treat at ₹45,000 keeps you going to ₹90,000.
- **Tell one person.** People keep promises that somebody else knows about.

## When life changes the plan

A job change, a baby or an illness will upset any plan. That is not failure. Go back to your list and ask three things. Is this goal still important? Is the amount still right? Is the date still possible? Change what needs changing and carry on.

If money becomes tight, cut in reverse order: pause wishes first, then medium goals, and touch the emergency fund only for real emergencies.

## Questions people ask

**How many goals should I have at once?** Two to four. With more than that, each one moves so slowly that you lose interest.

**Should I finish one goal before starting the next?** Clear costly debt first, on its own. After that, running a few together works well, because retirement should not wait for a holiday.

**What if I cannot save for any goal right now?** Choose one goal and save ₹500 towards it. The amount is not the point yet. You are building the habit, and you will know what to do when your income rises.

**What if my income is irregular?** Set the goal as a share of each payment instead of a fixed monthly sum, and check once a quarter whether you are on course.

## Common mistakes

- **No date.** A goal without a date loses to anything that has one.
- **Counting on a bonus.** Plan with your regular pay, and let a bonus shorten the journey.
- **Risky places for near goals.** Shares can fall just before the wedding.
- **Someone else's goal.** If you only want the car because your cousin has one, the saving will feel like punishment.

## Try this today

Write down one goal with an amount and a month. Divide. Then set up an automatic transfer for that figure, or for half of it if the full amount feels heavy.

## Key takeaways

- A real goal has a purpose, an amount and a date.
- For goals more than a year away, allow for rising prices.
- Time left decides how much risk the money can take.
- Safety, costly debt and retirement come before wishes.
- When one goal ends, send its money to the next one at once.
$md$
WHERE slug = 'financial-goals-targets-you-will-hit';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'personal-finance'),
  'Your First Salary: A Money Plan for the First Year',
  'first-salary-money-plan',
  'What to do in the first week, the first three months and the first year of earning, without missing out on the fun.',
  $md$
The message arrives: "Your account has been credited." It may be the most money you have ever had at one time. Everybody has advice. Your uncle suggests a policy, a friend suggests shares, and your phone suggests new shoes.

You do not need to get everything right in the first month. You need a few good habits before expensive ones settle in. This lesson gives you a plan for the first year.

## First, understand the number

Your offer letter may say ₹6,00,000 a year. Divide by twelve and you expect ₹50,000. Then perhaps ₹43,000 arrives. Nothing is wrong. The yearly figure is your **cost to company**, or CTC. It includes money you do not receive in hand:

- your employer's share of the provident fund
- gratuity, which is usually paid when you leave after enough service
- insurance bought by the company
- bonuses that depend on performance

Your own provident fund share and professional tax also leave before payday. Plan with what lands in your account. The provident fund is not lost: it is your money, saved for later.

## Week one: set up

1. **Give the money two homes.** Use your salary account for bills and spending, and open a second account for savings.
2. **Check your details.** Make sure your PAN is linked with Aadhaar, and that your bank has the right mobile number and a nominee.
3. **Read your insurance card.** Find out what your employer's health cover includes, and whether your parents are covered.
4. **Turn on alerts** for every transaction. Never share a one-time password (OTP) or PIN, whoever asks.

## The first three months: watch and build

Do not make a strict budget yet, because you do not know your own costs. Note what you spend and keep things simple.

A new earner often has some lucky advantages: few people to support, perhaps low rent, and habits that are not fixed yet. If you live with your parents, you may be able to save more now than at any other time in your life.

Here is how Nikhil, who takes home ₹42,000 and shares a flat, divides it.

```visual
{"type":"share","title":"Nikhil's ₹42,000 a month","unit":"inr","parts":[{"name":"Rent, food, travel, bills","value":21000},{"name":"Fun and family","value":10500},{"name":"Savings","value":10500}]}
```

Half goes on needs, a quarter on fun and gifts, and a quarter is saved. Your shares will differ. What matters is that savings leave on the day after payday.

## The first year, step by step

```visual
{"type":"timeline","title":"One thing at a time","unitLabel":"Month","rows":[{"name":"Track spending","start":0,"end":3},{"name":"Build a buffer","start":0,"end":6,"note":"₹63,000"},{"name":"Check health cover","start":1,"end":3},{"name":"Goals and long-term saving","start":6,"end":12,"note":"₹10,500 a month"}],"caption":"Nikhil saves ₹10,500 a month. After six months that is three months of basic needs."}
```

**Months 1 to 6: a buffer.** ₹10,500 a month becomes ₹63,000 in six months. That covers three months of Nikhil's needs. If the job does not work out, there is time to look for another one.

**Months 1 to 3: health cover.** Employer cover usually ends when you leave the job. A personal policy is cheapest while you are young and healthy. If your parents depend on you, their cover deserves attention first.

**From month 7: the future.** Now the same ₹10,500 can go to two places. Part of it saves for something you want within two years. Part of it begins your long-term investing. The amount matters less than the start.

If you have an education loan, find out when repayment begins. Interest may be adding up during your course and the break after it. Paying a little early can reduce the total.

## Do you need life insurance?

Life insurance replaces your income for people who depend on it. If nobody depends on your salary, you may not need it yet. If your parents or a sibling do, simple term insurance is worth looking at.

Be careful with policies sold as "savings plus insurance" in your first months. They can tie you to yearly payments for ten years or more, and leaving early can cost much of what you paid. Say: "I will read it and answer next month." A good product will still be there.

## Enjoy some of it

Buy your parents a gift. Take your friends out. Celebrating the first salary is part of the point of earning it. A simple way to do this without regret is to set a limit before the month starts, such as 15% of the first pay.

The risk is not one good dinner. It is taking on **monthly promises**: a bike loan, a phone on EMI, a gym contract and four subscriptions. Each looks small. Together they decide your next two years.

| Monthly promise | Per month | Over two years |
|---|---|---|
| Phone on EMI | ₹2,500 | ₹60,000 |
| Gym | ₹1,500 | ₹36,000 |
| Subscriptions | ₹800 | ₹19,200 |
| **Total** | **₹4,800** | **₹1,15,200** |

Before you agree to any of these, ask: "Would I still want this if I lost the job?"

## Your first tax return

Your employer deducts tax if your income is high enough. Even if no tax is due, filing a return is often useful. It is a record of income that banks and visa offices ask for, and it is how you claim back any extra tax deducted. Keep your Form 16, or its current equivalent, and your bank interest details in one folder.

## Questions people ask

**Should I get a credit card?** Only if you will pay the full bill every month. Used that way, it builds a credit history at no cost. If you are unsure, wait six months.

**How much should I give my parents?** Whatever your family agrees on. Treat it as a fixed monthly bill, so that it neither surprises you nor stops you saving.

**My friends earn more. How do I keep up?** You cannot, and you do not need to. Suggest plans you can afford. Usually somebody else in the group is relieved.

## Common mistakes

- **Planning with the CTC figure** and running out by the 20th.
- **Withdrawing the provident fund** at each job change. Transfer it instead, so it keeps growing.
- **Buying a policy to please a relative.**
- **Investing the emergency money** because it "just sits there". Sitting there is its job.

## Try this today

Open a second savings account, or choose one you already have. Set up an automatic transfer for the day after your next salary, even if it is only ₹1,000.

## Key takeaways

- Plan with take-home pay, not with the yearly package.
- Build a buffer first, check your health cover, then think about investing.
- Avoid monthly promises in your first year.
- Never sign for a policy or loan on the day you first hear about it.
- Celebrate, with a limit you set in advance.
$md$,
  'BEGINNER', 6, 4, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'personal-finance'),
  'Money Together: Sharing Finances as a Couple or Family',
  'managing-money-as-a-couple-or-family',
  'Three ways to share money, a fair method for splitting costs, and a short monthly talk that prevents big fights.',
  $md$
One person in the house checks the price of tomatoes. The other just ordered headphones. Neither is wrong, but if they never talk about it, the headphones will come up during an argument about something else entirely.

Sharing a home means sharing money decisions, whether you are newly married, living with your parents or raising children. This lesson gives you three simple systems and a way to talk about them calmly.

## Why it is hard

- **You learned different rules.** One family saved every wrapper. The other enjoyed life because nobody knows tomorrow.
- **Incomes differ.** Equal contributions can feel unfair, and so can unequal ones.
- **Some work is unpaid.** Caring for children or elders keeps the household running, but it does not appear on any payslip.
- **Silence feels polite.** People hide a loan or a worry to avoid trouble, and the trouble grows.

None of this means the relationship has a problem. It means money needs a system and not only good intentions.

## Three ways to share

| System | How it works | Suits | Watch out for |
|---|---|---|---|
| **All together** | All income goes into one pool | Couples with similar habits, or one income | Neither person has private spending |
| **All separate** | Each pays certain bills | New couples, second marriages | Nobody sees the full picture |
| **Shared plus personal** | Both fund a shared account and keep the rest | Most two-income homes | You must agree on what counts as shared |

Many families settle on the third. Shared costs are paid together, and each person has some money to spend with no questions asked. That small freedom prevents a surprising number of arguments.

## What is a fair split?

Suppose Aman takes home ₹70,000 and Tara takes home ₹50,000. Shared costs are ₹60,000 a month.

- **Equal split:** each pays ₹30,000. Aman keeps ₹40,000 and Tara keeps ₹20,000. Tara gives up 60% of her pay and Aman about 43%.
- **Split by income:** together they earn ₹1,20,000. Aman earns 58.3% of it and pays ₹35,000. Tara pays ₹25,000. Each gives up exactly half.

```visual
{"type":"bar","title":"What each person has left","unit":"inr","x":["Equal split","Split by income"],"series":[{"name":"Aman","values":[40000,35000]},{"name":"Tara","values":[20000,25000]}],"caption":"Shared costs are ₹60,000 in both cases."}
```

To work out your own share:

> Your share = shared costs × your income ÷ total income

Neither method is "correct". Choose the one that both of you can call fair out loud. If one person earns nothing because they run the home, treat the income as the family's, and give both people the same personal amount.

## Decide what is shared

Make a list together. Common items are rent or home loan, food, electricity, school fees, health insurance, money for parents, and shared goals such as a trip or an emergency fund.

Then agree on a **talk-first limit**. For example: "Either of us can spend up to ₹5,000 without asking. Above that, we talk." The limit is not about permission. It means that neither person is surprised.

## The 30-minute money talk

Once a month, choose a calm time. Not at midnight, and not in the middle of a disagreement.

```visual
{"type":"flow","title":"A simple agenda","steps":[{"title":"Look back","text":"What went well? Any surprise costs?"},{"title":"Look ahead","text":"Which bills, birthdays or trips are coming?"},{"title":"Check one goal","text":"Are we on course?"},{"title":"Agree one action","text":"Who will do it, and by when?"}]}
```

Some habits make these talks easier:

- Say "we spent more on food" and not "you spent too much".
- Start with something that went well.
- Stop after 30 minutes, even if you are not finished.
- Take turns running the meeting, so both people understand the accounts.

## Talk about debt before you combine money

If you are about to marry or move in together, share four facts: what you earn, what you own, what you owe, and whom you support. It may be uncomfortable for an hour. Discovering a hidden personal loan two years later is far worse.

A loan taken by one person before marriage usually stays that person's responsibility. A loan you take **together**, or guarantee, belongs fully to both of you. If one stops paying, the bank can ask the other for all of it.

## Both people should have access

In many homes, one person "handles the money". If that person falls ill, the other cannot even find the insurance number. Protect each other:

1. Both should know which accounts, policies and loans exist.
2. Both should have some money and a bank account in their own name.
3. Joint accounts should have the right operating instruction. "Either or survivor" lets each person use the account alone.
4. Nominees should be filled in and up to date.

Do not share PINs or OTPs, not even at home. Access should come through proper joint accounts and nominations.

If someone controls all your money, takes your salary or stops you from working, that is not budgeting. It is a form of abuse, and Indian law recognises economic abuse. The women's helpline number is 181.

## Living with parents or a larger family

Supporting parents is normal in India, and it works best when it is planned. Agree on a monthly figure and treat it as a bill. Decide who pays for medical costs, and check whether your parents have health insurance. If brothers and sisters share the cost, write it down in a family chat so that everyone sees the same numbers.

Children can take part too. A child who helps to compare prices or save for a toy learns more than any lecture can teach.

## Questions people ask

**What if one of us is a spender and the other a saver?** Agree on the savings first and automate them. After that, how each person uses their personal money is not the other's concern.

**Should we have joint investments?** You can, but it is often simpler to hold them in one name each, with the other as nominee. Discuss tax before moving large sums, because income from money you give to a spouse may be taxed in your hands.

**What if my partner refuses to talk about money?** Begin with a wish and not a problem: "Where would you like to live in five years?" Numbers come more easily after that.

## Common mistakes

- **Counting only salaries** and ignoring unpaid work.
- **Hiding purchases.** The secret hurts more than the price does.
- **Promising relatives money** before asking your partner.
- **Never updating the split** after a raise, a baby or a job loss.

## Try this today

Ask one question at dinner: "If we had an extra ₹10,000 a month, what should it do?" Listen to the full answer before giving yours.

## Key takeaways

- Choose a system together. Shared plus personal suits many homes.
- Splitting costs by income leaves both people with the same proportion.
- Agree on a talk-first limit for big purchases.
- Share facts about income and debt before combining money.
- Both people should know every account and have money in their own name.
$md$,
  'BEGINNER', 6, 5, TRUE
);

UPDATE lessons SET
  title = 'The Psychology of Money: Why Smart People Make Bad Financial Decisions',
  description = 'The mental tricks behind everyday overspending, how shops use them, and simple rules that protect you.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
You would never pay ₹4,000 for a jacket you do not need. But a jacket with ₹10,000 crossed out and ₹4,000 written below it? Suddenly you are "saving" ₹6,000.

Being clever does not protect you. Our brains use shortcuts to make thousands of small decisions a day, and most of the time these work well. With money they misfire in ways that are easy to predict. Shops and apps know the pattern, so you should too. This lesson is about **everyday spending**. Another lesson in this category covers the same ideas in investing.

## The first number sticks: anchoring

The first price you see becomes the *anchor* against which you judge everything else. A crossed-out price, an expensive phone at the top of the page or a costly dish on a menu makes the next item look cheap.

**What helps:** cover the old price and ask, "If this had always cost ₹4,000, would I buy it?"

## Now beats later: present bias

A treat tonight feels vivid. A calmer life in ten years feels like a rumour. So we choose the treat and promise to begin tomorrow, every single day.

**What helps:** make the decision once and let a machine repeat it. An automatic transfer on salary day does not get tempted.

## Money with a label: mental accounting

People save their salary carefully and then blow a ₹20,000 refund in a weekend, as if it were a different kind of money. It is not. Every rupee buys the same things.

**What helps:** pass every windfall through the same plan. For example, half goes to goals, and the other half is yours to enjoy.

## Not wanting to waste: sunk cost

You paid ₹12,000 for a yearly gym plan and hate going. You drag yourself there "to use the money". Or you keep repairing an old scooter because you have already spent so much on it.

The money is gone either way. The only useful question is: **from today, what is the better choice?**

## The missing pain: easy payments

Handing over cash hurts a little, and the hurt is useful. A tap, a saved card or an EMI removes it. Look at how one phone can be presented:

- "₹72,000"
- "Only ₹3,300 a month for 24 months"

The second sounds lighter. But ₹3,300 × 24 is ₹79,200, which is ₹7,200 more. The monthly figure hides the total.

```visual
{"type":"bar","title":"The same phone, paid two ways","unit":"inr","x":["Pay now","₹3,300 a month"],"series":[{"name":"Total paid","values":[72000,79200]}],"caption":"An example plan of 24 instalments. Always compare the total and not the instalment."}
```

**What helps:** ask for the total, and remove saved cards from the apps that tempt you most.

## The joy fades: getting used to things

The new phone is exciting for a month. Then it is simply your phone. Psychologists call this *adaptation*. It is why each upgrade needs another upgrade.

Experiences, time with people and getting rid of a daily annoyance tend to keep their value for longer. A good chair you use for eight hours a day may bring more than a watch you stop noticing.

## Others seem to be doing better: comparison

You see your neighbour's car, not the loan. You see the beach photo, not the card bill. We compare our whole life with someone else's best five minutes.

**What helps:** unfollow accounts that make you want to shop. Compare your numbers only with your own from last year.

## Translate prices into time

Here is a trick that beats most of these biases. Work out what an hour of your life earns.

Suppose you take home ₹44,000 and work 176 hours a month. That is ₹250 an hour. Shoes for ₹6,000 cost **24 hours** of work, or three full working days.

You may still say yes. Three days for shoes you will wear for four years could be a fine deal. But now you are deciding with a real measure and not with a sale banner.

Another useful measure is **cost per use**. A ₹3,000 bag used 300 times costs ₹10 a day. A ₹1,500 party shirt worn twice costs ₹750 each time.

## A pause button for your brain

```visual
{"type":"flow","title":"Before any unplanned purchase","steps":[{"title":"Stop","text":"Put it in the basket, then close the app."},{"title":"Wait","text":"48 hours for anything above your own limit."},{"title":"Ask","text":"Total cost? Hours of work? Where will it live?"},{"title":"Decide","text":"If you still want it, buy it and enjoy it."}]}
```

The wait does most of the work. Sales that "end tonight" are built to remove it. Another sale nearly always follows.

## Worked example: Imran's sale weekend

Imran opens a shopping app to buy a ₹900 phone cover. A banner says "Spend ₹2,999 for free delivery and 20% off". An hour later the basket holds ₹3,100 of goods, reduced to ₹2,480.

Imran feels clever: ₹620 saved. But the plan was to spend ₹900. The offer led to ₹1,580 of extra spending on things nobody had needed that morning. If this happens once a month, it is **₹18,960 a year**.

What would have helped? Writing "phone cover, ₹900" on paper before opening the app. A short list is a surprisingly strong defence.

## Being kind to yourself

Guilt is a poor budget tool. People who feel ashamed after overspending often avoid looking at their accounts, and then the problem grows in the dark. If you slip, note what triggered it. Were you tired, bored, sad or with certain friends? Change the situation instead of blaming yourself.

If shopping, gambling or trading feels out of control, that is a health matter and not a budgeting one. The free Tele-MANAS helpline, 14416, offers support in many languages.

## Questions people ask

**Is every discount a trick?** No. A discount on something already on your list is a real saving. A discount that puts it on the list is not.

**Do these biases go away once I know them?** Not really. Even experts have them. That is why rules and automation work better than awareness alone.

## Common mistakes

- **Trusting willpower** in a place designed to defeat it.
- **Rewarding yourself for saving** by spending the savings.
- **Believing that a higher price means better quality.**
- **Making money decisions late at night**, when you are tired.

## Try this today

Work out your hourly take-home pay and write it on a note in your phone. Use it for the next three things you want to buy.

## Key takeaways

- Biases are normal and easy to predict, and shops design for them.
- Judge a price on its own, not against a crossed-out number.
- Look at the total, never only the instalment.
- Money already spent should not drive the next decision.
- Waiting 48 hours and turning prices into hours of work beats willpower.
$md$
WHERE slug = 'psychology-of-money-bad-financial-decisions';

UPDATE lessons SET
  title = 'Your Personal Balance Sheet: Five Checks on Your Financial Health',
  description = 'Go beyond net worth. Use five simple ratios to see whether you could handle a shock, a loan or a long break from work.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
Two people can have the same net worth and very different lives. One has ₹20 lakh in deposits and funds. The other has ₹20 lakh locked in a plot of land and ₹4,000 in the bank. If both lose their jobs tomorrow, only one of them sleeps well.

Net worth tells you *how much*. A **personal balance sheet** tells you *what kind*. Companies study theirs with ratios, and five of these work well at home. If you have not yet worked out your net worth, do that lesson first.

$$\text{Net Worth} = \text{Total Assets} - \text{Total Liabilities}$$

## Sort before you measure

Divide what you own into three groups.

- **Ready money:** savings accounts, deposits you can break, liquid funds. You can use it within a day or two.
- **Growing money:** mutual funds, shares, EPF, PPF, NPS, rented-out property. It is meant for later, and some of it is locked.
- **Things you use:** your home, car and jewellery. They have value, but you will not sell them easily.

Divide what you owe into two groups: **short debts**, such as cards and personal loans, and **long debts**, such as home and education loans.

## Worked example: Rohan's balance sheet

Rohan is 29, lives in Bengaluru and takes home ₹1,20,000 a month. Monthly expenses are ₹50,000, and loan instalments are another ₹9,000.

| Rohan owns | | Rohan owes | |
|---|---|---|---|
| Savings and deposits | ₹1,50,000 | Education loan | ₹2,10,000 |
| EPF and PPF | ₹4,20,000 | Credit card | ₹40,000 |
| Index funds | ₹3,80,000 | | |
| **Total** | **₹9,50,000** | **Total** | **₹2,50,000** |

Net worth: ₹7,00,000. Now for the five checks.

## Check 1: How long could you last?

> Months covered = ready money ÷ monthly expenses, including instalments

Rohan: ₹1,50,000 ÷ ₹59,000 = about **2.5 months**.

Aim for three to six months, or more if your income is irregular or you support a family. Rohan is close, but not there yet. This is the most urgent check because it decides whether a small problem becomes a big one.

## Check 2: How much of what you own is borrowed?

> Debt share = total debt ÷ total assets

Rohan: ₹2,50,000 ÷ ₹9,50,000 = about **26%**.

Below about 50% is comfortable for most people. A new home loan pushes it up sharply, perhaps to 80%, and then it falls year by year. What should worry you is a high figure caused by cards and personal loans.

## Check 3: How heavy are your instalments?

> Instalment load = monthly instalments ÷ take-home pay

Rohan: ₹9,000 ÷ ₹1,20,000 = **7.5%**.

Under 30% leaves room to live. Above 40% is tight, and lenders become cautious around 50%. This is the check to run *before* you sign for a loan.

## Check 4: How much do you keep?

> Savings rate = amount saved and invested ÷ take-home pay

Rohan takes home ₹1,20,000 and spends ₹59,000 on living costs and instalments. Another ₹25,000 goes on travel and fun. The remaining ₹36,000 is saved: **30%**.

Anything above 20% is strong for most salaries. If yours is lower, look at whether it is rising.

## Check 5: Is your money working?

> Growing share = growing money ÷ total assets

Rohan: (₹4,20,000 + ₹3,80,000) ÷ ₹9,50,000 = about **84%**.

For someone young, a high figure is good, as long as check 1 is also healthy. For someone who has just retired, more ready money is sensible. Very low figures often mean that everything is in one house or in jewellery.

## Reading the five together

One ratio alone can mislead. Look at the pattern.

```visual
{"type":"bar","title":"Rohan's percentages at a glance","unit":"percent","x":["Debt share","EMI load","Savings rate","Growing share"],"series":[{"name":"Rohan","values":[26.3,7.5,30,84.2]}],"caption":"A high figure is good for savings and growth, and a warning for debt and instalments."}
```

Rohan's debts are light, the savings rate is strong and money is growing. The weak spot is the buffer. So the next step is clear. Rohan should not chase better investments. Rohan should clear the ₹40,000 card balance, which charges the highest interest, and then build ready money to ₹3,54,000, which is six months of costs.

At ₹36,000 a month, the card takes just over one month. The missing ₹2,04,000 takes about six more. In well under a year, the weakest number becomes a strong one.

## High income, weak balance sheet

Nisha earns ₹2,50,000 a month, more than twice as much as Rohan. Nisha owns assets worth ₹10,00,000 and owes ₹35,00,000 on a luxury car and personal loans.

- Net worth: **minus ₹25,00,000**
- Debt share: 350%

From the outside, Nisha looks far richer. In reality, a two-month gap in salary would be a crisis for Nisha and only an inconvenience for Rohan. Nothing about this is permanent, though. With that income, a serious plan could clear the debts in a few years.

## Test a big decision first

The balance sheet is most useful *before* you act. Suppose Rohan thinks about a car loan with an instalment of ₹22,000.

- Instalment load rises from 7.5% to about 26%. Still acceptable.
- Monthly costs rise to ₹81,000, before fuel and insurance.
- The buffer falls from 2.5 months to under two.

The loan is affordable on paper, but it makes the weakest number worse. Waiting nine months and building the buffer first makes the same car a much safer choice.

## Questions people ask

**Should I count my home in the ratios?** Yes, but work them out once more without it. If everything looks healthy only because of the flat you live in, you are "asset rich and cash poor".

**How do I value EPF or NPS?** Use the balance in your latest statement. It counts as growing money, not ready money, because withdrawing it has conditions.

**How often should I do this?** Twice a year, and before any large loan or job change.

**What if all five look bad?** Work in order: buffer, costly debt, instalments, savings, growth. Fixing the first usually makes the next one easier.

## Common mistakes

- **Counting a credit card limit as ready money.** It is a loan waiting to happen.
- **Forgetting money promised to others**, such as a wedding contribution or a loan you guaranteed.
- **Chasing one perfect ratio.** Paying off a cheap home loan early while holding no cash is a common example.
- **Using someone else's targets.** A freelancer with two children needs a larger buffer than a single government employee.

## Try this today

Work out just checks 1 and 3: months covered, and instalment load. Those two tell you most of what you need to know about your safety.

## Key takeaways

- A balance sheet shows what kind of wealth you have, not only how much.
- Months covered is the first ratio to fix.
- Keep instalments below about 30% of take-home pay.
- Read the ratios together, then work on the weakest one.
- Test a loan on paper before you sign for it.
$md$
WHERE slug = 'net-worth-and-personal-balance-sheet';

UPDATE lessons SET
  title = 'Behavioral Finance: How Emotions Cost Investors Money',
  description = 'Fear, greed and habit shape investing results more than most people think. Learn the common traps and the rules that beat them.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
In March 2020, as the world shut down, India's Nifty 50 index closed at 7,610 on the 23rd. It had been at 12,362 in January. More than a third of its value was gone in about two months. Many people sold, promising to return "when things settle". By the time things felt settled, prices were already higher than where they had sold.

Those sellers were not foolish. They were human. **Behavioural finance** studies how feelings and mental shortcuts change our decisions about money. The lesson on the psychology of money looked at spending. This one looks at investing, where the same mind meets moving prices.

## Losses hurt more: loss aversion

Losing ₹10,000 feels much worse than gaining ₹10,000 feels good. Researchers often put it at around twice as strong.

In investing, this shows up in a strange way. People **sell their winners early**, to lock in a good feeling, and **hold their losers**, to avoid admitting a loss. "I will sell when it gets back to my price." The share does not know what you paid.

A better question is: *if I had this money in cash today, would I buy this investment?* If not, your purchase price is not a good reason to stay.

## The arithmetic of falling

There is a real reason to respect large losses. A fall needs a bigger rise to recover, because you start again from a smaller amount.

```visual
{"type":"bar","title":"Rise needed to get back to where you started","unit":"percent","x":["After −10%","After −20%","After −30%","After −40%","After −50%"],"series":[{"name":"Rise needed","values":[11.1,25,42.9,66.7,100]}]}
```

₹1,00,000 that falls by 50% becomes ₹50,000. It must double to return. This is why you should decide how much risk you can accept *before* you invest and not during the fall.

## The recent past feels like the future: recency bias

After three good years, shares seem safe and people pour money in. After a crash, they seem dangerous and people stop. The result is buying when prices are high and stopping when they are low.

Look at what happens with regular investing during a fall. Suppose you invest ₹10,000 a month in a fund whose price drops and then recovers. These prices are made up, to show the idea.

| Month | Price | Units bought |
|---|---|---|
| 1 | ₹100 | 100 |
| 2 | ₹80 | 125 |
| 3 | ₹60 | 166.7 |
| 4 | ₹80 | 125 |
| 5 | ₹100 | 100 |

You invested ₹50,000 and own about 616.7 units. At ₹100 each they are worth about **₹61,667**, although the price only returned to where it began.

Someone who panicked after month 2 owns 225 units, now worth ₹22,500, plus ₹30,000 in cash. That is ₹52,500.

```visual
{"type":"bar","title":"Two investors, the same five months","unit":"inr","x":["Kept investing","Stopped after month 2"],"series":[{"name":"Value at the end","values":[61667,52500]}],"caption":"Invented prices. Recovery is never guaranteed, and a single share may never come back."}
```

This works for broad funds that recover. It is not a promise, and it is not a reason to keep buying one failing company.

## Everyone is buying: herd behaviour

When your barber, your cousin and your office group all discuss the same share, it feels safe. Often it means that most of the buyers have already bought. Ask what you know that is not simply "others are making money".

Groups that send tips deserve extra care. Some are run by people who already hold the share and need buyers so that they can sell.

## "I knew it": overconfidence

A few lucky trades in a rising market feel like skill. People then trade more often and in larger amounts. Each trade also has costs and may be taxed. SEBI, the market regulator, found that 87.7% of individual traders in equity futures and options made a net loss in the year to March 2026.

**What helps:** write one line about *why* you are buying, and what would prove you wrong. Read it a year later. It is a humbling and very useful habit.

## Seeing what you want: confirmation bias

Once you own something, you notice good news about it and explain away the bad. Before a decision, look for the strongest argument *against* it. If you cannot find one, you have not looked.

## A plan written in calm weather

You cannot switch off your feelings, but you can decide in advance. Write a short set of rules on a normal day and follow it on a wild one.

```visual
{"type":"flow","title":"Rules that work when you are frightened","steps":[{"title":"Decide the mix","text":"For example 60% shares, 40% deposits and debt."},{"title":"Automate","text":"Invest on the same date every month."},{"title":"Review twice a year","text":"Not after every headline."},{"title":"Adjust only by rule","text":"Rebalance if the mix drifts by more than 5 points."}]}
```

Here is a sample that fits on a card:

> I invest ₹10,000 on the 5th of every month. I need this money after 2040. If the market falls 30%, I do nothing except read this card. I change the plan only if my life changes and not because prices do.

## Worked example: Sahil sells

Sahil has ₹4,00,000 in an equity fund. It falls 25% to ₹3,00,000. Sahil cannot sleep and sells everything, planning to return after the "dust settles". Eight months later the fund has recovered 30% from its low point. Had Sahil stayed, the ₹3,00,000 would be ₹3,90,000. Now Sahil has ₹3,00,000 and must pay more for the same units.

Was selling the mistake? Partly. The deeper problem came earlier: Sahil had put money in shares without knowing how a 25% fall would feel. If you cannot sleep, the lesson is to hold a **smaller share in risky assets next time**, chosen calmly.

## Questions people ask

**Isn't selling sometimes right?** Yes. Sell when you need the money soon, when your reason for buying has gone, or when your mix has drifted too far. "I am scared today" is not on that list.

**Should I check my investments daily?** Checking more often makes you see more losses, because prices fall on many days even in good years. Twice a year is plenty for long-term money.

**Can an adviser help?** A good one often earns their fee by stopping you from acting in a panic. Check that they are registered with SEBI.

## Common mistakes

- **Waiting to "get back to my price".**
- **Stopping monthly investments in a fall**, when each instalment buys more units.
- **Judging a decision by its result.** A gamble that paid off was still a gamble.
- **Changing the plan after watching the news.**

## Try this today

Imagine your long-term investments fall by 30% tomorrow. Write the figure in rupees, not as a percentage. If it would make you sell, your mix may be too risky for you.

## Key takeaways

- Losses feel about twice as strong as gains, which leads to poor timing.
- A 50% fall needs a 100% rise to recover, so decide your risk in advance.
- The recent past is a poor guide to the future.
- Written rules and automation protect you better than courage does.
- If you cannot sleep, change the mix calmly, not in the middle of a crash.
$md$
WHERE slug = 'behavioral-finance-and-money-biases';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'personal-finance'),
  'Build a One-Page Money Plan',
  'build-a-one-page-money-plan',
  'Bring income, bills, goals, debts and protection onto a single page that you can read in two minutes and use for a year.',
  $md$
Plenty of people know a lot about money and still have no plan. The knowledge sits in their heads, along with a vague feeling of "I should do something about that". A plan does not need software or forty pages. It needs one page that answers a simple question: **what is my money supposed to do this year?**

In this lesson you will build that page.

## Why one page?

A long plan is written once and never opened again. A short one can go on the fridge or in your phone. You can also explain it to your family in five minutes. If something does not fit, it is probably not important this year.

## The five boxes

```visual
{"type":"flow","title":"Fill the boxes in this order","steps":[{"title":"Where I am","text":"Income, costs, savings, debts"},{"title":"What I want","text":"Up to three goals"},{"title":"What could go wrong","text":"Buffer, insurance, nominees"},{"title":"What happens each month","text":"Automatic transfers"},{"title":"When I check","text":"Two dates in the calendar"}]}
```

### Box 1: Where I am

Write six numbers: take-home pay, essential costs, other spending, instalments, savings and debts. Use rough figures. An honest estimate today beats a perfect figure next month.

### Box 2: What I want

Choose no more than three goals. Give each an amount and a month. Everything else goes on a "not this year" list. That list is important: it lets you say no without giving up on anything forever.

### Box 3: What could go wrong

Ask four questions and answer yes or no:

1. Could I pay three months of bills without a salary?
2. Would a hospital stay be covered, for me and for those who depend on me?
3. If I died, would my family lose money they rely on? If so, is there term insurance?
4. Do all my accounts have the right nominee?

Every "no" is a job for this year, and usually ranks above a holiday.

### Box 4: What happens each month

List the transfers that will run without you. Give each one a date, an amount and a destination. If a step depends on remembering, it will fail in a busy month.

### Box 5: When I check

Put two dates in your calendar, six months apart. Add one line about when you will change the plan early, such as a new job, a baby, a move or an illness.

## Worked example: Sana's page

Sana is 31, takes home ₹65,000 and supports a mother who lives with her. This is the whole plan.

| Box | Sana's page |
|---|---|
| **Where I am** | Take-home ₹65,000. Essentials ₹34,000. Other spending ₹14,000. Loan instalment ₹4,000. Left for goals ₹13,000. Savings ₹60,000. Debts: two-wheeler loan ₹45,000 |
| **What I want** | 1. Emergency fund of ₹1,14,000 by September. 2. Mother's health insurance by February. 3. Start retirement investing in January |
| **What could go wrong** | Buffer: not yet. My health cover: yes. Mother's cover: **no**. Term insurance: **no**. Nominees: EPF is out of date |
| **Each month** | 2nd: ₹6,000 to emergency fund. 2nd: ₹2,500 to insurance fund. 5th: ₹3,500 to index fund. ₹1,000 kept for term insurance |
| **When I check** | 1 April and 1 October, or if my job changes |

Check the sums. ₹6,000 + ₹2,500 + ₹3,500 + ₹1,000 = ₹13,000, which is exactly what is left for goals.

Three months of essentials and instalments is 3 × ₹38,000 = ₹1,14,000. Sana already has ₹60,000, so ₹54,000 is missing. At ₹6,000 a month, that takes nine months. If she starts in January, the fund is complete in September, as planned.

```visual
{"type":"share","title":"Where Sana's ₹65,000 goes","unit":"inr","parts":[{"name":"Essentials and loan","value":38000},{"name":"Other spending","value":14000},{"name":"Goals and protection","value":13000}]}
```

Notice what is *not* on the page: which fund did best last year, a share tip, or a plan for a second home. Sana has put "car" on the "not this year" list and feels better for it.

## If the numbers do not fit

On the first try, most people find that the goals need more than they have. That is the page doing its work. You have four levers:

1. **Move a date.** Two extra months can cut the monthly amount sharply.
2. **Make a goal smaller.** A simpler trip or a used laptop may do.
3. **Cut other spending**, starting with what you care about least.
4. **Raise income**, through overtime, a switch or weekend work.

Use the first two before you attack the third. A plan that removes all the fun lasts about six weeks.

## If you owe a lot

If instalments take more than 40% of your pay, your plan has one main goal: bring that down. Write every loan with its interest rate. Pay the minimum on all of them and send everything extra to the most expensive one. Keep a small buffer of even ₹10,000, so that the next surprise does not become another loan.

If you cannot pay the minimum amounts, talk to the lender early. Changing the terms is easier before you miss payments than after.

## Keeping it alive

A plan is a living thing. At each check, ask:

- What went as planned?
- What changed in my life?
- Which transfer should go up, down or stop?
- Is the "not this year" list still right?

When you get a raise, change the transfers in the same week. When a goal is finished, give its money a new job on the same day.

## Questions people ask

**Should I plan for more than one year?** Keep one line for the far future, such as "retire at 60". The page itself covers twelve months, because that is what you can act on.

**What if my income is uneven?** Plan with your lowest usual month. In better months, follow a fixed order: buffer first, then debts, then goals.

**Do I need a financial planner?** Not for this page. If your situation is complicated, for example with a business, property disputes or a large inheritance, a fee-only adviser registered with SEBI can help. Bringing this page to the first meeting saves time and money.

## Common mistakes

- **Writing rules and not transfers.** "Save more" changes nothing. "₹6,000 on the 2nd" does.
- **Too many goals.** Three goals that move are better than eight that do not.
- **Leaving protection for later.** It never feels urgent until it is too late.
- **Hiding the page.** Share it with your partner or someone you trust.

## Try this today

Take a sheet of paper and draw five boxes. Fill in the first one from memory, in five minutes. You can correct the numbers tonight.

## Key takeaways

- A plan you can read in two minutes is a plan you will use.
- Cover five things: where you are, what you want, what could go wrong, what happens monthly and when you check.
- Limit yourself to three goals, and keep a "not this year" list.
- Turn every intention into a dated, automatic transfer.
- Update the page when your life changes, not when the news does.
$md$,
  'INTERMEDIATE', 6, 9, TRUE
);

UPDATE lessons SET
  title = 'Managing Inflation and Protecting Purchasing Power',
  description = 'Work out your personal inflation rate, see what future goals will really cost, and decide where money needs to grow.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 10,
  markdown_content = $md$
A film ticket, a masala dosa and an auto ride: think of what they cost when you were ten. Nothing about the dosa has changed. What changed is how much one rupee can buy. That slow loss is **inflation**, and it touches every plan that stretches beyond a year or two.

This lesson shows you how to measure inflation for *your* life, how to use it in planning, and what you can do about it.

## Two ways to see the same thing

**Prices go up.** At 6% inflation, a lifestyle that costs ₹50,000 a month today will cost ₹89,542 in ten years and ₹1,60,357 in twenty.

**Money shrinks.** ₹1,00,000 kept in a drawer still says ₹1,00,000 in twenty years. But it will buy only what ₹31,180 buys today.

```visual
{"type":"line","title":"What ₹1,00,000 in a drawer can still buy","unit":"inr","x":["0","5","10","15","20","25","30"],"xLabel":"Years from now","series":[{"name":"In today's money","values":[100000,74726,55839,41727,31180,23300,17411]}],"caption":"Assumes prices rise 6% every year."}
```

To estimate a future price, multiply by (1 + inflation) once for every year.

$$\text{Future cost} = \text{Cost today} \times (1 + \text{inflation})^{\text{years}}$$

## How India measures it

The headline figure in the news is the **Consumer Price Index**, or CPI. Officials track the prices of a large basket of goods and services: food, housing, clothes, transport, health and more. The Reserve Bank of India aims to keep CPI inflation at 4%, with room between 2% and 6%.

In November 2026 it was 6.17%, just above that range. Some years are calm and others are not. For long-term plans, using 6% is a sensible and slightly careful choice.

## Your inflation is not the average

The basket is an average of the whole country. A family with two children in private school and an elderly parent lives in a different basket. School fees and hospital bills have often risen faster than the average.

You can estimate your own rate. Multiply each part of your spending by how fast its price is rising, and then add up the results.

| Part of the budget | Share | Price rise | Adds |
|---|---|---|---|
| Rent | 35% | 5% | 1.75% |
| Food | 30% | 8% | 2.40% |
| School | 15% | 10% | 1.50% |
| Everything else | 20% | 4% | 0.80% |
| **Personal inflation** | **100%** | | **6.45%** |

For this family, prices rise 6.45% a year, whatever the headline says. The biggest single cause is food, because it combines a large share with a quick rise. That is where a small change helps most.

## Different goals need different rates

Using one rate for everything is a common planning error. Take a degree that costs ₹10,00,000 today and begins in 15 years.

- If its cost rises **6%** a year, it will cost about ₹23,97,000.
- If its cost rises **8%** a year, it will cost about ₹31,72,000.

```visual
{"type":"line","title":"A ₹10 lakh degree, 15 years later","unit":"inr","x":["0","5","10","15"],"xLabel":"Years from now","series":[{"name":"Rising 6% a year","values":[1000000,1338226,1790848,2396558]},{"name":"Rising 8% a year","values":[1000000,1469328,2158925,3172169]}]}
```

Two percentage points make a difference of almost ₹8 lakh. As a rough guide, many planners use 6% for daily living and 8% to 10% for education and health. These are assumptions, not facts about the future. Review them every few years.

## Your real return

What your savings earn after tax and inflation is the **real return**. It decides whether you can buy more or less in the future.

$$\text{Real return} = \frac{1 + \text{After tax}}{1 + \text{Inflation}} - 1$$

Suppose Meera is in the 30% tax slab and holds ₹10,00,000 in a deposit at 7%. With 4% cess, tax takes 31.2% of the interest.

- After tax: 7% × (1 − 0.312) = **4.82%**
- With 6% inflation: 1.0482 ÷ 1.06 − 1 = about **−1.1%**

The balance grows by about ₹48,200 in a year, yet it buys slightly less than before. The full calculation is covered in the Saving category. Here you can try your own figures.

```visual
{"type":"calculator","name":"real-return","title":"Is my money keeping up?","caption":"The tax slider includes the 4% cess. Slabs of 5%, 20% and 30% are 5.2%, 20.8% and 31.2%."}
```

## So are deposits bad?

No. A deposit has another job: to be there, in full, on the day you need it. For an emergency fund or next year's fees, a small loss to inflation is a fair price for certainty.

The problem begins when money for a goal 20 years away sits in the same place. Over one year, a real return of −1% is hardly visible. Over twenty years it removes about a fifth of what the money could buy.

Match the money to the time:

- **Under 3 years:** accept the small loss and keep it safe.
- **3 to 7 years:** mostly safe, with some growth.
- **Over 7 years:** a meaningful part needs a chance to beat inflation. Historically, a broad mix of shares has done this over long periods, with sharp falls along the way.

## Inflation is not only about investments

Four other protections often matter more in the early years.

1. **Your income.** Skills that raise your pay by more than inflation are the strongest defence. A 4% raise in a year of 6% inflation is really a pay cut.
2. **Rising contributions.** Increase your monthly investment by 5% to 10% each year. An amount that never changes becomes smaller in real terms.
3. **Fixed-rate debt.** With a fixed instalment, inflation works for you, because you repay with rupees that are worth less. This is not a reason to borrow, but it is a reason not to panic about a sensible fixed home loan.
4. **Insurance cover.** A ₹5 lakh health policy chosen ten years ago buys much less treatment today. Review the amount every few years.

## Lifestyle inflation is different

If your spending rises because prices rose, that is inflation. If it rises because you moved to a bigger flat, that is a choice. Both raise your bills, but only one is under your control. When you compare this year with last year, separate the two.

## Questions people ask

**Does gold protect against inflation?** Over very long periods it has often held its value. Over five or ten years it can move in either direction. A small share is a reasonable choice, and not a guarantee.

**If inflation falls, do prices come down?** No. Lower inflation means prices are rising more slowly. They fall only with *deflation*, which is rare for the whole basket.

**Why does my bank raise loan rates when inflation is high?** The central bank raises its own rate to slow down spending, and banks pass it on. In December 2026, the repo rate was raised to 6%.

## Common mistakes

- **Planning in today's money.** "₹1 crore will be plenty" may be true now, but in 25 years it buys what about ₹23 lakh buys today.
- **Subtracting inflation twice.** Work either in future prices or in today's money. Do not mix them.
- **Using the headline figure for school fees.**
- **Taking wild risks to beat inflation.** Losing 40% is worse than losing 1%.

## Try this today

List your four largest expenses. Compare each with what you paid a year ago. Now you know roughly how fast *your* prices are rising.

## Key takeaways

- At 6%, prices double in about 12 years.
- Your personal rate depends on what you buy, not on the national basket.
- Use higher rates for education and health than for daily living.
- Safe deposits suit near goals. Long goals need some growth.
- A rising income and rising contributions are part of your protection.
$md$
WHERE slug = 'managing-inflation-and-purchasing-power';

UPDATE lessons SET
  title = 'Estate Planning: Nominees, Wills and Helping Your Family Find Everything',
  description = 'The difference between a nominee and an heir, how to make a simple will, and a file that spares your family months of searching.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 11,
  markdown_content = $md$
When Vikram's father died, the family knew he had "some deposits and a policy". It took them fourteen months to find out where. One bank wanted a succession certificate. A mutual fund still carried an address from 1998. Nobody had done anything wrong. Nobody had written anything down.

**Estate planning** means making sure the right people can find and receive what you leave behind. It is not only for the rich. If you have a bank account and someone you love, it is for you.

## Nominee and heir are not the same

This is the point most families get wrong.

- A **nominee** is the person an institution hands the money to. It lets the bank or fund house pay quickly and close its file.
- An **heir** is the person who has the legal right to keep it, under your will or, if there is no will, under the succession law that applies to you.

For bank deposits, mutual funds and shares, courts have treated the nominee as someone who **receives the money on behalf of the heirs**. In 2023 the Supreme Court confirmed this for shares and securities.

Life insurance has a special rule. If you name your parents, spouse or children as nominees, they are *beneficial* nominees and are generally entitled to keep the money themselves.

EPF works differently again. Its rules say who may be nominated, and a nomination made before marriage becomes **invalid** when you marry. You must make a new one.

```visual
{"type":"flow","title":"What usually happens to a bank deposit","steps":[{"title":"Family informs the bank","text":"With the death certificate and the nominee's ID."},{"title":"Bank pays the nominee","text":"No court paper is normally needed."},{"title":"Nominee passes it on","text":"To those named in the will, or to the legal heirs."}],"caption":"If the nominee is also the intended heir, the last step disappears."}
```

The simplest way to avoid conflict is to make them match. Name the person you want to have the money as nominee, **and** say the same in your will.

## Check your nominations

Since November 2025, a bank deposit can have up to **four nominees**. You can name them together, each with a percentage, or one after another as backups. Lockers allow only the one-after-another method.

| Where | What to check |
|---|---|
| Bank accounts and deposits | Nominee filled in for *each* account and deposit |
| Locker | Nominee and a second key holder |
| Mutual funds and demat | Nominee and correct contact details |
| EPF | New e-nomination after marriage |
| PPF, NPS, post office schemes | Nominee on file with each one |
| Life and health insurance | Nominee, and birth of children |
| Property | Cannot be fixed by a bank form. Use a will |

Review the list after a marriage, divorce, birth or death in the family. An old nomination in favour of someone who has died helps nobody.

## If there is no will

Dying without a will is called dying **intestate**. The law then decides who inherits, and the answer depends on your religion and family. For example, under the Hindu Succession Act, a married man's property is shared equally among his widow, children and mother. Many people assume that a spouse receives everything. Often that is not so.

Other laws apply to Muslims, Christians and Parsis. If you are in a second marriage, have a partner you are not married to, or want to leave something to a friend or a charity, a will matters even more. The default rules may leave them nothing.

## Making a simple will

A will in India does not need a stamp paper, a lawyer or a special form. For most people it needs:

1. Your name, address and date, with a statement that this is your last will and replaces earlier ones.
2. A list of what you own and who should receive it.
3. A line covering "everything else", so that nothing is forgotten.
4. An **executor**: a trusted person who carries out your wishes.
5. If you have young children, the guardian you would like for them.
6. Your signature, in the presence of **two witnesses**, who also sign.

Choose witnesses who receive nothing under the will. They should be likely to outlive you.

Registration is optional. A registered will can still be questioned, but it is harder to claim that it was forged. You can change your will at any time. Date the new one and destroy old copies.

A court check of a will, called **probate**, used to be compulsory for some wills in Mumbai, Chennai and Kolkata. A law passed in December 2025 removed that rule. Families can still ask for probate if they expect a dispute, and some housing societies may be slow to notice the change.

For large property, a family business, assets abroad or likely disputes, pay a lawyer. Muslim personal law also limits how much can be left by will, so take proper advice.

## The family file

A perfect will is useless if nobody finds it. Make a single file, on paper or encrypted, and tell two people where it is.

- Identity papers, PAN and Aadhaar copies
- List of bank accounts, deposits and lockers
- Folio numbers for funds, demat, EPF, PPF and NPS
- Insurance policies with claim phone numbers
- Loans you owe and money others owe you
- Property papers and where the originals are
- The will, and the executor's phone number
- Names of your accountant, agent and lawyer

**Never write PINs, passwords or OTPs in it.** Your family does not need to log in as you. After a death, using the person's cards or accounts is not allowed. They need to know what exists so that they can claim it properly.

## Worked example: two hours well spent

Priyanka is 36, married, with two children. The family owns a flat, ₹18 lakh in funds, ₹6 lakh in EPF and a ₹1 crore term policy. One Sunday she:

1. updated the EPF nomination, which still named her brother from before her marriage
2. added her husband and children as nominees for the funds, with percentages
3. wrote a two-page will leaving the flat to her husband and naming her sister as guardian
4. printed a list of accounts and showed it to her husband

Without this, the EPF claim alone would have needed extra proof, because the old nomination was no longer valid. The cost was two hours and two cups of coffee for the witnesses.

## Unclaimed money

Large sums lie forgotten in Indian banks. If you think a parent had old accounts, the Reserve Bank's **UDGAM** portal lets you search many banks at once. Insurers publish their own unclaimed lists, and there is a similar search service for mutual funds.

## Common mistakes

- **Assuming a nominee settles everything.** It settles who receives the money, not who owns it.
- **Joint names without thought.** Adding a child to property for convenience can create a legal share that is hard to undo.
- **Promising the same thing to two people.**
- **Hiding everything.** Privacy today can become a lost account tomorrow.
- **Waiting for old age.** Accidents do not check your birthday.

## Try this today

Open one app, your main bank or your EPF account, and look at the nominee. Is it the right person? If not, change it now. It usually takes five minutes.

## Key takeaways

- A nominee usually receives money. The heir has the right to it.
- Make the nominee and the will agree.
- EPF nominations must be made again after marriage.
- A simple will needs your signature and two witnesses. Registration is optional.
- Leave a list of what exists and where, but never your passwords.
$md$
WHERE slug = 'estate-planning-and-wealth-transfer';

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
    s := 'introduction-to-personal-finance';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which figure should you base your plan on?',
        'You can only plan with money you receive. Tax, provident fund and other deductions leave before that.',
        2, ARRAY['The yearly package in your offer letter', 'The pay that actually reaches your account', 'Your salary before tax and provident fund', 'The salary you expect after your next raise']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is the main job of saving, compared with investing?',
        'Money you need soon should be safe and easy to reach. Investing suits goals that are many years away.',
        1, ARRAY['Keeping money safe for needs in the next few years', 'Earning the highest possible return', 'Growing money for retirement in 30 years', 'Reducing the tax on your salary']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Sunil has ₹80,000 of unpaid card debt and wants to start investing. What makes the most sense first?',
        'Card interest is often above 36% a year. Clearing it gives a certain saving that no investment can promise.',
        4, ARRAY['Invest first, because time in the market matters most', 'Split the money equally and pay only the minimum on the card', 'Ignore both until the next raise', 'Clear the card debt, because its interest costs more than investments usually earn']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Kiran keeps ₹9,000 from a take-home pay of ₹45,000. What share is that?',
        '₹9,000 ÷ ₹45,000 × 100 = 20%.',
        3, ARRAY['9%', '25%', '20%', '45%']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why does the lesson suggest protection before investing?',
        'A buffer and health cover let your investments stay untouched when something goes wrong.',
        2, ARRAY['Because insurance earns more than shares', 'Without it, an emergency may force you to sell investments at a bad time', 'Because the law requires it', 'Because investing is only for people with high incomes']);

    s := 'net-worth-your-financial-story';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Ria owns assets worth ₹7,00,000 and owes ₹4,50,000. What is Ria''s net worth?',
        '₹7,00,000 − ₹4,50,000 = ₹2,50,000.',
        4, ARRAY['₹11,50,000', '₹4,50,000', '₹7,00,000', '₹2,50,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Which value should you write down for a three-year-old car?',
        'Net worth uses today''s realistic value. A car loses value every year.',
        3, ARRAY['The price on the original invoice', 'The price of the newest model', 'What a buyer would pay for it today', 'The total of all EMIs paid']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You pay a loan instalment of ₹10,000, of which ₹4,000 is interest. What does this do to the loan you owe?',
        'Only the part that is not interest reduces the amount owed. Interest is the cost of borrowing.',
        2, ARRAY['It falls by ₹10,000', 'It falls by ₹6,000', 'It falls by ₹4,000', 'It does not change']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your net worth fell this year because share prices dropped, although you saved every month. What is the best reading?',
        'Look first at what you control: money kept and debt repaid. Prices move both ways.',
        1, ARRAY['Your habits are fine; the fall came from something you do not control', 'You should stop saving until prices recover', 'Your income must have fallen', 'You should leave the shares out of the list']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which item should not be counted as an asset?',
        'Term cover pays only if the insured person dies during the policy. It protects, but it holds no savings.',
        4, ARRAY['Your EPF balance', 'A fixed deposit', 'Gold jewellery at today''s metal price', 'A term insurance policy']);

    s := 'financial-goals-targets-you-will-hit';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which of these is a goal you can plan for?',
        'It has a purpose, an amount and a date, so you can work out the monthly figure.',
        2, ARRAY['Save as much as possible', '₹60,000 for a course by next July', 'Become financially free', 'Spend less on shopping']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You need ₹72,000 in 18 months. Ignoring interest, how much is that each month?',
        '₹72,000 ÷ 18 = ₹4,000.',
        1, ARRAY['₹4,000', '₹3,600', '₹6,000', '₹7,200']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why does the lesson place retirement before a child''s education?',
        'Education loans exist. Loans for daily expenses after retirement do not, so that goal has no backup.',
        4, ARRAY['Education costs never rise', 'Retirement money can be used by any family member', 'Children should always pay their own fees', 'A student can borrow for a degree, but nobody lends money for old age']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A goal was 12 years away and is now 18 months away. What should happen to the money?',
        'With little time left there is no chance to recover from a fall, so safety comes first.',
        3, ARRAY['It should move into shares to catch up', 'It should stay where it has grown the most', 'It should already be moving somewhere safe', 'It should be spent early to avoid price rises']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Your laptop goal is complete, and it used ₹5,000 a month. What is the best next step?',
        'Money with no job quietly becomes spending. Redirecting it at once keeps the habit going.',
        2, ARRAY['Leave it in your spending account for now', 'Send the ₹5,000 to the next goal from the following month', 'Stop saving for a few months to rest', 'Wait until a new goal feels urgent']);

    s := 'first-salary-money-plan';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Why is monthly take-home pay usually lower than CTC divided by twelve?',
        'CTC is the total cost to the company. Several parts of it do not reach your bank account each month.',
        4, ARRAY['Employers keep part of the salary as a joining fee', 'Banks deduct a charge from every salary', 'The first month is always paid at half rate', 'CTC includes items such as the employer''s provident fund share and gratuity']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What should Nikhil build in the first six months?',
        'A buffer gives you time to handle a job loss or illness without borrowing.',
        3, ARRAY['A portfolio of individual shares', 'A five-year fixed deposit', 'A buffer that covers a few months of basic needs', 'A down payment for a car']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'When is life insurance most important for a new earner?',
        'Life insurance replaces income for dependants. Without dependants, it can often wait.',
        2, ARRAY['When the policy also promises savings', 'When other people depend on that income', 'As soon as the first salary arrives, for everyone', 'When a relative is selling the policy']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A phone EMI of ₹2,500 and a gym plan of ₹1,500 run for two years. What do they cost in total?',
        '₹4,000 a month × 24 months = ₹96,000.',
        1, ARRAY['₹96,000', '₹48,000', '₹4,000', '₹1,20,000']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'You change jobs after two years. What is usually best for your provident fund?',
        'The balance is your long-term saving. Moving it keeps the growth going.',
        4, ARRAY['Withdraw it and spend it on the move', 'Leave it and forget the account number', 'Give it back to the old employer', 'Transfer it to the new job, so it keeps growing']);

    s := 'managing-money-as-a-couple-or-family';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Leela takes home ₹40,000 and Joy takes home ₹60,000. Shared costs are ₹50,000. If they split by income, how much does Leela pay?',
        'Leela earns 40% of the total ₹1,00,000, so she pays 40% of ₹50,000, which is ₹20,000.',
        2, ARRAY['₹25,000', '₹20,000', '₹30,000', '₹16,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is the purpose of a "talk-first limit"?',
        'Below the limit each person is free. Above it, you talk before the money is spent.',
        1, ARRAY['To make sure neither person is surprised by a large purchase', 'To let one person approve everything the other buys', 'To stop all spending on wants', 'To decide who earns more']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You and your partner take a loan together, and your partner stops paying. What can the bank do?',
        'In a joint loan each borrower is responsible for the full amount.',
        4, ARRAY['Ask you for only half', 'Cancel the loan', 'Nothing, if you did not use the money', 'Ask you to pay the whole outstanding amount']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which system gives each person private spending money while shared bills are paid together?',
        'Both people fund a shared account and keep the rest for themselves.',
        3, ARRAY['All together', 'All separate', 'Shared plus personal', 'One person decides everything']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Why should both partners know which accounts and policies exist?',
        'If one person falls ill, the other must be able to act. PINs and OTPs should still stay private.',
        2, ARRAY['It increases the interest rate', 'Either may need to find and use them in an emergency', 'Banks require it for every account', 'It means they can share PINs and OTPs']);

    s := 'psychology-of-money-bad-financial-decisions';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A ₹5,000 watch shows a crossed-out price of ₹15,000. Which bias makes it look cheap?',
        'The first number you see becomes the reference point, even if nobody ever paid it.',
        4, ARRAY['Sunk cost', 'Present bias', 'Mental accounting', 'Anchoring']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You take home ₹40,000 for 160 hours of work. How many hours does a ₹5,000 purchase cost?',
        '₹40,000 ÷ 160 = ₹250 an hour. ₹5,000 ÷ ₹250 = 20 hours.',
        3, ARRAY['8 hours', '25 hours', '20 hours', '32 hours']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have a cinema ticket for tonight but feel ill. "I already paid, so I must go." What is this?',
        'The ticket money is gone either way. The useful question is what is better from now on.',
        2, ARRAY['Good budgeting', 'The sunk cost trap', 'Anchoring', 'Adaptation']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'An app offers a ₹30,000 item for ₹2,900 a month over 12 months. What should you compare?',
        '₹2,900 × 12 = ₹34,800, so paying monthly costs ₹4,800 more.',
        1, ARRAY['The total of ₹34,800 with the price of ₹30,000', 'The ₹2,900 with your monthly salary only', 'The instalment with other instalments', 'The size of the discount with last year''s sale']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which action works best against present bias?',
        'Automation makes the decision once, so it does not depend on how you feel each month.',
        4, ARRAY['Promising yourself to start next month', 'Checking share prices every day', 'Keeping all your money in one account', 'An automatic transfer on salary day']);

    s := 'net-worth-and-personal-balance-sheet';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Anu has ₹2,40,000 in savings. Living costs and instalments are ₹60,000 a month. How many months are covered?',
        '₹2,40,000 ÷ ₹60,000 = 4 months.',
        2, ARRAY['2.4 months', '4 months', '6 months', '24 months']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Take-home pay is ₹80,000 and instalments are ₹32,000. What does the instalment load suggest?',
        '₹32,000 ÷ ₹80,000 = 40%. Under 30% leaves more room to live.',
        1, ARRAY['At 40%, it is tight, and another loan would be risky', 'At 25%, it is comfortable', 'At 32%, there is plenty of room', 'Nothing, because income is above ₹50,000']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'Rohan has a strong savings rate and little debt, but only 2.5 months of ready money. What is the best next step?',
        'The buffer is the weakest check, so improving it removes the biggest risk.',
        4, ARRAY['Move the buffer into index funds', 'Take a car loan while the debt share is low', 'Prepay the education loan with all the savings', 'Clear the card balance and build the buffer']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which of these counts as ready money?',
        'Ready money can be used within a day or two. A card limit is borrowing, and EPF and land are not quickly available.',
        3, ARRAY['The EPF balance', 'An unused credit card limit', 'A fixed deposit that can be broken', 'A plot of land']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Why should you also calculate your ratios without your own home?',
        'A valuable flat can make the figures look healthy even when there is little money you could use.',
        2, ARRAY['Homes always lose value', 'Your home cannot easily be used to pay bills, so it can hide a lack of cash', 'The law does not treat a home as an asset', 'Home loans do not count as debt']);

    s := 'behavioral-finance-and-money-biases';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'An investment falls from ₹1,00,000 to ₹80,000. What rise is needed to get back?',
        'It must gain ₹20,000 on ₹80,000, which is 25%.',
        4, ARRAY['20%', '80%', '40%', '25%']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Meena refuses to sell a weak share until it returns to the price she paid. Which bias is at work?',
        'She is avoiding the pain of a loss. The price she paid says nothing about the share''s future.',
        3, ARRAY['Herd behaviour', 'Recency bias', 'Loss aversion', 'Mental accounting']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'In the five-month example, why did the steady investor do better?',
        'The price only returned to ₹100, but the units bought at ₹60 and ₹80 gained value.',
        2, ARRAY['The fund paid a bonus for loyalty', 'The same ₹10,000 bought more units while the price was low', 'The price ended higher than it began', 'Units bought early always grow faster']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'When is selling most reasonable?',
        'Good reasons come from your goals and facts, not from today''s mood.',
        1, ARRAY['When you need the money soon or your original reason no longer holds', 'When the news is frightening', 'When a colleague has sold', 'When the price has fallen for three days in a row']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is the best time to write your investing rules?',
        'Rules made calmly protect you when strong feelings arrive.',
        4, ARRAY['In the middle of a market crash', 'Straight after a big gain', 'Once you have lost money', 'On a normal day, before anything goes wrong']);

    s := 'build-a-one-page-money-plan';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Which line belongs in the "what happens each month" box?',
        'A date, an amount and a destination can run automatically. The others depend on memory and mood.',
        2, ARRAY['Try to save more this year', 'On the 2nd, ₹6,000 moves to the emergency fund', 'Spend less on eating out', 'Become better with money']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Essentials and instalments cost ₹40,000 a month, and you have ₹50,000 saved. How much is missing for a three-month buffer?',
        '3 × ₹40,000 = ₹1,20,000. Minus ₹50,000 already saved leaves ₹70,000.',
        1, ARRAY['₹70,000', '₹1,20,000', '₹90,000', '₹30,000']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What is the "not this year" list for?',
        'It keeps the plan focused on up to three goals while other wishes wait their turn.',
        4, ARRAY['To record bills you will not pay', 'To list investments that lost money', 'To keep secrets from your family', 'To put wishes aside without giving them up forever']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your goals need more money than you have left. What does the lesson suggest trying first?',
        'Changing the date or size keeps the plan realistic. A plan with no fun rarely lasts.',
        3, ARRAY['Cut all spending on fun', 'Take a personal loan', 'Move a date or make a goal smaller', 'Stop your health insurance']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Loan instalments take 45% of your pay. What should the main goal of the plan be?',
        'Above 40%, instalments leave little room for anything else, so reducing them comes first.',
        2, ARRAY['Start investing in shares', 'Bring the debt down, starting with the most expensive loan', 'Save for a holiday', 'Take a new loan to invest']);

    s := 'managing-inflation-and-purchasing-power';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'At 6% inflation, roughly how long do prices take to double?',
        'Divide 72 by the rate: 72 ÷ 6 = 12 years.',
        4, ARRAY['6 years', '18 years', '24 years', '12 years']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A family spends 40% on food, which rises 7%, and 60% on other things, which rise 5%. What is their personal inflation?',
        '0.40 × 7% + 0.60 × 5% = 2.8% + 3.0% = 5.8%.',
        3, ARRAY['6%', '12%', '5.8%', '5%']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'A deposit earns 5% after tax while prices rise 6%. What is happening?',
        '1.05 ÷ 1.06 − 1 is about −0.9%. The rupees increase, but their buying power falls.',
        2, ARRAY['The balance shrinks each year', 'The balance grows, but it buys slightly less each year', 'The money keeps exactly the same buying power', 'It buys about 11% more each year']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Inflation falls from 6% to 4%. What happens to prices?',
        'A lower rate means slower increases. Prices fall only when inflation is below zero.',
        1, ARRAY['They keep rising, but more slowly', 'They fall by 2%', 'They stop changing', 'They return to last year''s level']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Which money is best left in a safe deposit even if it loses slightly to inflation?',
        'For near needs, certainty matters more than growth. Over decades, the small yearly loss adds up.',
        4, ARRAY['Retirement savings for 25 years from now', 'A newborn''s college fund', 'Money you will not touch for 15 years', 'School fees due next year']);

    s := 'estate-planning-and-wealth-transfer';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'For a bank deposit, what is the main role of a nominee?',
        'The bank can pay the nominee quickly. Who may finally keep the money depends on the will or succession law.',
        2, ARRAY['To become the owner of the money in every case', 'To receive the money from the bank on behalf of the heirs', 'To pay the account holder''s debts', 'To act as a witness to the will']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'Ajay named his mother as EPF nominee before he married. What should he do now?',
        'Under EPF rules a nomination made before marriage becomes invalid when the member marries.',
        1, ARRAY['Make a new nomination, because marriage made the old one invalid', 'Nothing, because nominations never expire', 'Close the EPF account', 'Ask his mother to write a will']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What does a simple will need to be valid for most people?',
        'Registration is optional and stamp paper is not required. Witnesses should not receive anything under the will.',
        4, ARRAY['Stamp paper and a court order', 'Registration with the government', 'A lawyer''s signature', 'Your signature and two witnesses who also sign']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which of these should not go into the family file?',
        'The family needs to know what exists so that they can claim it. Using a dead person''s login is not allowed.',
        3, ARRAY['Insurance policy numbers', 'The location of the will', 'PINs and passwords', 'A list of bank accounts']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'A married Hindu man dies without a will, leaving a wife, two children and his mother. Who inherits his own property?',
        'Under the Hindu Succession Act, widow, children and mother are all in the first class of heirs. A will can change this.',
        2, ARRAY['Only his wife', 'All four, in equal shares', 'Only his children', 'Only the nominee on his bank account']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
