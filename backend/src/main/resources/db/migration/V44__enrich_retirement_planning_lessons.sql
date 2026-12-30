-- ============================================================
-- FinVerse — V44: Longer retirement planning lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Why Your 20s Are the Best Time to Start Saving for Retirement',
  description = 'What ten extra years do to the same monthly amount, why retirement needs its own pot, and how to begin with a little.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Retirement at 24 feels like a joke. You have just started. There is rent to pay, a phone to replace, a life to live. Surely this can wait until you earn more?

It can. But waiting has a price, and it is far higher than most people guess.

## The same ₹5,000, different starting ages

Suppose you invest ₹5,000 a month until you are 60, with an average return of 10% a year.

| Start at | You pay in | You have at 60 |
|---|---|---|
| 25 | ₹21 lakh | **₹1.71 crore** |
| 30 | ₹18 lakh | ₹1.04 crore |
| 35 | ₹15 lakh | ₹62 lakh |
| 40 | ₹12 lakh | ₹36 lakh |
| 45 | ₹9 lakh | ₹20 lakh |

```visual
{"type":"bar","title":"₹5,000 a month until age 60","unit":"inr","x":["Start 25","Start 30","Start 35","Start 40","Start 45"],"series":[{"name":"Paid in","values":[2100000,1800000,1500000,1200000,900000]},{"name":"Value at 60","values":[17129000,10396000,6216000,3620000,2008000]}],"caption":"Assumes 10% a year, every year. Real returns go up and down and may be lower."}
```

Look at 25 and 35. The early starter pays in only ₹6 lakh more, and ends with **₹1.09 crore more**. The difference is not discipline. It is time.

Why? In the last ten years, the money earned by *earlier money* does most of the work. If you start late, you miss exactly those years at the end, when the snowball is largest.

## What it costs to catch up

To reach ₹1 crore at 60 with the same 10%:

- from 25: about **₹2,900** a month
- from 35: about **₹8,000**
- from 45: about **₹24,900**

Try your own numbers. Change only the waiting time.

```visual
{"type":"calculator","name":"delay","title":"What does waiting cost you?","caption":"Uses a steady yearly return. It is an estimate and not a promise."}
```

## An even stranger fact

Two friends invest ₹5,000 a month at 10%.

- **Anu** invests from 25 to 35 and then **stops for good**. She pays in ₹6 lakh.
- **Bala** starts at 35 and continues until 60. He pays in ₹15 lakh.

At 60, Anu has about **₹1.09 crore**. Bala has about **₹62 lakh**. She paid less than half as much and has far more.

This is not advice to stop after ten years. It shows how heavy the first rupees are.

## "But my parents didn't do any of this"

Much has changed:

- **Fewer pensions.** Many of our parents or grandparents had a government pension. Most private jobs today do not offer one.
- **Longer lives.** Someone who is 60 today can easily live to 85 or 90. That is 25 to 30 years without a salary.
- **Smaller families.** Children may live in other cities and have costs of their own.
- **Rising prices.** What costs ₹30,000 today could cost over ₹1.7 lakh in 30 years at 6% inflation.

Your children should be able to help you because they want to, and not because they must.

## You may have started already

If you have a salary with EPF, 12% of your basic pay goes to retirement, and your employer adds more. Check your balance. For many people this is the first good surprise.

But EPF alone is often not enough. Basic pay may be small, and EPF earns a fixed-type return. That is why the early years should also contain some growth from shares, through a simple fund.

## How to begin

```visual
{"type":"flow","title":"First steps in your first job","steps":[{"title":"Keep your EPF","text":"Transfer it when you change jobs. Do not withdraw it."},{"title":"Small buffer first","text":"One month of expenses"},{"title":"Start with 5% to 10%","text":"Automatic, on the day after payday"},{"title":"Raise it every year","text":"By 10%, or half of each pay rise"}]}
```

The last step is the strongest. If you begin with ₹5,000 at 25 and raise it by 10% *each year*, you have about **₹5.65 crore** at 60 instead of ₹1.71 crore, with the same 10% return. In the first years the increases are only ₹500 or ₹550 a month.

Where should the money go? The simple version: EPF for safety, and a low-cost, broad index fund for growth. The Mutual Funds and ETF categories explain them. NPS is a third option with its own rules.

## Worked example: Ria's first pay

Ria is 23 and takes home ₹32,000. She lives in a shared flat. After rent, food and family support she has ₹7,000 left.

- ₹2,500 goes to the emergency fund for one year.
- **₹2,000** goes to retirement, in an index fund.
- ₹2,500 is hers, without explanations.

₹2,000 sounds ridiculously small. But at 10% it becomes about ₹84 lakh at 60, even if she never raises it. And she will raise it.

Her colleague says, "I will start when I earn ₹1 lakh." When he does, he has a car loan, a bigger flat and two subscriptions for everything. It is never easier to save than *before* you get used to the money.

## Is there a danger of saving too much?

Yes, a little. Your twenties are also for learning, travelling and being with people. A course that raises your income by ₹10,000 a month is worth more than any fund. Someone who eats badly to save more is making a mistake as well. Find an amount that you do not feel after two months.

## Questions people ask

**I have an education loan. Should I wait?** Pay the loan as planned. If the rate is below about 10%, invest a small amount alongside it. The habit is worth more than the sum.

**10% a year? Is that realistic?** Broad Indian share indices have earned about that or more over many long periods, but not in every one. Do your sums with 8% as well. At 8%, starting at 25 gives ₹1.08 crore.

**What if I need the money for a house?** Use a separate pot. Money that has two purposes usually serves only the nearer one.

**Should I tell my family that I am saving for this?** If they rely on you, yes. It is easier to say "this money is for my old age" when they have already heard it once.

**I'm 38. Is it too late?** No. The second best day is today. There is a separate lesson for late starters.

## Common mistakes

- **Withdrawing EPF at every job change.** ₹4 lakh taken out at 30 would have become about ₹43 lakh by 60 at 8.25%.
- **Waiting for "the right salary".**
- **Being too careful for 35 years**, with everything in deposits.
- **Stopping after the first bad year** in the market.

## Try this today

Look up your EPF balance on the EPFO website or in the UMANG app. Then set up an automatic investment of 5% of your pay, even if that is only ₹1,000.

## Key takeaways

- Time matters more than the amount.
- Starting ten years later can cost more than half of the result.
- Fewer pensions and longer lives make your own savings necessary.
- Begin small, automate, and raise the amount every year.
- Never withdraw your EPF when you change jobs.
$md$
WHERE slug = 'why-start-retirement-planning-in-20s';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'retirement-planning'),
  'Inflation and Retirement: Why One Crore Is Not What It Sounds Like',
  'inflation-and-retirement',
  'Translate future money into today''s prices, see what 25 years without a pay rise do, and plan with real numbers.',
  $md$
"With one crore I could retire." Many people carry this sentence in their heads. One crore sounds like the finish line. But a crore in 30 years is not a crore today. At 6% inflation, it buys what **₹17.4 lakh** buys now.

Inflation is slow and quiet. In retirement it becomes the main opponent, because one thing is missing: the yearly pay rise.

## What prices do in 30 years

A family spends ₹40,000 a month today. With prices rising by 6% a year, the *same life* costs:

| In | Monthly cost |
|---|---|
| 10 years | ₹71,600 |
| 20 years | ₹1,28,300 |
| 30 years | ₹2,29,700 |

```visual
{"type":"line","title":"The same life, 30 years later","unit":"inr","x":["0","5","10","15","20","25","30"],"xLabel":"Years from now","series":[{"name":"Monthly cost","values":[40000,53529,71634,95862,128285,171675,229740]}],"caption":"Assumes prices rise by 6% every year. They have been both higher and lower."}
```

₹2.3 lakh a month looks absurd. Yet your grandparents would have said the same about today's rents.

## The rule of 72

Divide 72 by the inflation rate. The result is the number of years in which prices **double**.

- at 6%: 12 years
- at 8%: 9 years
- at 4%: 18 years

Someone who retires at 60 and lives to 84 sees prices double **twice** at 6%. What cost ₹100 then costs ₹400.

## The two phases of danger

**Before retirement**, your salary normally rises too. Inflation is annoying, but you keep up.

**After retirement**, a fixed income stands still while prices walk on. Take a fixed pension of ₹30,000 a month:

| Years after retiring | What ₹30,000 buys in today's prices |
|---|---|
| 5 | ₹22,400 |
| 10 | ₹16,750 |
| 15 | ₹12,500 |
| 20 | ₹9,350 |

The pension never fell. Life simply moved away from it. This is why a retirement plan cannot consist of deposits and fixed pensions alone.

## Your own inflation

The official figure is an average for the country. Retired people buy different things: more medicines and hospital visits, less petrol and no school fees. Medical costs have often risen faster than other prices. So plan health separately: good insurance *and* a reserve for illness.

On the other hand, some costs disappear at retirement. The home loan is paid, the children earn, and commuting ends. Many retired people need about **70% to 80%** of what they spent before, in the first years. If you rent, or support others, count on 100%.

## Real return: the number that matters

> Real return ≈ return after tax − inflation

- A deposit pays 7%, and 5.6% is left after tax. Inflation is 6%. Real return: **−0.4%**. You get more rupees and can buy less.
- PPF pays 7.1% free of tax. Real return: about **+1%**.
- A mix with shares earns 10%, perhaps 9.5% after tax. Real return: about **+3.5%**.

Over 30 years this gap is enormous. Try it:

```visual
{"type":"calculator","name":"real-return","title":"What is left after tax and inflation?","caption":"Enter your own rate, tax and inflation."}
```

This does not mean "everything into shares". It means that money you need in 20 years must *grow*, and money you need next year must be *safe*.

## Translate every future sum

Whenever somebody shows you a large future number, translate it.

$$\text{Value today} = \frac{\text{Future amount}}{(1 + \text{inflation})^{\text{years}}}$$

A brochure promises ₹50 lakh in 20 years. At 6% inflation, that is ₹50 lakh ÷ 3.21 = about **₹15.6 lakh** in today's money. It may still be a fair product. But now you see it at its real size.

## Worked example: two teachers retire

Usha and Kamal both retire at 60 with ₹1 crore. Each needs ₹40,000 a month at first, and more each year as prices rise.

**Usha** puts everything into deposits. After tax she earns 5.5%, while prices rise by 6%. Her money buys a little less every year. It lasts about **19 to 20 years**, until she is about 80.

**Kamal** keeps three years of expenses in deposits, a part in bonds and government schemes, and 40% in a broad share fund. If the mix earns 8% on average, his money lasts about **26 years**, until about 86.

Kamal's account jumps up and down, and in some years he worries. Usha sleeps well for 15 years, and then the worry begins, at an age when she can no longer go back to work.

Neither path is free of risk. Usha's risk is just harder to see.

## What you can do

```visual
{"type":"flow","title":"Four answers to inflation","steps":[{"title":"Plan in future prices","text":"Or use real returns throughout"},{"title":"Raise your saving","text":"At least with inflation, every year"},{"title":"Keep some growth","text":"Also after you retire"},{"title":"Own your home","text":"Or plan for a rent that rises"}]}
```

A loan with a fixed EMI is the one place where inflation helps you. The EMI stays the same while your salary grows. That is why the home loan feels lighter after ten years.

## Questions people ask

**Will inflation stay at 6% for ever?** Nobody knows. In November 2026 it was a little above 6%, and in some earlier years it was below 4%. Plan with 6% and be happy if it is less. Check your plan every few years.

**Do children's education costs follow the same 6%?** Often they rise faster. If you save for college, calculate with 8% to 10% and check the real fees every two years.

**Should I hurry to buy things before they get more expensive?** No. Something you do not need is too expensive at any price. Inflation is an argument for sensible investing and not for shopping.

**My rent rises by 5% to 10% each year. What does that mean?** Your personal inflation is higher than the official one. Plan either for a home of your own by the time you retire, or for a larger sum.

**Is gold a protection?** It has kept its value over long periods, but with long weak phases. A small share can help. It pays no income.

**Does property protect?** Rents and prices rise in many places, but not everywhere, and a flat is hard to sell in parts. You cannot sell the kitchen to pay a doctor.

## Common mistakes

- **Choosing a target in today's rupees** and saving towards it for 30 years.
- **Moving everything to deposits at 60.**
- **Celebrating a large maturity amount** without translating it.
- **Ignoring medical costs.**

## Try this today

Write down your monthly spending. Multiply it by 2 for 12 years from now, by 4 for 24 years, and by about 6 for 30 years. That is roughly what your later life will cost.

## Key takeaways

- At 6% inflation, prices double about every 12 years.
- A crore in 30 years buys what about ₹17 lakh buys today.
- A fixed pension loses about half of its value in 12 years.
- Look at the return after tax *and* inflation.
- Keep some growth in your plan, also after retirement.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'How Much Money Do You Need to Retire?',
  description = 'Build your own target in four steps, understand safe withdrawal rates in India, and see what early retirement really takes.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
Ask five people how much they need for retirement. You will hear "two crore", "ten crore", "as much as possible" and "I don't dare to look". Hardly anyone will show you a calculation.

You can do it on one page. The result is not exact, because nobody knows the future. But a rough number is far better than a feeling.

## Four steps to your number

```visual
{"type":"flow","title":"From today's life to your target","steps":[{"title":"Yearly cost today","text":"What would a retired life cost now?"},{"title":"Move it to the future","text":"Add inflation up to your retirement"},{"title":"Subtract safe income","text":"Pension, rent"},{"title":"Multiply","text":"By 25 to 30"}]}
```

**Step 1.** Take today's spending. Remove what ends (EMIs, school, commuting) and add what grows (health, help at home, travel).

**Step 2.** Multiply by 1.06 for every year until you retire. Shortcut: × 1.8 for 10 years, × 3.2 for 20 years, × 5.7 for 30 years.

**Step 3.** Subtract income that will certainly come and that grows with prices. A fixed pension loses value, so count it carefully.

**Step 4.** Multiply the yearly need by a factor that depends on how long the money must last.

| You retire at | Money must last about | Multiply by |
|---|---|---|
| 65 | 25 years | 22 to 25 |
| 60 | 30 years | 25 to 30 |
| 50 | 40 years | 33 to 37 |
| 45 | 45 years | 35 to 40 |

## Where do the factors come from?

They are the other side of the **withdrawal rate**: the share of your savings that you take out in the first year. Then you raise that amount with inflation each year.

- factor 25 = take 4% in the first year
- factor 30 = about 3.3%
- factor 40 = 2.5%

The famous "4% rule" comes from old studies of the United States. It tested whether money lasted for 30 years there. India has higher inflation and a different market history, so many planners here are more careful and use about **3% to 3.5%**.

See what the first withdrawal does to ₹1 crore, if the money earns 8% and prices rise by 6%:

| First-year withdrawal | Money lasts about |
|---|---|
| ₹3 lakh (3%) | 51 years |
| ₹4 lakh (4%) | 33 years |
| ₹5 lakh (5%) | 24 years |
| ₹6 lakh (6%) | 19 years |

```visual
{"type":"bar","title":"How long ₹1 crore lasts","unit":"number","x":["3%","4%","5%","6%"],"xLabel":"Withdrawn in the first year","series":[{"name":"Years","values":[51,33,24,19]}],"caption":"Assumes 8% return and 6% inflation in every year. Real years vary, so keep a margin."}
```

One percentage point more in the beginning can cost ten years at the end. And real markets do not deliver a steady 8%. A bad start can shorten the time a lot. The last lesson of this category is about that.

## Worked example: Jaya, 40

Jaya wants to stop at 60.

1. **Today:** the family spends ₹52,000 a month. Without the EMI and school fees, and with more for health, she would need **₹35,000**.
2. **In 20 years:** ₹35,000 × 3.2 = about **₹1,12,000** a month, or ₹13,47,000 a year.
3. **Safe income:** EPS pension of ₹6,000 a month and rent from a shop of ₹10,000 today, which should grow to ₹32,000. Together ₹38,000 a month, or ₹4,56,000 a year.
4. **Gap:** ₹8,91,000 a year × 28 = about **₹2.5 crore**.

It is a frightening number. But she already has:

- EPF of ₹14 lakh, which at 8% grows to about ₹65 lakh, *without* new payments
- funds of ₹9 lakh, which at 10% grow to about ₹61 lakh

₹1.24 crore is still missing. With 20 years at 9%, and counting her new EPF payments, she needs about **₹19,000 a month in total**. ₹9,000 of that already goes to EPF. So the open task is ₹10,000 a month, with a small rise each year.

From "impossible" to ₹10,000 in four steps. That is why the calculation is worth doing.

```visual
{"type":"share","title":"Jaya's ₹2.5 crore: half is already on its way","unit":"inr","parts":[{"name":"EPF she already has","value":6500000},{"name":"Funds she already has","value":6100000},{"name":"Still missing","value":12400000}],"caption":"Values at 60, if EPF earns 8% and the funds 10% a year."}
```

## FIRE: retiring early

**FIRE** means *financial independence, retire early*. The idea: live on much less than you earn, invest the rest, and stop having to work at 45 or 50.

The mathematics is simple and strict. What counts is the share of income that you save. If your money earns 3.5% a year more than inflation, and you aim for 28 times your yearly costs, you need about:

- 10% saved: more than 60 years, so practically never
- 30% saved: 35 years
- 50% saved: 20 years

People often forget four things:
1. The money must last 40 years or more. Use a factor of at least 35 to 40.
2. Without an employer, you pay for health cover yourself, at rising premiums.
3. EPF and NPS are partly locked until later.
4. Work also gives you company, structure and purpose.

Many people find a softer version more attractive: being independent *enough* to choose lighter or better work.

## How to use your number

- **Check it once a year**, on the same day.
- **Change one thing at a time.** Two more working years often help more than a risky fund.
- **Work with a range.** "Between ₹2.2 and ₹2.8 crore" is more honest than "₹2.47 crore".

## Questions people ask

**Does my home count?** Not in the target, unless you will sell it or let it. But owning it lowers your yearly cost a lot.

**What about hospital costs?** Keep a separate health reserve, for example ₹10 lakh in today's money, next to good insurance.

**Must the money still be there when I die?** No. You may use it up. If you want to leave something, choose a higher factor.

**Should my partner and I make one plan or two?** One plan for the household, with two ages in it. Let the money last until the younger one is about 90. Often that adds several years to the plan.

**How often will I be wrong?** Every year, a little. That is normal. A plan that you correct once a year always stays close to the truth.

**My number is impossible. What now?** Try three levers: spend less later, work a little longer, save a bit more. Together, small changes are strong.

## Common mistakes

- **Multiplying today's costs** without inflation.
- **Using the 4% rule** without a margin.
- **Counting on a 12% or 15% return.**
- **Never doing the sum** out of fear.

## Try this today

Do step 1 only. Write down what a normal retired month would cost you at today's prices. The rest is multiplication.

## Key takeaways

- Work with yearly costs, future prices and a factor of 25 to 30.
- For India, a first withdrawal of 3% to 3.5% is more careful than 4%.
- Subtract pension and rent before you multiply.
- Early retirement needs a factor of 35 to 40.
- Look at what you already have. The gap is often smaller than you fear.
$md$
WHERE slug = 'calculating-your-retirement-corpus-and-the-4-percent-rule';

UPDATE lessons SET
  title = 'EPF, VPF and PPF: The Safe Base of Your Retirement',
  description = 'See where the money from your payslip goes, when it makes sense to add more, and how to avoid losing years of growth.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
Every month a line on your payslip says "PF". Some see it as money that is taken away. In fact it is one of the best deals you will ever get: your employer adds money, the interest is high for something so safe, and most of it is free of tax.

Let us look at the three letters, one by one.

## EPF: the one you may already have

The **Employees' Provident Fund** takes 12% of your basic pay plus dearness allowance. Your employer also pays 12%. For the year 2025-26, the interest was **8.25%**. The rate is announced each year.

Where does the employer's 12% go? One part goes to a pension scheme (EPS) and the rest to your EPF. Since 17 September 2026, the wage limit for this is ₹25,000 a month.

**Example:** basic pay ₹30,000.

| Payment | Amount a month | Goes to |
|---|---|---|
| You: 12% | ₹3,600 | EPF |
| Employer: 8.33% of ₹25,000 | ₹2,083 | Pension (EPS) |
| Employer: the rest of 12% | ₹1,517 | EPF |
| **Your EPF grows by** | **₹5,117** | |

If basic pay rises by 6% a year and the rate stays at 8.25%, this becomes about **₹1.8 crore** in 30 years. You would hardly notice it happening.

Some employers pay only 12% of the wage limit. Look at your payslip.

## The pension part (EPS)

You get a monthly pension from age 58 if you have at least **ten years** of service:

> Pension = average pay (up to the limit) × years of service ÷ 70

With a pay of ₹25,000 and 30 years: 25,000 × 30 ÷ 70 = **₹10,714 a month**. The minimum pension is ₹1,000. It does not grow with prices. So it helps, but it cannot carry you alone.

## Rules for taking money out

The rules became simpler. There are three groups of reasons: essential needs such as illness, study and marriage; housing; and special circumstances. After 12 months of membership you can take out a part, while **about 25% must stay** in the account.

If you lose your job, you can take 75% at once, and the rest after 12 months without work. Details still change, so check the EPFO website before you apply.

But "allowed" does not mean "wise". ₹1,00,000 taken at 35 would have been about **₹7.3 lakh** at 60, at 8.25%.

If you withdraw before **five years** of continuous service, the money can be taxed. A transfer to a new employer does not break the service.

## VPF: more of the same

With the **Voluntary Provident Fund** you ask your employer to deduct more than 12%, up to your whole basic pay. It earns the same rate. Your employer does not add anything extra.

It is attractive for the careful part of your savings. But watch one limit: interest on **your own** payments above **₹2.5 lakh a year** is taxed.

## PPF: open to everybody

The **Public Provident Fund** does not need an employer. Freelancers, shop owners and homemakers can use it.

- From ₹500 to ₹1.5 lakh a year
- 7.1% at present, reviewed every quarter
- 15 years, then extendable in blocks of five
- Interest and final amount are free of tax
- Partial withdrawals from the seventh year, loans from the third

₹1.5 lakh at the start of every year for 15 years gives about **₹40.7 lakh**, of which ₹18.2 lakh is interest.

## Side by side

| | EPF | VPF | PPF |
|---|---|---|---|
| For whom | Employees | Employees with EPF | All residents |
| Rate | 8.25% (2025-26) | Same | 7.1% (until 31 Dec 2026) |
| Employer adds | Yes | No | No |
| Limit | 12% of basic | Up to 100% of basic | ₹1.5 lakh a year |
| Tax on interest | Free up to ₹2.5 lakh of own payments a year | Same, together | Free |

```visual
{"type":"flow","title":"Use them in this order","steps":[{"title":"EPF","text":"Always. Your employer adds money."},{"title":"VPF","text":"If you want more safety, up to ₹2.5 lakh a year in total"},{"title":"PPF","text":"If you have no EPF, or want a separate pot"},{"title":"Growth","text":"Shares through a fund, for the long term"}]}
```

## Is a safe base enough?

Think of a house. EPF and PPF are the foundation: solid, a little boring, very important. But they beat inflation only by one to two points a year. For 25 years ahead, you also need walls that grow. Many people keep half or more of their long-term money in shares while they are young, and less as they get closer to retirement.

If you have a lot in EPF already, you can take more risk elsewhere. Look at the whole.

## Worked example: Sunita changes jobs

Sunita, 31, has ₹3,80,000 in EPF after six years. In her new job, a colleague says, "Take it out, everybody does." She could buy a used car.

She compares:

- **Take it out:** a car now, worth about ₹50,000 in ten years.
- **Transfer it:** ₹3,80,000 at 8.25% for 29 years becomes about **₹38 lakh**.

She transfers it. It takes 15 minutes on the EPFO website, because her Aadhaar, PAN and bank account were already linked with her number. She also finds an old account from an internship, with ₹14,300 in it, and joins the two.

## Put your account in order

1. Activate your **UAN**, the universal number that stays with you for life.
2. Link Aadhaar, PAN and bank account.
3. Check that your name and birth date match everywhere. This is the most common reason for delays.
4. Enter your **nominee** online.
5. Look at the passbook twice a year. Does the employer really pay in?
6. After a job change, check that the old balance has arrived.

## Questions people ask

**My company deducts PF, but nothing arrives. What can I do?** Keep your payslips. Complain on the EPFO grievance portal. This is a serious offence by the employer.

**Can I stop my EPF contribution to have more salary?** Usually not once you are a member. You would also lose your employer's part.

**Is EPF better than NPS?** They do different things. EPF is safe and simple. NPS can hold shares and has other withdrawal rules. Many people use both.

**Can I open two PPF accounts?** No, only one for yourself. You can run one for a minor child, but the limit of ₹1.5 lakh applies to both together.

## Common mistakes

- **Withdrawing at each job change.**
- **Having three UANs** and forgetting two.
- **No nominee**, so that the family waits for months.
- **Putting everything in PPF** at 25 and having no growth at all.

## Try this today

Log in to the EPFO member portal. Check the balance, the last payment and the nominee. If you cannot log in, repair that first.

## Key takeaways

- In EPF, your employer adds money. Never give that away.
- A part of the employer's share pays for a small monthly pension.
- VPF is a simple way to save more at the same rate, up to ₹2.5 lakh a year of own payments without tax on the interest.
- PPF is open to all, free of tax, and runs for 15 years.
- Transfer your EPF when you change jobs, and keep the nominee up to date.
$md$
WHERE slug = 'epf-vpf-and-ppf-building-tax-free-retirement-foundations';

UPDATE lessons SET
  title = 'The National Pension System (NPS): How It Works and Who It Suits',
  description = 'Accounts, asset choices, new exit rules and tax, with an honest look at the lock-in.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
NPS has two reputations. For some it is "the cheapest retirement product in the country". For others it is "the one that locks your money up". Both are right. Whether it suits you depends on which of the two matters more to you.

## The basics

The **National Pension System** is a retirement account supervised by the pension regulator PFRDA. You pay in while you work. Professional managers invest the money in shares and bonds. At the end you take one part in cash and turn the other into a monthly pension.

There are two accounts:

| | Tier 1 | Tier 2 |
|---|---|---|
| Purpose | Retirement | A flexible extra |
| Withdrawals | Restricted | At any time |
| Tax advantages | Yes | Generally none |
| Needed? | Yes | Optional |

When people say NPS, they mean Tier 1.

Its strong point is **low cost**. Fund management costs only a small fraction of a percent. Compared with a fund that charges 1.5%, this can be worth lakhs over 30 years.

## What your money buys

- **E:** shares of large companies
- **C:** bonds of companies
- **G:** government bonds

(An older class, A, held special assets and plays hardly any role.)

You decide in one of two ways:

**Active choice:** you set the shares yourself, with up to 75% in E in the common scheme.

**Auto choice:** the mix follows your age. It begins with more shares and moves step by step to bonds. You choose a careful, medium or bold version. Good for people who do not want to think about it.

```visual
{"type":"line","title":"Auto choice: fewer shares as you age","unit":"percent","x":["35","40","45","50","55"],"xLabel":"Age","series":[{"name":"Bold","values":[75,55,35,20,15]},{"name":"Medium","values":[50,40,30,20,10]},{"name":"Careful","values":[25,20,15,10,5]}],"caption":"Share of money in class E. There are other versions as well, so check the current options."}
```

**Since October 2025**, people outside the government can also open newer schemes that may hold **up to 100%** in shares. These usually ask you to stay for at least 15 years. Old accounts do not change by themselves.

## Getting your money at the end

The rules became more flexible in December 2025. For people outside the government:

| At normal exit | Cash | Pension (annuity) |
|---|---|---|
| Up to ₹8 lakh | 100% | None needed |
| Larger amounts | Up to **80%** | At least **20%** |

There are extra options for balances between ₹8 and ₹12 lakh. You may also stay invested after 60, or take the cash in steps.

**If you leave early**, the rule turns around: at least 80% must buy a pension, unless the balance is small.

**In between**, you can take out a part of *your own* contributions for reasons such as illness, study, marriage or a first home. The number of times is limited.

## Tax

**When you pay in:**
- Your **employer's** payment is deductible up to 14% of basic pay in the new regime. This is the biggest advantage, and it works for everyone whose employer offers it.
- Your **own** payments are deductible only in the old regime: within the ₹1.5 lakh limit, plus an extra ₹50,000.

**When you take it out:**
- Cash up to **60%** of the balance is free of tax.
- If you take more than 60%, the tax treatment of the extra part was still unclear at the end of 2026. Ask before you decide.
- The **pension** is taxed as income every year.

## Worked example: Anwar, 30

Anwar asks his employer to pay ₹10,000 a month into NPS instead of a part of his allowance. He chooses 75% shares.

After 30 years at an assumed 10%, he has about **₹2.08 crore**. At 60 he takes:

- 60% in cash, tax-free: **₹1.25 crore**
- 40% as a pension: ₹83 lakh. At 6.4% a year with the capital returned to his family later, this pays about **₹44,000 a month** before tax.

```visual
{"type":"share","title":"Anwar's NPS at 60","unit":"inr","parts":[{"name":"Cash, free of tax","value":12480000},{"name":"Buys a pension","value":8320000}],"caption":"Assumes ₹10,000 a month and a steady 10% for 30 years. In today's prices, at 6% inflation, the total is about ₹36 lakh."}
```

And each year he works, he saves tax: ₹1,20,000 × 20.8% = **₹24,960**, if he is in the 20% slab.

He asks himself a second question: would he have saved this money otherwise? Honestly, no. For him, the lock is an advantage.

## Who does it suit?

**Good fit**
- Your employer offers it, and you use the new regime.
- You want a cheap mix that adjusts itself.
- You tend to spend savings that are easy to reach.

**Poor fit**
- You may need the money before 60, for a house, a business or early retirement.
- You have no emergency fund yet.
- You do not want a compulsory pension part.

A cheap index fund gives you more freedom. NPS gives you a tax advantage and discipline. Many people combine them.

## Practical steps

```visual
{"type":"flow","title":"Starting with NPS","steps":[{"title":"Ask HR first","text":"An employer account brings the best tax benefit"},{"title":"Open Tier 1","text":"You receive a PRAN, your number for life"},{"title":"Choose","text":"Auto choice if you are unsure"},{"title":"Nominee","text":"Enter it at once"},{"title":"Check yearly","text":"Is the mix still right?"}]}
```

Your number stays the same when you change jobs.

## Questions people ask

**Is NPS guaranteed?** No. The value follows markets. Class E can fall by 30% in a bad year.

**Is this the same as the government's Unified Pension Scheme?** No. That is an option for central government employees, with a promised pension.

**Can I change the fund manager?** Yes. You may change the manager and your mix a limited number of times each year. Do so because your plan has changed, and not because one manager was ahead last quarter.

**Can freelancers join?** Yes. Any citizen within the age limits can open an account online. Without an employer you miss the best tax benefit, but the low costs remain.

**What about a child?** Parents can open **NPS Vatsalya** for a minor. It is very long-term. For college costs, other products are more flexible.

**What happens if I die?** Your nominee can receive the full balance.

**Must I pay in every year?** A small yearly amount keeps the account active. Check the present minimum.

## Common mistakes

- **Choosing NPS only for tax** and then needing the money at 40.
- **Being too careful at 28**, with 80% in bonds.
- **Never looking again** after opening it.
- **Expecting the pension to grow with prices.** Most do not.

## Try this today

Ask your HR department: "Do you offer NPS with an employer contribution, and what would change in my take-home pay?" Compare the answer with your emergency fund and your debts before you say yes.

## Key takeaways

- NPS is a cheap retirement account with shares and bonds.
- Tier 1 is locked, and that is both its strength and its weakness.
- The employer's contribution brings the best tax benefit, also in the new regime.
- At normal exit, up to 80% can now be taken in cash, but only 60% is certain to be tax-free.
- Use it next to flexible savings and not instead of them.
$md$
WHERE slug = 'national-pension-system-nps-tier1-tier2-and-asset-choice';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'retirement-planning'),
  'Pensions and Annuities: Turning Savings Into a Monthly Income',
  'pensions-and-annuities-explained',
  'Understand what an annuity gives and takes, compare it with other sources of monthly income, and decide how much certainty you need.',
  $md$
For 35 years the question was, "How do I save enough?" On the first day of retirement it changes: "How do I turn this into a salary that never ends?" Nobody trains us for the second question.

The biggest unknown is not the market. It is your own age. Will the money have to last until 72 or until 97?

## What is an annuity?

You give an insurance company a large sum. In return, it pays you a fixed amount every month **for as long as you live**. You sell your uncertainty.

If you live to 98, you gain. If you die at 66, the insurer gains, unless you chose an option that protects your family.

## The main options

Example figures for ₹10,00,000 at age 60, from published examples. Rates differ by insurer and change over time.

| Option | Per year | What happens after death? |
|---|---|---|
| For life only | about ₹86,000 | Payments end, nothing is left |
| For life, money returned | about ₹64,000 | Your nominee gets the ₹10 lakh back |
| Joint life | in between | Your partner continues to receive it |
| Growing by 3% a year | starts much lower | Rises each year |

```visual
{"type":"bar","title":"Yearly income from ₹10 lakh at age 60","unit":"inr","x":["For life only","Money returned to family"],"series":[{"name":"Income a year","values":[86000,64000]}],"caption":"Rounded examples. Ask several insurers for a current quote."}
```

₹86,000 looks like a return of 8.6%. It is not. A part of each payment is **your own money** coming back. With the second option, 6.4% is closer to a true interest rate.

## Good and bad sides

**Good**
- You cannot outlive it.
- No decisions, no market news. This becomes more valuable at 82 than at 62.
- Nobody can talk you into lending the capital.

**Bad**
- The amount is usually **fixed**. At 6% inflation, half of its value is gone after 12 years.
- The decision is almost always **final**.
- Payments are taxed as income.
- The return is modest.

## The other building blocks

| Source | Rate or amount | Notes |
|---|---|---|
| **SCSS** (Senior Citizens' Savings Scheme) | 8.2%, paid quarterly | From 60, up to ₹30 lakh each, 5 years and extendable |
| **Post Office Monthly Income Scheme** | 7.4%, paid monthly | Up to ₹9 lakh, or ₹15 lakh jointly, for 5 years |
| **EPS pension** | Depends on service | For life, not rising |
| **Bank deposits** | Often +0.5% for seniors | Up to ₹5 lakh insured per bank |
| **Withdrawing monthly from a fund** | Flexible | Can grow, can run out |
| **Rent** | Usually 2% to 3.5% of the property's value | Rises with prices, needs work |

(Government rates are those for October to December 2026.)

**₹30 lakh in SCSS** pays ₹61,500 every quarter, or ₹20,500 a month. For most people who retire in India, this is the first thing to look at.

## Needs and wishes

A clear method avoids the question "annuity, yes or no?".

```visual
{"type":"flow","title":"Match income with purpose","steps":[{"title":"Basic needs","text":"Food, home, medicines: from sources that never stop"},{"title":"Good life","text":"Travel, gifts: from investments that can vary"},{"title":"Later years","text":"A growing part, untouched for ten years"}]}
```

1. Add up your **basic needs** per month.
2. Subtract the safe income you already have: EPS, SCSS, rent.
3. If a gap remains, think about an annuity **for this gap only**.
4. Everything else stays flexible and can grow.

## Worked example: the Bhats, 61 and 59

The Bhats have ₹1,20,00,000 and own their home. They need ₹32,000 a month for basics and would like ₹18,000 more for travel and grandchildren.

| Source | Amount used | Monthly income |
|---|---|---|
| EPS pension of Mr Bhat | | ₹5,500 |
| SCSS | ₹30,00,000 | ₹20,500 |
| Joint annuity, money returned | ₹12,00,000 | about ₹6,200 |
| **Safe income** | | **₹32,200** |
| Deposits for four years of wishes | ₹9,00,000 | ₹18,000 |
| Health reserve | ₹9,00,000 | |
| Mixed fund for later | ₹60,00,000 | grows |

Their basics are covered whatever the market does. The ₹60 lakh can grow undisturbed for some years. When prices have risen, it fills the gap that the fixed incomes leave.

They did not put all ₹1.2 crore into an annuity, as a salesperson had suggested. That would have paid about ₹62,000 a month. It sounds wonderful at 61. At 75 it would buy as much as ₹27,000 does today, with no reserve left.

## When to buy

The older you are, the more an annuity pays, because the insurer expects fewer years. Many people do well to **wait until 65 or 70**, or to buy in two or three steps. Then one bad year for interest rates does not decide everything.

NPS makes you put at least a part into an annuity. You can choose the insurer and the option yourself. Compare at least three.

## Questions people ask

**Is it safe?** Insurers are supervised and must hold reserves. If you invest a very large sum, divide it between two.

**Can I cancel?** Some options allow it in serious illness, at a loss. Treat it as permanent.

**How much tax will I pay on it?** The full payment is added to your other income. If your total stays below the limit for zero tax, nothing is due. The rebate in the new regime covers many retired people.

**My father already has a government pension. Does he need this?** Probably not. A pension that rises with prices is better than anything you can buy. He should look after health cover and a reserve.

**Can I split the money between options?** Yes. For example, one part pays for life only, and a smaller part returns the money to the children.

**What is a deferred annuity?** You pay today and the income begins in some years. Look at the inflation in between before you are impressed by the amount.

**Is a pension plan for young people a good idea?** Usually a cheap fund or NPS is better while you are building up. Think about annuities when you are close to retirement.

## Common mistakes

- **Putting everything into an annuity** on the first day.
- **Comparing only the payment** and not what happens after death.
- **Forgetting the partner**, who may live ten years longer.
- **Signing at the bank** on the day the EPF arrives. Wait three months.

## Try this today

If you or your parents are close to retirement, draw two columns: basic needs and safe income. Look at the difference. That is the only part an annuity needs to solve.

## Key takeaways

- An annuity pays for life, whatever your age becomes.
- High payments often contain your own money and leave nothing for the family.
- Fixed payments lose value to inflation, so never use only an annuity.
- Cover basic needs with safe income and the rest with flexible money.
- Look at SCSS first, and buy an annuity late and in steps.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'retirement-planning'),
  'Starting Late: A Plan for Your 40s and 50s',
  'starting-retirement-planning-late',
  'No shame, no miracles. Four levers that still move a lot when retirement is ten to twenty years away.',
  $md$
You are 47. The children's school came first, then your parents' illness, then the flat. Now a colleague mentions their "retirement corpus", and you feel your stomach turn. You have ₹15 lakh in EPF and nothing else.

First, breathe. You are not alone, and you did not waste your money. You carried a family. Second, there is more time than you think, and you probably earn more now than ever before.

## Look at what you have

Late starters often have more than they believe. Write down:

- EPF, also from old employers
- PPF, post office accounts, deposits
- the surrender value of old policies
- gold that nobody wears
- land or a flat
- a pension from EPS
- the years in which your partner can still earn

Then write the debts next to it. The difference is your starting point. It is only a number.

## The four levers

```visual
{"type":"flow","title":"What still moves the result","steps":[{"title":"Save more","text":"Your best earning years, and fewer costs soon"},{"title":"Work a little longer","text":"The strongest lever of all"},{"title":"Spend less later","text":"Every ₹1,000 a month less saves about ₹3 lakh of target"},{"title":"Use what you own","text":"Home, land, gold"}]}
```

Notice what is missing: **taking wild risks**. That is the classic late starter's mistake.

## Lever 1: Save more

If you invest at 9% a year until 60:

| Monthly amount | From 40 (20 years) | From 45 (15 years) | From 50 (10 years) |
|---|---|---|---|
| ₹10,000 | ₹64 lakh | ₹37 lakh | ₹19 lakh |
| ₹20,000 | ₹1.29 crore | ₹74 lakh | ₹38 lakh |
| ₹30,000 | ₹1.93 crore | ₹1.11 crore | ₹57 lakh |

₹30,000 sounds impossible today. But look ahead. When the car loan ends, ₹12,000 is free. When the last school fee is paid, ₹9,000. When the home loan ends, ₹25,000. **Decide now where this money will go**, before life finds another use for it.

## Lever 2: Work a little longer

This one helps in three ways at once: you save for longer, your money grows for longer, and it has to last for fewer years.

Take someone who is 45, has ₹15 lakh and invests ₹25,000 a month at 9%:

- stops at 60: about **₹1.47 crore**
- stops at 63: about **₹2.01 crore**

```visual
{"type":"bar","title":"Three more working years","unit":"inr","x":["Stop at 60","Stop at 63"],"series":[{"name":"Savings","values":[14696000,20062000]}],"caption":"₹15 lakh to start with, ₹25,000 a month, 9% a year."}
```

37% more, from three years. It need not be the same job. Part-time work, teaching or consulting that covers just the monthly costs keeps the savings untouched. That is why your health and your skills are investments too.

## Lever 3: Spend less later

Using a factor of 25 to 30, each ₹1,000 a month in today's costs means ₹3 to ₹3.6 lakh less that you need (in today's money). Moving to a smaller town, one car instead of two, or a smaller flat can lower the target by a third.

This is not about being poor. Many people live better in a smaller home close to friends.

## Lever 4: Use what you own

- A large flat can be exchanged for a smaller one. The difference becomes income.
- A plot that brings nothing can be sold.
- A **reverse mortgage** lets people from 60 receive money from a bank against the home they live in. It is rarely used and has costs, but it exists.

## How much in shares?

You cannot afford big losses shortly before retirement. But without growth, inflation wins. A common middle way:

| Years to retirement | Shares (through broad funds) |
|---|---|
| 15 to 20 | 50% to 60% |
| 10 | 40% to 50% |
| 5 | 30% to 40% |
| In retirement | 20% to 40% |

Not a rule, but a picture of the direction. If a friend offers 18% with "a safe strategy", remember that people who feel late are the favourite target of fraudsters.

## Order of priorities

1. **Health insurance**, now. After 50 it becomes expensive and difficult.
2. **Costly debt** first.
3. **Emergency fund** of six months or more. Finding a new job at 52 takes longer.
4. **Retirement before children's weddings.** This is hard to say out loud. But there is a loan for study and none for old age. A child with a student loan has forty years to repay it. A parent without savings becomes a cost for that child.

Talk to your children about it. Most of them understand very well, and are relieved that someone has a plan.

## Worked example: the Rawats, 48 and 46

They earn ₹95,000 together. They have ₹22 lakh in EPF and deposits, a home loan until age 56 (₹21,000 a month) and one child in the last year of school.

They need ₹45,000 a month without the loan. Apart from ₹8,000 a month that flows into EPF, they save nothing.

**The plan:**
- *Now:* sell two old policies, buy term cover until 60, and invest ₹15,000 a month.
- *In four years:* college is paid. **+ ₹12,000.**
- *In eight years:* the home loan ends. **+ ₹21,000.**
- *Retirement:* he at 62, she works part-time until 62.

At 8.5% a year, and with the EPF payments, this gives about **₹1.84 crore** when he is 62. Their life will then cost about ₹1,02,000 a month. With EPS pensions of ₹13,000, her part-time income in the first years, and a simple life, their savings last until he is about 83. They note one more step for later: a smaller flat at 70, which would add several years.

It is not a luxury. It is safety. A year ago they had thought that it was too late.

## Questions people ask

**Should I put everything into shares to catch up?** No. A fall of 40% at 57 cannot be repaired in three years.

**Should I pay off my home loan first?** Be free of it before you retire. But do not stop retirement saving completely to do so. Split the money.

**I have no EPF at all.** Look at PPF, NPS and a broad fund. From 60, use SCSS. Check whether a government pension scheme such as Atal Pension Yojana (open until 40) or others fits your family.

**Is it embarrassing to ask for advice?** Not at all. A fee-only adviser registered with SEBI can check your plan once. Avoid people who earn from the product they sell you.

## Common mistakes

- **Not looking**, out of shame.
- **Chasing high returns.**
- **Paying for a grand wedding** from retirement money.
- **Assuming you can work until 70.** Plan for 60 to 63, and be glad if more is possible.

## Try this today

Make the two lists: what you have, and which payments will end in the next ten years, with dates. Next to each date write "→ retirement".

## Key takeaways

- Late is not too late, but you need a clear plan.
- Decide today where the money from ending loans and fees will go.
- Two or three more working years make a very large difference.
- Do not answer lost time with wild risks.
- Your retirement comes before weddings, and health cover comes before everything.
$md$,
  'INTERMEDIATE', 6, 7, TRUE
);

UPDATE lessons SET
  title = 'Living Off Your Savings: The Bucket Method and the Danger of a Bad Start',
  description = 'Why two retirees with the same average return can end up worlds apart, and a practical system to protect the first years.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
Two sisters retire with ₹1 crore each. Both take out ₹6 lakh in the first year and raise it by 6% a year. Both earn exactly the same average return over 20 years: about 8.1%. After 20 years, one still has **₹93 lakh**. The other ran out of money in **year 14**.

How is this possible with the same average? The answer is one of the most important ideas in retirement.

## The order of returns

While you are saving, the order hardly matters. If the market falls early, you even buy cheaply.

When you *withdraw*, everything changes. If the market falls in the first years, you have to sell many units at low prices to pay your bills. These units are gone. When prices recover, they cannot recover with them.

This is called **sequence of returns risk**.

The sisters had the same 20 yearly returns, only in reverse order. Asmita's bad years (−20% and −10%) came first, and Bhavna's came last.

```visual
{"type":"line","title":"Same average return, different order","unit":"inr","x":["0","2","4","6","8","10","12","14","16","18","20"],"xLabel":"Years in retirement","series":[{"name":"Bad years first","values":[10000000,6195600,5692900,5360000,4728500,3500700,1713400,0,0,0,0]},{"name":"Bad years last","values":[10000000,10965500,11878600,12564200,13446800,14273200,15015300,16196700,17119200,16643300,9297800]}],"caption":"An invented series of returns. Withdrawals start at ₹6 lakh a year and rise by 6%."}
```

Two lessons follow:

1. The **first five to ten years** decide a lot.
2. A withdrawal of 6% is too high. With ₹3.5 lakh, even Asmita would have had money for much longer.

You cannot choose when the market falls. But you can avoid having to *sell* when it does.

## The bucket method

Divide your savings by **when you will need them**.

| Bucket | For years | Contents | Task |
|---|---|---|---|
| **1. Now** | 1 to 3 | Savings, deposits, liquid funds | Pays your bills |
| **2. Soon** | 4 to 10 | SCSS, government bonds, short-term debt funds | Refills bucket 1 |
| **3. Later** | 11 and beyond | Broad share funds, perhaps a little gold | Grows against inflation |

```visual
{"type":"flow","title":"How the buckets work together","steps":[{"title":"You","text":"Receive a fixed amount from bucket 1 each month"},{"title":"Bucket 1","text":"Refilled once a year"},{"title":"Bucket 2","text":"Interest and maturing deposits flow into bucket 1"},{"title":"Bucket 3","text":"Sold only after good years"}]}
```

If shares fall by 35%, you do *nothing*. Your bills for three years are in bucket 1, and several more years are in bucket 2. In the past, broad markets have often recovered within a few years, although nobody can guarantee it.

## How much in each?

Take the yearly need **after** pension and rent.

**Example:** the Kulkarnis need ₹7,20,000 a year. Their EPS pension and rent bring ₹1,20,000. The gap is **₹6,00,000**. They have ₹1.9 crore.

| Bucket | Calculation | Amount |
|---|---|---|
| 1 | 3 years × ₹6 lakh | ₹18 lakh |
| 2 | about 9 years of the gap | ₹62 lakh |
| 3 | the rest | ₹1.10 crore |

```visual
{"type":"share","title":"The Kulkarnis' ₹1.9 crore","unit":"inr","parts":[{"name":"Now","value":1800000},{"name":"Soon","value":6200000},{"name":"Later","value":11000000}]}
```

That is a first withdrawal of 3.2%, and 58% in shares. For some people that is too much movement. They would choose a larger second bucket and accept that the money grows less. A share of 30% to 50% is common as well. The right mix is the one you can hold in a bad year.

## The yearly routine

Once a year, on a fixed date:

1. **Work out next year's need.** Last year's amount plus inflation.
2. **Look at bucket 3.** Did it rise?
   - *Yes:* sell some and refill buckets 1 and 2.
   - *No:* do not sell. Refill bucket 1 from bucket 2.
3. **After a very bad year,** skip the inflation rise. This small step is remarkably strong.
4. **After several very good years,** move a bit more to safety.

Between these dates you need not look at the market at all.

## A flexible amount

A withdrawal that never changes is easy to plan, but fragile. Set **guard rails**:

- If your withdrawal rises above about 5% of what is left, cut it by 10%.
- If it falls below about 2.5%, you may give yourself 10% more.

Holidays, gifts and restaurants are the parts that bend. Food and medicine are not.

## Monthly payments from a fund

With a **systematic withdrawal plan** (SWP), a fund sells units every month and transfers a fixed sum. Only the gain in each payment is taxed, which can be cheaper than interest. Run it from bucket 1 or 2 and **not** from a share fund. Otherwise you automatically sell in every fall, which is just what you want to avoid.

## Worked example: a bad second year

The Kulkarnis have been retired for 14 months when shares fall by 30%. Bucket 3 falls from ₹1.10 crore to ₹77 lakh.

- **Without buckets**, they would sell shares worth ₹50,000 a month at low prices.
- **With buckets**, they continue to live on bucket 1. At the yearly review they refill it from bucket 2 with ₹6 lakh, and skip the inflation rise. They cancel one trip.
- In the third year, bucket 3 is at ₹92 lakh. They still wait.
- In the fourth year it reaches ₹1.13 crore. Now they sell ₹12 lakh and refill.

Nothing about this was clever. The decision had been made on a calm day, on paper.

## Do not forget

- **A health reserve** outside the buckets.
- **A will and nominees.**
- **A simpler system with age.** At 80, two accounts and one annuity are better than nine funds. Show your partner or a child how everything works.
- **Protection from fraud.** Older people are often targeted. Agree on a rule: no payment above ₹50,000 without one phone call to a trusted person.

## Questions people ask

**Isn't it the same as a fixed mix of 40% shares and 60% bonds?** Nearly. If you rebalance a fixed mix each year, the result is similar. Buckets are mainly easier to *understand* and to stick to.

**I have only ₹50 lakh. Does it work?** Yes, with two buckets: SCSS and deposits for the first ten years, and a smaller part for growth.

**When should I start building buckets?** Three to five years before you retire. Fill bucket 1 with your last salaries, so that a crash just before retirement does not hurt you.

## Common mistakes

- **Moving everything into deposits** after the first crash.
- **Starting with 6% or 7%** because the first years feel rich.
- **Refilling bucket 1 from shares** in a bad year.
- **Having a plan that only one person understands.**

## Try this today

Work out the yearly gap between needs and safe income. Multiply it by three. Is that much in safe, easily reached money? If you are close to retirement, this is your next goal.

## Key takeaways

- When you withdraw, the order of returns matters as much as the average.
- Bad years at the beginning are the main danger.
- Keep two to three years of expenses in safe money and the next years in steady income.
- Sell shares only after good years, and be ready to skip an inflation rise.
- Begin at 3% to 3.5% and review once a year.
$md$
WHERE slug = 'post-retirement-bucket-strategy-and-sequence-of-returns-risk';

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
    s := 'why-start-retirement-planning-in-20s';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Why does starting early help so much?',
        'Growth on growth is strongest in the last years. An early start gives you more of them.',
        2, ARRAY['Young people get higher rates', 'Your returns have more years to earn returns of their own', 'Taxes are zero before 30', 'The government doubles the money']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You change jobs at 28 and have ₹1.5 lakh in EPF. What is usually best?',
        'It keeps growing for more than 30 years, and your service continues without a break.',
        1, ARRAY['Transfer it to the new job''s account', 'Withdraw it for a holiday', 'Leave it and forget the number', 'Use it to buy a car']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Anu invests for only the first ten years and Bala for the last twenty-five, with the same amount and return. In the lesson, who has more at 60?',
        'Her early money had 25 more years to grow. It beat 25 years of later payments.',
        4, ARRAY['Bala', 'Both have the same', 'Neither has anything', 'Anu']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What is the most effective simple habit after you have started?',
        'A yearly rise of 10% can more than triple the final amount over 35 years.',
        3, ARRAY['Changing the fund every month', 'Checking the value every day', 'Raising the amount every year', 'Stopping when markets fall']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Your take-home pay is ₹30,000. Which start fits the lesson?',
        '5% is small enough to keep up and large enough to build the habit.',
        2, ARRAY['Nothing until you earn ₹1 lakh', '₹1,500 a month, automatic', '₹20,000 a month on a credit card', 'One large payment at 55']);

    s := 'inflation-and-retirement';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Inflation is 8%. In about how many years do prices double?',
        '72 ÷ 8 = 9.',
        4, ARRAY['8 years', '16 years', '72 years', '9 years']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A deposit pays 7%, and 5% is left after tax. Inflation is 6%. What happens to your buying power?',
        '5% − 6% = −1%. You have more rupees, but they buy less.',
        3, ARRAY['It rises by 7% a year', 'It rises by about 1% a year', 'It falls by about 1% a year', 'It stays exactly the same']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why is inflation more dangerous after you retire?',
        'Without pay rises, a fixed income buys less each year.',
        2, ARRAY['Prices rise only for older people', 'Your salary no longer rises with prices', 'Banks close at 60', 'Taxes double at 60']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Someone promises you ₹1 crore in 24 years. At 6% inflation, what is that worth today, roughly?',
        'Prices double about every 12 years, so twice in 24. ₹1 crore ÷ 4 = ₹25 lakh.',
        1, ARRAY['₹25 lakh', '₹1 crore', '₹50 lakh', '₹4 crore']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'In which case can inflation help you?',
        'The EMI stays the same while your income grows, so it becomes easier to pay.',
        4, ARRAY['You live on a fixed pension', 'You keep cash at home', 'You lend money at 2%', 'You have a home loan with a fixed EMI and a rising salary']);

    s := 'calculating-your-retirement-corpus-and-the-4-percent-rule';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You need ₹10 lakh in the first year of retirement and use a factor of 28. What is the target?',
        '₹10 lakh × 28 = ₹280 lakh = ₹2.8 crore.',
        2, ARRAY['₹28 lakh', '₹2.8 crore', '₹10 crore', '₹1 crore']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What does a withdrawal rate of 4% mean?',
        'The amount follows prices afterwards, even if the market falls.',
        1, ARRAY['You take 4% of your savings in the first year and then raise the amount with inflation', 'You earn 4% a year', 'You pay 4% tax', 'You take 4% every month']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why do many planners in India use less than 4%?',
        'Higher inflation makes withdrawals grow faster, so a careful start is safer.',
        4, ARRAY['Because banks do not allow 4%', 'Because people in India live shorter lives', 'Because shares are forbidden for retired people', 'Inflation is higher, and the original studies used data from the United States']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Life costs ₹30,000 a month today. What will it cost in 20 years at 6% inflation, roughly?',
        '₹30,000 × 3.2 = ₹96,000.',
        3, ARRAY['₹30,000', '₹36,000', '₹96,000', '₹6,00,000']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Why does early retirement at 45 need a larger factor?',
        'Forty years or more need a smaller yearly withdrawal, so more savings.',
        2, ARRAY['Young people pay more tax', 'The money has to last for more years', 'Returns are lower for young people', 'Prices rise only until 60']);

    s := 'epf-vpf-and-ppf-building-tax-free-retirement-foundations';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who pays into your EPF?',
        'Both pay 12% of basic pay, and a part of the employer''s share goes to the pension scheme.',
        4, ARRAY['Only you', 'Only the government', 'Your bank', 'You and your employer']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Pay for the pension is ₹21,000 and service is 20 years. What is the monthly EPS pension?',
        '₹21,000 × 20 ÷ 70 = ₹6,000.',
        3, ARRAY['₹21,000', '₹4,200', '₹6,000', '₹1,050']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You change jobs after three years. What keeps the money growing and avoids tax?',
        'A transfer continues your service. A withdrawal before five years can be taxed.',
        2, ARRAY['Withdrawing it in cash', 'Transferring the EPF to the new employer', 'Closing the bank account', 'Waiting until it expires']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which statement about VPF is right?',
        'It is simply a larger contribution of your own.',
        1, ARRAY['It earns the EPF rate, but the employer adds nothing extra', 'The employer doubles it', 'It pays 15% guaranteed', 'It is open to people without EPF']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'A self-employed tailor wants a safe, tax-free, long-term account. Which one fits?',
        'PPF does not need an employer. The others are for employees.',
        4, ARRAY['EPF', 'VPF', 'EPS', 'PPF']);

    s := 'national-pension-system-nps-tier1-tier2-and-asset-choice';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which NPS account is meant for retirement and has restricted withdrawals?',
        'Tier 2 is a flexible extra account. Tier 1 is the core.',
        2, ARRAY['Tier 2', 'Tier 1', 'Class G', 'PRAN']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What does the auto choice do as you get older?',
        'Less time to recover from a fall means less risk.',
        1, ARRAY['It lowers the share of equities step by step', 'It moves everything into shares', 'It closes the account at 40', 'It pays out the money each year']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A private employee reaches 60 with ₹50 lakh in NPS. What is the smallest amount that must buy a pension under the new rules?',
        'At least 20% for balances above the small-balance limits. 20% of ₹50 lakh is ₹10 lakh.',
        4, ARRAY['₹20 lakh', '₹40 lakh', 'Nothing', '₹10 lakh']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which NPS tax benefit works in the new regime?',
        'Deductions for your own payments exist only in the old regime.',
        3, ARRAY['Your own extra ₹50,000', 'Your own ₹1.5 lakh', 'The employer''s contribution, up to 14% of basic pay', 'All payments into Tier 2']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'For whom is NPS a poor fit?',
        'The money is mainly locked until retirement.',
        2, ARRAY['Someone with a stable job and an employer contribution', 'Someone who wants to use the money for a house in five years', 'Someone who wants low costs', 'Someone who tends to spend easy savings']);

    s := 'pensions-and-annuities-explained';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the main advantage of an annuity?',
        'It protects you from outliving your money. The price is little flexibility.',
        4, ARRAY['It always beats shares', 'It can be cancelled at any time', 'It is free of tax', 'It pays as long as you live']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Two options pay ₹86,000 and ₹64,000 a year for the same ₹10 lakh. Why is the first one higher?',
        'Part of each payment is your own capital. The second option keeps it for your nominee.',
        3, ARRAY['It is taxed less', 'It is for younger people', 'Nothing is returned to the family after death', 'It grows with inflation']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'How much does ₹20 lakh in SCSS at 8.2% pay per quarter?',
        '₹20,00,000 × 8.2% = ₹1,64,000 a year. A quarter of this is ₹41,000.',
        2, ARRAY['₹1,64,000', '₹41,000', '₹20,000', '₹8,200']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which use of an annuity fits the lesson?',
        'Only the part you need for certain has to be fixed for life.',
        1, ARRAY['Covering the gap between basic needs and other safe income', 'Putting in the emergency fund', 'Investing all savings on the first day', 'Paying for a wedding']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why can it make sense to buy an annuity at 68 instead of 60?',
        'The insurer expects to pay for fewer years, so it pays more each year.',
        4, ARRAY['Annuities are banned before 65', 'Inflation stops at 68', 'The tax falls to zero', 'The payments are higher at an older age']);

    s := 'starting-retirement-planning-late';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why does working three years longer help so much?',
        'It works in three directions at once. That is why it is the strongest lever.',
        2, ARRAY['Your salary doubles at 60', 'You save longer, the money grows longer and has to last for fewer years', 'Tax ends at 60', 'Inflation stops for older workers']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A home loan with an EMI of ₹18,000 ends when you are 52. What does the lesson suggest?',
        'Money without a plan disappears into daily spending. Give it a job in advance.',
        1, ARRAY['Decide now that the ₹18,000 will go to retirement', 'Take a new loan at once', 'Spend it, because you deserve it', 'Stop all other saving']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which reaction to a late start is the most dangerous?',
        'A large loss close to retirement can hardly be repaired.',
        4, ARRAY['Saving more each month', 'Planning for lower costs', 'Working part-time after 60', 'Putting everything into risky investments to catch up']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Why should retirement usually come before paying for a big wedding?',
        'A plan for old age also protects your children from having to support you.',
        3, ARRAY['Weddings are illegal after 50', 'Children never want weddings', 'Nobody will lend you money for your old age', 'Retirement is free']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You lower your planned costs by ₹5,000 a month in today''s money. With a factor of 25, how much less do you need in today''s money?',
        '₹5,000 × 12 = ₹60,000 a year. ₹60,000 × 25 = ₹15,00,000.',
        2, ARRAY['₹1.25 lakh', '₹15 lakh', '₹5 lakh', '₹60,000']);

    s := 'post-retirement-bucket-strategy-and-sequence-of-returns-risk';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'What is sequence of returns risk?',
        'Units sold at low prices are gone and cannot recover later.',
        4, ARRAY['The danger of saving too early', 'The danger that banks change their rates', 'The danger of having too many funds', 'The danger of bad market years early in retirement while you withdraw']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'Shares fell by 25% this year. Where should next year''s spending come from in the bucket method?',
        'The safe buckets exist so that you do not have to sell shares in a bad year.',
        3, ARRAY['From selling shares', 'From a personal loan', 'From the safe buckets', 'From cancelling health insurance']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Yearly needs are ₹9 lakh, and safe income is ₹3 lakh. How large is a first bucket for three years?',
        'Only the gap counts: ₹6 lakh × 3 = ₹18 lakh.',
        2, ARRAY['₹27 lakh', '₹18 lakh', '₹9 lakh', '₹6 lakh']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Why should an automatic monthly withdrawal not run from a share fund?',
        'Selling at low prices uses up units faster. Use a steadier fund for payments.',
        1, ARRAY['It would sell units in every fall', 'It is not allowed', 'Share funds pay no returns', 'It is taxed at 60%']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Which small step helps a lot after a very bad year?',
        'Taking out a little less when prices are low leaves more to recover.',
        4, ARRAY['Doubling the withdrawal', 'Selling all shares', 'Changing banks', 'Leaving out the inflation rise']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
