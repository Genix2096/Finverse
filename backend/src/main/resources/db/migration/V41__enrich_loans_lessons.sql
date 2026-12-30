-- ============================================================
-- FinVerse — V41: Longer loans lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'loans'),
  'How an EMI Works: What You Really Pay Each Month',
  'how-an-emi-works',
  'See how a monthly instalment is built from interest and principal, and learn to compare loans by total cost instead of by EMI.',
  $md$
"Only ₹8,826 a month!" says the advert for a loan of ₹5,00,000. It sounds easy. The advert does not say that this goes on for seven years, and that you will pay back almost ₹7,41,000.

The monthly instalment is the number that sellers like to show. This lesson teaches you to look behind it.

## Four words

- **Principal:** the amount you borrow
- **Interest:** the price of borrowing, as a percentage per year
- **Tenure:** how long you take to repay
- **EMI:** equated monthly instalment, the same payment every month

Every EMI does two jobs. One part pays this month's interest. The rest reduces the principal.

## Where the money goes

You borrow ₹5,00,000 at 12% a year. That is 1% a month. The EMI for five years is ₹11,122.

**Month 1:** interest is 1% of ₹5,00,000 = ₹5,000. So ₹6,122 reduces the loan. You now owe ₹4,93,878.

**Month 2:** interest is 1% of ₹4,93,878 = ₹4,939. So ₹6,183 reduces the loan.

Each month the interest part gets a little smaller and the principal part a little bigger. At first the loan falls slowly, and at the end quickly.

```visual
{"type":"line","title":"What is left of a ₹5 lakh loan at 12%","unit":"inr","x":["0","1","2","3","4","5"],"xLabel":"Years","series":[{"name":"Still owed","values":[500000,422355,334862,236274,125181,0]}],"caption":"EMI of ₹11,122 for 60 months."}
```

After half of the time, more than half of the debt is still there. That is normal. It is also the reason why extra payments in the **early** years save the most.

## The three levers

Only three things change an EMI: how much, how long and at what rate. The most misunderstood is *how long*.

| Tenure for ₹5,00,000 at 12% | EMI | Total interest |
|---|---|---|
| 3 years | ₹16,607 | ₹97,858 |
| 5 years | ₹11,122 | ₹1,67,333 |
| 7 years | ₹8,826 | ₹2,41,415 |

```visual
{"type":"bar","title":"A smaller EMI costs more in the end","unit":"inr","x":["3 years","5 years","7 years"],"series":[{"name":"Total interest","values":[97858,167333,241415]}],"caption":"₹5,00,000 at 12% a year."}
```

From three to seven years, the EMI falls by almost half, but the interest is two and a half times as high. So choose **the shortest tenure whose EMI you can pay comfortably**, also in a month when something breaks.

## Flat rate and reducing rate

This trick hides in many vehicle, shop and app loans.

- With a **reducing** rate, you pay interest only on what you still owe. Banks normally use this.
- With a **flat** rate, you pay interest on the *full original amount* until the end, even though you have already returned most of it.

Take ₹5,00,000 for five years at "12%":

| | Reducing 12% | Flat 12% |
|---|---|---|
| Interest | ₹1,67,333 | ₹3,00,000 |
| EMI | ₹11,122 | ₹13,333 |

The flat 12% loan really costs about **20.3%** on a reducing basis. So "7% flat" can be more expensive than "12% reducing". Always ask: *is this flat or reducing?*

## The rate that includes everything

Lenders also charge processing fees, insurance and other costs. The **annual percentage rate** (APR) puts interest and compulsory fees into one yearly number.

Lenders must give you a **Key Fact Statement** before you sign. It shows the APR, all fees and the full payment schedule. When you compare two loans of the same size and length, compare the APR.

## Work out an EMI

You will normally use a calculator. But it helps to have seen the formula once:

$$\text{EMI} = \frac{P \times r \times (1+r)^n}{(1+r)^n - 1}$$

*P* is the loan, *r* the monthly rate as a decimal (12% a year is 0.01), and *n* the number of months. In a spreadsheet, type `=PMT(12%/12, 60, -500000)`.

A useful shortcut: at 12% over five years, each lakh costs about ₹2,224 a month. So ₹3 lakh costs around ₹6,670.

## Worked example: Kavya compares two offers

Kavya needs ₹3,00,000 for three years.

- **Offer A:** 13% reducing, processing fee ₹6,000. EMI ₹10,108.
- **Offer B:** "only 8%" flat, no fee. Interest: ₹3,00,000 × 8% × 3 = ₹72,000. EMI ₹10,333.

She adds everything up:

- A: 36 × ₹10,108 = ₹3,63,900, plus the fee = **₹3,69,900**
- B: 36 × ₹10,333 = **₹3,72,000**

The "13%" loan is cheaper than the "8%" loan. She would never have seen it from the adverts. With A she also saves more if she repays early, because interest stops on whatever she pays back.

## How large an EMI is safe?

A common guide: keep **all** your EMIs together below 30% to 35% of your take-home pay. Then test it for real. For three months *before* you borrow, move the planned EMI into a savings account on the 1st. If it hurts, the loan is too big. If it works, you already have three EMIs as a buffer.

## Questions people ask

**What happens if I miss one?** You pay a penalty charge, and more interest builds up. A delay also appears in your credit report. If you see trouble ahead, call the lender before the due date.

**Can my EMI change?** On a fixed rate, no. On a floating rate, the bank changes either the EMI or the tenure when rates move. Ask which one, because a longer tenure is easy to miss.

**Can I pay more than the EMI?** Often yes, and it goes straight to the principal. Ask two things first: is there a charge, and will the tenure become shorter? On a floating-rate loan to an individual there should be no charge.

**What is pre-EMI interest?** If a home loan is paid out in stages, you may pay only interest until everything has been paid out. That does not reduce the loan.

**Is a "zero down payment" good?** It means a bigger loan. For something that loses value quickly, such as a bike, you may owe more than it is worth.

## Common mistakes

- **Choosing by EMI alone.**
- **Comparing flat with reducing rates.**
- **Forgetting fees and added insurance.** Ask which insurance is optional.
- **Taking the full amount offered.** The bank tells you what it is willing to lend, not what is good for you.

## Try this today

Take one loan that you have, or an advert. Multiply the EMI by the number of months. Subtract the amount borrowed. The result is the true price in rupees.

## Key takeaways

- Each EMI pays interest first and then reduces the loan.
- A longer tenure lowers the EMI but raises the total cost.
- A flat rate is much more expensive than the same reducing rate.
- Compare APR and total rupees, not the monthly figure.
- Keep all EMIs together below about a third of your take-home pay.
$md$,
  'BEGINNER', 6, 1, TRUE
);

UPDATE lessons SET
  title = 'Good Debt and Bad Debt: How to Tell the Difference',
  description = 'Judge any loan by what it buys, what it costs and how much room it leaves you, from a degree to a phone on "no-cost EMI".',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
Is debt bad? Your grandfather would say yes. A businessperson would say, "It depends." Both have a point. A loan is a tool, like a knife. It can prepare dinner or cut your hand.

The labels "good" and "bad" are too simple if they only look at the *type* of loan. An education loan can ruin someone, and a personal loan can save a life. So let us use better questions.

## Three questions for every loan

1. **What does it leave behind?** Something that raises income or keeps its value, or only a memory?
2. **What does it cost?** The rate, and the total in rupees.
3. **How much room does it leave?** Can I still save, eat well and handle a surprise?

A good loan passes all three. Failing one is a warning. Failing two means no.

## Common loans side by side

Rates change and depend on your record. Take these as rough ranges.

| Loan | Usual rate a year | What stays afterwards? |
|---|---|---|
| Home loan | 8% to 10% | A place to live, which may gain value |
| Education loan | 8% to 13% | Skills, if the course is good |
| Loan for a business tool | 10% to 18% | Something that earns |
| Gold loan | 9% to 18% | Your gold, if you repay |
| Car loan | 9% to 12% | A car that loses value |
| Personal loan | 11% to 24% | Depends entirely on the use |
| Credit card balance | 36% to 45% | Usually nothing |
| Some app loans | far above 50% | Usually trouble |

Look at the bottom rows. Above about 15%, very few things earn enough to justify the cost.

## Assets that shrink

A new car often loses 15% to 20% of its value in the first year. If you finance it completely, you can owe more than you could sell it for.

```visual
{"type":"line","title":"A car loses value faster than the loan falls","unit":"inr","x":["0","1","2","3","4","5"],"xLabel":"Years","series":[{"name":"Value of the car","values":[800000,640000,544000,462000,393000,334000]},{"name":"Loan still owed","values":[800000,669000,525000,366000,192000,0]}],"caption":"Example: ₹8,00,000 borrowed in full at 9.5% for five years. The car loses 20% in the first year and 15% a year after that."}
```

This does not mean that nobody should buy a car. If you need one to earn, it may be right. But a common guide keeps you safe, called **20/4/10**: pay at least 20% yourself, borrow for four years at most, and keep all car costs under 10% to 15% of your income.

## Is a degree always good debt?

No. The label "education" does not make a loan good. Ask:

- What do graduates of *this* course at *this* college really earn? Ask former students and not the brochure.
- Will the EMI stay below about 20% of a realistic first salary?
- What if the student does not finish or the job takes a year to come?

A loan of ₹6 lakh for a nursing degree with steady demand can be excellent. A loan of ₹25 lakh for a private course with few jobs can follow a family for fifteen years. A later lesson covers education loans in detail.

## The truth about "no-cost EMI"

Banks do not lend for free. Someone pays the interest. Usually it works like this: a phone costs ₹30,000. For people who pay at once, there is a discount of ₹2,000. If you choose "no-cost EMI", you do not get the discount.

- Pay today: **₹28,000**
- "No cost", six months: **₹30,000**, perhaps plus a processing fee of ₹199 and GST on the interest part

So the loan costs at least ₹2,200 for six months. If there is really no discount and no fee, it can be fine. Ask one question: *what is the price if I pay the full amount now?*

## The same loan, good and bad

| Use | Good | Bad |
|---|---|---|
| Personal loan | To replace a card balance at 42% | For a holiday |
| Gold loan | To buy seeds before a harvest | To pay last month's shopping |
| Car loan | For a taxi that earns | For a bigger model than you need |
| Card | Paid in full each month | Minimum paid each month |

It is the use that decides, together with the price.

## Worked example: Farhan's four wishes

Farhan takes home ₹45,000. He could borrow for:

1. **A sewing machine for his wife's tailoring work:** ₹40,000 at 14% for 18 months. EMI about ₹2,480. She expects to earn ₹6,000 more a month. *Leaves income, affordable, room left. Yes.*
2. **A scooter to reach work:** ₹70,000 at 11% for two years. EMI about ₹3,260. It saves ₹2,000 a month in fares and an hour a day. *Probably yes, with a larger down payment.*
3. **A holiday:** ₹60,000 at 18%. *Leaves nothing but photos. Save for it instead.*
4. **A new television on a card.** *No.*

With the first two, his EMIs would be ₹5,740, about 13% of his pay. That leaves room for saving. If he said yes to everything, he would pass 30% and have no buffer.

He also decides on the order: the sewing machine first. When it earns, the scooter follows six months later with a bigger down payment.

## The hidden price of any loan

Interest is only one part. A loan also takes away **freedom**. With an EMI of ₹15,000, it is harder to leave a bad job, start something new or take time off for a sick parent. This cost never appears in the contract. Include it in your thinking.

## Questions people ask

**Is it better to be completely free of debt?** It is a fine goal, and for many people a peaceful one. But waiting twenty years to buy a home in cash is not always sensible either. A moderate loan for a home you can afford is reasonable.

**Should I invest instead of repaying a loan early?** For loans above about 12%, repay. For a home loan at 8.5%, a mix is fine. You will find more on this in the lesson on payoff methods.

**Borrowing for a wedding?** It is the most common "bad" loan with the best intentions. Agree on a budget the families can pay from savings. A couple that starts without debt has received the best gift.

**Is borrowing from family good debt?** It has no interest but a different cost. Write down the amount and the dates, as you would with a bank.

## Common mistakes

- **Judging by the EMI** and not by the use.
- **Borrowing for the down payment**, so that the whole purchase is on credit.
- **Several small loans.** Five EMIs of ₹1,800 are one EMI of ₹9,000.
- **Believing that a loan offer is a compliment.** It is a sales message.

## Try this today

List your present loans. Put each through the three questions. Mark the one with the worst answers. That is the first to go.

## Key takeaways

- Judge a loan by what it leaves behind, what it costs and the room it leaves.
- The type of loan alone does not make it good.
- Borrow less for things that lose value.
- "No-cost EMI" often means losing a discount.
- Every loan takes away some freedom, so borrow with care.
$md$
WHERE slug = 'good-debt-vs-bad-debt-education-car-and-personal-loans';

UPDATE lessons SET
  title = 'Personal Loans: Borrow Smart, Not Blind',
  description = 'When a personal loan helps, when it hurts, what the fees really add up to, and cheaper alternatives to check first.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
"Congratulations! You are pre-approved for ₹3,50,000. Money in your account in ten seconds." The message arrives on the very evening when your bank balance is ₹900. Nobody had to look at what you want the money for. That is exactly the danger of a personal loan, and also its use.

## What it is

A personal loan is **unsecured**: you do not pledge a house or gold. The lender relies on your income and your record. Because its risk is higher, the rate is higher too: often between 11% and 24%, depending on your score, employer and income.

You receive a fixed sum and repay it in EMIs over one to five years, sometimes longer.

## The full price

The rate in the advert is only one item. Suppose you take ₹3,00,000 at 14% for three years.

| Item | Amount |
|---|---|
| Processing fee of 2% | ₹6,000 |
| GST on the fee (18%) | ₹1,080 |
| Insurance "included" in the loan | ₹5,500 |
| Interest over three years | ₹69,118 |
| **Total cost** | **₹81,698** |

And you do not receive ₹3,00,000. After the deductions, ₹2,87,420 arrives, while you pay interest on the full amount. That is why the **APR** in the Key Fact Statement is higher than the rate in the advert.

Loan insurance is normally your choice. If it was added without asking, tell the lender to remove it.

```visual
{"type":"share","title":"Where the cost of this loan comes from","unit":"inr","parts":[{"name":"Interest","value":69118},{"name":"Fee and GST","value":7080},{"name":"Insurance","value":5500}],"caption":"₹3,00,000 at 14% for three years."}
```

## When it can make sense

- **To replace more expensive debt.** A card balance at 42% becomes a loan at 14%.
- **For a medical need** that insurance does not cover, after your emergency fund.
- **For something that earns or avoids a larger loss**, such as a licence, a tool or an urgent roof repair.

The first case is worth a closer look. If you owe ₹1,50,000 and repay it over three years:

- at 42% on the card: about ₹1,16,100 in interest
- at 14% with a personal loan: about ₹34,600

You save around **₹81,500**, but only if you then stop using the card for new debt. Otherwise you have both.

## When it hurts

- for a holiday, a wedding party or a phone
- to invest in shares or crypto. You would need to earn more than 14% *after tax*, every year, just to break even
- to lend to someone else
- to pay the EMI of another loan
- because the offer was there

## Check these first

A personal loan is quick, but it is seldom the cheapest choice.

```visual
{"type":"flow","title":"Look here before you borrow","steps":[{"title":"Your own money","text":"Emergency fund, or waiting two months"},{"title":"Loan against your deposit","text":"Often 1% to 2% above the FD rate"},{"title":"Loan against PPF, policy or gold","text":"Usually cheaper than a personal loan"},{"title":"Employer or cooperative","text":"Ask about an advance"},{"title":"Personal loan","text":"Compare at least three"}]}
```

A loan against a fixed deposit deserves special mention. You keep the deposit, the rate is low, and there is hardly any paperwork.

The risk is different, too. If you do not repay a gold loan, you can lose the gold. With a personal loan, you lose your credit record, and the lender can go to court.

## Compare offers properly

Ask every lender for the same amount and the same tenure. Then write down:

1. **APR**, including all compulsory fees
2. **Total to be repaid** in rupees
3. **Money you receive** after deductions
4. **Fixed or floating** rate
5. **Prepayment:** from when, and at what charge?
6. **Penalty** for a late payment

On floating-rate loans to individuals, lenders may not charge you for repaying early. Many personal loans have a **fixed** rate, however, and there a charge of 2% to 5% is possible. Read this line carefully if you expect a bonus.

Your own bank often makes the best first offer, because it already knows your account. Use it to negotiate.

## Worked example: Deepa's roof

Deepa needs ₹1,20,000 for a leaking roof. Rain is six weeks away. She has:

- an emergency fund of ₹70,000
- a fixed deposit of ₹1,00,000 at 6.5%, for her daughter's fees in two years
- a pre-approved offer: ₹1,20,000 at 16% for three years, EMI ₹4,219, interest ₹31,900

She compares. A loan against her deposit costs 8% and can cover up to ₹90,000. Her plan:

- ₹50,000 from the emergency fund. The roof is urgent, necessary and unexpected.
- ₹70,000 as a loan against the deposit, repaid in 12 months. EMI about ₹6,090, interest about ₹3,070.

The roof is done before the rain. The interest is ₹3,070 instead of ₹31,900. The deposit is untouched. She needed one afternoon of comparing.

## How much and how long?

Borrow for the need and not for the offer. If you need ₹1,20,000 and the bank "allows" ₹3,50,000, take ₹1,20,000.

Choose the shortest tenure that leaves you room. If the EMI, together with your others, is above 35% of your pay, the loan is too large or the time is not right.

## Before you sign

- Read the **Key Fact Statement**. Its figures must match what you were told.
- Digital loans must have a **cooling-off period** of at least one day. In that time you can return the money and pay only the interest for the days used, although a processing fee may be kept.
- Make sure that the money comes from the lender's bank account directly to yours, and not through a third person.
- Never pay in advance to "release" a loan. That is a well-known fraud.

## Questions people ask

**Does a personal loan harm my score?** The application costs a few points. On-time payments help. Late ones hurt a lot.

**Can I get tax benefits?** Usually not, except in special cases such as business use. Do not count on it.

**What if I lose my job?** Tell the lender early and ask for a changed plan. Keep three EMIs aside when you take the loan.

**Is a "top-up" on my old loan a good idea?** It can be cheaper than a new loan, but it starts the clock again. Compare the total interest.

## Common mistakes

- **Taking an offer because it is instant.**
- **Accepting insurance without noticing.**
- **Choosing five years** when three were possible.
- **Clearing a card with a loan and filling it again.**

## Try this today

If you have a personal loan, look up its rate and whether you can repay early without a charge. If your bank keeps sending offers, find the setting that switches them off.

## Key takeaways

- A personal loan needs no security, so it costs more.
- Fees and insurance can add a lot. Compare the APR.
- The best use is to replace more expensive debt.
- Check loans against deposits, PPF or gold first.
- Borrow only what you need, for the shortest time that is comfortable.
$md$
WHERE slug = 'personal-loans-borrow-smart-not-blind';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'loans'),
  'Buy Now Pay Later and Loan Apps: Small Loans, Big Traps',
  'pay-later-and-app-loans',
  'Learn what "pay later" really is, how to calculate the true cost of a small loan, and how to recognise an illegal app.',
  $md$
You order food for ₹380. The app suggests: "Pay next month!" One tap. It does not feel like a loan. There is no form, no bank and no signature. But it *is* a loan, and by the end of the month there are eleven of them.

## What "buy now, pay later" is

BNPL means that a lender pays the shop and you pay the lender, either in one sum after 15 to 30 days or in three or more parts. If you pay on time, it often costs you nothing. The lender earns from the shop, and from people who are late.

Late means fees, interest and a mark in your credit report, because many of these are reported as small loans.

## Why it is so tempting

Paying hurts a little, and that small pain protects us. BNPL removes it. The purchase is now, and the payment is far away. Studies in several countries show that people spend more when they pay later.

It also hides the total. Ten purchases of ₹600 in four apps do not look like ₹6,000.

**Three safe habits:**
1. Use at most **one** such service, or none.
2. Buy only what you could pay for today.
3. Turn on autopay, and look at the total every week.

## Small loans with a large price

Now look at loan apps. An advert says, "₹10,000, small fee, three easy payments of ₹3,500."

- You receive ₹10,000 minus a ₹600 fee = **₹9,400**
- You repay 3 × ₹3,500 = **₹10,500**
- Cost: **₹1,100 for three months**

That sounds harmless. But you had the full money only for a short time, because you returned a third after one month. Calculated over a year, the rate is about **69%**.

```visual
{"type":"bar","title":"What ₹10,000 costs for about three months","unit":"inr","x":["Loan against FD, 8%","Personal loan, 16%","Loan app above"],"series":[{"name":"Interest and fees","values":[134,267,1100]}],"caption":"Repaid in three monthly parts. The first two are shown without a fee."}
```

Some illegal apps are far worse. You "borrow" ₹5,000, receive ₹3,200 and must return ₹5,000 in **seven days**. That is ₹1,800 for one week. When people cannot pay, the app offers another loan to cover the first.

## How a debt spiral begins

```visual
{"type":"flow","title":"From ₹5,000 to ₹40,000","steps":[{"title":"First loan","text":"A real need, a small sum"},{"title":"Due too soon","text":"Salary comes after the due date"},{"title":"Second loan","text":"Taken to repay the first, with a new fee"},{"title":"Many apps","text":"The fees are now larger than the first loan"}]}
```

The way out is always the same: **stop borrowing to repay.** Talk to someone, make a list, and use a cheaper source for the whole amount.

## Is this app legal?

In India, a loan app must work for a bank or a finance company that is regulated by the RBI. Check five things:

1. **Who is the lender?** The name of a bank or NBFC must be clearly shown. Look it up on the RBI website.
2. **Is the app in the RBI's public directory** of digital lending apps?
3. **Do you get a Key Fact Statement** with the APR before you accept?
4. **Which permissions does it want?** A lender may not access your contacts, photos or call history. It may ask for one-time use of the camera, for example for identity checks.
5. **Where does the money come from and go to?** Only directly between your account and the lender's.

| Good sign | Warning sign |
|---|---|
| Named, regulated lender | "Partner company" without a name |
| APR shown | Only "low fee" |
| Repayment over months | Full repayment in 7 to 15 days |
| Grievance officer listed | Only a chat number |
| Few permissions | Wants your contacts and photos |

Being in an app store proves nothing. Copies with similar names appear all the time.

## If an app threatens you

Illegal lenders send insults to people in your contacts, or create false pictures. This is a crime, and it is **theirs** and not yours.

- **Do not pay out of fear.** It rarely ends there.
- Take screenshots of messages, numbers and payments.
- Report it at **cybercrime.gov.in** or call **1930**. For threats, call **112**.
- Report the lender on the RBI's **Sachet** portal.
- Remove the app's permissions in your phone settings. Then delete it.
- Tell your close contacts first: "My phone data was stolen by a fake loan app. Please ignore any messages."

That last step takes away the blackmailer's power. Shame is their only tool. If the pressure becomes too much, call Tele-MANAS on **14416** at any hour.

If a *regulated* lender behaves badly, complain to its grievance officer. If you have no good answer within 30 days, go to the RBI ombudsman at cms.rbi.org.in.

## Worked example: Ajay counts

Ajay takes home ₹24,000. He feels short of money and does not know why. One evening he opens every app:

| App | Owed now |
|---|---|
| Food "pay later" | ₹2,340 |
| Shopping in 3 parts | ₹4,100 |
| Taxi credit | ₹860 |
| Two loan apps | ₹11,500 |
| **Total** | **₹18,800** |

That is 78% of a month's pay. His plan:

1. Turn off "pay later" in every app.
2. Ask his employer for an advance of ₹11,500 to close both loan apps, repaid over four months.
3. Pay the smaller amounts from this month's salary.
4. Put ₹500 a month into a buffer, so that the next small need does not become a loan.

After four months he owes nothing. His spending on food delivery has fallen by a third, because he now pays at the moment he orders.

## Questions people ask

**Isn't BNPL better than a credit card?** For someone who always pays on time, they are similar. A card has one bill, clearer rules and better protection. Several BNPL accounts are harder to follow.

**Does closing an account help my report?** An unused account does little harm. But fewer open accounts mean fewer mistakes. Ask for a closure confirmation.

**The app says the loan improves my credit score.** Only if it is reported and always paid on time. A free card does the same for less.

**I need ₹3,000 today. What else can I do?** Ask your employer, a friend, or your bank about a small overdraft. Or sell something. Each is cheaper than a seven-day loan.

## Common mistakes

- **Believing that small amounts do not count.**
- **Allowing access to contacts** in a hurry.
- **Looking only at the fee** and not at the number of days.
- **Keeping it secret** until it is large.

## Try this today

Open every shopping, taxi and food app you have. Write down what you owe in "pay later". Add it up. Then switch the option off wherever you do not need it.

## Key takeaways

- Pay later is a loan, even without a form.
- Small fees over a few weeks can mean a very high yearly rate.
- A legal app names a regulated lender, shows the APR and does not ask for contacts.
- Never take a new loan to repay an old app loan.
- If you are threatened, save proof, report it and tell people you trust.
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'Home Loans: Where Your EMI Goes and How Prepaying Saves Lakhs',
  description = 'Understand twenty years of payments in one picture, and use small extra payments to finish years earlier.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
You have paid ₹34,713 every month for five years. That is ₹20.8 lakh. You open the statement, expecting the loan of ₹40 lakh to be half gone. It still says ₹35.25 lakh.

There is no mistake. That is how long loans work. Once you understand why, you also see how to beat it.

## Why the first years feel useless

The loan is ₹40,00,000 at 8.5% for 20 years. The EMI is ₹34,713.

In the first month, interest is ₹40,00,000 × 8.5% ÷ 12 = **₹28,333**. Only **₹6,380** reduces the loan. More than 80% of your first EMI is interest.

As the loan shrinks, so does the interest, and more of the same EMI goes to the principal.

```visual
{"type":"line","title":"₹40 lakh at 8.5% over 20 years","unit":"inr","x":["0","5","10","15","20"],"xLabel":"Years","series":[{"name":"Loan still owed","values":[4000000,3525087,2799753,1691949,0]}]}
```

After ten years, half of the time, 70% of the loan is still there. Over the full 20 years you pay **₹43.3 lakh** in interest, on top of the ₹40 lakh.

## Tenure: the most expensive choice

| Tenure | EMI | Total interest |
|---|---|---|
| 10 years | ₹49,594 | ₹19.5 lakh |
| 15 years | ₹39,390 | ₹30.9 lakh |
| 20 years | ₹34,713 | ₹43.3 lakh |
| 25 years | ₹32,209 | ₹56.6 lakh |
| 30 years | ₹30,757 | ₹70.7 lakh |

From 25 to 30 years, your EMI falls by only ₹1,452. But you pay ₹14 lakh more. Very long tenures buy little relief at a very high price.

If your budget is tight now, a sensible route is to take 20 years for safety and pay extra when you can. You keep the choice. With a 10-year loan, the high EMI is a duty even in a bad month.

## The power of a little extra

Extra payments go completely to the principal. Every rupee you pay early stops producing interest for the rest of the loan.

```visual
{"type":"bar","title":"Total interest with small extra payments","unit":"inr","x":["No extra","1 EMI a year","₹5,000 a month"],"series":[{"name":"Interest","values":[4331000,3508000,3032000]}],"caption":"₹40 lakh at 8.5%, 20 years, and the rate never changes."}
```

- **One extra EMI a year**, for example from your bonus: the loan ends after 16 years and 9 months. You save about ₹8.2 lakh.
- **₹5,000 more every month:** it ends after 14 years and 10 months. You save about ₹13 lakh.

On floating-rate home loans, banks may not charge individuals for prepaying. On fixed-rate loans there may be a charge, so ask.

## Shorter tenure or smaller EMI?

After a large prepayment, the bank may ask what you want. Suppose you pay ₹3,00,000 after five years.

| Choice | New EMI | Loan ends | Total interest |
|---|---|---|---|
| Keep the EMI, **shorten the tenure** | ₹34,713 | 17 yrs 9 months | ₹36.6 lakh |
| Keep the tenure, **lower the EMI** | ₹31,759 | 20 yrs | ₹41.0 lakh |

Shortening saves about ₹4.4 lakh more. Choose it if your income is secure. Choose the lower EMI if money is tight, if a baby is coming or if you may lose income. You can still pay extra later. Neither is wrong, but make it a decision and not an accident. Tell the bank in writing which one you want.

## When rates move

Most home loans have a floating rate that follows an outside rate, usually the RBI's repo rate. When that rises, banks often keep the EMI and make the loan **longer**. It happens quietly.

If a loan of ₹40 lakh over 20 years goes from 8.5% to 9%, the same EMI needs about 22 years and 3 months. If you raise the EMI by about ₹1,280 instead, it stays at 20 years.

Banks must tell you when a change affects your EMI or tenure, and must let you choose. Once a year, look at your statement for one number: **months remaining**.

## Worked example: Neha and Arun's plan

They borrow ₹40 lakh at 8.5% over 20 years. Their pay is ₹1,10,000 together, so the EMI is 32%.

1. They first complete an emergency fund of six EMIs and expenses. This takes 18 months. *No prepayment during this time.*
2. Then they add ₹5,000 a month to the EMI.
3. Each year they raise the extra amount by ₹1,000.
4. Half of every bonus goes to the loan, and half to retirement.

Their loan will probably end before their daughter starts college, not when she finishes. And they never missed retirement saving along the way.

## Prepay or invest?

Prepaying at 8.5% is like a **guaranteed 8.5% return**, free of tax. Shares may earn more over 15 years, or less. A fair order is:

1. Emergency fund
2. Any debt above about 10%
3. The full employer match in EPF, and basic retirement saving
4. Then split the rest between prepaying and investing

If you still use the old tax system and claim interest on the loan, its real cost is lower, and investing gains a little weight. In the new system, there is no such deduction for a home you live in. If debt keeps you awake, prepay. Good sleep counts too.

## Before you take a home loan

- Put in at least 20% yourself.
- Add 8% to 12% of the price for stamp duty, registration, legal checks and furniture. Loans do not usually cover these.
- Keep all EMIs below about 35% of your take-home pay.
- Have term life cover at least as large as the loan. A plain term policy you buy yourself is often cheaper than the one offered with the loan, and it stays with you if you change banks.

## Questions people ask

**When is prepaying most useful?** In the first third of the loan. In the last few years, there is little interest left to save.

**Is there a smallest amount?** Some banks ask for at least one EMI. Ask whether you can raise the EMI permanently instead.

**What is an overdraft home loan?** You park spare money in a linked account. It lowers the interest but stays available. The rate is often a little higher. It suits people with irregular income.

## Common mistakes

- **Emptying the emergency fund** to prepay.
- **Never checking the remaining tenure.**
- **Celebrating a lower EMI** when the loan has simply become longer.
- **Buying the largest home the bank will finance.**

## Try this today

If you have a home loan, find the balance, the rate and the months remaining. Compare the months with your original plan. If you do not have one, use a calculator to see what ₹40 lakh would cost over 15 and 20 years.

## Key takeaways

- Early EMIs are mostly interest, so the loan falls slowly at first.
- Tenure decides the total cost more than most people expect.
- One extra EMI a year can end a 20-year loan more than three years early.
- After a prepayment, a shorter tenure saves more than a smaller EMI.
- When rates rise, check whether the bank has made your loan longer.
$md$
WHERE slug = 'home-loan-mechanics-amortization-and-prepayment';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'loans'),
  'Education Loans: Paying for Study Without Regret',
  'education-loans-explained',
  'How study loans work from first fee to last EMI, which help is available, and how to test whether a course is worth its price.',
  $md$
An education loan is unusual. The person who signs is eighteen, has never earned a rupee, and is making one of the largest financial decisions of their life. Often nobody in the family has done this before.

A good study loan can change a family's future. A bad one can follow a young person until they are forty. The difference is usually decided *before* the first class.

## First the course, then the loan

Start with the question that brochures avoid: **what do graduates of this course, from this college, really earn after one year?**

- Ask five former students, not the admissions office. Professional networking sites help.
- Ask for the **median** salary and not the highest package.
- Ask how many students from the class found a job, and in which field.
- Check that the college and the course are officially recognised.

Then use a simple test: **the total loan should not be more than about one realistic yearly starting salary, or one and a half at most.** If graduates start at ₹5 lakh a year, a loan of ₹5 to ₹7 lakh is fair. ₹20 lakh is not.

This is a guide and not a law. Medicine, for example, takes longer to pay off. But if you are far above it, you need a strong reason.

## How the loan runs

```visual
{"type":"timeline","title":"A four-year degree with a loan","unitLabel":"Year","rows":[{"name":"Study, fees paid out each year","start":0,"end":4},{"name":"Break before EMIs begin","start":4,"end":5,"note":"often up to 1 year"},{"name":"EMIs","start":5,"end":15}]}
```

- **Paid out in stages.** The bank pays the college each term. You pay interest only on what has been paid out.
- **Moratorium.** You need not pay EMIs during the course and usually for six months to a year after it.
- **Repayment.** Up to 15 years, depending on the bank and the amount.

The word *moratorium* confuses many. It is a break from **payments**. It is not a break from **interest**.

## The interest that grows in silence

Suppose the loan is ₹8,00,000: ₹2,00,000 at the start of each year, at 10.5%. EMIs begin after five years.

During that time, about **₹2,94,000** of simple interest builds up. If nobody pays it, it is added to the loan. You begin your career owing almost ₹11 lakh instead of ₹8 lakh.

| | Interest paid during study | Interest added to the loan |
|---|---|---|
| Owed when EMIs begin | ₹8,00,000 | ₹10,94,000 |
| EMI over ten years | ₹10,795 | ₹14,762 |
| Total interest, including study years | ₹7.9 lakh | ₹9.7 lakh |

```visual
{"type":"bar","title":"The first EMI after graduation","unit":"inr","x":["Interest paid while studying","Interest left to grow"],"series":[{"name":"Monthly EMI","values":[10795,14762]}],"caption":"₹8 lakh at 10.5%, ten years of repayment."}
```

Paying the interest during the course costs ₹1,750 a month in the first year and ₹7,000 in the last. If the family can manage even a part of this, it helps a great deal. Some banks also lower the rate a little for people who do so.

## Help you should ask about

- **PM Vidyalaxmi:** for students admitted on merit to a list of good institutions. Loans need no collateral and no guarantor, and one national portal is used for applications. Families with a yearly income up to ₹8 lakh can get 3% of interest paid on loans up to ₹10 lakh during the course and the break after it.
- **Other support** for families with lower incomes: ask the bank and the college which central or state interest schemes apply this year.
- **Scholarships:** look at the National Scholarship Portal, your state, the college and trusts. Money you do not have to return always comes before a loan.
- **Tax:** interest on an education loan can be deducted for up to eight years, but only in the **old** tax system.

Rules and lists change every year. Check the official portal before you decide.

## Security and signatures

Small loans up to about ₹4 lakh usually need no collateral. Larger ones may need a guarantor or property, unless a scheme covers them. Parents normally sign as co-borrowers. That means the loan is **theirs too**, and it appears in their credit report.

Discuss this openly. Who will pay if the first job takes a year? Would it stop the parents from retiring? Parents should not put their home or retirement savings at risk for an uncertain course.

## Studying abroad

Costs are higher, and there are three extra risks:

1. **The currency.** You may borrow in rupees and pay fees in dollars. If the rupee falls by 5% a year, later terms cost much more.
2. **The visa.** The right to work after graduation can change.
3. **The rest of life.** Rent, food and health insurance can cost more than the fees.

Add at least 10% to 15% to your budget. Tax may be collected when money is sent abroad: none if it comes from a loan from a bank or similar lender, and 2% above ₹10 lakh a year if it comes from your own money. It can be set off against your income tax.

## Worked example: Anjali chooses

Anjali has two offers for computer science.

| | College A | College B |
|---|---|---|
| Total cost | ₹14 lakh | ₹6 lakh |
| Family can pay | ₹3 lakh | ₹3 lakh |
| Loan | ₹11 lakh | ₹3 lakh |
| Median first salary, from students | ₹5.2 lakh | ₹4.4 lakh |
| Loan ÷ salary | 2.1 | 0.7 |

College A has a beautiful campus and a famous name. But the extra ₹8 lakh of loan brings only about ₹80,000 more a year before tax. The interest alone would eat much of that.

Anjali chooses B. She uses part of the money saved for two professional certificates and a laptop. She pays the interest during her studies with tutoring. When she graduates, she owes ₹3 lakh and can choose the job she likes, not the one that covers a large EMI.

Someone else might choose A for good reasons, such as a much better placement record. The point is to compare numbers and not feelings alone.

## After graduation

- Know the date of the first EMI. Put it in your calendar six months ahead.
- Start paying small amounts early if you can.
- Send at least 10% of each pay rise to the loan.
- If you have no job when EMIs begin, call the bank **before** the first due date. Many can extend the break or lower the EMI for a time.
- Prepaying a floating-rate loan costs no penalty.

## Questions people ask

**Should parents use their savings or take a loan?** Often a mix. A loan at 9% with help is better than selling retirement savings. No bank gives a loan for retirement.

**Does the loan cover living costs?** Many include hostel, books, a laptop and travel, up to limits. Borrow only for what is needed.

**What if I do not finish the course?** The loan must still be repaid. Speak to the bank and the college at once.

## Common mistakes

- **Believing the "average package"** in the brochure.
- **Signing at the college desk** with the one lender that is there. Compare at least three.
- **Treating the moratorium as free.**
- **Borrowing the maximum** because it is allowed.

## Try this today

If you or someone at home plans to study, ask three former students one question: "What did you earn in your first year, and was it worth it?"

## Key takeaways

- Judge the course by real salaries before you think about the loan.
- Keep the loan near one year's realistic starting pay.
- Interest runs during the study years. Paying it as you go saves a lot.
- Look for scholarships and support schemes first.
- A parent who signs is also a borrower.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Paying Off Several Debts: Avalanche or Snowball',
  description = 'Two proven methods to clear many loans, what each costs, and how to choose the one you will finish.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
Reena has four debts: a card, a phone on EMI, a personal loan and a bike loan. Every month she sends a bit extra to whichever one worries her most that day. After a year she has paid a lot, and all four are still there.

Effort was not her problem. Direction was. The fix is to line the debts up and attack **one at a time**.

## The step before both methods

1. **Stop adding new debt.** Put the cards away.
2. **Keep a small buffer** of about ₹10,000 or one month's essentials.
3. **List every debt:** balance, rate, minimum payment.
4. **Find a fixed monthly amount** for all debts together, and automate the minimums.

Everything above the minimums is your **attack money**. The two methods only disagree about where to send it.

## Avalanche: highest rate first

Send all the attack money to the debt with the **highest interest rate**. When it is gone, move its full payment to the next highest rate.

This costs the least. You put out the hottest fire first.

## Snowball: smallest balance first

Send all the attack money to the **smallest balance**, whatever its rate. When it is gone, roll its payment into the next smallest.

This gives quick wins. After a few months a whole bill disappears, and you feel that it works.

In both methods, the amount you pay each month never falls. When a debt is finished, its payment joins the attack. That is why the end comes so quickly.

## The same debts, both ways

Reena has:

| Debt | Balance | Rate | Minimum |
|---|---|---|---|
| Credit card | ₹60,000 | 40% | ₹3,000 |
| Phone | ₹12,000 | 16% | ₹1,500 |
| Personal loan | ₹1,50,000 | 15% | ₹5,200 |
| Bike | ₹45,000 | 11% | ₹2,600 |
| **Total** | **₹2,67,000** | | **₹12,300** |

She can pay **₹16,300** a month. That leaves ₹4,000 of attack money.

| | Avalanche | Snowball |
|---|---|---|
| Order | Card, phone, personal, bike | Phone, bike, card, personal |
| First debt gone | Month 9 | **Month 3** |
| All debts gone | **Month 19** | Month 20 |
| Total interest | **₹40,765** | ₹47,050 |

```visual
{"type":"line","title":"Total debt month by month","unit":"inr","x":["0","4","8","12","16","20"],"xLabel":"Months","series":[{"name":"Avalanche","values":[267000,218087,164910,107052,45886,0]},{"name":"Snowball","values":[267000,218600,167696,112434,51841,0]}],"caption":"₹16,300 a month in both cases."}
```

Look how close the two lines are. The avalanche saves **₹6,285** and one month. The snowball gives the first victory six months sooner.

Both are far better than Reena's old way of spreading the extra money around.

## Which one is for you?

```visual
{"type":"flow","title":"Choose in three questions","steps":[{"title":"Is one rate far higher?","text":"A card at 40% or an app loan: start there."},{"title":"Have you given up before?","text":"Take the snowball. Early wins help."},{"title":"Neither?","text":"Take the avalanche. It costs the least."}]}
```

There is a good **mix**, too: clear one tiny debt first for motivation, then switch to the highest rate. Reena could finish the phone in three months and then attack the card. She gets a win early and loses very little.

The best method is the one that you are still following in month twelve.

## Speeding it up

**Lower the rates.** Moving the ₹60,000 card balance to a personal loan at 15% would save Reena several thousand rupees. Ask your bank first. Then do not use the card.

**Send windfalls.** A bonus of ₹20,000 in month 4 would shorten the plan by about two months.

**Sell something.** The old laptop and the second phone earn no interest, but your debts cost it.

**Raise the attack money with every pay rise.**

## Debt or investing first?

Compare the rates. Paying off a debt at 15% is like earning 15%, guaranteed and tax-free. No safe investment gives you that.

| Rate of the debt | What to do |
|---|---|
| Above 12% | Pay it off before you invest |
| 9% to 12% | Mostly pay it off, invest a little |
| Below 9%, for example a home loan | Do both |

Two exceptions stay at every rate: the **emergency buffer**, and your **EPF**, because your employer adds money.

## When the numbers do not work

If the minimums alone are more than you can pay, no method will help. Then:

1. Pay for food, home, medicines and power first.
2. Bring secured loans up to date if you would lose your home or a vehicle you need for work.
3. Call the other lenders and ask for a longer term. Do it before you miss payments.
4. Look for extra income, even for six months.
5. Talk to a free credit counselling centre. Do not pay a "debt settlement" firm.

The Credit Score category explains why "settling" for less can harm you for years.

## Worked example: Reena's first year

She takes the mixed route.

- **Months 1 to 3:** minimums everywhere, attack money to the phone. **Gone.** She deletes the reminder with great pleasure.
- **Month 4:** the phone's ₹1,500 joins the attack: ₹5,500 on top of the card's ₹3,000.
- **Month 5:** a bonus of ₹20,000. Half goes to the card, and half to her emergency fund.
- **Month 9 or 10:** the card is paid off. She keeps it for one small bill on autopay.
- **After that:** ₹13,700 a month goes to the personal loan and the bike.

On the wall is a sheet with four bars. Every month she and her son colour in a piece. In the second year, there is nothing left to colour.

Then comes the best part. She has got used to living without ₹16,300. She keeps paying it, but now to herself.

## Questions people ask

**Should I close a card once it is paid off?** Usually keep it if it costs nothing. If you know it will tempt you, close it. Your peace matters more than a few points.

**What if two debts have nearly the same rate?** Take the smaller one first.

**Is consolidation into one big loan good?** It is if the rate is lower *and* the term is not much longer. An EMI that is only half as high but runs for three times as long costs more.

**Is gold a way to pay off a card?** A gold loan at 10% to replace 40% can make sense. Selling a few pieces you never wear can be even better. Be sure that you can repay, or you lose the gold.

## Common mistakes

- **Spreading extra money over all debts.**
- **Lowering your payment** when one debt is finished.
- **Having no buffer**, so that every surprise goes back on the card.
- **Waiting for the perfect plan** instead of starting this month.

## Try this today

Write your debts on one page in two columns: ordered by rate, and ordered by size. Circle the first name in each. If it is the same debt, you do not need to choose at all.

## Key takeaways

- Attack one debt at a time and pay the minimum on the others.
- Avalanche: highest rate first. It costs the least.
- Snowball: smallest balance first. It motivates the most.
- Never reduce the total payment until everything is gone.
- Clear debts above 12% before you invest.
$md$
WHERE slug = 'debt-snowball-vs-debt-avalanche-payoff-strategies';

UPDATE lessons SET
  title = 'Refinancing a Loan and Closing It Properly',
  description = 'Work out whether a cheaper loan is really cheaper, negotiate with your present bank, and collect every paper on the day you finish.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
Your neighbour pays 8.0% on a home loan. You pay 8.8%, at the same bank, for the same kind of flat. Why? New customers get better offers, and old ones rarely ask.

This lesson covers two moments that most borrowers handle badly: **changing** a loan and **closing** one.

## Part 1: Is a lower rate worth the trouble?

Suppose you still owe ₹35,00,000 with 15 years to go.

| | At 8.8% | At 8.0% |
|---|---|---|
| EMI | ₹35,084 | ₹33,448 |
| Interest over 15 years | ₹28.15 lakh | ₹25.21 lakh |

The difference is ₹1,636 a month, or about **₹2.95 lakh** in all. Now subtract the costs of moving: processing fee, legal and valuation charges, and stamp duty on the new mortgage papers in some states. Together these may be ₹20,000 to ₹40,000.

If the costs are ₹30,000, you recover them after 30,000 ÷ 1,636 = **about 18 months**. After that you gain. If you plan to sell the flat in a year, stay where you are.

```visual
{"type":"flow","title":"Should you switch?","steps":[{"title":"Rate gap","text":"At least about 0.5%"},{"title":"Time left","text":"More than about five years"},{"title":"Costs","text":"Recovered within two years"},{"title":"Ask your bank first","text":"It may match the offer for a small fee"}]}
```

## Ask your own bank first

Your rate usually has two parts: an outside rate, such as the repo rate, and a **spread** that the bank adds. For new customers, the spread may have fallen. Many banks will move you to the present spread for a conversion fee of a few thousand rupees.

A short letter often works:

> "I have paid my home loan on time for six years. New customers are offered 8.0%, and I pay 8.8%. I have an offer from another bank. Please move me to your current rate, or let me know the reason why not."

This takes a day instead of a month, and no papers have to move.

If your loan is very old, it may still follow an internal rate of the bank (base rate or MCLR). These often fall slowly when the repo rate is cut. Ask for a change to the repo-linked system.

## The trap in a transfer

The new bank offers "a lower EMI". Check the tenure. If you had 15 years left and the new loan runs for 20, the EMI falls mainly because you pay longer.

- 8.8%, 15 years left: interest ₹28.15 lakh
- 8.0%, fresh 20 years: EMI ₹29,275, interest **₹35.3 lakh**

The rate is lower, and yet you pay ₹7 lakh more. **Keep the same end date, or an earlier one.** Better still, keep paying your old EMI of ₹35,084 at the lower rate. The loan would end about 15 months sooner.

Also be careful with a **top-up** offered during the transfer. It is new debt for 15 years. A holiday paid in this way costs you until your hair is grey.

## Refinancing other loans

- **Card debt to a personal loan:** often the biggest win, from about 40% to 15%.
- **Several small loans into one:** good if the total interest falls, and not only the EMI.
- **Education loan:** some banks lower the rate once you have a steady job.
- **Fixed-rate personal loan:** check the foreclosure charge, which can be 2% to 5%.

For floating-rate loans to individuals, lenders may not charge you for paying off the loan early, whether with your own money or through another bank.

## Part 2: Closing a loan properly

The last EMI is not the end. People have been refused loans years later because an old one was never marked as closed. Others could not sell a flat because the bank's claim was still on the papers.

```visual
{"type":"flow","title":"Closing day in five steps","steps":[{"title":"Ask for the closing figure","text":"In writing, valid for a certain date"},{"title":"Pay by bank transfer","text":"Never in cash to an agent"},{"title":"No-dues certificate","text":"With the loan number and a zero balance"},{"title":"Remove the claim","text":"On the property, vehicle or deposit"},{"title":"Check your report","text":"After a few weeks: \"closed\""}]}
```

### What to collect

| Loan | Papers and steps |
|---|---|
| **All loans** | No-dues certificate, final statement, unused cheques, autopay cancelled |
| **Home** | All original property papers, and release of the mortgage where it was registered |
| **Vehicle** | The bank's letter and Form 35, then removal of the bank's name at the transport office, and a changed insurance policy |
| **Gold** | Check weight and purity before you leave the counter |

For home loans, the bank must return your original papers and release its charge **within 30 days** of full repayment. If it is late because of its own fault, it owes you **₹5,000 for each day**. If it has lost papers, it must help you to get certified copies and pay for them.

Compare the papers with the list you received when the loan began. If you do not have that list, ask for it now and not in fifteen years.

## Worked example: Harish switches, then closes

Harish owes ₹35 lakh at 8.8%, with 15 years to go.

- **Week 1:** he asks two other banks. The best offer is 8.05% and costs of ₹32,000.
- **Week 2:** he shows it to his own bank. It offers 8.1% for a fee of ₹5,900 including GST.
- **Decision:** he stays. The new EMI would be ₹33,651, but he keeps paying ₹35,084.

His loan now ends about 13 months early. The whole thing cost him two letters and ₹5,900.

Years later, on closing day, he goes with a checklist. One paper is missing: the original approval plan. The bank finds it in another branch on day 41, eleven days late. He asks in writing for 11 × ₹5,000 = **₹55,000**, and receives it.

## When early closure is not wise

Paying off a loan feels wonderful. Still, check:

- Will you have an emergency fund afterwards?
- Is a more expensive loan still running? Close that one first.
- Are you using retirement money? An EPF withdrawal can cost you much more in the long run.
- Is there a foreclosure charge that eats the saving?

If only a few EMIs remain, the interest you save is small. There is no hurry.

## Questions people ask

**Will switching hurt my credit score?** One enquiry and a new account may cost a few points for a few months. The old loan will show as closed. That is fine.

**How often may I switch?** As often as it pays. In practice, check once a year and switch perhaps once or twice in the life of a loan.

**Is a 0.25% lower rate worth it?** Rarely by a transfer. But it is worth a letter to your bank.

**Should I tell the bank I am leaving?** Yes. A real written offer from another bank is your best argument.

## Common mistakes

- **Looking at the EMI and not at the end date.**
- **Starting the clock again** with every transfer.
- **Accepting a top-up** you had not planned.
- **Celebrating the last EMI** and forgetting the papers.

## Try this today

Find your current rate and your bank's rate for *new* customers on its website. If the gap is more than half a percent, write the letter above this week.

## Key takeaways

- Work out how many months it takes to recover the cost of switching.
- Ask your own bank for its current rate first.
- Never let a lower rate hide a longer loan.
- At closure, get the no-dues certificate and all original papers.
- Property papers must come back within 30 days. Check your credit report afterwards.
$md$
WHERE slug = 'loan-refinancing-balance-transfer-and-foreclosure';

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
    s := 'how-an-emi-works';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What are the two parts of every EMI?',
        'One part pays for borrowing. The other reduces what you owe.',
        2, ARRAY['Tax and insurance', 'Interest and principal', 'Savings and spending', 'Fee and penalty']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You borrow ₹2,00,000 and pay ₹6,000 a month for 40 months. How much is the interest?',
        '40 × ₹6,000 = ₹2,40,000. Minus the ₹2,00,000 borrowed leaves ₹40,000.',
        1, ARRAY['₹40,000', '₹6,000', '₹2,40,000', '₹20,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What usually happens if you choose a longer tenure for the same loan?',
        'You pay less each month but for longer, so interest runs for more months.',
        4, ARRAY['Both fall', 'Both rise', 'The EMI rises and the interest falls', 'The EMI falls and the total interest rises']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A shop offers a loan at "10% flat" and a bank at "13% reducing" for the same three years. Which is probably cheaper?',
        'A flat rate charges interest on the full amount to the end. 10% flat is roughly 17% to 18% on a reducing basis.',
        3, ARRAY['The shop''s loan, because 10 is less than 13', 'They cost the same', 'The bank''s loan', 'It is impossible to compare them']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which document shows the APR, all fees and the payment schedule?',
        'Lenders must give it to you before you sign. It makes offers easy to compare.',
        2, ARRAY['The PAN card', 'The Key Fact Statement', 'The credit score', 'The passbook']);

    s := 'good-debt-vs-bad-debt-education-car-and-personal-loans';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which question helps most to judge a loan?',
        'A useful loan leaves something that earns or lasts. Speed is not a benefit in itself.',
        4, ARRAY['How friendly is the salesperson?', 'How fast is the approval?', 'How many friends have one?', 'What will be left when the money is spent?']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A fridge costs ₹25,000 on "no-cost EMI" or ₹23,000 if you pay now. What does the EMI cost you?',
        'You give up a discount of ₹2,000. That is the hidden interest.',
        3, ARRAY['Nothing', '₹25,000', 'At least ₹2,000', '₹23,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which loan is the most likely to be sensible?',
        'It creates income that pays it back. The others leave nothing behind.',
        2, ARRAY['A loan for a holiday', 'A loan for a tool that earns more than its EMI', 'A card balance for new clothes', 'An app loan to pay another loan']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why can a fully financed new car be risky?',
        'If you must sell, you may receive less than you still owe.',
        1, ARRAY['Its value can fall faster than the loan', 'Car loans cannot be repaid early', 'The car belongs to the state', 'Its price always rises']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'An education loan is always good debt. Is that true?',
        'A costly course with few jobs can become a heavy burden.',
        4, ARRAY['Yes, because it is for education', 'Yes, because the rate is always zero', 'No, because loans are always bad', 'No, it depends on the course, the cost and the likely income']);

    s := 'personal-loans-borrow-smart-not-blind';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why do personal loans usually cost more than home loans?',
        'Without security the lender takes more risk and charges for it.',
        2, ARRAY['They are only for rich people', 'They are not backed by an asset', 'They have no paperwork', 'The government fixes a high rate']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which use of a personal loan at 14% is the most sensible?',
        'It replaces costly debt with cheaper debt, as long as you stop adding to the card.',
        1, ARRAY['Replacing a card balance at 42%', 'Buying shares', 'Paying for a holiday', 'Lending to a colleague']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You borrow ₹1,00,000. A fee of ₹2,000, GST of ₹360 and insurance of ₹1,640 are deducted. How much do you receive?',
        '₹1,00,000 − ₹4,000 = ₹96,000. You still pay interest on ₹1,00,000.',
        4, ARRAY['₹1,00,000', '₹98,000', '₹94,000', '₹96,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You have an FD of ₹2,00,000 and need ₹80,000 for eight months. What should you check first?',
        'The rate is usually just 1% to 2% above the FD rate, and the deposit stays in place.',
        3, ARRAY['A five-year personal loan', 'A cash advance on a card', 'A loan against the FD', 'An unknown loan app']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does the cooling-off period of a digital loan allow?',
        'It must be at least one day. It protects you from decisions made in a hurry.',
        2, ARRAY['Skipping the first three EMIs', 'Returning the money soon after and paying only for the days used, plus possibly a fee', 'Changing the borrower', 'Doubling the loan']);

    s := 'pay-later-and-app-loans';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is "buy now, pay later"?',
        'A lender pays the shop and you repay the lender. Late payment costs money and can hurt your credit record.',
        4, ARRAY['A discount', 'A type of savings account', 'A government benefit', 'A short loan']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You receive ₹4,500 and must repay ₹5,000 after 15 days. What is the cost?',
        '₹500 on ₹4,500 is about 11% for half a month, or well over 200% a year.',
        3, ARRAY['10% a year', 'Nothing', '₹500 for 15 days, which is a very high yearly rate', '₹50']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which request from a loan app is a clear warning sign?',
        'Lenders may not use your contacts. Illegal apps use them to threaten people.',
        2, ARRAY['A Key Fact Statement', 'Access to your contacts and photos', 'Your PAN for identification', 'The name of the lender']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'An app threatens to send insults to your family unless you pay more. What is the best first step?',
        'Paying rarely ends the threats. Reporting and telling people removes the pressure.',
        1, ARRAY['Save proof, report it and warn your contacts', 'Pay quickly and keep it secret', 'Take another loan', 'Give it more personal data']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What helps most to stop a debt spiral?',
        'New loans add new fees. One cheaper source and a list bring the total down.',
        4, ARRAY['Taking a loan from a sixth app', 'Deleting the apps and ignoring the debts', 'Paying only the smallest fee each week', 'Stopping new loans and moving to one cheaper source with a plan']);

    s := 'home-loan-mechanics-amortization-and-prepayment';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why does a home loan balance fall slowly in the first years?',
        'Interest is charged on a large balance, so little is left to reduce the principal.',
        2, ARRAY['The bank holds back your payments', 'Most of each early EMI is interest', 'The EMI rises every month', 'The price of the home falls']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You owe ₹30,00,000 at 9% a year. How much interest is due this month?',
        '₹30,00,000 × 9% ÷ 12 = ₹22,500.',
        1, ARRAY['₹22,500', '₹2,70,000', '₹9,000', '₹30,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'After a large prepayment, which choice usually saves the most interest?',
        'The loan ends earlier, so interest runs for fewer months.',
        4, ARRAY['Lowering the EMI and keeping the tenure', 'Extending the tenure', 'Moving the money back to savings', 'Keeping the EMI and shortening the tenure']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Interest rates rise and your EMI stays the same. What probably happened?',
        'Many banks extend the tenure. Check the months remaining on your statement.',
        3, ARRAY['The bank paid the difference', 'Your loan became interest-free', 'The bank made the loan longer', 'Your credit score rose']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'What should come before prepaying a home loan at 8.5%?',
        'Without a buffer, the next surprise could force you into a loan at a much higher rate.',
        2, ARRAY['Buying a second home', 'An emergency fund and clearing costlier debt', 'Closing your health insurance', 'Withdrawing your EPF']);

    s := 'education-loans-explained';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What happens to interest during the moratorium?',
        'The break is from payments. Unless a scheme pays the interest, it is added to what you owe.',
        4, ARRAY['It is always cancelled', 'It is paid by the college', 'It falls to zero after one year', 'It normally keeps building up']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Graduates of a course usually start at ₹4 lakh a year. Which loan fits the simple guide?',
        'A loan of about one year''s realistic starting pay, or up to one and a half, is usually manageable.',
        3, ARRAY['₹12 lakh', '₹20 lakh', '₹4 lakh', '₹40 lakh']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A first-year loan of ₹2,00,000 has a rate of 9%. How much is the monthly interest?',
        '₹2,00,000 × 9% ÷ 12 = ₹1,500.',
        2, ARRAY['₹18,000', '₹1,500', '₹900', '₹2,000']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which figure tells you most about likely earnings after a course?',
        'One very high salary says little. The median shows what a typical graduate earns.',
        1, ARRAY['The median salary reported by former students', 'The highest package in the brochure', 'The size of the campus', 'The number of adverts']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A parent signs the loan as co-borrower. What does that mean?',
        'A co-borrower is responsible for the full loan if the student cannot pay.',
        4, ARRAY['The parent only confirms the student''s address', 'The parent receives a tax refund', 'The parent has no duty at all', 'The parent also owes the loan, and it appears in their credit report']);

    s := 'debt-snowball-vs-debt-avalanche-payoff-strategies';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'In the avalanche method, which debt gets the extra money first?',
        'High rates grow fastest, so removing them first costs the least overall.',
        2, ARRAY['The one with the smallest balance', 'The one with the highest interest rate', 'The oldest one', 'The one with the largest balance']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What is the main strength of the snowball method?',
        'The smallest debt goes first, so a whole bill disappears early.',
        1, ARRAY['Quick wins that keep you motivated', 'The lowest total interest', 'It needs no monthly payment', 'It lowers your interest rates']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You finish a debt whose payment was ₹2,500. What should you do with that money?',
        'The total payment stays the same, so the next debt falls faster.',
        4, ARRAY['Spend it', 'Take a new loan with the same EMI', 'Divide it equally among shops', 'Add it to the payment on the next debt']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Debts: card ₹40,000 at 42%, bike ₹15,000 at 10%, personal ₹90,000 at 16%. Which comes first in the snowball method?',
        'The snowball looks only at the balance. ₹15,000 is the smallest.',
        3, ARRAY['The card', 'The personal loan', 'The bike loan', 'All three equally']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'You have ₹50,000 spare and a personal loan at 16%. A friend suggests a fund that may earn 12%. What is the better choice?',
        'Saving 16% for certain is better than possibly earning 12% before tax.',
        2, ARRAY['Invest, because 12% is a high return', 'Repay the loan, because it saves a certain 16%', 'Split it over five new loans', 'Keep it in cash at home']);

    s := 'loan-refinancing-balance-transfer-and-foreclosure';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'Switching costs ₹24,000 and lowers your EMI by ₹1,200, with the same end date. When have you recovered the cost?',
        '₹24,000 ÷ ₹1,200 = 20 months. If you keep the loan longer than that, you gain.',
        4, ARRAY['After 12 months', 'After 2 months', 'After 240 months', 'After 20 months']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A new bank offers a lower rate and a fresh 20-year term. You have 12 years left. What is the main danger?',
        'A longer term can cost more than the lower rate saves. Keep the same end date.',
        3, ARRAY['The property will be sold', 'Your EMI must rise', 'You may pay more interest in total because the loan runs longer', 'You lose your credit history']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What is usually the easiest first step to a lower rate?',
        'A conversion is often quick and costs little, and no papers have to move.',
        2, ARRAY['Stop paying the EMI', 'Ask your own bank to move you to its current rate', 'Take a top-up loan', 'Close all bank accounts']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You repay your home loan in full. By when must the bank return your original papers?',
        'For delays caused by the bank, it owes ₹5,000 for each day.',
        1, ARRAY['Within 30 days', 'Within 3 years', 'Only when you ask for a new loan', 'Never']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which paper proves that you owe nothing more?',
        'Keep it for good, and check that your credit report says "closed".',
        4, ARRAY['The first EMI receipt', 'The sanction letter', 'The loan advert', 'The no-dues certificate']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
