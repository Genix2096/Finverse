-- ============================================================
-- FinVerse — V40: Longer credit score lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Credit Scores Explained: How to Build and Protect Yours',
  description = 'What a credit score is, who looks at it, and how to grow a good one from nothing.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Two colleagues with the same salary apply for the same home loan of ₹40 lakh. One is offered 8.0%, the other 8.8%. Over twenty years, that gap is worth about ₹4.8 lakh. The bank never met either of them. It looked at one number: their **credit score**.

You may never have asked for this number, but it follows you. This lesson shows what it is, how it is made and how to make it work for you.

## What is a credit score?

It is a number between **300 and 900** that estimates how likely you are to repay on time. Higher is better. It is calculated by **credit bureaus**: companies that collect records from banks and lenders. India has four: TransUnion CIBIL, Experian, Equifax and CRIF High Mark. Many people say "CIBIL score" for all of them, as some people say "Xerox" for every photocopy.

Each bureau uses its own formula, so your four scores may differ by some points. That is normal.

| Score | What lenders usually think |
|---|---|
| 750 to 900 | Good. Faster approval and better rates |
| 700 to 749 | Fine. Most loans are possible |
| 650 to 699 | Doubtful. Higher rates or more questions |
| Below 650 | Difficult. Many applications refused |
| NH, NA or −1 | No history yet. This is not the same as a bad score |

Each lender draws its own lines, so treat the table as a guide.

## Who looks at it?

Banks and finance companies look when you ask for a loan or a card. Some insurers, landlords and employers may ask for your consent to look as well. The score helps to decide three things: *yes or no*, *how much*, and *at what price*.

It does not measure your worth or your wealth. A rich person who forgets bills can have a poor score, and a person with a small salary who pays on time can have an excellent one. Your income, savings, religion and marriage are not part of it.

## How the record is made

```visual
{"type":"flow","title":"From your payment to your score","steps":[{"title":"You pay, or you do not","text":"A card bill, a loan instalment, a pay-later due."},{"title":"The lender reports it","text":"Now on four fixed dates every month."},{"title":"Bureaus update","text":"Your report changes."},{"title":"The score is worked out","text":"When a lender, or you, ask for it."}]}
```

Since July 2026, lenders report four times a month instead of twice. Good behaviour shows up sooner, and so do mistakes.

## Building a score from nothing

If you have never borrowed, there is nothing to judge. Here are safe ways to begin.

1. **A simple credit card without a yearly fee.** Use it for one regular bill and pay the full amount by autopay.
2. **A card backed by a fixed deposit.** If banks refuse you, place a deposit of perhaps ₹20,000 and receive a card with a similar limit. The deposit keeps earning interest.
3. **A small loan that you need anyway**, such as for a two-wheeler, repaid on time.

Do **not** borrow only to build a score. A loan you do not need costs real money. With a card paid in full, you get the same record for free.

A first score usually appears after about six months of activity.

## Worked example: Tanvi begins

Tanvi is 23 and has no credit history. In January she gets a card backed by a ₹20,000 deposit. She links her phone bill and one subscription, about ₹900 a month, and sets autopay for the full amount. Then she puts the card in a drawer.

After eight months she has a score of 742. After two years with no missed payment, she is above 770, and her bank offers her a normal card without a yearly fee. In all that time she has paid **₹0 in interest**.

She did nothing clever. She did one small thing, on time, 24 times.

## How to protect it

- **Pay on time, every time.** This matters more than anything else. Autopay is your best friend.
- **Use only part of your limit.** Under 30% is a common guide.
- **Apply rarely.** Every application leaves a mark.
- **Keep old accounts open** if they cost nothing.
- **Check your report** at least twice a year.

Forgetting is a more common reason for damage than lack of money. A ₹340 bill on a card you no longer use can hurt as much as a large one.

## Does checking lower it?

No. When *you* look, it is a **soft enquiry** and has no effect. When a lender looks because you applied, it is a **hard enquiry**, and several in a short time can lower the score a little. So look as often as you like.

You have the right to one free full report every year from **each** of the four bureaus, on their own websites. Many banking apps show a score too. Before you use an unknown "free score" website, read what it will do with your data. Many exist to sell you loans.

## Paying for a better score

You will see adverts: "We raise your score in 7 days." Do not pay. Nobody can delete correct information from your report. If something is wrong, you can have it corrected yourself for free. A later lesson shows how. If something is right, only time and good payments help.

## Questions people ask

**Does my salary affect my score?** No. The bank looks at income separately when it decides how much you can borrow.

**Does my spouse's score affect mine?** Only if you share a loan or card.

**Do rent, UPI payments or a debit card count?** Normally they do not. Some bureaus have begun to accept rent data, but do not rely on it.

**How long do mistakes stay?** Payment records are kept for years. But their effect fades, and good recent behaviour counts for more.

**Is 900 the goal?** No. Above about 750 to 780, most lenders already give their best terms. Chasing the last points is a hobby and not a need.

## Common mistakes

- **Believing that no loan means a good score.** It means no score.
- **Carrying a balance "to build credit".** It only costs interest.
- **Applying to five lenders in one week.**
- **Lending your name** for a friend's phone on EMI. If they do not pay, it is your record.

## Try this today

Get your free report from one bureau's own website. Do not worry about the number yet. Just check that every loan and card on it is really yours.

## Key takeaways

- A credit score from 300 to 900 estimates how likely you are to repay.
- It affects whether you get a loan and what it costs.
- Paying on time is the most important habit.
- A card paid in full builds a history for free.
- Checking your own score never lowers it.
$md$
WHERE slug = 'how-to-build-and-protect-cibil-score';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'credit-score'),
  'Your First Credit Card: Choosing It and the First Six Months',
  'first-credit-card-guide',
  'Decide whether you are ready, compare cards without falling for the gifts, and set yours up so that mistakes are unlikely.',
  $md$
A smiling person at a mall desk offers you a free bag. All you have to do is fill in a small form for a "lifetime free" card with "amazing rewards". Ten minutes later you have a bag worth ₹300 and a product you know nothing about.

There is a better way to get a first card. It takes half an hour and can save you thousands.

## Are you ready?

Answer honestly:

1. Do I have a regular income?
2. Do I usually have money left at the end of the month?
3. Do I have at least one month of expenses saved?
4. Do I pay my other bills on time?

Four times yes: a card can be useful. If one answer is no, wait a few months. A card makes good habits better and bad habits expensive.

You do not need a card in order to be an adult. UPI and a debit card do almost everything. The two main reasons for having one are to build a **credit history** and to get better **protection** when you buy online or travel.

## Read the offer like an adult

| What the advert says | What to look up |
|---|---|
| "Lifetime free" | Is there really no yearly fee, or only if you spend enough? |
| "5% cashback" | On which shops, and up to how many rupees a month? |
| "Welcome gift of ₹2,000" | How much must I spend first? Is there a joining fee? |
| "Free lounge access" | How many visits, and after how much spending? |
| "Low interest" | Per month or per year? |

Every bank must give you a page called the **Most Important Terms and Conditions** (MITC) or a key facts statement. Look for five numbers: yearly fee, interest rate, late fee, cash withdrawal fee and foreign currency fee.

Suppose Card A has no yearly fee and gives 1% back. Card B costs ₹1,000 plus GST, so ₹1,180, and gives 2% back. You spend ₹8,000 a month, or ₹96,000 a year.

- Card A: ₹960 back, no fee = **+₹960**
- Card B: ₹1,920 back − ₹1,180 = **+₹740**

The "better" card is worse for you. For a first card, simple and free is nearly always right.

## Applying the smart way

- **Apply to one bank**, ideally the one where your salary arrives. It already knows you.
- **Use the official website or branch**, not a link in a message.
- **State your true income.**
- **Do not apply to five banks at once.** Each application is recorded.
- **If you are refused**, ask why. A card backed by a fixed deposit is a good second route.

No bank asks for your PIN, your CVV or an advance payment to approve a card.

## The day it arrives

```visual
{"type":"flow","title":"Set it up in 15 minutes","steps":[{"title":"Autopay","text":"Link your account and choose \"total amount due\"."},{"title":"Limits","text":"Lower the online limit. Switch off foreign and tap payments if you do not need them."},{"title":"Alerts","text":"SMS and app for every transaction."},{"title":"Dates","text":"Put the statement date and due date in your calendar."}]}
```

If you never activate the card, the bank must ask you before keeping it open, and must close it if you do not agree. If you change your mind, say so in writing.

## The first six months

Treat it as a training period.

**Months 1 and 2:** put one small regular bill on the card, such as your phone. Check that autopay works. Do not trust it until you have seen it happen once.

**Months 3 and 4:** add groceries or fuel, things you buy anyway. Once a week, compare the card total with the money in your account.

**Months 5 and 6:** check your credit report. The card should appear, with every payment marked on time.

A simple rule keeps you safe: **never buy anything with the card that you could not pay for today with your debit card.**

## Worked example: two friends

Kabir and Riya get their first cards in the same month, each with a limit of ₹50,000.

**Kabir** sees ₹50,000 as extra money. He buys a phone for ₹32,000 and pays the minimum. By the sixth month he still owes about ₹29,000 and has already paid more than ₹6,000 in interest. He is using almost 60% of his limit, and his score is weak.

**Riya** pays her phone bill and groceries, about ₹7,000 a month, in full. She uses 14% of her limit. After six months her score is 755. She has paid nothing and earned ₹420 in cashback.

```visual
{"type":"bar","title":"Six months with the same card","unit":"inr","x":["Kabir","Riya"],"series":[{"name":"Interest paid","values":[6450,0]},{"name":"Cashback earned","values":[320,420]}],"caption":"An example with interest of 3.5% a month."}
```

The card did not decide this. The first purchase did.

## If something goes wrong

**The card is lost:** block it at once in the app or by phone, and then ask for a new one.

**You see a payment you did not make:** report it the same day. The sooner you report, the better you are protected.

**You missed the due date:** pay the full amount immediately. A payment is reported as past due only when it is more than three days late. Call and ask politely whether the bank will cancel the fee. For a first time, many do.

**You overspent and cannot pay in full:** pay as much as you can, not just the minimum, and stop using the card until it is clear. Ask the bank whether it can turn the balance into instalments at a lower rate, and compare the total cost.

## Questions people ask

**What limit should I ask for?** Two to three times your normal monthly spending on the card is enough. A higher limit makes your usage look lower, but it can tempt you.

**Should I take a second card?** Not in the first year. One card, well used, is enough to build a record.

**My parents say that credit cards are dangerous.** They have probably seen someone get into trouble, and that does happen. Show them your autopay setting.

**Can a student get a card?** Some banks offer one against a fixed deposit, or as an add-on to a parent's card. An add-on card may not build *your own* history.

## Common mistakes

- **Choosing a card for its gift.**
- **Setting autopay for the minimum.**
- **Saving the card on every shopping app.**
- **Withdrawing cash.** It costs a fee and interest from the first day.
- **Forgetting the card exists**, together with its yearly fee.

## Try this today

If you have a card, check the autopay setting now. If you are thinking about one, write down what you would use it for. If the answer is "to buy things I cannot afford yet", wait.

## Key takeaways

- Get a card only if you already pay your bills on time.
- Choose a simple card with no yearly fee, and compare benefits in rupees.
- Apply to one bank only.
- Set autopay for the total due on the first day.
- Use it for things you would buy anyway, and check your report after six months.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'What Shapes Your Credit Score: The Five Parts',
  description = 'Payment record, use of limits, age, mix and new applications: how each one works and which deserve your attention.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
Your score moved from 768 to 741 and you have no idea why. You paid everything on time. Did you do something wrong?

Bureaus do not publish their exact formulas. But they tell us which things matter, and roughly in what order. Once you know the five parts, most changes stop being a mystery.

## The five parts at a glance

| Part | Question behind it | Importance |
|---|---|---|
| **1. Payment record** | Do you pay on time? | Highest |
| **2. Use of limits** | How much of your available credit do you use? | High |
| **3. Age** | How long have you handled credit? | Medium |
| **4. Mix** | Do you have more than one type? | Lower |
| **5. New applications** | Are you suddenly looking for a lot of credit? | Lower |

You may see precise percentages online, such as 35% and 30%. They usually come from a foreign scoring model. Use them only as a rough picture, not as Indian rules.

## 1. Payment record

This part carries the most weight. One payment more than a month late can undo a year of good work, and several can shut you out for a long time.

Three details matter:

- **How late?** A few days late is annoying. 30, 60 or 90 days late is progressively worse. At 90 days, a loan is usually classed as a bad loan.
- **How recent?** A slip last month hurts more than one from four years ago.
- **How often?** One mistake looks like an accident. Four look like a pattern.

The amount hardly matters. ₹200 unpaid is still unpaid.

**What to do:** autopay for everything, and a small extra balance in the account from which it leaves.

## 2. Use of limits

This is the share of your card limits that you are using, called **credit utilisation**. If your cards have a total limit of ₹1,00,000 and you owe ₹30,000, it is 30%.

A high share suggests that you depend on credit. A common guide is to stay below 30%, and below 10% is even better before an important loan application.

Unlike the payment record, this part has a short memory. If you bring the balance down, the score usually recovers within a month or two. The next lesson but one explains how to manage it.

## 3. Age

A longer history gives more evidence. The bureaus look at your oldest account and at the average age of all of them.

You cannot speed this up. But you can avoid harming it: do not close your oldest card without a good reason, and do not open many new ones at once, because each lowers the average.

If the oldest card has a high fee, ask the bank to change it to a free version. The history then usually continues.

## 4. Mix

There are two broad kinds of credit:

- **Secured:** backed by something, such as a home, car or gold loan
- **Unsecured:** backed only by your promise, such as cards and personal loans

A person who has managed both looks more experienced. Someone with five personal loans looks riskier. This part is small. **Never take a loan just to improve the mix.**

## 5. New applications

Every time you apply, the lender makes a hard enquiry. One or two a year are normal. Six in a month look like panic.

For a home loan, comparing offers is sensible. Do it within a short period, and first ask for quotes that do not need a formal application. Give your permission to check your report only when you are serious.

## Which part should you work on?

```visual
{"type":"flow","title":"Work from the top down","steps":[{"title":"Anything overdue?","text":"Clear it first. Nothing else helps until then."},{"title":"High balances?","text":"Bring each card below 30%."},{"title":"Errors?","text":"Dispute them, free of charge."},{"title":"Then wait","text":"Age and good payments do the rest."}]}
```

## Worked example: why did Imtiaz lose 27 points?

Imtiaz always pays on time. In March his score fell from 768 to 741. He looks at the five parts:

1. **Payments:** all on time. No change.
2. **Use of limits:** he bought a refrigerator for ₹46,000 on a card with a ₹60,000 limit. Usage jumped from 12% to 77%. **Found it.**
3. **Age:** a new store card lowered his average from six years to four. **A small effect.**
4. **Mix:** no change.
5. **Applications:** one, for the store card. **A small effect.**

He pays off the refrigerator in April. In May his usage is back to 10%, and by June the score is 765. He did not need a "credit repair" service. He needed ten minutes and patience.

```visual
{"type":"line","title":"A drop that repaired itself","unit":"number","x":["Jan","Feb","Mar","Apr","May","Jun"],"series":[{"name":"Imtiaz's score","values":[766,768,741,744,759,765]}],"caption":"An invented example. Real scores react differently for each person."}
```

Now compare that with his cousin, who missed two instalments on a bike loan. His score fell by more than 100 points and took almost two years to recover. The two causes are not equally serious.

## What is not in your score

- salary, savings, investments and property
- debit card and UPI spending
- age, gender, religion, caste, marriage
- where you live
- your own checks of your report

Banks look at income and job separately. So you can have a score of 800 and still be refused, because the instalment would be too high for your salary.

## Myths worth forgetting

**"Closing a card improves the score."** Often it does the opposite. Your total limit shrinks, so your usage goes up.

**"I should leave a small balance unpaid."** No. Pay in full. The bureaus still see that you used the card.

**"Paying a loan early hurts."** Closing a loan may cause a small, short dip. The interest saved is worth far more.

**"My score is fixed for years."** It changes with every report. Six good months make a visible difference.

## Questions people ask

**Why do two apps show different scores?** They may use different bureaus or dates. Watch the direction in *one* app instead of comparing two.

**Which score do banks use?** Often CIBIL, but not always. If your habits are good, all four will be good.

**How long until I reach 750?** From no history, often a year or a little more. After serious missed payments, perhaps two to three years of clean behaviour.

## Common mistakes

- **Working on mix and applications** while a payment is overdue.
- **Checking daily** and worrying about three points.
- **Taking loans for the score.**
- **Closing old cards during a spring clean**, just before a home loan application.

## Try this today

Take each of the five parts and give yourself a mark: good, fair or poor. Choose the highest one on the list that is not "good". That is the only one you need to think about this month.

## Key takeaways

- Paying on time matters most, whatever the amount.
- Use of limits comes second, and it recovers quickly.
- Age grows by itself if you keep old accounts.
- Mix and new applications are minor. Do not borrow to improve them.
- Small ups and downs are normal, so watch the direction.
$md$
WHERE slug = 'the-five-pillars-of-your-cibil-score';

UPDATE lessons SET
  title = 'Credit Utilisation and Billing Dates: Use Your Card Without Hurting Your Score',
  description = 'Why you can pay in full every month and still look heavily in debt, and how one small change in timing fixes it.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
Sneha pays her card bill in full every month. She has never paid a rupee of interest. Yet the bank tells her, "Your card usage is high." How can a card that is always paid look heavily used?

The answer lies in the **date on which the photo is taken**.

## What utilisation means

> Utilisation = balance reported ÷ total limit × 100

If your limit is ₹1,00,000 and the reported balance is ₹60,000, your utilisation is 60%.

Lenders see it as a sign of pressure. Someone who uses 15% has room to breathe. Someone who uses 90% may be one surprise away from missing a payment. A common guide is:

| Utilisation | How it looks |
|---|---|
| Under 10% | Very comfortable |
| 10% to 30% | Healthy |
| 30% to 50% | Getting high |
| Above 50% | A warning sign |

It is counted for each card *and* for all cards together. One card at 95% can hurt, even if the others are empty.

## The photo and the film

Your balance changes all month, like a film. But the bureau gets only photos. The most important one is usually the balance on your **statement date**, when the bank closes the month.

Sneha's limit is ₹1,00,000, and she spends about ₹60,000 a month on household costs. On the statement date, the photo shows ₹60,000. Fifteen days later she pays it all. But the photo has already been sent: 60%.

Since July 2026, lenders send updates four times a month, on fixed dates around the 9th, 16th, 23rd and the end of the month. So the exact figure the bureau sees may depend on your bank and on the calendar. The solution is the same: **keep the balance low through the month and not just after the due date.**

```visual
{"type":"flow","title":"The month of a card","steps":[{"title":"Purchases add up","text":"The balance grows."},{"title":"Statement date","text":"The bank closes the month. This is the usual photo."},{"title":"15 to 20 days","text":"Your free time to pay."},{"title":"Due date","text":"The last day to pay without cost."}]}
```

## The fix: pay part of it earlier

You do not have to spend less. You only need to move a payment.

Sneha now pays ₹40,000 *three days before* the statement date. The photo shows ₹20,000, or **20%**. She pays the remaining ₹20,000 by the due date, as always.

```visual
{"type":"bar","title":"Same spending, different photo","unit":"percent","x":["Pays after the statement","Pays ₹40,000 before it"],"series":[{"name":"Reported utilisation","values":[60,20]}],"caption":"Spending of ₹60,000 on a limit of ₹1,00,000."}
```

Her cost: nothing, except a few days of interest on ₹40,000 in savings, about ₹40.

This is worth doing in the two or three months **before you apply for an important loan**. At other times you can relax, because utilisation has a short memory.

## Four other ways to lower it

1. **Ask for a higher limit** without spending more. At a limit of ₹2,00,000, ₹60,000 is only 30%. Say no if a higher limit would tempt you.
2. **Spread spending over two cards**, if you already have two. Do not open one just for this.
3. **Pay every week.** Some people pay the card each Sunday. The balance never grows, and they never lose track.
4. **Pay large bills another way.** Insurance or school fees by bank transfer keep the card free.

Do not close an unused card without a yearly fee. Its limit counts in your favour.

## A large purchase, step by step

You need a washing machine for ₹45,000, and your limit is ₹75,000. That is 60%.

- **Best:** buy it just *after* the statement date and pay most of it before the next one. You also get the longest free period.
- **Good:** pay ₹30,000 into the card account the day after buying.
- **Be careful:** turning it into an EMI. The whole amount usually blocks your limit at first and frees up slowly with each instalment. Check processing fees and GST too.

Ask yourself whether a home loan or another important application is coming in the next three months. If not, simply buy it and pay on time.

## When your statement date is awkward

Suppose your salary arrives on the 1st, but the due date is the 28th, the emptiest day of the month. Ask your bank to change the billing cycle. RBI rules let you change it at least once. A due date a few days after payday makes autopay much safer.

## Worked example: the Joshis prepare for a home loan

The Joshis plan to apply in June. In February they look at their three cards.

| Card | Limit | Reported | Utilisation |
|---|---|---|---|
| A | ₹1,50,000 | ₹30,000 | 20% |
| B | ₹50,000 | ₹44,000 | **88%** |
| C | ₹1,00,000 | ₹0 | 0% |
| **Total** | **₹3,00,000** | **₹74,000** | **25%** |

The total looks fine. But Card B is nearly full, because all fuel and online shopping run on it.

They move the online shopping to Card C, pay Card B twice a month, and leave everything else alone. In May the picture is:

- Card A: 18%
- Card B: 22%
- Card C: 24%

Total spending is almost unchanged. But no single card looks strained, and the application goes smoothly.

## What utilisation does not do

It does not cause interest. That depends only on whether you pay the full bill by the due date. You can have 80% utilisation and pay no interest, or 10% and pay a lot of it.

So put things in the right order:

1. Pay in full, on time. **Always.**
2. Keep usage under 30%. **Usually.**
3. Adjust the timing. **Only before important applications.**

If you cannot pay in full, forget the photo. Bring down the debt.

## Questions people ask

**Is 0% the best?** Not necessarily. A card that is never used shows no recent activity. One small regular bill is ideal.

**Does a "pay later" account count?** Many are reported as small loans. If you use several, they can clutter your report. Close those you do not need.

**Do add-on cards have their own limit?** They usually share yours, so your family's spending counts in your utilisation.

**Will the higher score last if I pay early only once?** No. The next photo shows the next balance. That is why it matters just before you apply.

## Common mistakes

- **Spending less than you need to** because of a percentage. The aim is timing and not suffering.
- **Paying early once and then forgetting the due date** for the rest.
- **Accepting every limit increase** and growing into it.
- **Looking only at the total** and missing one full card.

## Try this today

Find your statement date in the card app. Then work out your utilisation on the last statement. If it was above 30%, put a reminder in your calendar three days before the next statement date.

## Key takeaways

- Utilisation is the reported balance divided by your limit.
- What counts is mostly the balance on the reporting day, not whether you pay later.
- A payment before the statement date lowers it at once.
- Watch each card as well as the total.
- Paying in full and on time always comes first.
$md$
WHERE slug = 'credit-utilization-ratio-and-billing-cycle-mastery';

UPDATE lessons SET
  title = 'Reading Your Credit Report and Fixing Mistakes',
  description = 'Find your way around the report, spot loans that are not yours, and use the free process that makes lenders correct errors.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
Mahesh applies for a home loan and is refused. Reason: "an unpaid personal loan of ₹85,000". He has never taken a personal loan. Someone else used his PAN three years ago, and nobody told him.

A score is one number. Your **credit report** is the story behind it, and it sometimes contains chapters you did not write. Reading it twice a year takes ten minutes. Finding a mistake on the day you need a loan can cost you the house.

## Getting the report

Each of the four bureaus must give you **one free full report a year**: CIBIL, Experian, Equifax and CRIF High Mark. Go to the bureau's own website. You will need your PAN, date of birth and phone number. If a page asks for card details, look for the free option again.

A good habit: one report every three months, from a different bureau each time. That way you look four times a year for free.

Bureaus also have to send you an alert by SMS or email when a lender looks at your report. If you get such a message and did not apply for anything, act the same day.

## The five sections

```visual
{"type":"flow","title":"Read it in this order","steps":[{"title":"About you","text":"Name, PAN, birth date, addresses, phones"},{"title":"Accounts","text":"Every loan and card, open or closed"},{"title":"Payment history","text":"A month-by-month grid"},{"title":"Enquiries","text":"Who looked, when and why"}]}
```

### 1. About you

Check the spelling, PAN and date of birth. An old address is harmless. An address in a city where you have never lived is a warning.

### 2. Accounts

For each account, look at five things:

| Field | Ask yourself |
|---|---|
| Lender | Do I know this company? |
| Type and date opened | Did I take this loan then? |
| Balance now | Does it match my own records? |
| Status | Is a loan I repaid marked "closed"? |
| Your role | Am I the borrower, joint holder or guarantor? |

Some lenders have names that you may not recognise, because your shopping app or store card is run by a finance company behind the scenes. Search the name before you panic.

### 3. Payment history

You will see a grid with up to 36 months. Each box shows how many days a payment was late, called **DPD**, days past due.

- **000** or **STD:** paid on time
- **030:** 30 days late
- **090** or more: seriously late
- **XXX:** not reported for that month, which is normally harmless

You want a long row of zeros.

### 4. Status words that matter

- **Closed:** paid in full. Good.
- **Settled:** the lender accepted less than you owed. Harmful for years.
- **Written off:** the lender gave up expecting the money. Very harmful.
- **Suit filed:** the case went to court.

If a loan you have fully repaid says "settled", that is an error worth fixing at once.

### 5. Enquiries

This is the list of lenders who looked because of an application. If you see several that you do not know, somebody may be using your identity.

## Fixing a mistake

The process is free. You do not need an agent.

1. **Collect proof:** the closure letter, bank statement, or a letter saying the loan is not yours.
2. **Raise a dispute** on the bureau's website. Mark the exact line. Upload the proof.
3. **Write to the lender too.** The bureau cannot change the entry itself. The lender must confirm.
4. **Note the date and the number.**

They have **30 days** in total. If they take longer, you are entitled to compensation of **₹100 for each day** of delay. If the answer is wrong or does not come, you can complain to the RBI ombudsman, also for free.

A message that works:

> "Account ending 4471 with Lender X is shown as 'settled'. I repaid it in full on 12 May 2025. The closure letter is attached. Please change the status to 'closed' and confirm in writing."

If the error is at one bureau, check the others too. Each has its own copy.

## If a loan is not yours

Someone may have used your documents. Act quickly:

- Raise a dispute with the bureau, and write "not my account: identity misuse".
- Write to the lender's grievance officer and ask for copies of the application.
- Report it at **cybercrime.gov.in** or by calling **1930**, and keep the complaint number.
- Check the other three bureaus.
- Lock your Aadhaar biometrics in the official app.
- Do **not** pay "just a little to stop the calls". It could look as if you accept the debt.

**To prevent it:** write the purpose and date across copies of your PAN and Aadhaar, for example "For flat rental, 14 Jan 2027 only". Share a masked Aadhaar. Do not send documents to unknown loan apps.

## Worked example: Mahesh gets his record back

| Day | What happens |
|---|---|
| 1 | He downloads all four reports. The loan appears in three |
| 2 | He files disputes with all three, and a cybercrime report |
| 4 | He asks the lender for the application. The photo shows another man |
| 24 | The lender admits the fraud |
| 29 | Two bureaus remove the loan |
| 41 | The third one does, 11 days late. He claims 11 × ₹100 = ₹1,100 |

His score rises from 612 to 771. The home loan is approved two months later. If he had read his report once a year, he would have found the problem before he found the flat.

## What cannot be removed

If you really paid late, the record is correct. A dispute will not remove it. Neither will a "credit repair" company, whatever it promises. What helps is a clean record from now on, because recent months count for more.

You can still write to the lender if there was a special reason, such as a hospital stay or a failed autopay that was the bank's fault. Sometimes it agrees to correct the entry.

## Questions people ask

**My closed loan still shows a balance. Is that an error?** Allow a few weeks after closing. With four updates a month it should now appear quickly. If it is wrong after 45 days, dispute it.

**Does a dispute lower my score?** No.

**Must I check all four?** At least once, before a large loan. Lenders do not all use the same bureau.

**Can my report show my bank balance?** No. It shows only borrowing.

## Common mistakes

- **Looking only at the score.** The number can look fine while an error is growing.
- **Throwing away closure letters.** Keep them for at least ten years.
- **Complaining by phone only.**
- **Ignoring a guarantee** you once signed. It is in the report as well.

## Try this today

Download one free report. Count the accounts. Then count the loans and cards you really have. If the two numbers differ, find out why.

## Key takeaways

- You can get one free full report a year from each of four bureaus.
- Check that every account is yours and that repaid loans say "closed".
- Disputes are free and must be answered within 30 days, with ₹100 a day for delays.
- Treat an unknown loan as fraud and act the same day.
- Correct records of late payments cannot be bought away.
$md$
WHERE slug = 'reading-your-credit-report-and-disputing-errors';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'credit-score'),
  'Why Loan Applications Are Refused, and What to Do Next',
  'why-loan-applications-are-refused',
  'A good score is not enough. See how lenders really decide, work out what you can borrow, and prepare before you apply again.',
  $md$
"We regret to inform you…" The message has no reason, or a vague one: "does not meet internal policy". Most people do one of two things next. They apply to three other lenders the same evening, or they give up. Both make things worse.

A refusal is information. If you find the reason, you can usually fix it.

## What lenders check

Your score only opens the door. After that, a lender asks five questions:

1. **Can you pay?** Income, and how much of it is already promised
2. **Will you pay?** Your record so far
3. **Is your income stable?** Time in the job or business
4. **Is everything true?** Documents that match one another
5. **If you cannot pay, what is there?** Property, gold or a guarantor, for secured loans

You can score 800 on the second question and still fail the first.

## The number behind most refusals

Lenders add up your monthly instalments, including the new one, and compare them with your take-home pay. This is the **fixed obligations to income ratio**, or FOIR.

> FOIR = all instalments ÷ take-home pay × 100

Many lenders stop at about **50%**. For smaller incomes it may be 40%, for higher ones 60%.

Suppose you take home ₹60,000 and already pay ₹14,000 in instalments. With a limit of 50%, the total may be ₹30,000. So there is room for a new instalment of **₹16,000**.

At 12% over five years, ₹16,000 a month repays a loan of about **₹7.2 lakh**. If you ask for ₹10 lakh, the answer is no, whatever your score is. If you ask for ₹7 lakh, it may well be yes.

```visual
{"type":"share","title":"How a lender sees ₹60,000 of income","unit":"inr","parts":[{"name":"Existing instalments","value":14000},{"name":"Room for a new one","value":16000},{"name":"Left for living","value":30000}]}
```

This is the lender's limit and not your comfort. You may prefer to stop at 30% to 35%.

## Common reasons and their fixes

| Reason | What you can do | Time needed |
|---|---|---|
| Too many instalments | Close a small loan, ask for less, choose a longer term | Weeks |
| Low score | Clear overdue amounts, lower card balances | 3 to 12 months |
| No credit history | Card against a deposit | 6 to 12 months |
| New job | Wait until six months to a year are complete | Months |
| Documents do not match | Make name and address the same everywhere | Weeks |
| Irregular income | Two to three years of tax returns, bank statements | A year or more |
| Many recent applications | Stop applying for a while | 3 to 6 months |
| Error in your report | Dispute it | About 30 days |
| Problem with the property | Another property, or a legal check | Varies |

Look at the property line. For a home loan the bank also examines the *flat*. Missing approvals or unclear ownership can lead to a refusal that has nothing to do with you. Take that as a warning, and do not look for a less careful bank.

## The first 48 hours after a refusal

```visual
{"type":"flow","title":"Stop, ask, read, plan","steps":[{"title":"Stop","text":"No new applications."},{"title":"Ask","text":"Write to the lender and request the main reason."},{"title":"Read","text":"Get your credit report. It is free."},{"title":"Plan","text":"Fix one thing, then apply to one lender."}]}
```

Lenders have to tell you the main reason if you ask in writing. A polite email is enough:

> "My application number 55210 was declined on 3 December. Please tell me the main reasons, so that I can correct them."

## Worked example: Gita's second try

Gita earns ₹48,000 and asks for ₹6,00,000 for her sister's wedding, over three years at 14%. The instalment would be about ₹20,500. She already pays ₹9,000 for a scooter and a phone.

Her total would be ₹29,500, or **61%** of her pay. Refused.

Gita looks at three options:

1. **A longer term.** Over five years, the instalment is about ₹13,960. Total ₹22,960, or 48%. Possible, but she would pay about ₹2.4 lakh in interest.
2. **Close the phone loan.** ₹11,000 is left. Paying it off frees ₹3,000 a month.
3. **Ask for less.** The family agrees on a smaller wedding: ₹3,00,000.

She does the second and the third. A loan of ₹3,00,000 over three years costs ₹10,250 a month. Together with the scooter at ₹6,000, that is ₹16,250, or **34%**. Approved. Total interest: about ₹69,000, compared with ₹1.4 lakh for her first plan.

The refusal saved Gita from a loan that would have taken almost two thirds of her salary.

## Before you apply next time

**Three months before**
- Check your report at two bureaus.
- Pay card balances down below 30%.
- Avoid new cards, store loans and pay-later accounts.

**One month before**
- Work out your own FOIR, and choose an amount that fits.
- Collect documents: ID, address proof, three payslips, six months of bank statements, two years of tax returns.
- Make sure that your name is spelled the same way on PAN, Aadhaar and bank records.

**In the week itself**
- Compare offers on rate, fees and prepayment terms.
- Apply to **one** lender, starting with your own bank.
- Tell the truth about other loans. They can see them anyway.

## Refused does not mean out of options

If you need a smaller sum, look at safer routes:

- a loan against a fixed deposit, PPF or insurance policy
- a gold loan from a bank
- an advance from your employer
- a cooperative society you belong to
- waiting and saving, if the need is a wish

Adding a co-applicant with an income helps with the numbers. But that person becomes fully responsible as well. The next lesson explains this.

**Stay away** from anyone who promises approval "without CIBIL" for an advance fee, or offers to "arrange" payslips. The first is usually fraud. The second makes *you* the one who commits it.

## If you think it was unfair

A lender may refuse for business reasons. It may not refuse because of your religion, caste or gender. If you suspect this, or if it will not give any reason, use the bank's complaint process.

## Questions people ask

**Does a refusal lower my score?** The refusal itself is not recorded. But the enquiry is, and that can cost a few points.

**How long should I wait before I apply again?** Until the reason is gone. Three to six months is common.

**My score is 790. Why was I refused?** Probably because of income, instalments, job time or documents. Ask.

**Should I ask for more than I need, in case they cut it?** No. A higher request is more likely to be refused.

## Common mistakes

- **Applying again the same evening** elsewhere.
- **Hiding an existing loan** on the form.
- **Changing jobs in the middle of the process.**
- **Accepting a much worse offer** out of frustration.

## Try this today

Add up your monthly instalments and divide by your take-home pay. If the result is above 40%, your next goal is to close a loan and not to open one.

## Key takeaways

- Lenders look at income and existing instalments, not only at the score.
- Many stop when all instalments reach about half of your take-home pay.
- After a refusal: stop applying, ask for the reason, read your report.
- Asking for less or closing a small loan often solves the problem.
- Never pay in advance for a promised approval.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'credit-score'),
  'Joint Loans and Being a Guarantor: What Your Signature Really Means',
  'joint-loans-and-being-a-guarantor',
  'Signing for someone else can cost as much as borrowing yourself. Learn the differences, the risks and how to say no kindly.',
  $md$
"It's only a formality. Just sign here. I will pay everything myself." Your cousin means it. He really does. Then the shop closes, the instalments stop, and the bank calls *you*.

When you sign for another person's loan, you are not giving a character reference. You are promising to pay. This lesson explains what each role means, before you hold the pen.

## Four different roles

| Role | Do you own what is bought? | Must you repay? | On your credit report? |
|---|---|---|---|
| **Co-borrower** | Often, if your name is on the property | Yes, from the first instalment | Yes |
| **Guarantor** | No | Yes, if the borrower does not | Yes |
| **Add-on card holder** | No | The main holder must | Usually only the main holder's |
| **Reference** | No | No | No |

The word "guarantor" sounds distant, but in Indian law a guarantor's duty is as wide as the borrower's, unless the contract says otherwise. The bank does **not** have to try everything against the borrower first. It can come to you directly, for the full amount.

## What it does to you even if all goes well

People think of guarantees only when something goes wrong. But they affect you from the first day:

1. **Your own borrowing shrinks.** Lenders may count the loan as yours. If you guaranteed an instalment of ₹18,000, a bank can treat ₹18,000 of your income as already taken.
2. **Your credit report shows it** for as long as the loan runs.
3. **You cannot simply leave.** You are released only if the bank agrees, usually when someone equally good takes your place.

For a home loan, that could be twenty years.

## And if it goes wrong

```visual
{"type":"flow","title":"How a guarantee turns into your debt","steps":[{"title":"Missed payment","text":"You may not even hear about it."},{"title":"Report","text":"The delay can appear on your record too."},{"title":"Demand","text":"The bank asks you for the overdue amount, or all of it."},{"title":"Recovery","text":"Legal steps can reach your savings and property."}]}
```

If you pay, you have the legal right to get the money back from the borrower. But a person who could not pay the bank can rarely pay you.

## When joint borrowing makes sense

It is not always a bad idea. Husband and wife often take a home loan together for good reasons:

- two incomes allow a larger loan
- some lenders offer women a slightly lower rate
- both own the home
- in the old tax system, each can claim deductions on their own share

The key point is **balance**: both owe, and both own. If you are a co-borrower but your name is not on the property papers, you have the debt without the asset. Do not agree to that without a very good reason.

## Worked example: Sameer's signature

Sameer earns ₹70,000 and has no loans. He becomes a guarantor for his friend's business loan of ₹10,00,000, with an instalment of ₹22,000.

**Two years later** he applies for a home loan. At a limit of 50%, he could carry instalments of ₹35,000. But the bank counts his friend's ₹22,000. So only ₹13,000 is left.

At 8.5% over 20 years:

- ₹35,000 a month repays about **₹40.3 lakh**
- ₹13,000 a month repays about **₹15 lakh**

```visual
{"type":"bar","title":"Home loan Sameer can get","unit":"inr","x":["Without the guarantee","With it"],"series":[{"name":"Largest loan","values":[4033000,1498000]}],"caption":"50% limit on instalments, 8.5% a year, 20 years. Lenders treat guarantees differently."}
```

His friend never missed a payment. The guarantee still cost Sameer the flat he wanted.

## Questions to ask before you sign

1. **Could I pay this whole loan myself?** If not, do not sign.
2. **Would I give this person the money as a gift?** If you would not, think again.
3. **Why does the bank want a guarantor?** It has seen the numbers and wants more security. What does it know?
4. **What is the loan for, and what is the plan if it fails?**
5. **Do I need to borrow in the coming years?**
6. **Does my partner agree?** It affects them as well.

## If you decide to help

- **Limit it.** Ask the bank for a guarantee capped at a fixed amount. Some agree.
- **Read the word "continuing".** A continuing guarantee may also cover future borrowing.
- **Get copies** of everything you sign.
- **Get access.** Ask for loan statements, or an SMS alert when a payment is made.
- **Write a simple agreement** with the borrower about what happens if you have to pay.
- **Ask for an end date.** For example, that the bank should review your release after three years of clean payments.
- **Check your credit report** every few months.

## Other ways to help

You can care about someone and still say no. Often there is a better kind of help:

- give or lend a smaller sum that you can afford to lose
- help them prepare documents or a business plan
- help them build their own credit record
- go with them to a bank to ask about government-backed loans that need no guarantor, for example for small businesses or for study
- let them stay with you for some months to save rent

## How to say no

The hardest part is the conversation. A clear, kind sentence works better than a long excuse.

> "I have a rule that I never sign for loans, for anyone. It is not about you. Let me help you in another way."

> "My home loan application would be refused if I sign. I can't do it."

Say it soon. Every day of "let me think about it" raises their hope. A real friend may be disappointed, but will understand.

## If you have already signed

1. Find out the present balance and whether all payments are up to date.
2. Ask the borrower to inform you *before* a payment is missed.
3. If trouble starts, talk to the bank together, early. A longer term may prevent a default.
4. If the borrower's situation has improved, ask the bank to release you.
5. If the bank demands payment, do not ignore it. Get legal advice quickly.

If a marriage ends, a joint loan does **not** end with it. The bank can still ask either person for everything. Settle who pays, and get the bank's written agreement to any change.

## Questions people ask

**Is a guarantor's duty over when the borrower dies?** Not automatically. The loan may still have to be repaid, from the estate, by insurance or by you. Ask whether the loan is insured.

**Can I be a guarantor without income?** Banks usually want proof of income. If one does not ask, be careful.

**My employer asks me to sign for a colleague in the credit society.** This is common, and the same rules apply. Be sure that you could pay your share.

## Common mistakes

- **Signing at the branch in five minutes** without reading.
- **Believing that the bank must first sell the borrower's property.**
- **Thinking "it is not my loan"**, so there is no need to watch it.
- **Lending your PAN or Aadhaar** so that someone can buy a phone on instalments. Then you are the borrower.

## Try this today

Look at the "ownership" field for every account in your credit report. If you find the word "guarantor" or "joint", check that you know the balance and that payments are on time.

## Key takeaways

- A guarantor can be asked to repay the full loan.
- The guarantee can reduce your own borrowing, even if nothing goes wrong.
- For joint loans, your name should be on the asset as well as on the debt.
- Sign only if you could and would pay the whole amount.
- Saying no kindly and early is better than losing both money and friendship.
$md$,
  'INTERMEDIATE', 6, 7, TRUE
);

UPDATE lessons SET
  title = 'Rebuilding Damaged Credit and Avoiding the Settlement Trap',
  description = 'A calm two-year plan for a low score, the difference between "closed" and "settled", and your rights when recovery agents call.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
A score of 580 can feel like a life sentence. It is not. It is a photograph of a bad period. Bureaus give more weight to recent behaviour, so every clean month pushes the old ones further into the background.

But the way out takes patience, and the road has one large trap: the tempting offer to **settle**.

## First, stop the damage

Nothing improves while payments are still being missed. Before you think about points:

1. List every debt with its balance, rate, instalment and days overdue.
2. Work out what you can really pay each month after essentials.
3. Bring the accounts that are **30 to 60 days late** up to date first. They are about to become much worse.
4. If it does not fit, talk to the lenders before the next due date.

## Ask for restructuring, not silence

Many lenders will change a loan if you ask early and explain: a longer term, a lower instalment, or a short pause. Restructuring may be marked in your report, and it can cost more interest. But it is far better than months of missed payments.

Take proof with you: a termination letter, hospital bills, bank statements. Suggest a figure that you can keep. A promise broken after two months closes the door.

## Closed, settled, written off

These three words decide how the next lender sees you.

| Status | What happened | Effect |
|---|---|---|
| **Closed** | You paid everything | Good |
| **Settled** | The lender accepted less and stopped | A clear warning for years |
| **Written off** | The lender gave up expecting it | Worst. The debt still exists |

## The settlement offer

After months of missed payments, someone calls: "You owe ₹1,50,000. Pay ₹70,000 today and it is finished." It sounds like a gift of ₹80,000.

What the caller may not mention:

- Your report will say "settled", often for about seven years.
- Many banks will refuse a home loan or a card during that time, or charge more.
- The ₹80,000 that was forgiven may have tax consequences for some borrowers.
- If you do not get the terms in writing, the rest may be demanded later.

```visual
{"type":"flow","title":"Before you say yes to a settlement","steps":[{"title":"Can I pay in full?","text":"Even over 24 months? Then choose that."},{"title":"Ask for a plan","text":"No new interest, full repayment, status \"closed\"."},{"title":"Only if impossible","text":"Negotiate, and get it in writing first."},{"title":"Pay by bank","text":"To the lender's own account. Keep the proof."}]}
```

A settlement is not always wrong. If you have lost your income for a long time and cannot pay, it ends the calls and the growing interest. It is a last resort and not a discount.

**If you settled in the past**, you can often pay the forgiven amount later and ask the lender to change the status to "closed". Get its written agreement *before* you pay.

## Worked example: Suman's choice

Suman owes ₹1,50,000 on a card after an illness. She has a new job and can pay ₹8,000 a month. There are two offers:

- **Settle:** pay ₹75,000 now, borrowed from her brother.
- **Plan:** a personal loan from the same bank at 16% over 24 months, about ₹7,345 a month, to repay the card in full. Total: about ₹1,76,300.

The plan costs about ₹1,01,000 more than the settlement. But Suman hopes to buy a flat in four years, with a loan of ₹30 lakh. If a damaged record makes that loan even 1% more expensive, she would pay about ₹4.6 lakh more over 20 years, if she gets it at all.

For Suman, paying in full is cheaper in the long run. For someone with no income and no plan to borrow, the answer could be different.

## The two-year rebuild

```visual
{"type":"timeline","title":"What to do and when","unitLabel":"Month","rows":[{"name":"Bring overdue accounts up to date","start":0,"end":3},{"name":"Correct errors in reports","start":0,"end":2},{"name":"Card backed by a deposit, paid in full","start":3,"end":24},{"name":"No other applications","start":0,"end":18},{"name":"Check the report","start":6,"end":24,"note":"every 6 months"}]}
```

**Months 0 to 3:** clear what is overdue. Dispute errors. Set up autopay for everything that remains.

**Months 3 to 24:** get a card backed by a fixed deposit. Use it for a single small bill and pay it in full. This adds a fresh row of "on time" every month.

**Months 6 to 24:** bring down other balances. Keep usage under 30%.

**After 24 months:** many people who started below 600 are above 700. Then apply for one small product with your own bank.

There are no shortcuts, but there is a clear direction. The last three months always count for more than three months from four years ago.

## Your rights when agents call

Owing money is not a crime, and you do not lose your dignity. Under RBI rules, recovery agents:

- may call or visit only between **8 a.m. and 7 p.m.**
- must identify themselves and carry an authorisation
- may not threaten, insult or use force
- may not tell your relatives, neighbours or employer about your debt to shame you
- may not contact people from your phone's contact list

If they break these rules, note the date, time, number and words. Record the call where possible. Complain in writing to the bank, then to the RBI ombudsman. For threats, call the police on 112.

**Pay only the lender itself**, by bank transfer. Never hand cash to an agent without an official receipt.

## Beware of "debt relief" companies

Some firms tell you to stop paying your lenders and to pay *them* a monthly fee while they "negotiate". Your score collapses, interest grows, and you can be sued. Everything they offer, you can ask the bank for yourself, at no cost.

Free help exists. Some banks support credit counselling centres that are independent. Ask your bank or look for one near you.

## Look after yourself

Debt is heavy, and shame makes it heavier. Tell one person you trust. Eat, sleep and go outside. If you ever feel that there is no way out, call **Tele-MANAS on 14416**, free at any hour. Every debt can be dealt with. You cannot be replaced.

## Questions people ask

**How long do missed payments stay on the report?** They are kept for years, but the grid shows mainly the last 36 months, and their weight falls over time.

**Will paying a written-off loan help?** Yes. The status improves to "closed" or "post write-off closed", and the legal risk ends.

**Can a very old debt still be collected?** For court cases there are time limits, often three years from the last payment or written acknowledgement. The rules are detailed, so take advice before you pay or sign anything about an old debt.

**Should I move money so that the bank cannot take it?** Do not hide assets. But a bank where you have both a loan and an account may use your balance for overdue amounts. Many people receive their salary in another bank for that reason.

## Common mistakes

- **Agreeing on the phone** and paying the same hour.
- **Taking an app loan to pay another loan.**
- **Trying to repair the score** while two accounts are still overdue.
- **Closing every card in anger**, which removes useful history.

## Try this today

Write all your debts on one page and mark the ones that are less than 60 days overdue. Choose the first one you can bring up to date, and call that lender tomorrow morning.

## Key takeaways

- Bring recent overdue accounts up to date before anything else.
- "Settled" is not "closed", and it can block loans for years.
- Get every agreement in writing before you pay.
- A deposit-backed card and two clean years rebuild most records.
- Agents must follow rules, and you can complain for free.
$md$
WHERE slug = 'rebuilding-damaged-credit-and-avoiding-settlement-traps';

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
    s := 'how-to-build-and-protect-cibil-score';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does a credit score try to estimate?',
        'Income and savings are not part of the score. Your record of repaying is.',
        2, ARRAY['How much you earn', 'How likely you are to repay on time', 'How much you have saved', 'How much tax you owe']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Raj has never had a loan or a card. What will a lender most likely see?',
        'Without borrowing there is nothing to judge. It is not a bad score, just an empty record.',
        1, ARRAY['No credit history', 'A score of 900', 'A score of 300', 'A record of missed payments']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What happens to your score when you check it yourself?',
        'Your own check is a soft enquiry. Only applications to lenders leave a hard enquiry.',
        4, ARRAY['It falls by 10 points', 'It rises', 'It is hidden for a month', 'Nothing']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What is the cheapest safe way to build a credit history?',
        'Full payment on time creates the record and costs no interest.',
        3, ARRAY['Carry a small unpaid balance every month', 'Take a personal loan you do not need', 'Use a no-fee card for a small bill and pay it in full', 'Pay a company to raise the score']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A company promises to remove correct late payments from your report for ₹5,000. What should you think?',
        'Correct information cannot simply be deleted. Mistakes can be corrected by you for free.',
        2, ARRAY['It is a normal service', 'It cannot do so, and you should not pay', 'It works only for scores above 700', 'It is required before a home loan']);

    s := 'first-credit-card-guide';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the best reason to get a first credit card?',
        'A card is a payment tool. The limit is a loan and not income.',
        4, ARRAY['To buy things you cannot afford yet', 'To receive a free bag', 'To have extra income', 'To build a credit history with spending you would do anyway']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A card costs ₹590 a year including GST and gives 1% back. How much must you spend in a year just to cover the fee?',
        '₹590 ÷ 1% = ₹59,000. Below that, a free card is better.',
        3, ARRAY['₹5,900', '₹590', '₹59,000', '₹1,18,000']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which autopay setting is the right one?',
        'Paying the total avoids interest and late fees. The minimum leads to costly debt.',
        2, ARRAY['Minimum amount due', 'Total amount due', 'Half of the bill', 'No autopay, to stay flexible']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why should you not apply for five cards in one week?',
        'Many applications in a short time look like a sign of money trouble.',
        1, ARRAY['Each application is recorded and can lower your score', 'Banks share your PIN', 'You would have to pay five times the tax', 'It is against the law']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'A caller offers instant card approval for a ₹999 "processing payment". What is this?',
        'Banks do not ask for an advance payment by phone to approve a card.',
        4, ARRAY['A normal bank rule', 'A government fee', 'A refundable deposit at every bank', 'A likely fraud']);

    s := 'the-five-pillars-of-your-cibil-score';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which part has the greatest influence on your score?',
        'The payment record matters most. Salary is not part of the score at all.',
        2, ARRAY['Having several types of loans', 'Paying on time', 'Your salary', 'The number of banks you use']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your score fell after a large card purchase, although you paid on time. What is the likely reason?',
        'A high share of the limit lowers the score. It usually recovers once the balance falls.',
        1, ARRAY['Your use of the card limit went up', 'The bank reported your salary', 'The purchase was made online', 'Your account became too old']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why can closing an old card lower your score?',
        'With a smaller total limit, the same spending is a larger share. An old account also adds to the age of your history.',
        4, ARRAY['It counts as a missed payment', 'It triggers a tax notice', 'It deletes your other loans', 'It reduces your total limit and may shorten your history']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You have a late payment and want a better score. What should you do first?',
        'Nothing else helps while a payment is overdue.',
        3, ARRAY['Take a gold loan to improve the mix', 'Open two more cards', 'Clear what is overdue', 'Close all accounts']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which item is not used in your credit score?',
        'Bureaus look at borrowing and repayment, not at how you spend your own money.',
        2, ARRAY['A missed loan instalment', 'Your UPI spending', 'Your card balance', 'A new loan application']);

    s := 'credit-utilization-ratio-and-billing-cycle-mastery';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Your limit is ₹80,000 and the statement shows ₹20,000. What is your utilisation?',
        '₹20,000 ÷ ₹80,000 × 100 = 25%.',
        4, ARRAY['20%', '40%', '75%', '25%']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You pay in full by every due date, but your reported usage is 70%. Why?',
        'The bureau sees a snapshot. Paying part of the bill before the statement date lowers it.',
        3, ARRAY['The bank charges hidden interest', 'Your payments are late', 'The balance is reported around the statement date, before you pay', 'Your limit is too high']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'When is it most useful to pay before the statement date?',
        'Utilisation has a short memory, so timing matters mainly before an application.',
        2, ARRAY['Only in March', 'In the months before an important loan application', 'After a loan has been approved', 'When you never use the card']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Two cards have limits of ₹50,000 and ₹1,50,000. You owe ₹45,000 on the first and nothing on the second. What stands out?',
        'Lenders look at single cards too. ₹45,000 of ₹2,00,000 is 22.5%, but the first card is almost full.',
        1, ARRAY['One card is at 90%, although the total is only 22.5%', 'Both cards look healthy', 'The total usage is 90%', 'The second card is overdue']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which action costs you interest?',
        'Interest depends on unpaid balances after the due date, not on how much of the limit you used.',
        4, ARRAY['Using 40% of your limit and paying in full', 'Paying before the statement date', 'Asking for a higher limit', 'Not paying the full bill by the due date']);

    s := 'reading-your-credit-report-and-disputing-errors';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'How many free full credit reports can you get in a year in India?',
        'Four bureaus each give one free full report a year, so you can check every three months.',
        2, ARRAY['One in total', 'One from each of the four bureaus', 'None', 'One for every loan you have']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A grid shows "000" for a month. What does it mean?',
        'The number shows days past due. Zero is what you want.',
        1, ARRAY['The payment was on time', 'The loan is written off', 'The payment was 90 days late', 'The account does not exist']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You repaid a loan in full, but the report says "settled". What should you do?',
        '"Settled" means the lender accepted less than was owed. If you paid everything, it should say "closed".',
        4, ARRAY['Ignore it, because it means the same as "closed"', 'Pay the loan again', 'Take a new loan', 'Dispute it with proof, because "settled" harms your record']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'The correction takes 42 days instead of 30. What are you entitled to?',
        'Compensation is ₹100 for each day beyond 30. 12 days × ₹100 = ₹1,200.',
        3, ARRAY['₹100', '₹4,200', '₹1,200', 'Nothing']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'A loan you never took appears in your report. Which step is wrong?',
        'A payment could look as if you accept the debt. Dispute it and report the fraud instead.',
        2, ARRAY['Raising a dispute with the bureau', 'Paying a small amount to stop the calls', 'Reporting it to the cybercrime portal', 'Asking the lender for the application papers']);

    s := 'why-loan-applications-are-refused';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Take-home pay is ₹50,000, instalments are ₹12,000, and the lender''s limit is 50%. How large can a new instalment be?',
        'Half of ₹50,000 is ₹25,000. Minus ₹12,000 leaves ₹13,000.',
        4, ARRAY['₹25,000', '₹38,000', '₹12,000', '₹13,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your score is 800, but the loan was refused. What is a likely reason?',
        'The score shows your record. Lenders also check whether you can afford the new instalment.',
        3, ARRAY['The score is too high', 'You checked your own report', 'Your instalments are already high compared with your income', 'You use UPI too often']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What should you do first after a refusal?',
        'More applications add enquiries and do not solve the cause.',
        2, ARRAY['Apply to four other lenders the same day', 'Ask for the reason and read your credit report', 'Pay an agent who guarantees approval', 'Give a higher income on the next form']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which change lowers the instalment but raises the total interest?',
        'Spreading the loan over more months reduces each payment, but interest runs for longer.',
        1, ARRAY['Choosing a longer term', 'Borrowing less', 'Closing another loan first', 'Getting a lower rate']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Someone offers a "guaranteed loan without a credit check" for a ₹2,500 advance fee. What is it most likely?',
        'Real lenders check your credit and deduct fees from the loan. They do not promise approval for cash.',
        4, ARRAY['A special scheme for new customers', 'A normal processing fee', 'A refundable tax', 'A fraud']);

    s := 'joint-loans-and-being-a-guarantor';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'The borrower stops paying. What can the bank normally ask of a guarantor?',
        'A guarantor''s duty is as wide as the borrower''s, and the bank can come to the guarantor directly.',
        2, ARRAY['Only one instalment', 'The full outstanding amount', 'Nothing, until the borrower''s home is sold', 'Only the interest']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your friend pays every instalment on time. How can the guarantee still affect you?',
        'The guarantee appears on your record and may use up part of the borrowing you could get.',
        1, ARRAY['Lenders may count the instalment when you apply for a loan', 'Your salary is reduced', 'Your bank account is closed', 'It cannot affect you at all']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which role carries no duty to repay?',
        'A reference only confirms that they know the person. All the others can be asked to pay.',
        4, ARRAY['Guarantor', 'Co-borrower', 'Joint borrower', 'Reference']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Dina is asked to be co-borrower for a flat, but her name will not be on the property papers. What is the main problem?',
        'Owing without owning is a poor position. Debt and ownership should go together.',
        3, ARRAY['She would own the whole flat', 'She would pay no interest', 'She would share the debt without owning any of the home', 'The bank would refuse all married couples']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is the best test before you sign as a guarantor?',
        'You are promising to pay if the other person does not. If you could not, do not sign.',
        2, ARRAY['Is the borrower friendly?', 'Could I repay the whole loan myself?', 'Is the bank well known?', 'Is the form short?']);

    s := 'rebuilding-damaged-credit-and-avoiding-settlement-traps';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'What does "settled" on a credit report tell a new lender?',
        'It is a warning sign for years. Full repayment is shown as "closed".',
        4, ARRAY['The loan was repaid in full', 'The loan was never used', 'The loan is guaranteed by the government', 'The earlier lender accepted less than was owed']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'Which account should you usually bring up to date first?',
        'It is about to become much worse, and quick action prevents a more serious record.',
        3, ARRAY['One that was written off five years ago', 'One that is paid on time', 'One that is 45 days overdue', 'One that you closed last year']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'An agent calls your employer to tell them about your debt. What is true?',
        'Agents may not shame you in front of others. Note the details and complain in writing.',
        2, ARRAY['It is normal and allowed', 'It breaks the rules, and you can complain', 'It is allowed after 90 days', 'It is allowed if you do not answer your phone']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'What should you have before you pay a settlement?',
        'Without written terms, the lender could still ask for the rest.',
        1, ARRAY['The terms in writing from the lender', 'A verbal promise from the agent', 'A new credit card', 'A screenshot of your score']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is a good way to add fresh positive history after a bad period?',
        'It reports an on-time payment every month at almost no cost.',
        4, ARRAY['Several app loans repaid quickly', 'Closing all your accounts', 'Paying a credit repair company', 'A deposit-backed card with a small bill paid in full each month']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
