-- ============================================================
-- FinVerse — V39: Longer emergency fund lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Building Your Emergency Fund: The Financial Safety Net',
  description = 'What an emergency fund is, why it comes before investing, and how to build yours in small steps you can keep up.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
At 11 p.m. the hospital asks for a deposit of ₹40,000. Your insurance will pay later. Your salary comes in nine days. What do you do?

If you have an emergency fund, you pay and go back to your family. If you do not, you begin calling relatives, or you tap "instant loan" on your phone. The event is the same. What it does to your life is not.

## What it is

An **emergency fund** is money kept aside only for serious, unexpected needs. It has three qualities:

- **Safe:** its value does not fall.
- **Quick:** you can get it within a day, and part of it within minutes.
- **Separate:** it does not mix with your spending money.

It is not an investment. Judge it by whether it is there when needed, not by what it earns.

## Why it comes before investing

People often ask, "Why leave ₹2 lakh earning 6% when I could earn more in shares?" Because of what happens without it. Emergencies and bad markets like to arrive together. In a slowdown, companies cut jobs *and* share prices fall. Without a buffer, you would sell at the worst possible moment.

An emergency fund also saves you from expensive loans. ₹1,00,000 on a credit card at 42% a year, repaid over twelve months, costs about ₹24,000 in interest. So the fund's true return is not 6%. It is also the loan you never have to take.

## How much?

Count your **essential** monthly costs, not your salary: home, food, power, transport, medicines, school fees, insurance and loan instalments. Leave out trips, shopping and restaurants, because you would stop those anyway.

| Your situation | A fair target |
|---|---|
| Steady job, nobody depends on you | 3 months |
| Family depends on your income | 6 months |
| Freelancer, business or commission | 9 to 12 months |

The next lessons help you fine-tune this. For now, choose a row and multiply.

## Build it in stages

A target of ₹2,40,000 can feel hopeless when you have ₹3,000. So do not aim at it. Aim at the next stage.

```visual
{"type":"flow","title":"Four stages, one at a time","steps":[{"title":"₹10,000","text":"Covers a repair or a doctor's bill."},{"title":"One month","text":"A late salary no longer frightens you."},{"title":"Three months","text":"Time to look for another job."},{"title":"Your full target","text":"Real peace of mind."}]}
```

The first stage matters most. The step from nothing to ₹10,000 changes your life more than the step from ₹2,00,000 to ₹2,10,000. Most emergencies in an ordinary year are small: a phone, a tooth, a scooter.

## Worked example: Lakshmi's two years

Lakshmi's essentials cost ₹30,000 a month, and two children depend on her. Her target is six months: ₹1,80,000. She sets up an automatic transfer of ₹5,000 on the 2nd of each month, into deposits that earn about 6%.

```visual
{"type":"line","title":"₹5,000 a month becomes a safety net","unit":"inr","x":["0","12","24","36"],"xLabel":"Months","series":[{"name":"Emergency fund","values":[0,61678,127160,196681]},{"name":"Lakshmi's target","values":[180000,180000,180000,180000]}],"caption":"Assumes 6% a year, added monthly, before tax."}
```

At this pace she reaches ₹1,80,000 in about 34 months. That feels long, so she looks for ways to shorten it. She sends half of her yearly bonus, ₹20,000, to the fund each time. Now it takes a little over two years.

After just six months she already has ₹30,000: one full month. When her salary is delayed that autumn, she does not need to call anyone.

## Where to find the money

- **Automate a small amount.** ₹1,000 that leaves every month beats ₹5,000 you plan to move "if possible".
- **Send windfalls there first:** a bonus, a tax refund, gift money, an overtime payment.
- **Sell something** you no longer use.
- **Pause one thing for three months.** A short break is easier than giving something up forever.
- **Redirect a finished instalment.** When the phone EMI ends, keep paying the same amount to yourself.

## Where to keep it

Do not make this complicated in the beginning.

- **First month of expenses:** a separate savings account with a debit card
- **The rest:** fixed deposits you can break online, split into several smaller ones

Splitting matters. If you have three deposits of ₹50,000 and need ₹40,000, you break only one. The other two keep earning.

Avoid shares, equity funds, gold and anything with a lock-in. Gold can be sold, but its price moves, and selling jewellery at night is not easy.

## Debt or emergency fund first?

Do a little of both. First build about ₹10,000 or one month of essentials. Then put everything extra into costly debt such as card balances and app loans. When that is gone, build the full fund. Without the small buffer, the next surprise goes straight back onto the card.

A home loan or education loan is different. Its rate is much lower, so keep paying it as normal while the fund grows.

## Questions people ask

**I have a credit card with a ₹2 lakh limit. Isn't that my emergency fund?** No. It is a loan, and often the most expensive one. It can also be reduced or blocked exactly when you lose your job. Use a card to pay in the first hour, and your fund to pay the bill.

**My parents would help me.** That may be true. But an emergency can hit the whole family at once. Your own fund also lets you help them.

**I have almost nothing left at the end of the month. Is this hopeless?** No. Begin with ₹500 and with windfalls. The lesson on small incomes in this category shows more ways, including cheap government insurance that makes a small fund go further.

**Inflation reduces its value. Doesn't that bother you?** A little. That is the price of certainty. Keep the fund at the right size and let your long-term investments fight inflation.

## Common mistakes

- **Waiting until the debts are gone** before you save the first ₹10,000.
- **Keeping it in your spending account**, where it slowly turns into dinners.
- **Investing it "just until I need it".**
- **Stopping for good after one withdrawal.** Using the fund is a success and not a failure. Refill it.

## Try this today

Set up an automatic transfer of any amount, even ₹500, for the day after your next salary. Name the account "Do not touch".

## Key takeaways

- An emergency fund is safe, quick to reach and separate.
- Base the target on essential costs, usually three to six months.
- Work in stages. The first ₹10,000 matters most.
- Automate a monthly transfer and add windfalls.
- A credit card is a loan and not a safety net.
$md$
WHERE slug = 'building-your-emergency-fund';

UPDATE lessons SET
  title = 'Is It Really an Emergency? Three Questions Before You Touch the Fund',
  description = 'A quick test that protects your safety net from sales, trips and good intentions, and tells you which money to use instead.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
You have finally saved ₹1,20,000. Within a month it receives offers. Flight tickets are half price. Your cousin needs a loan "for a week". The phone screen has a crack. Shares have fallen, and a friend says it is the chance of a lifetime.

Building an emergency fund is hard. Defending it is harder. This lesson gives you a short test, so that you do not have to argue with yourself every time.

## The three questions

1. **Is it unexpected?** Could I have seen this coming on a calendar?
2. **Is it necessary?** Would leaving it unpaid harm our health, home, safety or ability to earn?
3. **Is it urgent?** Must it be paid now, or can it wait until next month's salary?

Three times yes: use the fund without guilt. That is what it is for. A single no: pay for it some other way.

```visual
{"type":"flow","title":"Run every request through this","steps":[{"title":"Unexpected?","text":"If not, use a sinking fund."},{"title":"Necessary?","text":"If not, use fun money or skip it."},{"title":"Urgent?","text":"If not, plan it for the coming months."},{"title":"Three yeses","text":"Use the fund, and write down the amount."}]}
```

## Try it on real situations

| Situation | Unexpected | Necessary | Urgent | Use the fund? |
|---|---|---|---|---|
| Job loss | Yes | Yes | Yes | **Yes** |
| Hospital deposit | Yes | Yes | Yes | **Yes** |
| Work laptop stops working | Yes | Yes | Yes | **Yes** |
| Car insurance renewal | No | Yes | Yes | No, plan for it |
| Festival shopping | No | No | No | No |
| Half-price holiday | Yes | No | "Yes" | No |
| Cracked screen, phone still works | Yes | No | No | No |
| Share prices have fallen | Yes | No | No | No |

Look at the car insurance. It is necessary and urgent, but it comes every year on the same date. That is a planning problem. The Saving category shows how a **sinking fund** solves it.

Now look at the half-price holiday. The urgency is real, but somebody else created it. "Only today" is a sales method and not an emergency.

## The grey areas

Life is not always clear. These cases need more thought.

**A family wedding.** The date is known, so it is not unexpected. But a close relative's sudden wedding in three weeks, for which you must travel, may qualify for the ticket. It does not qualify for new clothes and a large gift.

**A relative asks for money.** Ask what the need is. If your brother needs surgery, that is an emergency for the family. If a cousin has a "business opportunity", it is not. A helpful sentence is: "I cannot lend from that account, because my family depends on it. I can give you ₹3,000 as a gift."

**Repairs.** A leaking roof in the monsoon: yes. A kitchen that looks old: no. If you are not sure, ask what happens if you wait two months. If the answer is "it gets worse and costs more", act now.

**A chance to earn.** A course that starts on Monday may be valuable. But the fund protects your present income. Growth should come from other savings.

**Mental health.** Seeing a counsellor when you are struggling is health care, exactly like seeing a doctor. It is necessary.

## Partial use is fine

An emergency does not have to use up everything. If the laptop you need for work breaks, the emergency is *being able to work*. A reliable used laptop for ₹28,000 solves it. The new ₹95,000 model does more than the emergency asks for. Pay for the need from the fund, and for the upgrade from your own savings later.

## Worked example: Naveen's year

Naveen had ₹1,50,000 in January. Here is what came up, and what he did.

- **February:** new-year sale on televisions, ₹32,000. Not necessary. He says no.
- **May:** his mother is in hospital. Insurance pays ₹86,000 and the family pays ₹14,000 for items not covered. Three yeses. **He uses ₹14,000.**
- **August:** scooter service, ₹3,500. Expected, because it happens twice a year. He pays from his monthly budget and starts a sinking fund.
- **October:** a friend asks for ₹25,000 for a deposit. He gives ₹2,000 as a gift.
- **November:** a burst pipe, ₹6,000. Three yeses. **He uses ₹6,000.**

At the end of the year he had used ₹20,000 for two real emergencies. Without the test, he would have spent ₹80,500. The fund still holds ₹1,30,000 and is easy to refill.

```visual
{"type":"bar","title":"What the test saved","unit":"inr","x":["With the test","Without it"],"series":[{"name":"Taken from the fund","values":[20000,80500]}]}
```

## Make the rules before you need them

Decisions made in a hurry are poor ones. On a quiet day, write down three things:

1. **What counts.** Use the three questions, plus any special case for your family.
2. **Who decides.** If you share the fund with a partner, agree that both must say yes above a certain amount, such as ₹10,000. In a medical emergency, either of you can act alone.
3. **How it is refilled.** For example: "We put back at least ₹5,000 a month until it is full."

Put the page where both of you can find it.

## Use the right order in an emergency

Even when the need is real, the fund may not be the *first* money to use.

1. **Insurance** that covers the event. Call the insurer or the hospital's insurance desk at once.
2. **Your monthly cushion**, if the amount is small.
3. **The emergency fund.**
4. **Help from the family**, with clear terms.
5. **A loan**, chosen carefully. A loan against a fixed deposit or gold is usually much cheaper than a card or an app.

## Questions people ask

**Isn't it silly to have ₹2 lakh and refuse to use it?** It is being used. It gives you time, the freedom to say no to a bad boss, and calm sleep. Those are real benefits, although nobody sends you an invoice for them.

**What if I regret not buying something?** You can save for it in the open: give it a name, an amount and a date. If you still want it after three months, buy it proudly.

**I used it for something silly. Now what?** It happens. Refill it, and add a hurdle. Move the fund to a bank whose app is not on your phone.

## Common mistakes

- **Deciding alone, at night, with the shopping app open.**
- **Calling every yearly bill a surprise.**
- **Lending from the fund.** You may lose both the money and the friend.
- **Being too strict.** Some people pay with a card at 42% because they "do not want to touch" the fund. That defeats its purpose.

## Try this today

Look at the last three times you used savings or borrowed. Ask the three questions about each. If one was a yearly cost, start a sinking fund for it this month.

## Key takeaways

- A real emergency is unexpected, necessary and urgent, all three.
- Yearly bills need a sinking fund and not the emergency fund.
- "Only today" is a sales method.
- Pay for the need, not for the upgrade.
- When all three answers are yes, use the money without guilt and refill it.
$md$
WHERE slug = 'what-qualifies-as-a-true-financial-emergency';

UPDATE lessons SET
  title = 'How Big Should Your Emergency Fund Be? 3, 6 or 12 Months',
  description = 'Turn a vague rule into your own number by counting real essentials and scoring the risks in your life.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
"Keep three to six months of expenses." Everybody says it. But three and six are very different numbers. For a family spending ₹50,000 a month, the gap is ₹1,50,000. So which one is right for *you*?

This lesson replaces the slogan with a sum. It has two parts: what one month really costs, and how many months you need.

## Part 1: What does one month cost?

Imagine that your salary stopped tomorrow. What would you still have to pay?

**Include**
- rent or home loan instalment, maintenance
- groceries, cooking gas, water, power
- basic phone and internet
- transport for school, doctors and job interviews
- medicines and support for parents
- school fees, spread over the year
- insurance premiums, spread over the year
- the minimum on every loan

**Leave out**
- restaurants, trips and shopping
- subscriptions you would cancel
- investments, which you can pause

The total is your **core cost**. For many households it is 55% to 75% of normal spending.

Do not forget what your employer pays today. If your office covers health insurance or a phone, you may need to pay for it yourself after leaving.

## Part 2: How many months?

Start with **three**. Then add months for each risk that applies.

| Question | If yes, add |
|---|---|
| Is yours the only income at home? | 1 |
| Do children or parents depend on you? | 1 |
| Is your income irregular, or do you run a business? | 3 |
| Is your field shrinking, or is your job very specialised? | 1 |
| Does someone at home have a long-term illness? | 1 |
| Are instalments more than 30% of your take-home pay? | 1 |

Stop at 12. More than that is usually better used for other goals, unless you are close to retirement.

These points are a guide and not a science. The aim is an honest conversation with yourself about where you are weak.

## Three people, three answers

```visual
{"type":"bar","title":"The same rule gives very different targets","unit":"inr","x":["Isha","The Khans","Rohit"],"series":[{"name":"Emergency fund target","values":[66000,330000,360000]}],"caption":"Isha: 3 months. The Khan family: 6 months. Rohit: 9 months."}
```

**Isha, 24**, works for a bank and lives with her parents. Her core cost is ₹22,000. No risks apply, so she needs three months: **₹66,000**.

**The Khan family** has one income, two children and a home loan that takes 34% of the pay. That is 3 + 1 + 1 + 1 = six months. Core cost ₹55,000, so the target is **₹3,30,000**.

**Rohit, 38**, is a freelance photographer who supports his mother. His wife also works. That gives 3 + 1 + 3 = seven months, and two more because wedding work stops for a season and his camera needs repairs from time to time. Nine months × ₹40,000 = **₹3,60,000**.

Isha would be wasting years if she copied Rohit. Rohit would be in danger if he copied Isha.

## How long does it take to find a new job?

This is the real question behind the number of months. Ask yourself:

- How long did my last job search take?
- How long do people in my field and city need now?
- Would I have to move?
- What is my notice period, and would I be paid for it?

Senior and specialised people often need longer, because fewer posts exist at their level. If you think that five months is realistic, a three-month fund is not enough, whatever the rule says.

## What can reduce the number?

Some things lower your risk for real:

- **A partner with a steady income** that covers the essentials
- **Good health insurance** for everyone at home, including parents
- **Disability or accident cover**
- **Skills that are in demand**, and an up-to-date CV

Other things only *feel* like safety: a credit card limit, shares you could sell, gold jewellery, or a friend who "would surely help". Do not subtract anything for these.

Severance pay and unpaid salary are uncertain too. Treat them as a bonus if they come.

## When half is already a lot

If your number looks impossible, remember that the first months protect you the most. One month of savings covers the majority of everyday problems. Three months cover most job changes. The last months protect against rare but serious events.

So put everything into the first two months. Then you can slow down and build the rest alongside other goals. For example: 70% of what you save to the fund and 30% to retirement, until it is full.

## Worked example: Farah lowers her risk

Farah's core cost is ₹45,000. She counts seven months: a single income (1), a child (1), instalments above 30% (1) and an uncertain industry (1), plus the basic three. Her target is ₹3,15,000. She has ₹90,000.

She does not only save. She also works on the reasons:

- She pays off a personal loan early. Her core cost falls to ₹38,000, and her instalments drop below 30%.
- Her number is now six months × ₹38,000 = **₹2,28,000**.

By clearing one loan she lowered the target by ₹87,000. **A smaller core cost helps twice:** you can save more each month, and you need less in total.

## Can a fund be too big?

Yes. If you have 18 months of expenses in deposits and no retirement savings, you are safe today and at risk later. Money above your target should move on: first to costly debt, then to long-term goals.

There are exceptions. If you plan to resign, start a business or have a baby in the next year, a larger cushion is sensible for that time.

## Questions people ask

**Should I use gross salary, net salary or expenses?** Core expenses. Salary has nothing to do with what your landlord charges.

**We are both employed by the same company. Does that matter?** Yes. You carry the same risk twice. Plan as if you had one income.

**When should I recalculate?** Once a year, and after a move, a marriage, a baby, a new loan or a job change. Prices rise too. A core cost of ₹40,000 becomes about ₹47,600 after three years at 6% inflation.

## Common mistakes

- **Counting normal spending** and getting a target so high that you give up.
- **Forgetting yearly bills** such as fees and insurance.
- **Copying a colleague's number.**
- **Never updating it.** The fund that was right before the baby is too small after.

## Try this today

Write your core cost on a piece of paper. Then go through the six questions and count your months. Multiply. Put today's date next to the result.

## Key takeaways

- Target = core monthly cost × number of months.
- Start with three months, and add for each real risk, up to twelve.
- Leave out what you would stop buying in a crisis.
- Lowering your essentials or loans makes the target smaller.
- Recalculate every year and after big changes.
$md$
WHERE slug = 'sizing-your-emergency-fund-3-vs-6-vs-12-months';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'emergency-fund'),
  'Building a Safety Net on a Small Income',
  'emergency-fund-on-a-small-income',
  'Practical ways to save when almost everything goes on essentials, and safer options than a moneylender or a loan app.',
  $md$
"Save six months of expenses" is easy to say to someone who earns ₹1,50,000. If you earn ₹15,000 and support four people, it sounds like a joke.

Yet people with small incomes need a safety net the most. When there is no cushion, a ₹3,000 repair can turn into a loan at a very high rate, and the loan can last longer than the bicycle it paid for. This lesson is about building protection with small amounts, and about where to turn when they are not enough.

## Think in days, not months

Forget six months for now. Ask instead: *how many days could we manage?*

If your essentials are ₹12,000 a month, one day costs ₹400. Every ₹400 you put aside buys **one more day of safety**. ₹2,800 is a week.

```visual
{"type":"bar","title":"What small savings buy at ₹400 a day","unit":"number","x":["₹2,000","₹5,000","₹10,000","₹20,000"],"xLabel":"Money saved","series":[{"name":"Days of essentials","values":[5,12.5,25,50]}]}
```

The first target is ₹2,000. It will pay for medicine, a bus ticket home or a repair. Many people never have to borrow again once they always keep ₹5,000.

## Finding money when there is hardly any

You cannot cut what is not there. So look for money that already passes through your hands.

1. **Save on earning days.** If you are paid daily, put aside ₹20 before you go home. At 25 working days, that is ₹500 a month.
2. **Save on good days.** Overtime, tips, a festival bonus, a good harvest: put half away the same day.
3. **Claim what is yours.** Check ration cards, scholarships, pensions, maternity benefits and health schemes. Your local Common Service Centre or panchayat office can help.
4. **Stop hidden losses.** Bank charges, late fees, unused recharges and small daily interest take more than you think.
5. **Buy together.** Two or three families can share a sack of rice at a better price.

## Where to keep it

At home it is easy to spend, lose or be asked for. Good places are:

| Place | Why it helps |
|---|---|
| **Basic savings account** | No minimum balance, insured, free withdrawals each month |
| **Post office savings or RD** | Post offices are everywhere, and an RD starts at ₹100 a month |
| **Self-help group (SHG)** | Weekly saving with people you know, and fair small loans |

A **self-help group** is usually ten to twenty people, often women, who save a small sum every week and lend to one another. After some months, banks may lend to the group at a fair rate. Ask at your bank, the panchayat, or the state rural livelihood mission.

Be careful with private "chit funds" or schemes that are not registered. A registered chit fund has papers from the state's Registrar of Chits. If the organiser cannot show them, or promises very high returns, stay away. Many families have lost everything this way.

## Low-cost protection

A small safety net becomes much stronger when cheap insurance stands behind it. The government runs these schemes through banks:

- **PM Suraksha Bima (PMSBY):** accident cover of ₹2 lakh for ₹20 a year
- **PM Jeevan Jyoti (PMJJBY):** life cover of ₹2 lakh for ₹436 a year
- **Ayushman Bharat (PM-JAY):** free hospital treatment up to ₹5 lakh a year for eligible families, and for everyone aged 70 or older

The first two cost ₹456 a year together, about ₹38 a month. Ask your bank to switch on the yearly payment. Check whether your family has an Ayushman card before anyone falls ill, not after.

## Worked example: Meena and Suresh

Meena cooks in three homes and Suresh does daily wage work. Together they earn about ₹22,000. Essentials cost ₹19,500.

They begin like this:

- Suresh puts ₹20 into a box on each working day. On Saturday it goes to the bank: **₹500 a month**.
- Meena joins a self-help group and saves ₹100 a week: **about ₹430 a month**.
- They take the two government insurance policies each: **₹76 a month** for both.
- Half of Meena's Diwali bonus goes to the bank: **₹3,000**.

After one year they have about ₹11,000 in savings and ₹4 lakh of accident cover each year for the two of them. That is about 17 days of essentials. When Suresh injures his hand and cannot work for ten days, they manage without the moneylender.

A year earlier, the same injury would have meant a loan of ₹6,000 at 5% a **month**. That is ₹300 every month just in interest.

## If you must borrow

Sometimes there is no other way. The order in which you try matters a great deal.

```visual
{"type":"flow","title":"Try these in order","steps":[{"title":"No-cost help","text":"Employer's advance, family, a hospital's social worker, a payment plan."},{"title":"Your group","text":"A self-help group or cooperative society."},{"title":"Bank gold loan","text":"Usually far cheaper than a card or an app."},{"title":"Never","text":"Unknown loan apps and lenders without papers."}]}
```

**Always ask three questions:** How much will I receive in hand? How much will I pay back in total? What happens if I am late?

"Only 5%" may mean 5% a *month*, which is 60% a year. Some lenders quote interest per week. Turn everything into rupees: "If I take ₹10,000 today, how many rupees do I pay back, and by when?"

Unknown loan apps are especially dangerous. They may take a large fee first, demand repayment in seven days, and threaten the people in your phone's contact list. If this happens to you, do not pay more out of fear. Report it at **1930** or cybercrime.gov.in.

Hospitals often have a social worker, charity beds or a fund for poor patients. Trust hospitals in several states must reserve some beds. Ask before you borrow.

## Saying no to relatives

When people know that you have savings, they ask. Refusing feels unkind. Two sentences can help: "The money is locked in the bank until June." Or: "I can give ₹200, but I cannot lend." Protecting ₹5,000 protects your children, too.

## Questions people ask

**Isn't it better to pay back my debt first?** Keep a tiny buffer of ₹1,000 to ₹2,000, and pay the costliest loan with everything else. Without a buffer, you will borrow again.

**I save, and then something always takes it.** Then it is working. Without those savings, you would have borrowed. Start again the next day, without blaming yourself.

**How can I ever reach three months?** Perhaps slowly, and perhaps when a child starts to earn or a loan ends. A family with 30 days of safety is already far better off than one with none.

## Common mistakes

- **Believing that small amounts are useless.**
- **Joining an unregistered scheme** because a neighbour did.
- **Letting insurance lapse** because the bank account was empty on the payment day. For the two bank schemes this is usually at the end of May.
- **Comparing yourself with people who earn five times as much.**

## Try this today

Put ₹20 aside now. Then ask at your bank whether PMSBY and PMJJBY are active on your account.

## Key takeaways

- Count your safety in days. Each day has a price you can reach.
- Save on earning days and on good days, before you go home.
- Use a basic bank account, the post office or a self-help group.
- Two government policies cost about ₹456 a year together.
- If you must borrow, compare the total rupees to be repaid, and avoid unknown apps.
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'Where to Keep Your Emergency Fund: The Three-Layer Method',
  description = 'Divide the money by how fast you might need it, so that some is ready at midnight and the rest still earns a fair return.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
Imagine two mistakes. Anil keeps his whole emergency fund of ₹4,00,000 in a savings account at 2.5%. It is always ready, but it earns ₹10,000 a year when it could earn far more. Bina has everything in one five-year tax-saving deposit at a good rate. When her father is taken to hospital on a Sunday night, she cannot reach a single rupee.

Both are half right. The solution is not to choose between speed and return, but to split the money into **layers**.

## Three layers

| Layer | How quickly? | How much? | Where? |
|---|---|---|---|
| **1. Now** | Minutes, day or night | 10% to 15% | Savings account with card and UPI, a little cash |
| **2. Today** | The same day | 35% to 45% | Fixed deposits you can break online, or a sweep-in account |
| **3. This week** | One to three working days | 40% to 50% | Deposits at a second bank, or a liquid fund |

The idea is simple: no emergency needs six months of expenses at midnight. The first hour needs a hospital deposit. The first week needs bills. The first month needs groceries and rent.

```visual
{"type":"flow","title":"Money arrives when it is needed","steps":[{"title":"First hour","text":"Layer 1: card, UPI or cash"},{"title":"First day","text":"Layer 2: break one deposit online"},{"title":"First week","text":"Layer 3: withdraw or redeem, before the others run out"}]}
```

## Layer 1: Now

Keep enough for the first hour of trouble, often ₹25,000 to ₹50,000. Use a savings account in a **different bank** from your salary account if possible. When one bank's app is down, the other one works.

Keep a little cash at home, perhaps ₹3,000 to ₹5,000. In a flood, a power cut or a network failure, cash still works.

Your partner should be able to use this layer without you. A joint account that either person can operate solves this neatly.

## Layer 2: Today

Several small fixed deposits are better than a large one. If you need ₹40,000, you break one of ₹50,000 and leave the others alone. Check three points before opening them:

1. Can I break it **online, at any hour**?
2. How large is the penalty? 0.5% to 1% less interest is common.
3. Is it a normal deposit? A five-year **tax-saving FD cannot be broken**.

A sweep-in account does much the same automatically. The Saving category explains how it works.

## Layer 3: This week

This is the largest part, and you are least likely to need it. It can wait one to three days, so it may sit in another bank or in a **liquid fund**, which lends for very short periods to the government, banks and companies.

A liquid fund usually pays out on the next working day. Many also offer an instant withdrawal of up to ₹50,000 a day, or 90% of the value if that is lower. It is low risk, but it is not a bank deposit and it is not insured. If that worries you, use fixed deposits here too. The difference in return is small.

## Worked example: Shalini's ₹4,00,000

| Layer | Where | Amount |
|---|---|---|
| Now | ₹5,000 cash, ₹45,000 in a joint savings account | ₹50,000 |
| Today | Three online FDs of ₹50,000 | ₹1,50,000 |
| This week | FDs at a second bank or a liquid fund | ₹2,00,000 |

```visual
{"type":"share","title":"Shalini's fund by speed","unit":"inr","parts":[{"name":"Now","value":50000},{"name":"Today","value":150000},{"name":"This week","value":200000}]}
```

What does it earn? About ₹1,100 on the savings account at 2.5%, and about ₹22,750 on ₹3,50,000 at 6.5%. That is close to **₹24,000 a year**, against ₹10,000 if everything stayed in savings. And she can still pay ₹50,000 at midnight and ₹2,00,000 by the next day.

Now test it. Her husband needs an operation, and the hospital asks for ₹80,000 on Saturday evening.

- **7:30 p.m.** She pays ₹45,000 from the joint account.
- **7:40 p.m.** She breaks one FD in the app. ₹50,000 arrives in minutes. She pays the remaining ₹35,000.
- **Monday.** The insurance is approved. The hospital returns most of the deposit.
- **The following week.** She opens a new ₹50,000 FD.

Nothing had to be sold, nobody had to be called, and no loan was needed.

## Insurance has limits here too

Bank deposits are insured up to ₹5 lakh per person per bank. If your fund is larger, spread it. Even below that limit, two banks are better than one, because a bank under restrictions may take weeks to release your money.

## What does not belong here

- **Shares and equity funds.** They can be down 30% in the month when you lose your job.
- **PPF, EPF and NPS.** Withdrawals have conditions and take time.
- **Tax-saving FDs and other locked products.**
- **Gold jewellery.** You can sell it or borrow against it, but its price moves, and it carries feelings.
- **Money lent to others.**
- **Long-term debt funds.** Their value can fall when rates rise.

These may be good for other goals. They are poor at being ready.

## A test you should really do

Once a year, run a **fire drill**. It takes ten minutes.

1. Log in to each account. Does the password still work?
2. Withdraw ₹500 from Layer 1 with the card.
3. Check that the "break deposit" button exists in the app and read the terms.
4. Take ₹1,000 out of Layer 3 and note how long it takes.
5. Ask your partner to do step 1 without your help.

Most people find one problem: an expired card, an old phone number, a blocked login. It is much better to find it on a calm Sunday.

## Questions people ask

**My fund is only ₹40,000. Do I need three layers?** No. Keep it all in Layers 1 and 2. Add the third when you pass about three months of expenses.

**Is a sweep-in account enough by itself?** For many people, yes. Just keep some money at a second bank as well.

**Should I chase half a percent more?** On ₹2,00,000 that is ₹1,000 a year before tax. Speed and simplicity are worth more.

**What about tax?** Interest on deposits is taxed every year. A liquid fund is taxed only when you take money out. For most people in lower slabs, the difference is small.

## Common mistakes

- **One large FD** instead of several small ones.
- **Everything behind one app and one phone.** If the phone is stolen, you have nothing.
- **Forgetting Sundays and holidays.** Test what works at the weekend.
- **Not telling your family** where the money is.

## Try this today

Write down how much you could pay *right now*, at this minute, without borrowing. Then how much by tomorrow. If the first figure is under ₹25,000 or all of it is in one bank, fix that first.

## Key takeaways

- Split the fund by speed: now, today and this week.
- Use several small deposits that you can break online.
- Keep money in at least two banks, and a little cash at home.
- Never use locked or risky products for this money.
- Run a ten-minute drill each year with your partner.
$md$
WHERE slug = 'the-3-tier-emergency-liquidity-pyramid';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'emergency-fund'),
  'Emergency Fund or Insurance? How the Two Work Together',
  'emergency-fund-or-insurance',
  'Some risks are cheap enough to pay for yourself. Others could ruin you. Learn which tool handles which, and how to choose cover with your fund in mind.',
  $md$
"I have good insurance, so I don't need savings." "I have savings, so I don't need insurance." Both sentences sound sensible, and both are wrong. An emergency fund and insurance protect you from different things. With only one of them, there is a hole in your roof.

## Two questions about every risk

1. **How often could it happen?**
2. **How much could it cost?**

| | Costs little | Could cost a fortune |
|---|---|---|
| **Happens often** | Budget and sinking fund: servicing, medicines | Avoid or reduce it: change the habit |
| **Happens rarely** | **Emergency fund:** a broken fridge, a cracked tooth | **Insurance:** a major operation, an early death, a fire |

The rule behind the table is: **insure what you could not pay for, and pay for the rest yourself.**

An insurance company has to cover its costs and make a profit. For small, likely events you pay it more than you get back on average. But for a rare event that costs ₹20 lakh, a premium of ₹15,000 is a bargain, because no emergency fund can carry that.

## What each one can and cannot do

**An emergency fund** pays for anything, at once and without questions. But it is limited. Once it is gone, it is gone.

**Insurance** can pay far more than you will ever save. But it pays only for what the policy names, after a claim, sometimes weeks later, and with some items left out.

So they need each other. A typical hospital bill shows how.

```visual
{"type":"share","title":"Who pays a ₹3,20,000 hospital bill?","unit":"inr","parts":[{"name":"Health insurance","value":285000},{"name":"Emergency fund: items not covered","value":23000},{"name":"Emergency fund: travel, tests, meals","value":12000}],"caption":"An example. The hospital may also ask for a deposit before the insurer approves the claim."}
```

Insurance pays the part that would have broken the family. The fund pays the ₹35,000 that insurance does not cover, and the deposit on the first night.

## Matching risks with tools

| Risk | First line | Second line |
|---|---|---|
| Hospital stay | Health insurance | Fund for uncovered items |
| Death of an earner | Term life insurance | Fund for the first months, until the claim is paid |
| Accident that stops you from working | Accident or disability cover | Fund for the waiting time |
| Job loss | **Emergency fund** | Lower costs |
| Damage to others by your vehicle | Third-party insurance, required by law | None: it could be crores |
| Small dent in the car | Fund or budget | Insurance, if it is worth losing the bonus |
| Phone breaks | Fund or budget | None |
| Fire or flood at home | Home insurance | Fund for a place to stay |

Look at **job loss**. Hardly any insurance in India covers it well. Policies that claim to do so are usually narrow: they pay a few loan instalments, and only for certain reasons. For this risk your fund is the only real protection.

## How your fund lets you buy cheaper insurance

Many policies have a **deductible**: the part you pay before the insurer begins. A higher deductible means a lower premium. If you have savings, you can carry a larger deductible and pay less each year.

Suppose you compare two ways to have ₹25 lakh of health cover. The premiums are only examples.

- A single policy of ₹25 lakh: ₹24,000 a year
- A ₹5 lakh policy for ₹12,000, plus a **super top-up** of ₹20 lakh that begins after ₹5 lakh, for ₹3,500: ₹15,500 a year

The second saves ₹8,500 a year for similar protection. It works because the base policy, or your fund, handles the first part.

The same idea applies to cars. If you agree to pay the first ₹7,500 of any repair yourself, the premium falls. That makes sense only if you can really find ₹7,500 without borrowing.

## And how insurance keeps your fund smaller

Without health insurance, you would need an emergency fund large enough for an operation, perhaps ₹10 lakh or more. With good cover, six months of expenses is enough. For most families, ₹15,000 to ₹25,000 a year for health insurance "replaces" several lakhs of savings that they do not have.

This tells you the order:

```visual
{"type":"flow","title":"Build protection in this order","steps":[{"title":"Starter fund","text":"About one month of essentials"},{"title":"Health cover","text":"For everyone at home"},{"title":"Term life cover","text":"If anyone depends on your income"},{"title":"Full fund","text":"Three to twelve months"},{"title":"Extras","text":"Accident, home, super top-up"}]}
```

If you wait to insure until your fund is full, one illness in the meantime can wipe out everything.

## Worked example: two families, one accident

Two brothers live in the same building. Each has ₹3,00,000 in savings. Both fall from a scooter in the same month, and both need surgery for ₹2,40,000 and six weeks without work. Neither is paid while at home. Each household needs ₹40,000 a month.

**Vivek** has no insurance. He pays ₹2,40,000 and six weeks of costs, ₹60,000. His fund is empty. Three years of saving are gone.

**Vinod** pays ₹11,000 a year for health insurance. The insurer pays ₹2,18,000. He pays ₹22,000 and ₹60,000 of living costs. He still has **₹2,18,000**, and refills the rest in a year.

The insurance did not make Vinod richer. It made his bad month *small*.

## Insurance you can probably skip

Your emergency fund already covers these:

- extended warranties for televisions and phones
- screen protection plans
- "card protection" sold by phone
- loan protection plans added without your clear agreement
- separate policies for single illnesses you have only seen in adverts

Before you buy any of them, ask: *if this happened, could I pay for it from my fund?* If so, you do not need it.

## Insurance you should not skip

- **Health cover** for each member of the family
- **Term life cover** if others depend on your income
- **Third-party motor insurance**, which the law requires
- **Accident or disability cover** if you work with your hands or alone

## Questions people ask

**My employer insures me. Is that enough?** It is a good start. But it ends when the job ends, which may be the very time you are ill or without income. A small policy of your own closes the gap.

**I never claimed in ten years. Was it wasted?** No. You also do not regret that your house did not burn down. You paid for ten years of not having to worry.

**Should I take the claim or pay a small amount myself?** For cars, compare the repair cost with the no-claim bonus you would lose. For hospital bills, claim.

## Common mistakes

- **Insuring the phone and not the family.**
- **Choosing a high deductible without savings.**
- **Buying insurance as an investment.** Policies that promise both usually do neither well.
- **Hiding an illness on the form.** It can make the policy useless when you need it.

## Try this today

List five things that could go wrong in your home. Next to each, write "budget", "fund" or "insurance". If a large one has nothing beside it, you have found your next step.

## Key takeaways

- Insure what could ruin you, and pay for small things yourself.
- Insurance is strong but slow and limited. A fund is quick but small.
- Job loss is a risk only your fund can handle.
- Savings let you choose a higher deductible and pay lower premiums.
- Get basic health and life cover before the fund is full.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'emergency-fund'),
  'An Emergency Plan for Your Whole Family',
  'emergency-plan-for-your-family',
  'Money helps only if someone can find it and use it. Prepare documents, roles and a first-hour checklist before you need them.',
  $md$
It is 2 a.m. The person who "handles everything" is unconscious in an ambulance. The insurance card is somewhere. The bank password is in their head. The other parent stands in the corridor with a phone at 6% battery and a crying child.

The family has ₹3 lakh in savings. At this moment, it might as well be on the moon.

An emergency fund is only half of a safety net. The other half is a **plan** that works even if you are not the one carrying it out.

## What must exist before the emergency

```visual
{"type":"flow","title":"Four things, one weekend","steps":[{"title":"Access","text":"Someone else can use part of the money."},{"title":"Papers","text":"One folder, known to two people."},{"title":"Roles","text":"Who calls, who pays, who stays with the children."},{"title":"Practice","text":"A short drill once a year."}]}
```

## Access: who can pay if you cannot?

Check your home with one question: *if I were unreachable for two weeks, how much could my partner or parents use?* In many families, the honest answer is "whatever is in their purse".

To fix it:

1. **A joint account.** Choose "either or survivor", so that each person can use it alone. Keep at least two weeks of expenses there.
2. **A card and login of their own.** Not yours. Sharing PINs breaks the bank's rules and causes trouble later.
3. **An add-on credit card** with a low limit, if you use cards, for hospital deposits.
4. **Nominees** on every account and policy. A nomination helps after a death. A joint account helps during an illness.

If your parents are older, ask whether they want to add you to one account. Have this talk while everyone is well. It is about helping and not about taking over.

## Papers: the emergency folder

Use a real folder and a copy on an encrypted drive or in DigiLocker.

**On the first page**, for the first hour:
- names, birth dates and blood groups
- allergies, regular medicines and doses, and existing illnesses
- the family doctor's number
- health insurance: company, policy number, helpline
- two people to call

**Behind it**
- copies of Aadhaar and PAN cards
- insurance policies
- a list of banks, deposits and loans, without passwords
- rent agreement or property papers, and vehicle papers
- school contacts
- a copy of the will, or a note saying where it is

Put a photo of the first page on each adult's phone. Many phones can also show medical details and emergency contacts on the **locked screen**. Fill that in for everyone tonight.

## Numbers to save

| Number | For |
|---|---|
| **112** | Police, fire and ambulance: one number for all emergencies |
| **108** | Ambulance in many states |
| **1930** | Money lost to cyber fraud |
| **181** | Women's helpline |
| **1098** | Children in danger |
| **14416** | Tele-MANAS, for mental health |
| **14567** | Elder Line, for older people |

Teach children 112 and your phone number by heart. A phone can be locked or lost.

## Roles: who does what

Under stress, people all do the same thing or nothing at all. Decide in advance.

- **Person A** goes with the patient and takes the folder.
- **Person B** calls the insurer and handles payments.
- **Person C**, perhaps a neighbour or a grandparent, stays with the children.

If you live alone, choose one friend nearby. Give them a spare key and the first page of the folder, and offer the same in return.

## The hospital: what to do first

If a hospital stay is planned, inform the insurer about two to three days earlier. In an emergency, inform it as soon as possible and normally within 24 hours.

1. Say at the desk, "We have health insurance, please start the **cashless** request."
2. Hand over the insurance card, photo ID and any earlier reports.
3. Ask which **room category** the policy allows. A more expensive room can reduce the whole claim, not only the room charge.
4. Keep every bill, prescription and report, including those from before and after the stay.
5. Pay a deposit if required, and ask for a receipt.

If the hospital does not offer cashless treatment, pay and claim the money back later. That is another reason to have a fund.

In a life-threatening emergency, a hospital must give first treatment and may not refuse because you cannot pay in advance.

## Worked example: the Pillai family's Sunday

The Pillais spend one Sunday morning on this. They find:

- The joint account has ₹1,200 in it. They move ₹40,000 there.
- The health policy still lists an old phone number. They change it.
- Grandmother's medicines are known only to her daughter. They write them down.
- Both parents always assumed that the other one had the car papers.

Three months later, Mr Pillai collapses at work. A colleague calls the number shown on his locked phone. Mrs Pillai goes to the hospital with the folder. Cashless approval takes two hours. The neighbour collects the children from school.

It is still a terrible day. But nobody has to search a cupboard for a policy, and nobody borrows money at night.

## Other emergencies

**A flood, cyclone or earthquake.** Keep a small bag ready: water, torch, power bank, medicines for a week, copies of papers in a plastic cover, some cash. Agree on a meeting place outside your home.

**A sudden death.** The family needs several original death certificates, and time. A list of accounts and policies saves months. The lesson on estate planning covers this.

**A family member abroad or in another city.** Keep ₹15,000 to ₹25,000 for urgent travel as part of the fund. Last-minute tickets are expensive.

**Someone who earns loses their job.** Tell the family early. Children notice worry, and silence frightens them more than facts do.

## Talking about it without fear

Some relatives feel that talking about bad events invites them. Try a gentle beginning: "Neighbours had trouble finding their papers last month. I would like us to be ready." Put it on the same day every year, for example the first Sunday after a festival, and finish with a good lunch.

Children can take part. Let them colour the list of phone numbers. A plan makes them feel safer.

## Questions people ask

**Is it safe to put all this in one folder?** Leave out PINs, passwords and signed blank cheques. A list of accounts alone does not let anyone take money.

**What if I live far from my parents?** Find one trusted neighbour, one doctor and one hospital near them. Save the numbers. Check that their insurance is accepted there.

**How often should we update it?** Once a year, and after a new policy, medicine, account or baby.

## Common mistakes

- **One person knows everything.** That person is also the one who may fall ill.
- **Papers in a bank locker**, which is closed at night.
- **A policy bought but never explained** to the rest of the family.
- **Old phone numbers** with the bank or the insurer.

## Try this today

Fill in the medical and contact details on your phone's locked screen. Then send your partner or a parent a photo of your health insurance card.

## Key takeaways

- Money that only one person can reach is not a family's safety net.
- Keep two weeks of expenses in a joint account.
- One folder, two people who know it, and no passwords inside.
- Decide in advance who goes, who pays and who stays.
- Ask for cashless treatment at once, and check the room category.
$md$,
  'INTERMEDIATE', 6, 7, TRUE
);

UPDATE lessons SET
  title = 'Using the Fund in a Crisis, Then Building It Back',
  description = 'A step-by-step plan for the first ninety days without income, and a clear order for rebuilding afterwards.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
You saved for years. Now the day has come: the company is closing your department. You have ₹2,40,000 and a hundred thoughts at once. How you use the fund in the next weeks will decide whether it lasts four months or seven.

This lesson has two halves: **making the money last**, and **building it back**.

## The first 48 hours

Do only four things.

1. **Count.** Write down the fund, your final salary, unused leave and any severance pay. Then list the instalments and bills of the next 60 days.
2. **Check your health cover.** Employer insurance often ends on your last day. Ask whether you can move to an individual policy with the same insurer, and apply before the cover stops.
3. **Tell your household.** Everyone needs to know so that everyone can help.
4. **Do not make any large decision.** Do not sell investments, withdraw your EPF or sign a loan in a panic.

## Switch to your lean budget

Every month of normal spending costs you weeks of safety.

Dev has ₹2,40,000. His family normally spends ₹55,000 a month. The essentials alone are ₹34,000.

```visual
{"type":"bar","title":"How long does ₹2,40,000 last?","unit":"number","x":["Normal spending","Lean budget"],"series":[{"name":"Months","values":[4.4,7.1]}],"caption":"₹55,000 a month compared with ₹34,000."}
```

By switching in the first week, Dev gains nearly **three extra months**. If he waits for two months, he will have spent ₹1,10,000 already, and the remaining ₹1,30,000 lasts less than four.

The hard part is not the maths. It is admitting on day one that this may take a while. If you find work in three weeks, you have lost nothing except a few restaurant meals.

## Pay yourself a salary

Do not take money out whenever you need it. On the 1st of each month, transfer your lean amount from the fund to your spending account, exactly like a salary. When it is used up, you wait for the next one. You will always know how many "salaries" are left.

## What to pause and what to protect

| Pause | Keep going |
|---|---|
| Monthly investments. Pause them, do not sell | Health and life insurance |
| Extra loan payments | Minimum on every loan and card |
| Trips, shopping, subscriptions | Rent, food, school |
| Gifts and big functions | Medicines and check-ups |

Most fund houses let you pause a monthly plan for some months without a penalty. Your existing units stay invested.

Never let health insurance lapse to save a premium. That would mean two risks at the same time.

## Talk to lenders early

If you can see that an instalment will be missed in two months, call now. Before you default, banks can often change the plan: a lower instalment over a longer time, or a short break in which interest still runs. After several missed payments, your options shrink and your credit record suffers.

Ask three things: *What will it cost in total? How will it be reported to the credit bureaus? Can I have it in writing?*

## If the fund runs low

Use what comes next in this order, from cheapest to most harmful:

1. Extra income: part-time work, freelancing, selling things you do not need
2. A loan against a fixed deposit, usually 1% to 2% above the FD's own rate
3. Selling a part of your investments, starting with the least volatile
4. A gold loan from a bank
5. An EPF withdrawal, within the rules. This hurts your old age
6. A personal loan
7. Credit cards and apps, only for a matter of life and health

Set a **warning line** in advance. For Dev it is two months of lean budget, ₹68,000. When the fund reaches it, he accepts work that is not ideal instead of waiting for the perfect offer.

## Worked example: Dev's five months

- **Month 1:** he switches to the lean budget, moves the family to a personal health policy and pauses investments.
- **Months 1 to 3:** ₹34,000 a month leaves the fund. ₹1,38,000 remains.
- **Month 4:** weekend teaching brings in ₹12,000. Only ₹22,000 leaves the fund. ₹1,16,000 remains.
- **Month 5:** the same again. ₹94,000 remains. A new job starts.

```visual
{"type":"line","title":"Dev's fund, down and up again","unit":"inr","x":["0","1","2","3","4","5","6","7","8","9","10","11","12","13"],"xLabel":"Months since losing the job","series":[{"name":"Emergency fund","values":[240000,206000,172000,138000,116000,94000,112000,130000,148000,166000,184000,202000,220000,240000]}]}
```

He never reached his warning line and did not sell or borrow anything.

## Building it back

When income returns, there is a strong wish to go back to normal at once, or to "catch up" on investments. Wait. Until the fund is full again, you are as exposed as you were before.

**The order after a crisis:**

1. Clear any costly debt you took.
2. Refill the fund to one month, then to three.
3. Restart your investments at a lower level.
4. Fill the fund completely.
5. Return to full investing.

The easiest method: **live on the lean budget for a few more months.** You are already used to it. Dev's new pay is ₹58,000. He raises spending from ₹34,000 to ₹40,000 and sends ₹18,000 a month to the fund. The missing ₹1,46,000 is back in just over eight months. Then he relaxes the budget.

## Raise the target every year

A fund that was right three years ago is probably too small today. Prices rise and families grow.

$$\text{New target} = \text{Old target} \times (1 + \text{inflation})^{\text{years}}$$

At 6% inflation, ₹2,40,000 must become about **₹2,85,800** after three years to cover the same months. Interest earned by the fund will provide part of this. If deposits earn 5% after tax, the fund grows to about ₹2,77,800, and you only add the small difference.

Do not use this formula blindly. Once a year, add up your real essentials again. A new baby or a new loan changes the number far more than inflation does.

## What did the crisis teach you?

When things are calm again, sit down for half an hour and ask:

- Which cost surprised us?
- What did we not miss at all? Perhaps it never needs to return.
- Was six months enough? How long did the search really take?
- Who helped us? Whom could we help?
- What would have made the first week easier?

Families often come out of such a period with a lower cost of living and a clearer sense of what matters.

## Questions people ask

**Should I invest my severance pay?** Not until you have a new job. First it extends your safety.

**Is it bad to be without a job for months?** It is common, and it says little about you. Keep a daily routine, apply for a fixed number of jobs each week, and accept help. If the worry becomes too heavy, Tele-MANAS on 14416 is free.

**Can I use the fund to start a business?** The part above your family's six months, yes. The rest, no.

## Common mistakes

- **Hiding the job loss** and spending as before.
- **Stopping insurance** to save money.
- **Selling long-term investments first** because it feels quick.
- **Never rebuilding.** The second emergency then hits an empty account.

## Try this today

Write your lean budget now, while all is well. Divide your emergency fund by it. That is how many months you really have.

## Key takeaways

- Switch to a lean budget in the first week, not the third month.
- Pay yourself a fixed monthly amount from the fund.
- Pause investments, but keep insurance and minimum payments.
- Contact lenders before you miss an instalment.
- Rebuild before you return to full investing, and update the target every year.
$md$
WHERE slug = 'replenishing-and-inflation-indexing-your-emergency-fund';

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
    s := 'building-your-emergency-fund';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What should you base the size of your emergency fund on?',
        'In an emergency you stop the extras. What must be covered are essentials and instalments.',
        2, ARRAY['Your yearly salary', 'Your essential monthly costs', 'Your credit card limit', 'The price of your home']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Which quality matters most for an emergency fund?',
        'The fund''s job is to be there on the day you need it. The return comes second.',
        1, ARRAY['It is safe and quick to reach', 'It earns the highest return', 'It cannot be withdrawn for five years', 'It rises and falls with the market']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have ₹90,000 of card debt at 42% and no savings. What is a good first step?',
        'A small buffer stops the next surprise from going back on the card. Then the costly debt goes first.',
        4, ARRAY['Build six months of savings before paying any debt', 'Invest in shares to earn more than 42%', 'Borrow from another card', 'Save a small buffer of about ₹10,000, then attack the debt']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why split emergency money into several fixed deposits?',
        'Breaking a small deposit costs little. The rest continues without a penalty.',
        3, ARRAY['The government pays a bonus for each deposit', 'Each deposit becomes tax-free', 'You can break one and leave the others earning', 'Banks do not allow large deposits']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Essentials cost ₹28,000 a month and Arif''s family depends on his salary. What is a fair target?',
        'Six months is a common target when others depend on you: 6 × ₹28,000 = ₹1,68,000.',
        2, ARRAY['₹28,000', '₹1,68,000', '₹56,000', '₹10,00,000']);

    s := 'what-qualifies-as-a-true-financial-emergency';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which set of questions tests for a real emergency?',
        'All three must be true. A single no means that another source of money fits better.',
        4, ARRAY['Cheap, quick and easy', 'Popular, new and useful', 'Taxable, insured and expected', 'Unexpected, necessary and urgent']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Your yearly vehicle insurance is due next week. Where should the money come from?',
        'It is due on a known date every year, so it is not unexpected.',
        3, ARRAY['The emergency fund', 'A cash loan on a credit card', 'A sinking fund or your monthly plan', 'Selling shares']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Your work laptop dies. A used one for ₹30,000 would do the job, and you would love a new one for ₹90,000. What fits the test?',
        'The emergency is being able to work. The upgrade is a wish and should wait for its own savings.',
        2, ARRAY['Use ₹90,000 from the fund', 'Use ₹30,000 from the fund', 'Use nothing and stop working', 'Buy both to be safe']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Insurance covers most of a hospital bill, and ₹15,000 is left. You have an emergency fund and a credit card at 42%. What is best?',
        'This is exactly what the fund is for. Protecting it by paying 42% interest makes no sense.',
        1, ARRAY['Pay from the fund and refill it over the next months', 'Pay the minimum on the card to protect the fund', 'Take an app loan', 'Leave the bill unpaid']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'A shop says, "Offer ends tonight." What does that make it?',
        'The urgency was created by the seller. Nothing bad happens if you do not buy.',
        4, ARRAY['An urgent need', 'A reason to use half of the fund', 'An investment', 'A sales method, not an emergency']);

    s := 'sizing-your-emergency-fund-3-vs-6-vs-12-months';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which cost should be left out when you work out one month of core costs?',
        'Count only what you would still pay if your income stopped.',
        2, ARRAY['The minimum on your car loan', 'A streaming subscription you would cancel', 'Your parents'' medicines', 'Cooking gas']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Start with 3 months. Lila is the only earner, has two children and runs her own shop. How many months does the guide suggest?',
        '3 + 1 (only income) + 1 (children) + 3 (own business) = 8 months.',
        1, ARRAY['8 months', '3 months', '5 months', '12 months']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Core cost is ₹35,000 and the target is 6 months. Paying off a loan lowers the core cost to ₹30,000. What happens to the target?',
        '6 × ₹35,000 = ₹2,10,000 and 6 × ₹30,000 = ₹1,80,000. The difference is ₹30,000.',
        4, ARRAY['It falls by ₹5,000', 'It stays the same', 'It rises by ₹30,000', 'It falls by ₹30,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which of these truly lowers the number of months you need?',
        'A second steady income reduces the risk. The others may not be there when you need them.',
        3, ARRAY['A high credit card limit', 'A promise from a friend', 'A partner whose steady income covers the essentials', 'Shares that have risen this year']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Omar has 18 months of expenses in deposits and no retirement savings. What is the best advice?',
        'Being too safe today can create a problem later. Money above the target needs a new job.',
        2, ARRAY['Add six more months to be safe', 'Keep the target amount and move the rest to long-term goals', 'Put the whole fund into shares', 'Close the deposits and buy a car']);

    s := 'emergency-fund-on-a-small-income';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Essentials cost ₹9,000 a month. About how many days does ₹3,000 cover?',
        '₹9,000 ÷ 30 = ₹300 a day. ₹3,000 ÷ ₹300 = 10 days.',
        4, ARRAY['3 days', '30 days', '1 day', '10 days']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A lender says "only 4% a month". What does that mean over a year, without compounding?',
        '4% × 12 months = 48% a year. Always ask whether a rate is monthly or yearly.',
        3, ARRAY['4%', '12%', '48%', '40%']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which place is a safe home for small savings?',
        'Bank deposits are insured, and a basic account has no low balance penalty.',
        2, ARRAY['An unregistered scheme that doubles your money', 'A basic savings account with no minimum balance', 'An unknown loan app', 'A shopkeeper who keeps it without papers']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What do the government schemes PMSBY and PMJJBY provide?',
        'Each gives cover of ₹2 lakh, for ₹20 and ₹436 a year, through your bank account.',
        1, ARRAY['Low-cost accident and life insurance', 'Free loans for weddings', 'Guaranteed jobs', 'Higher bank interest']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You need ₹8,000 for medicine today. Which should you try first?',
        'Help without interest comes first. Costly and unknown lenders come last or not at all.',
        4, ARRAY['An app that promises money in five minutes', 'A moneylender at 5% a month', 'A cash loan on a credit card', 'An advance from your employer or a hospital payment plan']);

    s := 'the-3-tier-emergency-liquidity-pyramid';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What belongs in the "Now" layer?',
        'The first layer must work within minutes, also at night or during a network failure.',
        2, ARRAY['A five-year tax-saving FD', 'A savings account with a card, and a little cash', 'An equity fund', 'PPF']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Why should Layer 2 have three FDs of ₹50,000 instead of one of ₹1,50,000?',
        'Breaking a deposit costs some interest. Small ones limit the loss.',
        1, ARRAY['You break only what you need, and the rest keeps earning', 'Three deposits earn three times the interest', 'One large deposit cannot have a nominee', 'Smaller deposits are not taxed']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which statement about liquid funds is correct?',
        'A liquid fund lends for short periods. It is usually steady, but it is not a bank deposit.',
        4, ARRAY['They are insured up to ₹5 lakh', 'Their money is locked for three years', 'They invest mainly in shares', 'They are low risk but not covered by deposit insurance']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What is the purpose of a yearly fire drill for your fund?',
        'A quick test shows whether the money can be reached, also by your partner.',
        3, ARRAY['To move everything into savings', 'To earn a higher rate', 'To find problems such as blocked logins before a real emergency', 'To compare your fund with your friends'' funds']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You need ₹70,000 on Sunday evening and have ₹50,000 in savings. Which second source is likely to work at once?',
        'Many banks let you break a normal FD online at any hour. Exchanges are closed on Sunday, and the others are locked.',
        2, ARRAY['PPF', 'An FD that can be broken in the app', 'A tax-saving FD', 'Shares sold on the exchange']);

    s := 'emergency-fund-or-insurance';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Which risk is best handled by insurance?',
        'Insurance fits events that are rare and too costly for your own savings.',
        4, ARRAY['A mixer that stops working', 'Yearly scooter servicing', 'A cracked phone screen', 'A rare operation that could cost ₹15 lakh']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which risk depends mainly on your emergency fund?',
        'Job loss is hardly insurable in a useful way, so savings must cover it.',
        3, ARRAY['Injuring someone with your car', 'A major heart operation', 'Losing your job', 'The early death of a parent who earns']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What does a higher deductible do?',
        'It is a good choice only if your savings can pay the deductible.',
        2, ARRAY['It raises both the premium and the cover', 'It lowers the premium, but you pay more of a claim yourself', 'It removes all waiting periods', 'It makes the policy tax-free']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'A shop offers a two-year extended warranty on a ₹9,000 mixer. What is a sensible test?',
        'Small costs you can carry yourself do not need insurance.',
        1, ARRAY['Could I replace it from my own savings if it broke?', 'Is the salesperson friendly?', 'Is the warranty popular?', 'Does it come with a gift?']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why should health cover come before a full six-month fund?',
        'Building a full fund takes time. Cheap cover protects you while you save.',
        4, ARRAY['The fund earns no interest', 'Insurers refuse people who have savings', 'The fund cannot be used for hospital bills', 'One illness could use up all the savings you are building']);

    s := 'emergency-plan-for-your-family';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which kind of joint account lets either person use the money alone?',
        'With "either or survivor", one signature or login is enough. That matters when the other person is ill.',
        2, ARRAY['Jointly by all', 'Either or survivor', 'Fixed deposit only', 'Minor account']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What should not be placed in the emergency folder?',
        'The folder tells people what exists and whom to call. It should not open your accounts.',
        1, ARRAY['Banking passwords and PINs', 'The health policy number', 'A list of medicines', 'The doctor''s phone number']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why should you check the room category before admission?',
        'Many policies cut other charges in the same proportion when you choose a room above the limit.',
        4, ARRAY['Doctors work only in certain rooms', 'It changes the blood group test', 'Insurance pays only for general wards', 'A costlier room than the policy allows can reduce the whole claim']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which number works for police, fire and ambulance across India?',
        '112 is the common emergency number. The others are for cyber fraud, children and mental health.',
        3, ARRAY['1930', '1098', '112', '14416']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is the difference between a nominee and a joint holder in an emergency?',
        'If you are ill but alive, a nominee cannot use your account. A joint holder can.',
        2, ARRAY['They are exactly the same', 'A joint holder can use the account now; a nominee matters only after a death', 'A nominee can withdraw at any time', 'A joint holder has rights only after a death']);

    s := 'replenishing-and-inflation-indexing-your-emergency-fund';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You lose your job. When should you switch to a lean budget?',
        'Early cuts add months of safety. If you find work quickly, you have lost very little.',
        4, ARRAY['When half of the fund is gone', 'After three months', 'Only if the fund runs out', 'In the first week']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A fund of ₹1,80,000 meets lean costs of ₹30,000 a month, and part-time work brings in ₹10,000. How long does it last?',
        'Only ₹20,000 a month leaves the fund. ₹1,80,000 ÷ ₹20,000 = 9 months.',
        3, ARRAY['6 months', '4.5 months', '9 months', '18 months']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which payment should you keep making during a crisis?',
        'Losing health cover adds a second, much larger risk. The others can be paused.',
        2, ARRAY['Extra payments on the home loan', 'Health insurance premiums', 'New monthly investments', 'Streaming subscriptions']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'You expect to miss a loan instalment in two months. What is best?',
        'Lenders have more options before a default, and your credit record stays safer.',
        1, ARRAY['Contact the lender now and ask for options in writing', 'Wait for the bank to call', 'Take an app loan to pay it', 'Change your phone number']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Income has returned after a crisis, but the fund is nearly empty and you took a costly loan. What comes first?',
        'Costly debt and an empty fund are the biggest dangers. Full investing can wait a few months.',
        4, ARRAY['Double your investments to catch up', 'Book a holiday to recover', 'Prepay the home loan', 'Clear the costly loan and rebuild a basic buffer']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
