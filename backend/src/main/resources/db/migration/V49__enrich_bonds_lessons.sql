-- ============================================================
-- FinVerse — V49: Longer bonds lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Bonds: The Calm Part of Your Money',
  description = 'Why the less exciting half of a portfolio matters so much, what bonds can do for you, and when the harbour is not as safe as it looks.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
In every family there is one person who never makes headlines. They pay the bills on time, keep a spare key and stay calm when everybody else is shouting. In your finances, that person is a bond.

Nobody tells stories about bonds at parties. But without this part, many people sell their shares at the worst moment, because they *have* to or because they cannot stand it any more.

## What is a bond, in one sentence?

You lend money to a government or a company, and in return you get **interest** on fixed dates and your **money back** on a fixed day.

A fixed deposit is a close relative: there, you lend money to a bank. The most important difference is that many bonds can be **sold on** before the end, at a price that changes.

## Lending instead of owning

| | Share | Bond |
|---|---|---|
| You are | An owner | A lender |
| You receive | A part of the profit, if there is one | Agreed interest |
| At the end | Nothing is promised | Your money back |
| If the company fails | You are last in line | You come before the owners |
| Chance | Unlimited | Limited |
| Bad year | −50% is possible | Usually a few percent |

You give up the big chance and receive reliability.

## What bonds do for you

**1. They pay on fixed dates.** That suits goals with a date, and people who live on their savings.

**2. They cushion.** Suppose you have ₹10,00,000 and shares fall by 40%, while bonds gain 6%.

- everything in shares: **₹6,00,000**
- 60% shares, 40% bonds: ₹3,60,000 + ₹4,24,000 = **₹7,84,000**

```visual
{"type":"bar","title":"₹10 lakh after a bad year for shares","unit":"inr","x":["Only shares","60 / 40 mix"],"series":[{"name":"What is left","values":[600000,784000]}],"caption":"Shares −40%, bonds +6%."}
```

**3. They give you ammunition.** After a crash you can use a part of your bonds to buy shares cheaply. Without a calm part, you can only watch.

**4. They help you sleep.** This cannot be measured, and it is perhaps the most important point.

## Who borrows?

- **Central government:** government securities (G-Secs), treasury bills. The highest safety in rupees.
- **States:** state development loans (SDLs). Very safe, with slightly more interest.
- **Public companies and banks**
- **Private companies and finance companies:** from very solid to very shaky

The rule never changes: **the less safe the borrower, the higher the interest.** If a bond pays 12% while the government pays a little over 7%, there is a reason for each additional percentage point.

## When the harbour is not calm

Bonds are *calmer* than shares, but not free of risk:

1. **Interest rate risk.** If rates rise, the prices of existing bonds fall. The longer the term, the more. If you wait until the end, you still get the full amount.
2. **Default risk.** The borrower cannot pay.
3. **Inflation.** 7% interest at 6% inflation, less tax: hardly anything is left.
4. **Liquidity.** Many company bonds are rarely traded. You may not find a buyer, or only at a low price.

A long government bond has no default risk, but a high interest rate risk. A short bond of a weak company is the opposite. "Safe" always needs the question: *safe from what?*

## You may own bonds already

EPF, PPF, NSC, bank deposits, Senior Citizens' Savings Scheme: all are loans at a fixed rate. For many employees, this part is already large. Count it before you buy more.

| | Rate now | Can you sell it? |
|---|---|---|
| PPF | 7.1%, tax-free | No, 15 years |
| NSC | 7.7% | No, 5 years |
| Government bond, 10 years | a little over 7% | Yes, at the day's price |
| Bank deposit | often 6% to 7% | Break it with a penalty |

(As of December 2026. Government rates are checked every quarter.)

You can see that a government bond does not automatically pay more. For small amounts, PPF and NSC are often simpler and better.

## How much do you need?

It depends on the date of your goal and your nerves. As a rough guide:

- goal within 3 years: everything
- 3 to 7 years: half or more
- more than 10 years: 20% to 40%

```visual
{"type":"flow","title":"Which bond for which job?","steps":[{"title":"Money for next year","text":"Deposit, liquid fund, treasury bill"},{"title":"A goal with a date","text":"A bond or deposit that ends just before it"},{"title":"The calm part for decades","text":"EPF, PPF, good bond fund"},{"title":"Income in retirement","text":"SCSS, government bonds"}]}
```

## Worked example: Sudha and the "boring" third

Sudha, 50, has ₹18,00,000. Her brother mocks her because ₹6,00,000 are in PPF, NSC and a government bond. "Shares made 16% last year!"

A year later shares fall by 30%.

- Her brother: ₹18,00,000 → **₹12,60,000**. His daughter's college starts in June. He has to sell.
- Sudha: ₹12,00,000 in shares → ₹8,40,000. Bonds → ₹6,42,000. Together **₹14,82,000**. She pays for the kitchen repair from the bonds and does not touch the shares.

After two more years prices have recovered. Sudha's shares recover with them. Her brother had to sell a part at the bottom, and that part did not come back.

The boring third had earned "only" 7%. In fact it had earned *time* for her.

## Questions people ask

**Aren't fixed deposits enough?** For many people, yes. Bonds are useful for longer terms, larger sums and more safety than one single bank offers beyond ₹5 lakh.

**Can I lose money with bonds?** Yes: if you sell at a bad time, or if the borrower fails.

**Do bonds beat inflation?** Only just, and after tax sometimes not at all. That is why they are the calm part and not the whole plan.

**When do I sell a bond?** When you need the money, when the mix must be corrected, or when the borrower gets clearly weaker.

**How do I buy them?** Government bonds free of charge from RBI Retail Direct. Others on the exchange or on registered platforms. Or, most simply, through a fund. There are separate lessons on this.

**Are bonds only for older people?** No. Anyone with a goal in the next few years needs them.

## Common mistakes

- **Seeing the calm part as "wasted".**
- **Chasing 12%** and calling it a safe bond.
- **Buying long-term bonds for a short-term goal.**
- **Forgetting EPF and PPF** when counting.

## Try this today

Add up everything that you have lent at a fixed rate: deposits, EPF, PPF, NSC, bonds. What percentage of your wealth is that?

## Key takeaways

- With a bond you are a lender and not an owner.
- Bonds cushion bad years and give you time.
- More interest always means more risk somewhere.
- Rates, defaults, inflation and lack of buyers are the four dangers.
- EPF, PPF and deposits already belong to your bond part.
$md$
WHERE slug = 'bonds-the-safe-harbor-of-your-portfolio';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'bonds'),
  'How a Bond Works: Face Value, Coupon, Price and Yield',
  'how-a-bond-works',
  'Follow one bond from the first day to the last, and understand why its price moves although the interest is fixed.',
  $md$
A cousin wants to borrow ₹1,000 from you. He promises ₹80 each December and the ₹1,000 back after five years. You agree. That is a bond, just without the elegant paper.

After a year you need the money yourself. Your sister would take over the loan. How much should she pay you? ₹1,000? More? Less? In this question lies everything you need to know about bonds.

## The four words

| Word | Meaning | Our example |
|---|---|---|
| **Face value** | What is paid back at the end | ₹1,000 |
| **Coupon** | Yearly interest, in percent of the face value | 8% = ₹80 |
| **Maturity** | The day of repayment | In 5 years |
| **Price** | What somebody pays for it today | Changes |

The first three are *fixed*. Only the price moves.

## The life of a bond

```visual
{"type":"bar","title":"What you receive from a ₹1,000 bond","unit":"inr","x":["Year 1","Year 2","Year 3","Year 4","Year 5"],"series":[{"name":"Payment","values":[80,80,80,80,1080]}],"caption":"8% a year for five years, and the face value at the end."}
```

If you buy at ₹1,000 and keep the bond to the end, you receive ₹1,400 in total. Nothing in between can disturb that, as long as the borrower pays.

Many bonds pay twice a year, and some monthly.

## Why does the price change?

Back to your sister. In the meantime, new loans pay **9%**. For ₹1,000 she could get ₹90 a year. Why should she pay you the full ₹1,000 for only ₹80? She will offer less: about **₹968**. Then both are equally good for her.

If new loans pay only **7%**, your bond is a treasure. She will gladly pay about **₹1,034**.

> **Interest rates up → prices of old bonds down.**
> **Interest rates down → prices of old bonds up.**

Think of a seesaw. This is the most important sentence about bonds.

And at maturity? On the last day, everybody receives ₹1,000. So the price moves back to the face value as the end comes closer, whatever happened in between.

```visual
{"type":"line","title":"Whatever happens, it ends at the face value","unit":"inr","x":["0","1","2","3","4","5"],"xLabel":"Years","series":[{"name":"Rates rise to 9%","values":[1000,968,975,982,991,1000]},{"name":"Rates fall to 7%","values":[1000,1034,1026,1018,1009,1000]}],"caption":"An 8% bond when market rates change in the first year and then stay."}
```

## Coupon is not yield

Three numbers that are often confused:

**Coupon:** 8% of the face value. Fixed for ever.

**Current yield:** interest ÷ today's price. ₹80 ÷ ₹968 = **8.26%**.

**Yield to maturity (YTM):** what you really earn per year if you buy today and keep the bond to the end. It includes the interest *and* the gain or loss up to ₹1,000. Here: **9%**.

When you compare bonds, use the **YTM**. A 10% coupon sounds great. But if the bond costs ₹1,120 and ends in two years, you earn only about 3.7% a year.

## Special kinds

- **Zero-coupon:** no interest in between. You pay less than the face value and receive the full amount at the end. Treasury bills work like this.
- **Floating rate:** the interest is adjusted regularly. The price therefore moves little.
- **Callable:** the borrower may repay early. They will do it when rates have fallen, just when it does not suit you.
- **Perpetual:** no repayment date. Not for beginners.
- **Convertible:** can become shares.

## Secured or unsecured?

With a **secured** bond, certain assets of the company serve as security. With an **unsecured** bond, you rely on the promise alone. With a **subordinated** bond, you get your money only after other lenders. The lower in the queue, the higher the interest.

"Secured" does not mean "safe". Machines of a bankrupt company are often worth less than hoped, and the process takes years.

## Accrued interest

You buy a bond in the middle of the interest period. The seller has already "earned" three months of interest. You pay it to them on top of the price, and later receive the full interest payment. Do not be surprised if the bill is a little higher than the price.

## Worked example: Ganesh and the 9.5% offer

Ganesh sees a bond of a finance company: coupon 9.5%, face value ₹10,000, price **₹10,450**, three years to go.

He thinks, "9.5%! My bank pays 6.5%." Then he calculates:

- Interest in three years: 3 × ₹950 = ₹2,850
- Loss at maturity: ₹10,450 − ₹10,000 = ₹450
- Real gain: ₹2,400 on ₹10,450 in three years

That is a YTM of about **7.8%** a year. Not bad, but far away from 9.5%. After tax in the 20% slab, about 6% is left. The company has an A rating, which is not top quality.

A deposit at a large bank pays 6.5%. The difference is 1.3 percentage points, for a real risk of losing the money. Ganesh decides that this is not enough for him. Another person could decide differently. But both should know the *7.8*.

## Questions people ask

**What happens if I never sell?** Then the price in between does not matter to you. You receive interest and the face value, if the borrower pays.

**Can the interest of a bond be changed later?** Not with a fixed coupon. It stays the same whatever happens. Only with floating rate bonds is a new rate set on fixed dates, by a rule that is written in the terms.

**What is the difference from a loan to a friend?** The rules are written down, the bond can usually be sold on, and a trustee watches over the rights of the lenders. With a friend you have only their word, and the friendship at stake.

**Why does the government also need a yield?** The state also competes for money. Its yield is the measure for all the others.

**What is a basis point?** A hundredth of a percentage point. "Rates rise by 25 basis points" means 0.25 points.

**Who sets the interest rates?** The RBI sets the repo rate for short loans to banks. The market decides about long terms, by what people expect about inflation and government debt.

## Common mistakes

- **Comparing coupons** instead of YTM.
- **Being surprised by a falling price** although you intend to wait.
- **Overlooking a call date.**
- **Reading "secured" as "guaranteed".**

## Try this today

Look at an offer on a bond platform, without buying. Find face value, coupon, price, maturity and YTM. Is the YTM higher or lower than the coupon? Why?

## Key takeaways

- Face value, coupon and maturity are fixed, and the price moves.
- When interest rates rise, the prices of old bonds fall, and the other way round.
- At maturity you receive the face value, if the borrower can pay.
- Compare bonds by yield to maturity and not by coupon.
- Above the face value the YTM is lower than the coupon, and below it is higher.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'Lending to the Government: G-Secs, T-Bills and RBI Retail Direct',
  description = 'Get to know India''s safest rupee investments, open the free account, and decide whether they beat your deposit.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
When banks look for the safest place for their money, they lend it to the government. For a long time, private people could hardly get to this counter. Since 2021 you can open an account directly with the Reserve Bank of India, free of charge.

## Why so safe?

The Indian government can raise taxes, and it borrows in its *own* currency. That it does not repay a rupee bond is about the most unlikely event in Indian finance. Bank deposits are insured up to ₹5 lakh per bank. Government bonds have no such limit.

But: *safe repayment* does not mean *stable price*.

## The four kinds

| | Term | Interest | Good for |
|---|---|---|---|
| **Treasury bills (T-bills)** | 91, 182 or 364 days | None, bought below the face value | Parking for months |
| **Government bonds (G-Secs)** | 2 to 50 years | Fixed, every six months | Long goals, regular income |
| **State development loans (SDLs)** | Often 10 years and more | Fixed, a little higher | The same |
| **Floating Rate Savings Bonds** | 7 years | Adjusted every six months | Income without price risk |

### How a T-bill works

You pay ₹98.50 and receive ₹100 after 91 days. The gain is ₹1.50.

$$\text{Yield} = \frac{100 - 98.50}{98.50} \times \frac{365}{91} = 6.1\%$$

That was about the rate at the auctions in late December 2026. The bill for 364 days paid a little more.

### How a G-Sec works

The name says it all. "7.10% GS 2036" means: 7.10% interest a year, repayment in 2036. For ₹1,00,000 of face value you receive ₹3,550 every six months, and ₹1,00,000 in 2036.

In December 2026, government bonds with ten years to go paid about **7.2% to 7.3%** a year.

## Open an RBI Retail Direct account

1. Go to **rbiretaildirect.org.in**, or use the RBI app of the same name.
2. You need PAN, Aadhaar, a bank account, an email address and a phone number.
3. After the KYC, you receive a *Retail Direct Gilt account*. There is no opening fee and no yearly fee.

Then you have two ways:

```visual
{"type":"flow","title":"Two ways to buy","steps":[{"title":"Auction (primary)","text":"You name the amount, from ₹10,000. You get the average price."},{"title":"Market (secondary)","text":"You buy from others on the same portal, at today's price"},{"title":"Then","text":"Interest goes to your bank account"},{"title":"At the end","text":"The face value arrives automatically"}]}
```

In the auction you do not have to bid against the banks. You choose "non-competitive" and automatically get the average result.

**Other ways:** the exchanges NSE and BSE through your broker, or a gilt fund.

## What about the tax?

- **Interest:** your slab rate. For most G-Secs, no TDS is deducted. You must declare it yourself.
- **T-bills:** the gain is short-term and taxed at your slab rate.
- **Sale of a listed bond** after more than 12 months: 12.5% on the gain. Before that: your slab rate.

After tax in the 20% slab, 7.2% becomes about **5.7%**. In the 30% slab, it is 5.0%. This is less than PPF with its tax-free 7.1%. So fill PPF first, if you can wait 15 years.

## The risk: selling early

You own a bond with 7.2% and ten years to go. Market rates rise by one point. If you sell now, you receive only about **₹93** for every ₹100. With thirty years to go, only **₹89**.

If you wait until the end, you receive ₹100. That is why you should choose the maturity so that it **fits your goal**.

And there is a second hurdle: for some bonds there are few private buyers on the portal. Selling small amounts can take time or cost a discount.

## Floating Rate Savings Bonds (FRSB)

- Rate: always **0.35 points above the NSC**. With an NSC rate of 7.7%, that makes **8.05%**. It is reset on 1 January and 1 July.
- Term of seven years, from ₹1,000, no upper limit
- Interest every six months. ₹1,00,000 at 8.05% pays ₹4,025 per half-year.
- **No price risk**, because it cannot be sold.
- That is also the catch: before seven years, only people from 60 can get out, with a penalty.
- Interest is fully taxable, with TDS.

For safe income, this is one of the best rates in the country. It is not for money that you may need.

## Deposit, G-Sec or T-bill?

| Your situation | Often fits |
|---|---|
| Less than ₹5 lakh, one to three years | Bank deposit |
| ₹20 lakh, needed in ten months | T-bills for the part above the insured limit |
| Fixed income for ten years | G-Sec or FRSB |
| 15 years, growth without tax | PPF |
| You want no work at all | Target maturity fund |

## Worked example: Mr Joshi's sale of a house

Mr Joshi, 58, has sold a flat and needs ₹40 lakh for a new one in about nine months. His bank offers 6.6%.

"Is everything safe there?" he asks. If he puts it all into one bank, ₹35 lakh are above the insured limit.

- ₹5 lakh stay in the bank for the deposit on the new flat.
- **₹35 lakh** go into T-bills: a part for 182 days, a part for 91 days that he renews twice.

The yield is about 6.1% to 6.4%, a little *less* than the bank. In return, the whole amount is with the government. For nine months, 0.3% is about ₹8,000. That is the price of his peace of mind, and he pays it gladly.

For small sums he would have chosen the bank.

## Questions people ask

**Can I buy with ₹10,000?** Yes, that is the smallest amount in most auctions.

**How do my heirs get the bonds?** You can enter up to two nominees in the account. Do it straight away.

**Can I use the bonds as security for a loan?** Many banks accept them.

**What happened to Sovereign Gold Bonds?** The government no longer issues new ones. The lesson on special bonds explains what is left.

**Is a gilt fund the same?** No. It never ends, and its price moves all the time. With a single bond, you know the last day.

## Common mistakes

- **Putting money for next year into a 30-year bond.**
- **Forgetting the interest in the tax return.**
- **Expecting to sell at any moment** at the full price.
- **Falling for a copy** of the RBI website. Type in the address yourself.

## Try this today

Look at the auction calendar on the RBI Retail Direct website. When is the next T-bill auction, and what was the last yield? Compare it with your bank's one-year deposit.

## Key takeaways

- Government bonds are the safest rupee investment, with no upper limit.
- The account with RBI Retail Direct is free, and you can start at ₹10,000.
- T-bills suit months, and G-Secs suit years.
- If you sell early, you carry the interest rate risk.
- Because of tax, PPF is often better for long-term savings.
$md$
WHERE slug = 'government-securities-tbills-and-rbi-retail-direct';

UPDATE lessons SET
  title = 'Corporate Bonds and Credit Ratings: What the Letters Really Say',
  description = 'Understand ratings from AAA to D, calculate whether extra interest is worth the risk, and learn from bonds that failed.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
"Earn 12% fixed! Secured! Rated A!" The advert is green, with a smiling couple. Next to it, in small letters: "Investments are subject to risk."

Fixed, secured, rated: three words that sound like safety. After this lesson you will know what each of them is worth.

## Why companies pay more than the state

A company can go bankrupt. So you demand more interest. The difference compared with a government bond of the same length is called the **credit spread**.

| Borrower | Rough yield at the end of 2026 |
|---|---|
| Government, 10 years | a little over 7% |
| AAA company | about 8% |
| AA | about 8.5% to 10% |
| A | about 10% to 12% |
| BBB and lower | higher, often above 12% |

```visual
{"type":"bar","title":"The weaker the borrower, the higher the yield","unit":"percent","x":["Govt","AAA","AA","A"],"series":[{"name":"Rough yield","values":[7.3,8,9.2,11]}],"caption":"Rough middle values from December 2026. They change every day and differ from bond to bond."}
```

## What ratings mean

Agencies such as CRISIL, ICRA, CARE and India Ratings judge how likely it is that a borrower will pay *on time*.

| Rating | In words |
|---|---|
| **AAA** | Highest safety |
| **AA** | High safety |
| **A** | Adequate, but sensitive to bad times |
| **BBB** | Moderate. The lowest level called "investment grade" |
| **BB, B** | Risky |
| **C** | Very risky |
| **D** | Has already failed to pay |

A plus or minus shows the fine steps.

**What a rating is not:**
- no guarantee
- no statement on whether the interest is *fair*
- no statement on how easily you can sell
- not valid for ever. It can be changed at any time.

And note who pays for it: in most cases the *borrower* itself.

## When letters fall

In 2018, the large infrastructure group **IL&FS** failed. Only weeks earlier, its debt had carried top ratings. Within a short time, it fell to D. Funds, pension schemes and private investors were affected.

In 2020, certain bonds of **Yes Bank** (AT1 bonds) were written down to *zero*, although the bank itself continued to exist. Some of them had been sold to older customers as "better fixed deposits".

Two lessons follow: even AAA is no guarantee, and the *type* of bond is as important as the name on it.

## Who gets paid first?

```visual
{"type":"flow","title":"The queue when a company fails","steps":[{"title":"Secured lenders","text":"Banks, secured bonds"},{"title":"Unsecured bonds","text":"Rely on what is left"},{"title":"Subordinated bonds","text":"Behind other lenders"},{"title":"AT1 / perpetual","text":"Can be written down to zero"},{"title":"Shareholders","text":"Usually nothing"}]}
```

Even at the front of the queue, you often get only part of your money, and after years.

## Is the extra interest worth it?

Let us calculate. You put ₹1,00,000 into ten different bonds of ₹10,000 at 11%. If all pay, you have ₹1,11,000 after a year.

Now *one* of the ten fails, and you get back 40%:

- nine pay: 9 × ₹11,100 = ₹99,900
- one fails: ₹4,000
- together **₹1,03,900**, a gain of only **3.9%**

A government bond would have brought 7.3%. **A single failure among ten** has eaten up the extra interest of the whole year, and more.

If you own only *one* of these bonds, and it is the wrong one, you have ₹40,000 instead of ₹1,11,000.

With bonds the gain is limited and the loss is not. That is why spreading matters here even more than with shares, and it is hard with small sums. A fund does it for you.

## Seven questions before you buy

1. How does the company earn its money? Can I explain it?
2. Which rating, from whom, and *since when*? Was it lowered recently?
3. What do similar bonds pay? Why does this one pay more?
4. Secured, unsecured, subordinated, perpetual?
5. When does it end? Can the company repay earlier?
6. Is it traded? How much per day?
7. How large would it be in my portfolio? (At most 5% per company, better 2% to 3%.)

## Tax

- **Interest:** your slab rate. If a company pays you more than ₹10,000 a year, it usually deducts 10% TDS.
- **Sale of a listed bond:** more than 12 months: 12.5%. Before that: slab rate.
- **Unlisted bonds:** always slab rate.

11% before tax becomes about 8.7% in the 20% slab and 7.6% in the 30% slab.

## Worked example: Mr and Mrs Pillai and the 12% offer

The Pillais, both 63, have ₹15,00,000. A platform recommends a bond: 12%, A−, secured, 24 months, monthly interest. That would be ₹15,000 a month.

They go through the seven questions:

- The company lends money to small dealers. Three years old.
- The rating was A until March, now A−.
- AAA pays 8%. So there are **four extra points**.
- "Secured" by the loans to the dealers. If the dealers do not pay, the security is worth little as well.
- Almost no trading.

They compare with SCSS: 8.2%, government, ₹15,00,000 → **₹10,250 a month** on average. The difference is ₹4,750 a month. In return for that, they would risk their entire savings on one three-year-old company.

They choose SCSS. "If we were 35 and it was 3% of our money, we could talk about it," says Mrs Pillai. She has understood the whole lesson.

## Fixed deposits of companies

These also exist, often from finance companies. They are **not** insured by DICGC, unlike bank deposits, and are usually unsecured. Judge them exactly like a bond.

## Questions people ask

**Is a bond from a public company safe?** Usually safer than from a private one. But the state guarantees only what it *expressly* guarantees. Read the document.

**What is a bond's "outlook"?** The direction in which the agency is leaning: stable, positive or negative. "Negative" is an early warning.

**My bond has been downgraded. Must I sell?** Look at the reason. If you find a buyer at a reasonable price and are worried, sell. Often the price has already fallen.

**How do I spread ₹50,000?** Not with single bonds. Take a corporate bond fund with mostly AAA.

## Common mistakes

- **Looking first at the interest.**
- **Confusing "secured" with "safe".**
- **Putting everything into one bond**, because it pays monthly.
- **Never checking the rating again** after buying.

## Try this today

Look for a bond that pays more than 11%. Read the page with the risk factors. Can you say in one sentence why it has to pay so much?

## Key takeaways

- Extra interest is pay for risk and not a gift.
- Ratings are opinions that can change quickly.
- The place in the queue is as important as the name of the company.
- One failure among ten can cost the extra interest of a whole year.
- Spread widely, or use a good fund.
$md$
WHERE slug = 'corporate-bonds-credit-ratings-and-default-risk';

UPDATE lessons SET
  title = 'Yield, Duration and the Yield Curve: How Rates Move Your Bonds',
  description = 'Estimate how much a bond gains or loses when interest rates change, and choose the length that fits your goal.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
In 2022, many people around the world made a strange discovery. They had bought "safe" government bonds, and some of these funds lost 20% or more in a year. No government had failed. What had happened?

Interest rates had risen, and the bonds were *long*. With one number, you could have known the danger in advance. It is called **duration**.

## The seesaw, with numbers

A bond pays 7.2%. Then market rates rise to 8.2%, or fall to 6.2%. What is it worth now?

| Years to go | Rates +1 point | Rates −1 point |
|---|---|---|
| 1 | ₹99.1 | ₹100.9 |
| 3 | ₹97.4 | ₹102.7 |
| 5 | ₹96.0 | ₹104.2 |
| 10 | ₹93.4 | ₹107.3 |
| 30 | **₹89.0** | **₹113.5** |

```visual
{"type":"line","title":"The longer the bond, the wilder the seesaw","unit":"inr","x":["1","3","5","10","30"],"xLabel":"Years to maturity","series":[{"name":"Rates rise by 1 point","values":[99.08,97.43,96.03,93.35,88.95]},{"name":"Rates fall by 1 point","values":[100.94,102.66,104.19,107.29,113.48]}],"caption":"Price of a 7.2% bond with a face value of ₹100."}
```

Why does the length matter so much? If you are tied to a rate that is too low for only one year, it hardly hurts. If you are tied to it for 30 years, it hurts a lot.

## Duration: one number for the length

**Macaulay duration** is the *average waiting time* until you get your money back, weighted by the amounts. A 10-year bond with 7% interest has a duration of about 7.5 years, because you receive interest on the way.

**Modified duration** is derived from it and answers the practical question:

> If rates change by 1 point, the price changes by about this many percent, in the opposite direction.

$$\text{Price change} \approx -\text{duration} \times \text{rate change}$$

**Example:** a fund has a modified duration of 5. Rates rise by 0.5 points. Price: about −5 × 0.5 = **−2.5%**.

For large movements the formula is only approximate. In reality, bonds fall a bit less and rise a bit more. (This is called convexity.) For a rough check it is good enough.

## What influences duration?

- **Longer term:** more
- **Lower coupon:** more, because you wait longer for your money. For a zero-coupon bond, Macaulay duration is exactly the time to maturity.
- **Floating rate:** very little

You find the number in the factsheet of every bond fund.

## The cushion: interest

A price loss is only half of the story. During the year you also receive interest.

A fund with a duration of 3 and a yield of 7.5%. Rates rise by 1 point:

- price: −3%
- interest: +7.5%
- **year: about +4.5%**

With a duration of 9: −9% + 7.3% = **−1.7%**. The cushion is no longer enough.

And after that, the fund earns the *higher* rate. As a rule of thumb: if you stay invested for about as long as the duration, a single rise in rates hardly harms you.

```visual
{"type":"flow","title":"The simplest rule about bonds","steps":[{"title":"When do I need the money?","text":"For example in 4 years"},{"title":"Duration ≤ this time","text":"A fund with 3 to 4"},{"title":"Then relax","text":"Changes in rates largely even out"}]}
```

## The yield curve

If you place the yields of government bonds next to each other, from short to long, you get the **yield curve**.

- **Rising (normal):** longer terms pay more. People want a reward for the uncertainty.
- **Flat:** hardly any difference. Then ask why you should commit yourself for long.
- **Inverted:** short terms pay more. This often happens when people expect falling rates or a weak economy.

In late December 2026, three months paid about 6.1% and ten years about 7.3%. A normal, rising curve.

## What moves the rates?

1. **Inflation.** The most important driver
2. **RBI.** It raises the repo rate against inflation and lowers it to help the economy.
3. **Government borrowing.** If the state needs a lot, it has to offer more.
4. **The world.** High rates in the US pull money away.

Can you predict it? Large banks with hundreds of experts are regularly wrong. Do not build your savings on it.

## Reinvestment risk

Short bonds have the opposite problem. A deposit at 7% ends after a year. By then, new ones pay only 5.5%. If you *need* the income, that is a risk too.

- Long: the price moves, the income is fixed.
- Short: the price is stable, the income moves.

A **ladder** of several terms is a good compromise. The last lesson of this category shows it.

## Worked example: Radhika's two funds

Radhika is saving for a house in three years. She has ₹8,00,000. Two funds:

| | Fund Short | Fund Long |
|---|---|---|
| YTM | 7.4% | 7.5% |
| Modified duration | 2.1 | 8.6 |
| Last year | 6.9% | **12.3%** |

Her banker recommends *Long*. "Twice as good!" Radhika calculates for a rise of 1 point next year:

- *Short:* 7.4 − 2.1 = **+5.3%** → ₹8,42,400
- *Long:* 7.5 − 8.6 = **−1.1%** → ₹7,91,200

And if rates *fall* by one point: Short +9.5%, Long +16.1%.

For Long, she would get only 0.1% more YTM and a large bet on falling rates. Last year this bet was won. She needs a house and not a bet. She chooses *Short*, and because the money for the last year must not swing at all, she moves to a deposit in two years.

## Questions people ask

**Is it bad when my bond fund falls because of rates?** Annoying for the moment. But after that it earns more. For people who go on saving, higher rates are good news.

**When do long bonds make sense?** If you have long, fixed obligations or want to secure today's rate for many years. An insurance company does just that.

**Does duration matter if I hold a single bond to the end?** Hardly. You know your payments. You only carry inflation and the risk of default.

**Can duration be negative?** Not with normal bonds. Prices and rates move in opposite directions.

**Does duration say something about default?** No. For that you need the rating. The two are independent.

## Common mistakes

- **Buying last year's best bond fund.** It was often simply the longest.
- **Betting on falling rates** because "everybody" expects them.
- **Confusing term and duration.**
- **Fearing every small loss** in a fund that fits your goal.

## Try this today

Look up the modified duration of a bond fund. Multiply it by 1. That is roughly the percentage by which its price would fall if rates rose by one point. Could you live with it?

## Key takeaways

- Rates up, prices down, and the more so the longer the bond.
- Modified duration tells you by how many percent, roughly.
- Interest softens price losses, for short bonds especially.
- Choose a duration that is not longer than your time.
- Nobody can predict rates reliably, so do not bet on them.
$md$
WHERE slug = 'bond-yields-interest-rate-sensitivity-and-duration';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'bonds'),
  'Buying Bonds Yourself: Five Ways and a Checklist',
  'how-to-buy-bonds-as-an-individual',
  'Compare RBI Retail Direct, exchanges, online platforms, public issues and funds, and avoid the traps of small bond purchases.',
  $md$
For decades, bonds were a matter for banks and insurers. The smallest amount was often ₹10 lakh. That has changed: for many company bonds ₹10,000 is enough today, and for government bonds too. So the question is no longer *whether* you can, but *where*, and what to look out for.

## The five ways

| Way | What you get | Smallest amount | Costs |
|---|---|---|---|
| **1. RBI Retail Direct** | Government, states, T-bills, FRSB | ₹10,000 (FRSB ₹1,000) | None |
| **2. Exchange (broker)** | Listed bonds of all kinds | One bond | Brokerage, spread |
| **3. Online bond platform** | Company bonds, sometimes government | Often ₹10,000 | Usually *inside* the price |
| **4. Public issue** | New company bonds (NCDs) | Often ₹10,000 | None for you |
| **5. Funds and ETFs** | A basket of many bonds | From ₹100 to ₹500 | Expense ratio |

### Way 1: directly from the RBI

Free, safe, a little dry to use. The first choice for government bonds.

### Way 2: on the exchange

In theory you can buy everything that is listed. In practice, only a few bonds are traded each day. Check the *traded volume* and always use a limit order.

### Way 3: online platforms

They look like shopping websites: photos, stars, "only a few left!". They must be registered with SEBI as an **online bond platform provider** (OBPP). Check it on SEBI's website.

How do they earn money when the purchase is "free"? By buying a bond at, say, ₹98 and selling it to you at ₹100. That is legal, but you should compare: *the same bond* (same ISIN) can have different yields on different platforms.

### Way 4: public issues

For a few days, a company offers new bonds to the public, with a prospectus and several terms. You apply as in an IPO, and the money is blocked. Read the "risk factors" and what the money is for.

### Way 5: funds

For small sums, usually the most sensible way. You own a hundred bonds instead of two. The disadvantage is that the fund has no end date. **Target maturity funds** solve this. They end in a certain year.

## How much do I need to spread?

A sensible rule is: at most 5% of your bond money with *one* company. That means 20 companies × ₹10,000 = **₹2,00,000** in company bonds alone.

Below that, either stay with government bonds, where you do not need to spread, or take a fund.

```visual
{"type":"flow","title":"Which way suits you?","steps":[{"title":"Is PPF / deposit enough?","text":"For many people: yes, stop here"},{"title":"Only government?","text":"RBI Retail Direct"},{"title":"Company bonds under ₹2 lakh?","text":"A fund"},{"title":"More, and you enjoy checking?","text":"Single bonds, at most 5% each"}]}
```

## The checklist for a single bond

Copy these lines:

1. **Issuer** and what it does
2. **ISIN** (the bond's 12-character number)
3. **Rating**, agency, date, outlook
4. **Type:** secured? subordinated? perpetual?
5. **Price, coupon, YTM.** *Compare YTM, not coupon.*
6. **Maturity and call date**
7. **Interest payments:** monthly, yearly, at the end?
8. **Trading:** when was it last traded, and how much?
9. **Compared with** a government bond of the same length: how many extra points?

If you cannot fill in a line, the purchase can wait.

## What the platform does not put in large letters

- **"Fixed return 11.5%"** holds only if the company pays and you wait to the end.
- **"Secured 1.2x"** means that assets of ₹120 stand behind ₹100 of debt, *on paper*.
- **"Exit at any time"** often means: *if we find a buyer.*
- **Repayment in parts:** some bonds repay a part of the capital every month. The monthly payment looks high, but part of it is your own money.

An example of the last point: you invest ₹1,00,000 and receive ₹9,300 a month for twelve months. "₹11,600 profit!" The return sounds like 11.6%. In fact, you get your money back bit by bit, and on average only about half of it is invested. The yearly return is more than **20%**. That is not good news. It is a loud warning about the borrower.

## Safety on delivery

The bonds must land in **your demat account** (or your RBI account), usually on the next working day. If somebody says, "We keep it for you," or sends only a PDF certificate, stop at once.

Other products appear on some platforms too: invoice discounting, shares in lease contracts, loans to private people (P2P). **These are not bonds** and are mostly not covered by the same rules.

## Worked example: Thomas compares

Thomas wants to invest ₹1,50,000 for about four years.

| | Company bond, AA− | Target maturity fund 2031 | G-Sec 2031 |
|---|---|---|---|
| YTM | 9.6% | 7.4% | 7.0% |
| Costs | in the price | 0.15% a year | 0 |
| Number of borrowers | 1 | Many, mostly states and public companies | 1 (India) |
| Selling early | Hardly possible | On any day | Possible, price open |
| After 20.8% tax, roughly | 7.6% | 5.7% | 5.5% |

The bond brings about 2 points more a year, or roughly ₹3,000. If the company fails, up to ₹1,50,000 are gone. "How often would I have to be lucky?" he asks himself. The extra return over four years is about ₹12,000. A single failure costs twelve times that.

He takes the target maturity fund for ₹1,35,000, and, out of curiosity, the company bond for ₹15,000. If it goes wrong, he has paid for an expensive but bearable lesson.

## Tax in short

- Interest: slab rate, every year
- Listed bonds sold after more than 12 months: 12.5% on the gain
- Funds: slab rate, but only when you sell

## Questions people ask

**What if the platform closes?** The bonds are in your demat account. Interest comes directly from the borrower.

**Can I buy bonds through my normal broker?** Yes, listed ones. The selection is often difficult to survey.

**What does an ISIN beginning with INE or IN00 mean?** INE usually stands for companies, and IN followed by digits for governments. It helps you to check whether two offers are the same bond.

**Are bonds with monthly payments better?** Only if you need the money monthly. Otherwise you have to reinvest small amounts all the time.

## Common mistakes

- **Buying the highest number on the page.**
- **Owning two or three bonds** and calling it spreading.
- **Paying into the private account** of a "bond adviser".
- **Overlooking the call date.**

## Try this today

Choose a bond on a registered platform and note the ISIN. Look for the same ISIN on another platform or on NSE. Is the yield the same?

## Key takeaways

- For government bonds, RBI Retail Direct is free and direct.
- Platforms must be registered with SEBI, and their costs are in the price.
- Single company bonds make sense only with enough money to spread it.
- Compare YTM and check type, rating and trading.
- For small sums, a fund is nearly always the better way.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Special Bonds: Tax-Free, Gold, Floating Rate and Capital Gain Bonds',
  description = 'Four unusual kinds of bonds, for whom each is useful, and what has changed in recent years.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
Next to the normal bonds there are some special ones. Each was made for a particular purpose. Much of what you read about them online is out of date, because three of the four have changed a lot. Let us sort it out.

```visual
{"type":"flow","title":"Four special bonds, four questions","steps":[{"title":"Tax-free bonds","text":"Am I in the 30% slab and want steady income?"},{"title":"Sovereign Gold Bonds","text":"Do I already own some?"},{"title":"Floating Rate Savings Bonds","text":"Can I do without the money for 7 years?"},{"title":"Capital gain bonds","text":"Have I just sold property?"}]}
```

## 1. Tax-free bonds

Between about 2012 and 2016, public companies such as NHAI, REC and PFC issued bonds whose interest is **free of income tax**, *completely*, in both regimes. New ones have not been issued since then. You can only buy the old ones from others on the exchange.

**How do you compare?** Convert the tax-free yield:

$$\text{Equal taxable yield} = \frac{\text{tax-free yield}}{1 - \text{tax rate}}$$

Suppose that a bond has a YTM of 5.8% today.

| Your tax rate (with cess) | Equal to a taxable |
|---|---|
| 0% | 5.8% |
| 20.8% | 7.3% |
| 31.2% | **8.4%** |

```visual
{"type":"bar","title":"What 5.8% tax-free is worth","unit":"percent","x":["No tax","20.8%","31.2%"],"xLabel":"Your tax rate","series":[{"name":"Equal taxable yield","values":[5.8,7.32,8.43]}]}
```

For people in the highest slab, that is excellent for a bond with top safety. For someone who pays no tax, it is a bad deal.

**Watch out:**
- Look at the **YTM** and not the coupon. A bond with an 8.5% coupon can cost ₹1,200 instead of ₹1,000.
- Only the *interest* is free of tax. A gain from selling is not.
- Some series are hardly traded. Use limit orders.
- Some still run until 2033 to 2036, so they have interest rate risk.

## 2. Sovereign Gold Bonds (SGB)

They follow the gold price and additionally pay **2.5% interest** a year on the issue price. The term is eight years.

**What has changed:**
- Since February 2024 there have been **no new issues**.
- Since 1 April 2026, only someone who bought the bond *directly at issue* and holds it to maturity gets the gain **free of tax**.
- If you bought on the exchange, you pay tax on the gain, also at maturity: 12.5% after more than 12 months.

**If you own SGBs from the issue:** usually keep them. After five years an early return to the RBI is possible on certain dates, but the full tax advantage is tied to holding until maturity.

**If you would like to buy on the exchange:** compare the price with the gold value of the same day. Pay no more than the gold value plus the remaining interest, less tax. For most people a gold ETF is simpler. The ETF category has a separate lesson on gold.

And do not forget: an SGB is a bet on the *gold price*. The state guarantees that it pays, but not how much gold will be worth.

## 3. Floating Rate Savings Bonds (FRSB)

- Interest: NSC rate + 0.35 points. With an NSC of 7.7%, **8.05%**
- Adjusted every 1 January and 1 July
- Seven years, from ₹1,000, no upper limit
- Interest every six months, fully taxable
- No sale, no loan against it. Early exit only from the age of 60, after a minimum time and with a deduction

**The strength:** if rates rise, your interest rises too. And the value never falls.
**The weakness:** if rates fall, your interest falls too.

After tax: in the 20% slab about 6.4%, and in the 30% slab about 5.5%. If your total income is below the tax-free limit, you keep the full 8.05%. That makes it attractive for many retired people who have already filled SCSS.

## 4. Capital gain bonds

Have you sold a plot or a flat and made a long-term gain? If you put the *gain* into certain bonds of public companies **within six months**, you save the tax on it. They are often still called "54EC bonds" after the old law.

- At most **₹50 lakh**
- **Five years** locked
- Low interest, about 5.25%, and taxable
- Only for gains from land and buildings

**Is it worth it?** A gain of ₹20,00,000. Tax at 12.5% plus cess: ₹2,60,000.

- *With the bond:* you save ₹2,60,000. In return, ₹20 lakh are locked for five years at 5.25%, about 4.2% after tax.
- *Without:* you pay ₹2,60,000 and invest ₹17,40,000 freely.

After five years, the bond gives you about ₹24.5 lakh. To reach that with ₹17.4 lakh, you would need more than **7% a year after tax**. That is hard to get safely. So for careful people, the bond is good. Someone who wants to invest in shares for 15 years may decide differently. And if you buy a *home* with the money, there is another exemption. Ask a tax adviser before the six months are over.

## Worked example: three people, three answers

**Dr Rao**, 52, 30% slab, has enough shares and wants steady income. She buys tax-free NHAI bonds with a YTM of 5.8%. A government bond at 7.2% would leave her only 5.0%.

**Mr Khan**, 66, pension of ₹22,000, SCSS full with ₹30 lakh. He puts another ₹8 lakh into FRSB. That brings ₹32,200 every six months. Even together with SCSS, he stays below the limit for zero tax. Tax-free bonds would be nonsense for him.

**Preeti**, 29, reads a blog from 2022: "SGB: the best gold investment in the world!" She wants to buy one on the exchange. The price is 4% above the gold value, the remaining term is three years, and the tax advantage does not apply to her. The remaining 2.5% interest a year, less tax, just about makes up for the premium. She takes a gold ETF.

Three bonds, all good, but only for the right person.

## Questions people ask

**Why are there no more tax-free bonds?** They cost the state tax revenue. Whether there will be new ones is a political decision.

**Are these bonds as safe as government bonds?** SGB and FRSB come from the government itself. Tax-free and capital gain bonds come from companies owned by the state, with the highest ratings, but usually without an express guarantee.

**Do I have to declare tax-free interest?** Yes, in the tax return, as tax-free income.

**Can I give FRSB to my heirs?** Yes. Enter a nominee. The bond continues to run.

## Common mistakes

- **Trusting old articles** on SGBs.
- **Buying tax-free bonds in a low slab.**
- **Looking at the coupon** instead of the YTM.
- **Missing the six months** after selling property.

## Try this today

Work out your own highest tax rate, including cess. Then divide 5.8% by (1 − this rate). That is the number that a taxable, equally safe bond would have to beat.

## Key takeaways

- Tax-free bonds pay off above all in the highest slab, and only old ones are available.
- There are no new gold bonds, and the tax advantage belongs only to first buyers.
- FRSB pays 0.35 points above the NSC, with seven years of waiting.
- Capital gain bonds save tax after a property sale, if you act within six months.
- Always calculate after tax and with *your* slab.
$md$
WHERE slug = 'sovereign-gold-bonds-and-tax-free-bonds';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'bonds'),
  'Using Bonds in Real Life: Ladders, Matching and Rebalancing',
  'bonds-in-your-portfolio',
  'Three simple techniques that turn a pile of deposits and bonds into a plan with dates.',
  $md$
Many people own deposits "here and there". One ends in March, one some time in 2029, and one was renewed automatically for five years. When the washing machine breaks down, everything is locked. And when interest rates rise, everything is tied up at the old rate.

With three techniques, the same money becomes a plan. You can use them with deposits, bonds, NSC or target maturity funds.

## Technique 1: Matching

**Each goal gets something that ends just before it.**

| Goal | When | Building block |
|---|---|---|
| School fees | June 2027 | Deposit until May 2027 |
| Car | 2028 | Recurring deposit |
| Roof repair | 2030 | Target maturity fund or bond until 2029 or 2030 |
| Retirement | 2048 | EPF, PPF and shares |

If the bond ends when you need the money, changes in interest rates do not matter to you. It is the simplest protection there is.

## Technique 2: The ladder

You have ₹5,00,000 and do not know exactly when you will need it. Instead of a single deposit for five years, you make **five rungs**:

```visual
{"type":"timeline","title":"A ladder with five rungs of ₹1 lakh","unitLabel":"Year","rows":[{"name":"Rung 1","start":0,"end":1},{"name":"Rung 2","start":0,"end":2},{"name":"Rung 3","start":0,"end":3},{"name":"Rung 4","start":0,"end":4},{"name":"Rung 5","start":0,"end":5}],"caption":"Each year one rung comes due. If you do not need it, put it at the end for another five years."}
```

After one year, the first ₹1,00,000 comes due. You do not need it? Then invest it for *five* years. After five years, all your rungs are five-year deposits, and still one of them ends **every year**.

**What it does for you**
- Every year some money becomes available, without a penalty.
- If rates rise, you can invest a fifth at the higher rate each year.
- If they fall, four fifths still earn the old, higher rate.
- You never have to guess which way rates will go.

The rungs can be spread across several banks. That also keeps you below the insured limit of ₹5 lakh per bank.

## Technique 3: The counterweight

Bonds are the counterweight to shares. Decide on a mix, for example 60/40, and bring it back once a year.

**After a crash:** you started with ₹6,00,000 in shares and ₹4,00,000 in bonds. Shares fall by 35%, and bonds gain 6%.

| | After the fall | Target 60/40 | What to do |
|---|---|---|---|
| Shares | ₹3,90,000 | ₹4,88,400 | **buy ₹98,400** |
| Bonds | ₹4,24,000 | ₹3,25,600 | sell ₹98,400 |
| Total | ₹8,14,000 | ₹8,14,000 | |

You buy shares when they are cheap, with money that did not fall. Without bonds this is impossible.

Only *flexible* bonds are suitable: funds, T-bills, deposits that you can break. PPF and EPF count in the calculation but cannot be moved. So keep at least a part of the calm money flexible.

## Which bonds belong in a portfolio?

For the calm part, three rules are enough:

1. **Quality first.** Government, public companies, AAA. The calm part must be calm *exactly when* shares fall. Weak company bonds often fall together with shares, just when you need them.
2. **Short to medium terms.** Duration up to about 4 or 5. Long bonds swing almost like shares.
3. **Simple.** Two or three building blocks are enough.

If you want more return, take a bit more in *shares*. Do not look for it with risky bonds. There, you carry the risk of shares and get the chance of bonds.

## The order for the calm part

```visual
{"type":"flow","title":"Fill from top to bottom","steps":[{"title":"EPF","text":"Runs automatically"},{"title":"PPF","text":"Up to ₹1.5 lakh a year, tax-free"},{"title":"Deposits as a ladder","text":"For flexibility"},{"title":"Bond fund or G-Secs","text":"For larger sums and rebalancing"}]}
```

From the age of 60, SCSS goes to the top.

## Worked example: the Nairs tidy up

The Nairs, 46 and 44, have ₹22,00,000 in "safe things":

- 7 deposits at two banks, ₹14,00,000, all ending between 2027 and 2031 at random
- ₹3,00,000 in a savings account "just in case"
- ₹5,00,000 in a company bond with 11.5%, rating A

In half an hour they ask three questions: *What is it for? When? How safe?*

**Afterwards:**

| Purpose | Building block | Amount |
|---|---|---|
| Emergency fund | Savings ₹1 lakh, deposits ₹3 lakh | ₹4,00,000 |
| Tuition in 2028 | Deposit until April 2028 | ₹6,00,000 |
| Ladder, five rungs | Two banks, ₹1.5 lakh each | ₹7,50,000 |
| Calm part for retirement | PPF and a short-term bond fund | ₹4,50,000 |

The company bond made up almost a quarter of their safe money, with *one* borrower. They sell it at a loss of 2%. "₹10,000," says Mr Nair. "I would have paid more than that for the sleep."

They did not have one rupee more than before. But for the first time they knew *what each rupee was for*.

## Checking once a year

1. Which rung is due? Do I need it or does it go to the end?
2. Is the mix within 5 points of the target?
3. Has a rating changed?
4. Has a goal come closer? Then move money from shares into something with a date.
5. Are automatic renewals switched off where I want to decide?

## Questions people ask

**Does a ladder make sense with ₹50,000?** Yes, for example five deposits of ₹10,000. It mainly gives you flexibility.

**Can I build a ladder with a recurring deposit?** In a way, yes. If you open a new one-year recurring deposit every quarter, something comes due every three months after the first year.

**What happens if I need more than one rung?** Break the deposit that ends next. It has usually lost the least interest, and the longer ones continue to earn.

**What if short terms pay more than long ones?** Then you can build a shorter ladder. But think of reinvestment: the high rate lasts only for a short time.

**Should I repay my home loan instead of buying bonds?** Often a good idea. If the loan costs 8% and a bond leaves you 5.5% after tax, each prepaid rupee earns more. But keep the emergency fund.

**Do I need bonds from abroad?** For most people, no. Currency swings are larger than the interest.

## Common mistakes

- **Everything ends on the same day.**
- **"Calm" money with one risky borrower.**
- **Automatic renewal** for five years, unnoticed.
- **No flexible part**, so that rebalancing is impossible.

## Try this today

Make a list of all your deposits and bonds, with amount, rate, end date and purpose. If the purpose is missing, write one next to it.

## Key takeaways

- Choose bonds that end just before you need the money.
- A ladder gives you money every year and protects you from guessing about rates.
- Bonds are the counterweight that lets you buy shares after a crash.
- Quality is more important than the last half percent.
- Give every deposit a date and a purpose.
$md$,
  'INTERMEDIATE', 6, 8, TRUE
);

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
    s := 'bonds-the-safe-harbor-of-your-portfolio';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What are you when you buy a company''s bond?',
        'You receive interest and your money back. The profits belong to the shareholders.',
        2, ARRAY['An owner', 'A lender', 'A customer', 'An employee']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A company fails. Who is paid first?',
        'Lenders come before owners. Still, they may not get everything back.',
        1, ARRAY['The bondholders before the shareholders', 'The shareholders before the bondholders', 'Both at the same time', 'Nobody may be paid']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have 50% shares and 50% bonds. Shares fall by 30%, and bonds gain 6%. What happens to ₹10,00,000?',
        '₹5,00,000 × 0.7 = ₹3,50,000 and ₹5,00,000 × 1.06 = ₹5,30,000.',
        4, ARRAY['It becomes ₹7,00,000', 'It becomes ₹10,60,000', 'It becomes ₹7,60,000', 'It becomes ₹8,80,000']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'One bond pays 7%, another 13%. What does this tell you?',
        'Borrowers pay more only when lenders demand it for the risk.',
        3, ARRAY['The second one is a gift', 'The first one is forbidden', 'The second borrower is seen as riskier', 'Both are equally safe']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which of these already belongs to your "bond part"?',
        'EPF, PPF, NSC and deposits pay fixed-type interest, like bonds.',
        2, ARRAY['A Nifty 50 fund', 'EPF', 'A gold chain', 'A car']);

    s := 'how-a-bond-works';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'A bond has a face value of ₹1,000 and a coupon of 7%. How much interest does it pay a year?',
        'The coupon is always calculated from the face value.',
        4, ARRAY['₹7', '₹700', 'It depends on the price', '₹70']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Interest rates rise. What happens to the price of an existing bond?',
        'New bonds pay more, so the old ones are worth less.',
        3, ARRAY['It rises', 'It stays the same for ever', 'It falls', 'It becomes zero']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You buy a bond for less than its face value and keep it to the end. How does the YTM compare with the coupon?',
        'In addition to the interest you gain the difference up to the face value.',
        2, ARRAY['It is lower', 'It is higher', 'It is the same', 'It is zero']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Coupon ₹90, price ₹900. What is the current yield?',
        '₹90 ÷ ₹900 = 10%.',
        1, ARRAY['10%', '9%', '0.1%', '90%']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'What does a zero-coupon bond pay before it ends?',
        'You buy it below the face value, and the gain comes at the end.',
        4, ARRAY['Interest every month', 'A dividend', 'Half of the face value', 'Nothing']);

    s := 'government-securities-tbills-and-rbi-retail-direct';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'How do you earn money with a T-bill?',
        'The difference between price and face value is your gain.',
        2, ARRAY['It pays monthly interest', 'You buy it below its face value and receive the full value at the end', 'It pays a dividend', 'Its price doubles']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What does "7.10% GS 2036" tell you?',
        'The name contains the coupon and the maturity.',
        1, ARRAY['7.10% yearly interest and repayment in 2036', 'A price of ₹7.10', 'A tax of 7.10%', '2036 bonds are available']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You need ₹3 lakh in one year. Which one does not fit?',
        'If rates rise by one point, it could be worth about 11% less when you have to sell.',
        4, ARRAY['A one-year deposit', 'A 364-day T-bill', 'A liquid fund', 'A government bond with 30 years to go']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'The NSC rate is 7.7%. What does the Floating Rate Savings Bond pay?',
        'The rate is always 0.35 points above the NSC.',
        3, ARRAY['7.35%', '7.7%', '8.05%', '11.2%']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'What does an RBI Retail Direct account cost per year?',
        'Opening and keeping the account are free.',
        2, ARRAY['₹1,000', 'Nothing', '1% of the value', '₹500 per purchase']);

    s := 'corporate-bonds-credit-ratings-and-default-risk';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does a rating of BBB mean?',
        'Everything below BBB is considered speculative.',
        4, ARRAY['The highest safety', 'The company has already failed', 'A guarantee by the government', 'Moderate safety, the lowest investment grade level']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A government bond pays 7.2% and a company bond of the same length 10.4%. What is the credit spread?',
        '10.4 − 7.2 = 3.2. This is the pay for the risk.',
        3, ARRAY['17.6%', '10.4%', '3.2 percentage points', '0.7 points']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You own ten bonds of ₹10,000 at 10%. One fails completely. What do you have after a year?',
        '9 × ₹11,000 = ₹99,000. One failure costs more than all the interest.',
        2, ARRAY['₹1,10,000', '₹99,000', '₹90,000', '₹1,00,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What does "secured" mean for a bond?',
        'If the company fails, the assets may be worth less than expected.',
        1, ARRAY['Certain assets back it, but repayment is not certain', 'The government guarantees it', 'It cannot lose value', 'It is insured up to ₹5 lakh']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which bonds can be written down to zero even though the bank survives?',
        'They are at the end of the queue, just before the shareholders.',
        4, ARRAY['Treasury bills', 'Government bonds', 'Savings accounts', 'AT1 bonds']);

    s := 'bond-yields-interest-rate-sensitivity-and-duration';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A bond has a modified duration of 6. Rates fall by 0.5 points. What happens to the price?',
        '6 × 0.5 = 3. Falling rates raise prices.',
        2, ARRAY['It falls by about 3%', 'It rises by about 3%', 'It rises by about 12%', 'It stays the same']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which bond reacts most strongly to a change in rates?',
        'The longer you are tied to a fixed rate, the more the price moves.',
        1, ARRAY['A 30-year bond with a fixed coupon', 'A 91-day T-bill', 'A floating rate bond', 'A 2-year bond']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A fund has a yield of 7% and a duration of 2. Rates rise by 1 point. What is the result for the year, roughly?',
        '7% interest − 2% price loss = about 5%.',
        4, ARRAY['−2%', '+9%', '−5%', '+5%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What does an inverted yield curve mean?',
        'It often appears when people expect falling rates.',
        3, ARRAY['All bonds have failed', 'Long terms pay more than short ones', 'Short terms pay more than long ones', 'Interest is forbidden']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You need your money in two years. Which fund duration fits?',
        'If the duration is not longer than your time, changes in rates largely even out.',
        2, ARRAY['About 7', 'About 2 or less', 'About 12', 'It does not matter']);

    s := 'how-to-buy-bonds-as-an-individual';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Where can you buy government bonds without any fees?',
        'The RBI offers the account and the purchase free of charge.',
        4, ARRAY['A jewellery shop', 'A chat group', 'An insurance agent', 'RBI Retail Direct']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A platform charges "no fee". How does it often earn money?',
        'The cost is inside the price. Compare the yield of the same ISIN elsewhere.',
        3, ARRAY['It does not earn anything', 'Through your income tax', 'It sells the bond at a higher price than it paid', 'Through the DICGC']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have ₹30,000 for company bonds. What is most sensible?',
        'You cannot spread ₹30,000 over enough companies on your own.',
        2, ARRAY['One bond with the highest interest', 'A bond fund with many borrowers', 'Two bonds of the same group', 'A loan to buy more']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Where must a bond you bought arrive?',
        'Only then does it belong to you, whatever happens to the platform.',
        1, ARRAY['In your own demat or RBI account', 'In the platform''s safe', 'In a PDF file only', 'In the adviser''s account']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which number is best for comparing two bonds?',
        'It includes the price, the interest and the repayment.',
        4, ARRAY['The coupon', 'The number of stars', 'The length of the name', 'The yield to maturity']);

    s := 'sovereign-gold-bonds-and-tax-free-bonds';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'A tax-free bond yields 5.6%, and your tax rate is 30%. Which taxable yield is equal?',
        '5.6 ÷ (1 − 0.30) = 8.0%.',
        2, ARRAY['5.6%', '8.0%', '7.28%', '3.92%']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'Who gets the gain on a Sovereign Gold Bond tax-free at maturity since April 2026?',
        'Buyers on the exchange pay tax on the gain.',
        1, ARRAY['Only those who bought it at issue and held it', 'Everybody', 'Only those who bought on the exchange', 'Nobody ever did']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'The NSC rate falls from 7.7% to 7.2%. What does the FRSB pay after the next adjustment?',
        '7.2% + 0.35% = 7.55%.',
        4, ARRAY['8.05%', '7.2%', '6.85%', '7.55%']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'How quickly must you invest a property gain in capital gain bonds?',
        'After that, the exemption is lost. The limit is ₹50 lakh.',
        3, ARRAY['Within six years', 'On the same day', 'Within six months', 'There is no time limit']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'For whom are tax-free bonds usually a poor choice?',
        'Without tax, a taxable bond with a higher yield leaves more.',
        2, ARRAY['People in the 30% slab', 'People who pay no income tax', 'People who want steady income', 'People who want high safety']);

    s := 'bonds-in-your-portfolio';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You need ₹2 lakh in three years. What does "matching" suggest?',
        'Then changes in interest rates do not matter for this goal.',
        4, ARRAY['A 30-year bond', 'A small cap fund', 'Cash at home', 'A deposit or bond that ends shortly before that date']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What is the main advantage of a ladder?',
        'Each year one rung ends and can be used or renewed.',
        3, ARRAY['It doubles the interest', 'It avoids tax', 'A part becomes available regularly, and you need not guess about rates', 'It needs only one bank']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have ₹4,20,000 in shares and ₹3,80,000 in bonds. The target is 60/40. How much should go from bonds to shares?',
        '60% of ₹8,00,000 is ₹4,80,000. ₹60,000 are missing.',
        2, ARRAY['₹40,000', '₹60,000', '₹1,00,000', '₹4,80,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why do weak company bonds not suit the calm part?',
        'In a crisis, weak borrowers get into trouble just when you need the counterweight.',
        1, ARRAY['They often fall at the same time as shares', 'They pay no interest', 'They are always too short', 'They are tax-free']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A home loan costs 8.5%, and a safe bond leaves you 5.5% after tax. What is often sensible, if your emergency fund is in place?',
        'Each prepaid rupee saves 8.5%, more than the bond leaves you.',
        4, ARRAY['Taking a second loan to buy bonds', 'Stopping the EMI', 'Buying the riskiest bond', 'Prepaying part of the loan']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
