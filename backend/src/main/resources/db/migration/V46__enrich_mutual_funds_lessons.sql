-- ============================================================
-- FinVerse — V46: Longer mutual funds lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Mutual Funds Explained: From Your First SIP to Your Returns',
  description = 'What really happens to your ₹500 inside a fund, who looks after it, and where the return comes from.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
You want to own a piece of India's 50 largest companies. One share of each would cost far more than most people have to spare. So you find a thousand others with the same wish. Everybody puts in a little, one person does the buying, and each of you owns a slice of the whole basket.

That is a mutual fund. The idea is simple, and it is about 100 years old.

## What happens to your ₹500?

```visual
{"type":"flow","title":"The way of your money","steps":[{"title":"You pay","text":"₹500 to the fund, from your bank account"},{"title":"You receive units","text":"₹500 divided by the price of one unit"},{"title":"The fund buys","text":"Shares, bonds or gold, as written in its plan"},{"title":"The price moves","text":"With everything the fund owns"},{"title":"You sell units","text":"The money goes to your bank account"}]}
```

The price of one unit is the **NAV** (net asset value). It is calculated on every working day.

**Example:** you invest ₹5,000 at a NAV of ₹40. You get 125 units. Three years later the NAV is ₹52. Your units are worth 125 × ₹52 = **₹6,500**.

The number of units stays the same. Only their price changes.

## Who is involved?

- **The fund company (AMC)** decides what is bought and sold.
- **The custodian** keeps the shares and bonds safe. The AMC cannot simply take them.
- **The trustees** watch over the AMC for you.
- **The registrar** keeps the list of who owns how many units.
- **SEBI** makes the rules and supervises them all.

So if a fund company gets into trouble, your units do not belong to its lenders. What the fund owns belongs to the investors. But nobody protects you from falling *prices*. That risk is always yours.

## Where does the return come from?

1. Shares pay **dividends**, and bonds pay **interest**.
2. Things that the fund owns become **more valuable**, or less.

Nothing else. A fund is only a wrapper. If you put shares into the basket, it behaves like shares. If you put in short-term bonds, it behaves like short-term bonds. "Are mutual funds risky?" is therefore like asking, "Are bags heavy?" It depends on what is inside.

## SIP: a habit and not a product

An **SIP** (systematic investment plan) is a standing order: the same amount, the same day, each month. You can begin with ₹100 to ₹500 in many funds.

People say, "I bought an SIP." In fact they bought a *fund*, by SIP. You can also pay a single amount whenever you like, called a **lump sum**.

The SIP has three strengths: it matches your salary, it needs no decisions, and it buys more units when prices are low. But it does not protect you from losses.

What can a monthly payment become by the age of 60, and what does waiting cost you?

```visual
{"type":"calculator","name":"delay","title":"A monthly SIP until 60: now or later?","caption":"A steady yearly return is assumed. Real funds go up and down."}
```

## Active or index?

- An **active fund** has a manager who chooses shares and tries to beat the market. This costs more.
- An **index fund** copies a list, such as the Nifty 50. It is cheaper and does not try to be clever.

Most active funds for large Indian companies have earned less than their index over ten years. According to one regular study (SPIVA, ten years to June 2026), it was about **74 of 100**. For a first fund, an index fund is a sensible choice.

## How to read a return

- **Absolute return:** how much in total. ₹1,00,000 → ₹1,50,000 is 50%.
- **Yearly return (CAGR):** how much per year. 50% in five years is about 8.4% a year.
- **XIRR:** the yearly return when you have paid in at many different dates, as with an SIP. Your app shows this number.

Do not be surprised if the app says 12% XIRR, but you have only 6% more than you paid in after a year. On average, your money has been invested for only six months.

## Worked example: Neha's first year

Neha invests ₹2,000 on the 5th of each month in a Nifty 50 index fund.

| Month | NAV | Units |
|---|---|---|
| 1 | ₹200 | 10.00 |
| 2 | ₹190 | 10.53 |
| 3 | ₹180 | 11.11 |
| 4 | ₹195 | 10.26 |
| 5 | ₹210 | 9.52 |
| 6 | ₹205 | 9.76 |
| **Total** | | **61.17** |

She has paid in ₹12,000. At a NAV of ₹205, her units are worth **₹12,542**. In month 3 the value was below what she had paid, and she thought about stopping. It was the month in which she bought the most units.

## Buying, selling and taxes in short

- **To buy** you need KYC and a bank account. A demat account is not needed.
- **To sell** you give an order online. For share funds, the money usually arrives within two or three working days.
- Some funds charge an **exit load**, often 1%, if you sell within a year.
- **Tax** is due only when you sell, and only on the gain. For share funds: 12.5% after more than one year, with the first ₹1.25 lakh of such gains a year free, and 20% before that.

## Questions people ask

**Can the money in a fund become zero?** With a broad fund, all the companies would have to fail together. A fall by a third or a half can happen, though.

**Are returns guaranteed?** Never. If someone guarantees them, it is not a mutual fund.

**Can I stop my SIP?** At any time, without a penalty from the fund. Your units stay invested.

**What is the difference between a fund and a deposit?** With a deposit you lend money to one bank at a fixed rate. With a fund you own a part of what the fund buys, and share its gains and its losses.

**Can I invest for my child?** Yes, in the child's name with a parent as guardian. When the child turns 18, the account must be changed to their own name.

**Is a fund with a NAV of ₹10 cheaper?** No. The next lessons explain why this is a myth.

**How many funds do I need?** To begin with, one. Two or three are enough for most people for a lifetime.

## Common mistakes

- **Thinking that all funds are alike**, or all equally dangerous.
- **Stopping the SIP in a fall.**
- **Buying last year's winner.**
- **Investing money you will need soon** in a share fund.

## Try this today

Search for "Nifty 50 index fund" on the website of any fund company. Find three things: the NAV, the total expense ratio, and the minimum SIP amount. Now you know how to look at a fund.

## Key takeaways

- A fund pools money and buys a basket, and you own units of it.
- What is inside decides the risk.
- The fund's holdings are kept separately, but nobody insures you against falling prices.
- An SIP is a standing order and not a product.
- A broad index fund is a good first choice.
$md$
WHERE slug = 'mutual-funds-explained-sip-to-returns';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'mutual-funds'),
  'Types of Mutual Funds: Finding Your Way Through the Shelves',
  'types-of-mutual-funds',
  'Understand the fund families, what the names mean, and which kinds suit which goal, so that thousands of schemes shrink to a few.',
  $md$
There are well over a thousand mutual fund schemes in India. Flexi cap, gilt, arbitrage, large and mid cap, corporate bond. It feels like a supermarket without signs. But nearly everything belongs to one of five families. Once you know them, you can ignore 95% of the shelves with a clear conscience.

## Two questions sort everything

1. **What is inside?** Shares, bonds, a mix, gold or foreign markets.
2. **Who chooses?** A manager (active) or a list (index).

SEBI decides what each type may contain. So a "large cap fund" from one company must follow the same basic rules as one from another. The rules were renewed in **February 2026**, with clearer names and limits on how much the schemes of one company may overlap. Some names on your statement may have changed as a result.

## Family 1: Share funds (equity)

| Type | Holds mainly | Character |
|---|---|---|
| **Large cap** | The 100 largest companies | The calmest of the share funds |
| **Mid cap** | Number 101 to 250 | More growth, deeper falls |
| **Small cap** | Everything below | Very bumpy, hard to sell in a panic |
| **Flexi cap / multi cap** | A mix of sizes | The manager decides, or a fixed minimum in each |
| **Sector / theme** | Only banks, health, IT … | All eggs in one basket |
| **ELSS** | Shares, with a three-year lock-in | Saves tax in the old regime |
| **Index fund** | Exactly the index | Cheap and predictable |

For goals more than seven years away.

## Family 2: Bond funds (debt)

They lend money to governments, banks and companies. The most important difference is *for how long*.

- **Overnight, liquid:** a day up to about three months. Very calm.
- **Short duration, corporate bond:** one to four years. Small movements.
- **Gilt, long duration:** many years. No default risk with government bonds, but strong movements when interest rates change.
- **Credit risk:** weaker borrowers for higher interest. Rarely worth it for private savers.

For goals from a few weeks to a few years, and for the calm part of your mix.

## Family 3: Mixed funds (hybrid)

- **Aggressive hybrid:** about two thirds in shares, one third in bonds.
- **Balanced advantage:** changes the share part according to its own formula.
- **Conservative hybrid:** mostly bonds, a little in shares.
- **Multi-asset:** shares, bonds and gold or silver.
- **Arbitrage:** uses small price differences. Behaves like a liquid fund and is taxed like a share fund.

Practical if you want *one* fund and no rebalancing.

## Family 4: Funds with a date

**Life cycle funds** are new since 2026. They have a target year. At the beginning they hold more shares, and later more and more bonds. That is the "glide path" from the investing lessons, built in. The older children's and retirement funds ("solution-oriented") no longer accept new money.

The idea is good. Compare the costs, and check whether the mix fits you.

## Family 5: Gold and foreign markets

Gold funds follow the gold price. **International funds** invest abroad. They can close to new money at times, because India limits how much funds may invest overseas in total.

## How rough is the ride?

Every fund shows a **riskometer** with six levels, from *low* to *very high*. Nearly all share funds are at "very high". That does not mean "bad". It means "only for money with time".

A rough picture of what a *very bad year* could mean for ₹1,00,000:

```visual
{"type":"bar","title":"₹1 lakh after a very bad year","unit":"inr","x":["Liquid","Short bonds","Hybrid","Large cap","Small cap"],"series":[{"name":"What could be left","values":[104000,99000,72000,55000,35000]}],"caption":"Rough orders of magnitude to compare the types. Not a forecast, and not the worst possible case."}
```

If you feel ill when you see one of the bars, you know which shelf to avoid.

## From goal to shelf

```visual
{"type":"flow","title":"Which type for which date?","steps":[{"title":"Weeks to 1 year","text":"Liquid or overnight fund, or a deposit"},{"title":"1 to 3 years","text":"Short-term bond fund, or a deposit"},{"title":"3 to 7 years","text":"A mix of bonds and some shares"},{"title":"Over 7 years","text":"Broad index fund, perhaps some mid cap"}]}
```

## Growth or IDCW?

Most funds offer two options:

- **Growth:** gains stay in the fund and work for you.
- **IDCW:** the fund pays out some money at times. It is *your own* money. The NAV falls by the same amount, and you pay tax on the payout.

For building wealth, choose **growth**.

## Worked example: Vikram clears his shelf

Vikram, 34, owns nine funds: two large cap, two flexi cap, one mid cap, two small cap, one "digital India" and one ELSS. "I'm very well diversified," he says.

Then he compares the ten largest holdings of each fund. The same three banks appear in six of them. In the end he owns the same companies many times, at an average cost of 1.7%, plus a bet on IT.

His new plan:
- Nifty 50 index fund: 65%
- Nifty Next 50 or mid cap index fund: 20%
- short-term bond fund: 15%

Three funds and an average cost of about 0.3%. He sells the old ones over two tax years. The ELSS stays until its lock-in ends.

## Questions people ask

**Is a large cap fund safe?** It is *less* rough than a small cap fund. In 2008, large companies too lost more than half.

**What does "NFO" mean?** A new fund offer. A unit costs ₹10, and that is no advantage. A new fund has no history that you can check. You seldom need one.

**Are small caps better for young people?** They have more time, but also less experience of falls. Begin with a broad fund, and add a small part later if you still want to.

**What is a fund of funds?** A fund that buys other funds, for example a foreign ETF. Look at the *total* cost of both levels.

**My fund has a new name. Must I do something?** Read the message from the company. If only the name changed, no. If the goal or the mix changed, you can often leave without an exit load for a certain time.

## Common mistakes

- **Collecting** instead of choosing.
- **Buying a sector fund** after a great year.
- **Trusting the name.** Look at what is inside.
- **Keeping three-month money in a small cap fund.**

## Try this today

Write the family and type next to each of your funds. If two are the same type, ask yourself what the second one is for.

## Key takeaways

- Five families are enough: shares, bonds, mixed, target-date, gold and foreign.
- The time until your goal tells you the family.
- Mid and small caps grow and fall more than large companies.
- Many funds often hold the same companies.
- For most goals, two or three broad and cheap funds are enough.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'NAV, AUM and Expense Ratio: Three Numbers Behind Every Fund',
  description = 'Find out why a low NAV is not a bargain, when size matters, and how the expense ratio is taken from your money each day.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
"This fund costs only ₹12, the other one ₹480. I'll take the cheap one, I get more units!" Thousands of people think this way. It is as if you preferred a pizza cut into 16 slices because you get more pieces.

Three numbers appear next to every fund. Let us see what each one really says.

## NAV: the price of a slice

$$\text{NAV} = \frac{\text{Everything the fund owns} - \text{costs and debts}}{\text{Number of units}}$$

**Example:** a fund owns shares and cash worth ₹502 crore and owes ₹2 crore. There are 10 crore units. NAV = ₹500 crore ÷ 10 crore = **₹50**.

### The ₹12 myth

You invest ₹12,000 in each of two funds that own exactly the same shares. Both rise by 10%.

| | Fund A | Fund B |
|---|---|---|
| NAV when you buy | ₹12 | ₹480 |
| Units | 1,000 | 25 |
| NAV after +10% | ₹13.20 | ₹528 |
| **Your value** | **₹13,200** | **₹13,200** |

No difference at all. A high NAV usually just means that the fund is *older*. A NAV cannot be "too expensive", as a share might be.

### When is the NAV fixed?

The NAV is calculated after the market closes. If your order **and** your money reach a share fund before the cut-off time (3 p.m.), you get that day's NAV. After that, the next working day's. For a goal in 15 years, it makes no difference.

## AUM: how big is the fund?

**AUM** means assets under management: everything that all investors together have in the fund.

Is bigger better? It depends on the type.

| Type | Small | Very large |
|---|---|---|
| **Index fund** | May follow the index less exactly, may be closed | Good: cheap and exact |
| **Large cap** | A question of costs | Usually no problem |
| **Small cap** | Flexible | Difficult: large orders move the prices |
| **Bond funds** | One failed bond hurts a lot | Losses are spread better |

A small cap fund with ₹50,000 crore cannot easily buy a company that is worth ₹2,000 crore. Some funds therefore stop accepting large new amounts. That is a good sign and not a bad one.

Two warnings:
- **AUM is not a prize for quality.** Large banks sell large funds.
- **AUM that shrinks quickly** deserves a look. Ask why the others are leaving.

## Expense ratio: the price of the service

The fund takes its costs from the fund's value, a tiny part every day. No bill, no message. The NAV you see is already *after* costs.

$$\text{Daily cost} = \frac{\text{Value} \times \text{expense ratio}}{365}$$

**Example:** ₹2,00,000 at 1.5% a year: ₹3,000 a year, or about ₹8.20 *every day*, Sundays included.

### New since April 2026

- **Base expense ratio (BER):** the part for the fund company. SEBI limits it according to type and size. An open share fund may take up to 2.10% for the first ₹500 crore and less for each further step. The limit for index funds and ETFs is 0.90%.
- **Other costs**, shown separately: brokerage, GST, transaction taxes, stamp duty.
- **Total expense ratio (TER):** both together.

If you compare a BER with a TER, you are comparing apples and oranges. Always use TER with TER.

### What it adds up to

₹10,00,000 for 15 years, with 11% before costs:

| TER | Value |
|---|---|
| 0.2% | ₹46.6 lakh |
| 0.6% | ₹44.1 lakh |
| 1.0% | ₹41.8 lakh |
| 2.0% | ₹36.4 lakh |

```visual
{"type":"bar","title":"₹10 lakh after 15 years","unit":"inr","x":["0.2%","0.6%","1.0%","2.0%"],"xLabel":"Total expense ratio","series":[{"name":"Value","values":[4657000,4411000,4177000,3642000]}],"caption":"Assumes 11% a year before costs, every year."}
```

Between the first and the last there are ₹10 lakh, as much as you put in.

## How the three belong together

```visual
{"type":"flow","title":"Read them in this order","steps":[{"title":"Type and goal","text":"Is it the right shelf?"},{"title":"TER","text":"Lower is better for the same type"},{"title":"AUM","text":"Neither tiny nor too large for its type"},{"title":"NAV","text":"Only needed to calculate your units"}]}
```

## Worked example: Imran compares

Imran wants a Nifty 50 index fund and looks at three.

| | Fund X | Fund Y | Fund Z |
|---|---|---|---|
| NAV | ₹14 | ₹236 | ₹178 |
| AUM | ₹90 crore | ₹14,000 crore | ₹6,500 crore |
| TER | 0.45% | 0.20% | 0.18% |
| Behind the index (per year) | 0.71% | 0.25% | 0.31% |

His friend recommends X because of the low NAV. But X is the most expensive and the least exact. Z has the lowest TER, but it lags the index by more than its costs explain. Y is a tiny bit more expensive and follows most closely.

He chooses **Y**. The NAV played no part. The last line, called the *tracking difference*, says more than the TER alone, because it includes everything.

## Questions people ask

**Can the NAV reach zero?** In theory, if everything the fund owns became worthless. With a broad fund that is practically impossible. With a fund that holds a few risky bonds, large falls are possible.

**Is a fund with many investors safer?** Not for that reason alone. What counts is what the fund owns. A crowd can be wrong together.

**Do I pay the expense ratio in a year with losses?** Yes. The fund takes its costs in good and in bad years. That is one more reason to keep them low.

**Can a fund company raise costs without telling me?** No. It must announce a change of the base ratio in advance. The message often looks like advertising, so read the subject lines.

**Why does my NAV not move on a day when the market is up?** The NAV of the day is published in the evening. Your app may still be showing yesterday's.

**The NAV fell after a payout. Did I lose money?** No. The payout left the fund and is now with you.

**Where do I find the TER?** On the website of the fund company and on the AMFI site. Check whether you are looking at the direct or the regular plan.

**Can the TER change?** Yes. The company must inform you. Look at it once a year.

## Common mistakes

- **Buying a new fund because it costs ₹10.**
- **Believing that a large AUM means a good fund.**
- **Comparing the direct plan of one with the regular plan of another.**
- **Paying 1% for an index fund.**

## Try this today

Take your largest fund. Work out: value × TER ÷ 365. That is what you pay each day. Are you getting something for it?

## Key takeaways

- The NAV says nothing about whether a fund is cheap or good.
- Size helps index and bond funds and can hinder small cap funds.
- Costs are taken every day, without a bill.
- Compare only TER with TER, for the same type and plan.
- For index funds, look at how far they lag behind the index.
$md$
WHERE slug = 'mutual-fund-nav-aum-expense-ratios';

UPDATE lessons SET
  title = 'Direct or Regular Plan, Growth or IDCW: Choosing the Right Version',
  description = 'The same fund comes in up to four versions. See what the choice costs over twenty years and how to switch without surprises.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
You have chosen a fund. You type in the name, and four results appear:

- XYZ Flexi Cap Fund – Regular – IDCW
- XYZ Flexi Cap Fund – Regular – Growth
- XYZ Flexi Cap Fund – Direct – IDCW
- XYZ Flexi Cap Fund – **Direct – Growth**

Same manager, same shares, same risk. But after 20 years the results can be lakhs apart. For most people who choose their own funds, the last line is the right one. Here is why.

## Direct or regular?

**Regular plan:** you buy through a distributor, a bank or some apps. They receive a commission from the fund company *every year*, as long as you stay invested. It is part of the higher expense ratio, so you pay it.

**Direct plan:** you buy from the fund company or on a platform that offers direct plans. No commission, and so a lower expense ratio.

A typical difference for share funds is **0.5% to 1%** a year.

### In rupees

₹10,000 a month for 20 years. The fund earns 11% before costs.

| | Regular (TER 1.6%) | Direct (TER 0.7%) |
|---|---|---|
| Return after costs | 9.4% | 10.3% |
| Paid in | ₹24,00,000 | ₹24,00,000 |
| **Value** | **₹67.4 lakh** | **₹75.0 lakh** |

```visual
{"type":"bar","title":"Same fund, two plans","unit":"inr","x":["Regular","Direct"],"series":[{"name":"Value after 20 years","values":[6744000,7502000]}],"caption":"₹10,000 a month. Assumed costs: 1.6% and 0.7%."}
```

A difference of **₹7.6 lakh**, for the same shares.

The NAV of the direct plan is higher and moves further away each year. This is not a disadvantage. It is the commission that was *not* taken.

## Is the commission always wasted?

No. A good adviser can be worth a lot:

- They stop you from selling in a crash.
- They help you with goals, insurance and paperwork.
- They are there for your family when you are not.

If someone does all this for you, 0.7% may be fair. Ask yourself honestly:

1. When did they last call, without wanting to sell something?
2. Do they know my goals?
3. How much do I pay them a year in rupees?

On ₹10,00,000, 0.8% is **₹8,000 a year**. A SEBI-registered investment adviser with a fixed fee may offer more for the same money, and then recommends direct plans, because they earn nothing from products.

## Growth or IDCW?

**Growth:** gains stay in the fund. You pay tax only when you sell.

**IDCW** (*income distribution cum capital withdrawal*, formerly "dividend"): the fund pays out something from time to time. It sounds like a bonus, but:

- The NAV falls by the same amount.
- The payout is **taxed as your income**, in your slab.
- The amount and the date are never certain.
- The money stops compounding.

**Example:** you have 1,000 units at ₹50 = ₹50,000. The fund pays ₹4 per unit. You receive ₹4,000, and the NAV falls to ₹46. You have ₹46,000 + ₹4,000 = ₹50,000. If you are in the 30% slab, ₹1,248 in tax is due. You are *poorer* than before.

If you need regular income, sell a few units each month from a growth plan. This is called an SWP. You decide the amount, and only the gain in it is taxed.

## How to recognise your plan

- Look for "Direct" or "Regular", "Dir" or "Reg" in the name on your statement.
- An **ARN number** (distributor) on the statement points to a regular plan. "Direct" stands there otherwise.
- The consolidated statement (CAS) shows the commission paid to distributors.
- "Free" apps can sell regular plans too. *Free* means that you do not see the price.

## Changing to direct

Moving from regular to direct counts as a **sale and a new purchase**, even within the same fund. That can mean:

1. **Exit load**, if the units are younger than the limit (often one year)
2. **Capital gains tax** on the gain
3. for ELSS, a new three-year lock-in

```visual
{"type":"flow","title":"Switch without surprises","steps":[{"title":"New SIP","text":"Send new money to the direct plan at once"},{"title":"Old SIP","text":"Stop it, but leave the units"},{"title":"Check","text":"Exit load over? How large is the gain?"},{"title":"Move in parts","text":"Use the ₹1.25 lakh of tax-free long-term gains each year"}]}
```

## Worked example: Shalini switches

Shalini has ₹6,00,000 in a regular plan. ₹2,00,000 of it is gain, and all units are older than a year. The plan costs 1.7%, the direct one 0.8%.

**All at once:** taxable gain ₹2,00,000 − ₹1,25,000 = ₹75,000. At 12.5% plus cess, tax is **₹9,750**. She saves 0.9% of ₹6 lakh = ₹5,400 a year. After less than two years she is ahead.

**In two parts:** half in March and half in April. The gain is ₹1,00,000 in each tax year, below the limit. Tax: **₹0**.

She does it in two parts and has saved almost ₹10,000 with a bit of patience. But that works only if she has no other long-term gains from shares in those years.

If the direct plan were only 0.1% cheaper, the effort would not be worth it.

## Questions people ask

**Is the direct plan riskier?** No. It is the same portfolio. What is missing is only a person to ask.

**I have been in a regular plan for ten years. Was that all wrong?** No. You have invested for ten years, and that is what counts most. Change what comes next.

**Do direct and regular plans have different managers?** No. There is one portfolio and one team. Only the cost, and therefore the NAV, is different.

**My bank says direct plans have no service.** The fund company answers every investor. Statements, sales and changes work online.

**Can I hold both?** Yes. Many people have old regular units and new direct ones.

**Does an advisory platform with a fee make sense?** Compare the fee in rupees with what you get. A fixed ₹3,000 a year is expensive for ₹50,000 and cheap for ₹50,00,000.

## Common mistakes

- **Choosing IDCW** because the payout feels like a profit.
- **Switching everything on one day** without looking at tax and load.
- **Believing that "no fees" on an app means a direct plan.**
- **Leaving a good adviser** to save 0.5%, and then panicking alone in a crash.

## Try this today

Look at the full name of each of your funds. If one says "Regular", work out: value × 0.8%. Is this service worth it to you?

## Key takeaways

- Direct and regular plans own the same shares, but the regular one contains a commission.
- Over 20 years, the difference can be several lakhs.
- Growth is better than IDCW for building wealth.
- A switch counts as a sale, so check exit load and tax.
- Pay for advice if it is good, and know the price in rupees.
$md$
WHERE slug = 'direct-vs-regular-mutual-fund-plans';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'mutual-funds'),
  'How to Read a Fund Factsheet in Ten Minutes',
  'how-to-read-a-fund-factsheet',
  'Go through the one document that shows what a fund really does, line by line, with the questions to ask.',
  $md$
Before you buy a used car, you open the bonnet. Before they buy a fund, most people look at one number: last year's return. That is like buying the car because of its colour.

Every fund company publishes a **factsheet** each month, free, usually one page per fund. In ten minutes it tells you more than any advert.

## The page at a glance

```visual
{"type":"flow","title":"Six stops, top to bottom","steps":[{"title":"Goal and type","text":"What does it want to do?"},{"title":"Benchmark","text":"Which index is it measured against?"},{"title":"Holdings","text":"What does it really own?"},{"title":"Costs and exit load","text":"What does it take?"},{"title":"Returns","text":"Compared with what, over which time?"},{"title":"Risk","text":"How rough is the ride?"}]}
```

## Stop 1: Goal and type

One or two sentences. "To generate long-term capital growth from a portfolio of large companies." Does this fit *your* goal? If you need the money in two years, you can stop reading here.

Look at the **start date** as well. A fund with 15 years behind it has lived through several storms. A fund from last year has seen only one kind of weather.

## Stop 2: Benchmark

Each fund names an index that it must be compared with. A mid cap fund that says, "We beat the Nifty 50!" is comparing itself with the wrong runner. Look for the letters **TRI**, for total return index. That means that dividends are included.

## Stop 3: Holdings

This is the heart.

- **The top ten:** what share of the money do they have together? 40% to 60% is common for large cap funds. More than that is a concentrated bet.
- **Sectors:** 35% in banks is normal for Indian large caps, because banks are large in the index. 60% is not.
- **Number of companies:** 30 or 150?
- **Cash:** more than 10% over a long time means that you are paying share fund costs for a bank deposit.
- **Style:** does a "large cap fund" own many small companies?

For **bond funds**, other lines matter:

| Line | What it tells you |
|---|---|
| **Credit rating** | How safe the borrowers are: "Sovereign" and AAA are the best |
| **Modified duration** | How strongly the price reacts to interest rates |
| **Yield to maturity (YTM)** | Roughly what the bonds earn before costs, if nothing goes wrong |

If a bond fund shows a YTM of 9.5% while others show 7.5%, that is no gift. It is taking more risk somewhere.

## Stop 4: Costs and exit load

- **TER**, separately for direct and regular
- **Exit load:** for example, "1% if redeemed within 365 days"
- **Portfolio turnover:** how often the fund changes its shares. 30% is calm. 200% means that everything is replaced twice a year, which costs money.

## Stop 5: Returns

You see a table such as this one:

| | 1 year | 3 years | 5 years | 10 years |
|---|---|---|---|---|
| Fund | 18.2% | 13.1% | 14.0% | 11.6% |
| Benchmark (TRI) | 15.5% | 13.4% | 14.9% | 12.7% |

What do you read? Last year was wonderful, and that is what the advert will say. But over three, five and ten years the fund was *behind*. You would have done better with a cheap index fund.

Three rules:
1. **Longer is more important** than recent.
2. **Always compare** with the benchmark, never with zero.
3. Look at **single calendar years**. Did the fund lead through one lucky year, or steadily?

Watch out for "₹10,000 invested has become ₹1,86,000". It looks impressive over 25 years and is 12.4% a year. Compare it with the benchmark on the same line.

## Stop 6: Risk

- **Riskometer:** six levels.
- **Standard deviation:** how widely the returns vary. Compare it only with funds of the same type.
- **Beta:** does the fund move more (above 1) or less (below 1) than the market?
- **Sharpe ratio:** return per unit of risk. Higher is better within the same type.

A later lesson explains these numbers. For now, "higher or lower than similar funds?" is enough.

## Worked example: ten minutes with Fund K

Gauri's cousin recommends "Fund K, 31% last year!" Gauri opens the factsheet.

| Stop | What she finds | Her note |
|---|---|---|
| Goal | "Opportunities in emerging sectors" | Vague |
| Start | 2 years ago | No bad year yet |
| Holdings | 24 companies, top ten 68% | Concentrated |
| Sectors | 52% in capital goods | A bet |
| TER | 2.05% regular, 0.95% direct | Expensive |
| Turnover | 190% | Hectic |
| Returns | 31% against 28% for the benchmark | Mostly the market |

*The market segment did well, and the fund with it.* She does not say no for ever. She says, "I don't know how it behaves in rain." She stays with her index fund, and it took nine minutes.

```visual
{"type":"share","title":"Where Fund K's money is","unit":"percent","parts":[{"name":"Capital goods","value":52},{"name":"Other sectors","value":41},{"name":"Cash","value":7}]}
```

## Where to find it

- Website of the fund company → "Downloads" → "Factsheet"
- The **SID** (scheme information document) contains all rules in detail. The **KIM** is the short version.
- The AMFI website has NAVs and TERs of all funds.

Use the original document. Comparison websites are handy, but sometimes they show old numbers, or earn a commission.

## Questions people ask

**How often should I read it?** Before you buy, and then once a year.

**What does "inception" mean in the return table?** The return since the fund began. Funds that started just after a crash look better than others here. Prefer the ten-year column, or single calendar years.

**The factsheet shows a different return from my app. Why?** The factsheet assumes one payment at the beginning. Your app calculates with your own dates. Both can be right.

**What about star ratings?** They mainly describe the past. A five-star fund often has three stars some years later. Use them at most as a first filter.

**The manager has changed. Is this bad?** Not for an index fund. For an active fund, watch it more closely for a year.

**Do I have to understand everything?** No. Goal, holdings, costs, and ten years against the benchmark: these four are enough for a decision.

## Common mistakes

- **Looking only at the one-year return.**
- **Comparing funds of different types.**
- **Overlooking the word "regular"** next to the TER.
- **Ignoring a high YTM** as a warning sign in bond funds.

## Try this today

Download the factsheet of a fund you own. Find the five-year return of the fund and of the benchmark. Which one is higher?

## Key takeaways

- The factsheet is free and shows more than any advert.
- Holdings and sectors tell you what you really own.
- Judge returns over long periods and against the right benchmark.
- With bond funds, look at rating, duration and an unusually high yield.
- Four lines are enough for a good decision.
$md$,
  'INTERMEDIATE', 6, 5, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'mutual-funds'),
  'Choosing a Fund, and Knowing When to Leave It',
  'how-to-choose-and-review-a-fund',
  'A short selection process, a yearly review that takes twenty minutes, and good and bad reasons to sell.',
  $md$
Choosing a fund feels like the big decision. It isn't. The big decisions were *how much* you save and *how much of it* is in shares. The fund is third. That is good news, because it means that you need not find the best one. You only need a good one that you will keep.

And nobody can tell you in advance which one will be the best anyway.

## Choosing in four steps

```visual
{"type":"flow","title":"From over a thousand funds to one","steps":[{"title":"Type","text":"From your goal and date"},{"title":"Index first","text":"Is there a broad index fund for it?"},{"title":"Compare three","text":"Costs, exactness, size"},{"title":"Decide today","text":"Do not search for weeks"}]}
```

### Step 1: The type

Goal in 15 years → broad share fund. Goal in two years → short-term bonds or a deposit. If the type is wrong, the best fund cannot save you.

### Step 2: Index first

Start with the question, "What speaks *against* an index fund here?" For large Indian companies, usually nothing. For small companies and for bonds, an active fund can make more sense, but costs matter there too.

### Step 3: Compare three candidates

**For index funds:**
1. *Tracking difference:* how far behind the index per year? Smaller is better.
2. *TER*
3. *Size:* at least some hundred crore

**For active funds:**
1. Five and ten years against the benchmark (TRI)
2. *Rolling returns:* in how many of all possible five-year periods was it ahead? 80% is strong, 50% is a coin toss.
3. How did it do in the worst year?
4. TER
5. Has the manager been there for the whole time?

### Step 4: Decide

After these checks, the differences between two good index funds are tiny. A week of further research is worth less than a week of being invested.

## Why last year's winner is a trap

A thought experiment. Take 100 funds and sort them by the return of the past year. If you buy the top ones, will they be on top next year? Studies from many countries say: hardly more often than by chance. What did well was often a *sector* or a *style* that was in fashion. And fashions change.

It is worse than that. Most money flows into a fund *after* its great year. So many investors only experience the weaker years that follow. A fund can earn 14% a year while its average investor earns 9%, because they came late and left early.

## The yearly review

Once a year, on a fixed day, 20 minutes. Four questions per fund:

1. **Does it still do its job?** Same type, same style?
2. **Is it close to its benchmark?** For index funds, within about 0.3 to 0.5 points a year. For active funds, look at three to five years.
3. **Have costs risen?**
4. **Do I still need it?** Is the goal still there?

Write one line per fund. If you have three funds, you are done before your tea gets cold.

## Good and bad reasons to sell

| Good reasons | Bad reasons |
|---|---|
| The goal is near, and you need the money | The market has fallen |
| The mix must be corrected | Another fund did better this year |
| The fund has changed its type | A friend sold |
| An active fund lags for five years or more | One bad quarter |
| Costs are high, and a cheap alternative exists | "I want to take profits" without a plan |
| You own the same thing twice | A headline |

Before each sale, check: exit load, tax, and *where the money goes next*. If you have no answer to the last one, don't sell.

## How long to be patient with an active fund?

One weak year is normal. Even funds that were excellent over 15 years had two or three years in a row when they were behind. If you leave after each weak year, you will always leave at the bottom.

Set a rule in advance: "I leave if it has lagged its benchmark by more than 1% a year over five years, or if the manager and the style change."

With an index fund you have none of these worries. That is one of its underrated advantages.

## Worked example: Tarun's review

Tarun, 41, has three funds. It is the first Sunday in April.

| | Nifty 50 index | Active mid cap | Short-term bonds |
|---|---|---|---|
| Fund, 5 years | 11.8% | 13.0% | 6.6% |
| Benchmark | 12.0% | 15.2% | 6.9% |
| TER | 0.2% | 1.1% | 0.35% |
| Job | Retirement | Retirement | Kitchen, in 2 years |

- **Index fund:** 0.2 points behind, exactly its cost. *Keep.*
- **Mid cap fund:** 2.2 points a year behind for five years. His rule says leave. The gain is ₹90,000, and the units are older than a year, so there is no tax as long as he stays below ₹1.25 lakh in the year. *He moves to a mid cap index fund.*
- **Bond fund:** fits the goal. *Keep.*

```visual
{"type":"bar","title":"Five years: fund against benchmark","unit":"percent","x":["Index","Mid cap","Bonds"],"series":[{"name":"Fund","values":[11.8,13,6.6]},{"name":"Benchmark","values":[12,15.2,6.9]}]}
```

Notice this: the mid cap fund had the *highest* return of the three, and it is the only one that he replaces. You judge a fund against its own market, and not against the others.

## How many funds?

- **One goal, beginner:** 1
- **Several goals:** 2 to 4
- **More than 6:** probably a collection

Each new fund must answer one question: *what does it do that the others don't?*

## Questions people ask

**What do I do with funds that I no longer want?** Stop the SIP first. Then sell step by step, using the tax-free amount each year.

**Should I spread my money across several fund companies?** The fund's assets are held separately, so one is not dangerous. Two make sense for large sums, simply for convenience.

**An app has a list of "top 10 funds". Can I use it?** As a source of names, yes. Ask how the app earns money, and then do step 3 yourself.

## Common mistakes

- **Searching for the perfect fund** for months.
- **Changing horses every year.**
- **Adding without removing.**
- **Selling without a plan for the money.**

## Try this today

Put a yearly appointment in your calendar: "Fund review, 20 minutes". Write the four questions into it.

## Key takeaways

- Choose the type first, then look for a cheap index fund.
- Last year's winners are rarely next year's.
- Review once a year with four questions.
- Sell for the goal, the mix or clear long-term weakness, and not because of a mood.
- Judge each fund against its own benchmark.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Debt Mutual Funds: What They Can and Cannot Do for You',
  description = 'See how bond funds earn money, why they sometimes fall, and when a plain deposit is the better choice.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
"Debt funds are like fixed deposits, only better." This sentence has cost people money. A deposit promises you a rate. A debt fund promises nothing. On most days the two look alike, and on some days they do not.

Used in the right way, debt funds are very useful. You only have to know their two weak points.

## What does a debt fund do?

It lends out your money. The borrowers are the government, states, banks and companies. In return, the fund receives interest. In addition, the bonds are traded, so their prices move a little every day.

> Return = interest + or − price changes − costs

## Weak point 1: Interest rates

**When interest rates rise, the prices of existing bonds fall.** Why? Your fund holds a bond that pays 7%. Now new bonds pay 8%. Nobody will give you the full price for the old one.

How strongly a fund reacts is shown by its **modified duration**. Rule of thumb:

$$\text{Price change} \approx -\text{duration} \times \text{rate change}$$

| Fund type | Typical duration | If rates rise by 1 point |
|---|---|---|
| Liquid | 0.1 | −0.1% |
| Short duration | 2 | −2% |
| Corporate bond | 3 | −3% |
| Long gilt | 7 or more | **−7%** or more |

```visual
{"type":"bar","title":"Price effect when rates rise by 1 point","unit":"percent","x":["Liquid","Short","Corporate","Long gilt"],"series":[{"name":"Price change","values":[-0.1,-2,-3,-7]}],"caption":"Rule of thumb. The interest earned during the year softens the fall. When rates drop, the effect is reversed."}
```

Two important points:

- If rates fall, you *gain* in the same way.
- After a rise, the fund earns the higher rate. If you stay about as long as its duration, most of the loss is made up.

From this follows a simple rule: **choose a fund whose duration is not longer than your goal.**

## Weak point 2: Borrowers who do not pay

If a company cannot repay, the fund loses that part. On that day the NAV can fall by several percent. This happened in India after 2018, when large finance companies failed. In April 2020, one fund company even closed six debt schemes overnight, and investors waited for their money for a long time.

What protects you:

- mainly **Sovereign** and **AAA** in the factsheet
- many borrowers, none with more than a few percent
- staying away from **credit risk funds** if you cannot follow the companies
- distrust of an unusually high YTM

## The types you need

There are more than a dozen types of debt funds. For private savers, three are usually enough.

| Goal | Type |
|---|---|
| Up to 3 months, or a parking place | Overnight, liquid |
| 6 to 12 months | Ultra short, money market |
| 1 to 4 years | Short duration, corporate bond, banking and PSU |

**Target maturity funds** are also interesting. They hold government bonds that all fall due in the same year, for example 2031. If you stay to the end, you know quite well what you will get, almost as with a deposit, but without a guarantee.

## Tax: the old advantage is gone

For debt funds that you bought after **1 April 2023**, all gains are taxed at **your normal slab rate**, whether you hold them for one year or ten. Before that there was an advantage after three years. (Other rules can apply to older units.)

One small advantage has remained: you pay tax only **when you sell**. With a deposit you pay each year on interest you have not even received. Also, no TDS is taken from residents.

If your total income in the new regime stays at or below ₹12 lakh, the rebate can cover such gains too, because they are taxed at normal rates.

## Debt fund or deposit?

| | Bank deposit | Debt fund |
|---|---|---|
| Return | Fixed | Open |
| Loss possible? | Practically no, up to ₹5 lakh per bank insured | Yes, usually small |
| Ending early | Often a penalty of 0.5% to 1% | Usually free after a few days or months |
| Taking out a part | Often difficult | Any amount |
| Tax | Every year | When you sell |

**A deposit is better** if you need a certain sum on a certain date, for example for school fees or a wedding.

**A debt fund is better** if you want to take out money in parts, if you want to defer tax, or for the calm part of a long-term mix that you rebalance.

For most people with small sums, the difference is a few hundred rupees a year. Then choose what lets you sleep.

## Worked example: Meenakshi's three sums

Meenakshi, 45, has sold a plot and has ₹14 lakh.

1. **₹4 lakh for her daughter's fees in five months.** The date and the sum are fixed. → *Bank deposit.*
2. **₹3 lakh as an emergency reserve.** She may need part of it at any time. → *₹1 lakh in savings, ₹2 lakh in a liquid fund.*
3. **₹7 lakh as the calm part of her retirement money**, in 12 years. → *PPF as far as possible, the rest in a corporate bond fund with a duration of about 3 and 95% AAA.*

Her bank suggests a "dynamic long-term bond fund: 11% last year!" for all of it. She looks: a duration of 8.5. Last year rates had fallen, and that is where the 11% came from. If they rise by one point next year, the price falls by about 8.5%. Not a place for school fees.

## Reading the factsheet in one minute

```visual
{"type":"flow","title":"Four lines for debt funds","steps":[{"title":"Duration","text":"Shorter than my goal?"},{"title":"Rating","text":"Mostly Sovereign and AAA?"},{"title":"YTM minus TER","text":"Roughly what I can expect"},{"title":"Largest borrower","text":"Below 5% to 8%?"}]}
```

**Example:** YTM 7.6%, TER 0.4%. Expect about 7.2% a year if rates and borrowers stay as they are. After 20.8% tax, that is about 5.7%.

## Questions people ask

**Can a liquid fund lose money?** On single days, very slightly. It is rare and usually made up within days.

**How quickly do I get my money?** Liquid funds usually on the next working day. Some offer up to ₹50,000 at once. Other debt funds take one to three working days.

**Are debt funds good for retired people?** As one part, yes. As the basis for a fixed income, SCSS and similar schemes come first.

**Do I need an SIP in a debt fund?** You can use one, but it brings no averaging advantage, because the prices hardly move.

## Common mistakes

- **Choosing by last year's return.** With bonds, this is even more misleading than with shares.
- **Using long-term funds for short goals.**
- **Collecting an extra 1%** with weak borrowers.
- **Expecting an old tax advantage** that no longer exists.

## Try this today

If you own a debt fund, look up its modified duration. Is it shorter than the time until you need the money?

## Key takeaways

- A debt fund lends out your money and promises no fixed rate.
- Rising rates push prices down, and more so with a longer duration.
- Watch the credit ratings and distrust high yields.
- Gains are taxed at your slab rate, but only when you sell.
- For a fixed sum on a fixed date, a deposit is often better.
$md$
WHERE slug = 'debt-mutual-funds-complete-guide';

UPDATE lessons SET
  title = 'ELSS Funds: When Tax Saving With Shares Makes Sense',
  description = 'How the three-year lock-in works, whom the deduction still helps, and why everybody else can choose more freely.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
Every year in February, the messages arrive: "Save tax! Only until 31 March!" Many people then buy an ELSS fund within ten minutes. Some of them get no tax benefit at all, because they have been in the new tax regime for a long time.

So the first question about ELSS is not "Which one?" but "**Does it help me at all?**"

## What is ELSS?

An **Equity Linked Savings Scheme** is a normal share fund with two special features:

1. What you invest counts towards the deduction of up to **₹1.5 lakh** a year. In the old law this was Section 80C, and many people still call it that.
2. Each payment is locked for **three years**.

Everything else is like any other share fund: chances, falls and costs.

## Old regime or new regime?

| | Old regime | New regime |
|---|---|---|
| Deduction for ELSS | Yes, up to ₹1.5 lakh (together with EPF, PPF, school fees and others) | **None** |
| Lock-in | 3 years | Also 3 years! |

In the **new regime**, ELSS has only the disadvantage and no advantage. An ordinary index fund does the same job, costs less and is available at any time.

In the **old regime**, it depends on how much of the ₹1.5 lakh you have used already. EPF alone often fills half or more.

```visual
{"type":"flow","title":"Is ELSS for me?","steps":[{"title":"Which regime?","text":"New: no ELSS needed"},{"title":"Is the limit full?","text":"EPF + PPF + home loan principal + school fees ≥ ₹1.5 lakh: no benefit"},{"title":"Do I have time?","text":"At least 5 to 7 years"},{"title":"Then yes","text":"ELSS for the open part"}]}
```

## How much tax does it save?

If the full ₹1.5 lakh is still open, in the old regime, cess included:

| Your slab | Tax saved |
|---|---|
| 5% | ₹7,800 |
| 20% | ₹31,200 |
| 30% | ₹46,800 |

That is a real advantage. But never choose the old regime just because of ELSS. First compare the tax in both regimes. The Taxation category shows how.

## The lock-in, payment by payment

Many people think, "In three years I can take everything out." With an SIP, that is not so. **Each instalment has its own three years.**

```visual
{"type":"timeline","title":"Each instalment waits three years","unitLabel":"Month","rows":[{"name":"Paid in month 1","start":1,"end":37},{"name":"Paid in month 6","start":6,"end":42},{"name":"Paid in month 12","start":12,"end":48}]}
```

An SIP from April 2026 to March 2027 is completely free only in March 2030.

And three years are not a *recommendation*. They are the minimum. A share fund can be in loss after three years. Plan for five to seven years or more.

The lock has a good side: nobody can sell in a panic. Some investors owe their best results to the fact that they were *not allowed* to do anything.

## ELSS compared with others

All of these count towards the same ₹1.5 lakh in the old regime:

| | Lock-in | Return | Risk |
|---|---|---|---|
| **ELSS** | 3 years | Open, about 10% or more a year in many long periods | High |
| **PPF** | 15 years | 7.1% at present | Very low |
| **Tax-saving deposit** | 5 years | Fixed, taxable | Very low |
| **NSC** | 5 years | 7.7% at present, taxable | Very low |
| **Life insurance** | Many years | Often 4% to 6% | Low |

₹1,50,000 invested once would become, after 15 years, about ₹4.2 lakh at 7.1% and about ₹6.3 lakh at 10%. The second number is a *hope*, and the first is nearly certain. You can use both.

Insurance is the wrong tool for saving tax. The Insurance category explains why.

## Tax when you sell

ELSS is a share fund. Because of the lock-in, every sale is long-term: the first **₹1.25 lakh** of long-term gains from shares a year is free, and anything above is taxed at **12.5%** plus cess.

## Worked example: two sisters

**Ritu** earns ₹14 lakh, pays high rent and a home loan for a flat she lets, and is better off in the old regime. EPF: ₹84,000. School fees: ₹30,000. So ₹36,000 of the limit are open. She starts an ELSS SIP of **₹3,000 a month**. In the 30% slab, this saves about **₹11,200** a year.

She does not invest ₹1,50,000 in ELSS, as an app suggested. The part above ₹36,000 would have been locked up without any benefit.

**Reena** earns ₹11 lakh and is in the new regime. She pays no income tax. Her bank recommends the same ELSS fund "for tax". She asks, "Which tax?" and chooses an index fund with a TER of 0.2% instead of 1.1%.

Same family, same fund, two correct answers.

## Choosing an ELSS fund

1. An **index-based ELSS** exists. It is cheaper and follows a broad index.
2. For active ones, compare five and ten years with the benchmark.
3. Take the **direct plan**, growth option.
4. **One** fund is enough. Many people buy a new one each March and own seven after seven years.

## Rhythm instead of rush

Divide the open amount by 12 and set up an SIP in April. This gives you better sleep than a transfer on 30 March. If you pay at the last minute, remember that the date on which the units are allotted counts, not the date of your click.

## Questions people ask

**I have old ELSS units and am now in the new regime. What should I do?** The lock-in continues. After that, treat it like any other fund: keep it if it is good, or move it slowly to a cheaper one.

**Can I invest more than ₹1.5 lakh?** Yes, but the part above it brings no deduction and is locked as well.

**Can I sell and buy again after three years to get a new deduction?** In the old regime this is possible. Consider the tax on the gain and the new lock-in.

**Does an emergency open the lock?** No. That is why the emergency fund never belongs in ELSS.

## Common mistakes

- **Buying ELSS in the new regime** to save tax.
- **Forgetting EPF** when you calculate the limit.
- **Selling on the first day after three years**, although the goal is ten years away.
- **A new fund every year.**

## Try this today

Look at your last tax return or your Form 130 (earlier Form 16): old or new regime? If it is the new one, you can ignore every ELSS advert from today.

## Key takeaways

- ELSS is a share fund with a three-year lock-in.
- The deduction exists only in the old regime and only up to ₹1.5 lakh in total.
- First count EPF, PPF and school fees, and fill only the rest.
- Each SIP instalment has its own three years.
- Without a tax benefit, a normal index fund is simpler and cheaper.
$md$
WHERE slug = 'elss-funds-tax-saving-wealth-building';

UPDATE lessons SET
  title = 'Step-Up SIP, STP and SWP: Moving Money Automatically',
  description = 'Three automatic tools for three phases of life: saving more each year, investing a large sum, and paying yourself an income.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
A good plan should not depend on your mood. The three tools in this lesson have dull names, but they solve three real problems:

- **Step-up SIP:** "I earn more, but I still save the same as in 2021."
- **STP:** "I have ₹6 lakh and am afraid to invest it all today."
- **SWP:** "I have saved enough. How do I pay myself a salary?"

```visual
{"type":"flow","title":"Three phases, three tools","steps":[{"title":"Building","text":"Step-up SIP: the payment grows with your income"},{"title":"Moving","text":"STP: from a safe fund to a share fund in parts"},{"title":"Using","text":"SWP: a fixed payment to your bank account"}]}
```

## 1. Step-up SIP

You tell the fund: "Raise my SIP by 10% each year." That's all.

What does it do? ₹10,000 a month at 11% for 20 years:

| Yearly step | You pay in | Value |
|---|---|---|
| 0% | ₹24.0 lakh | ₹81.6 lakh |
| 5% | ₹39.7 lakh | ₹1.15 crore |
| 10% | ₹68.7 lakh | ₹1.70 crore |

```visual
{"type":"bar","title":"The same start, a different step","unit":"inr","x":["No step","5% a year","10% a year"],"series":[{"name":"Paid in","values":[2400000,3968000,6873000]},{"name":"Value after 20 years","values":[8156000,11452000,16957000]}],"caption":"Starts at ₹10,000 a month. Assumes 11% a year."}
```

Read it honestly: a large part of the difference is simply that you *pay in more*. This is no trick. But because the step comes with a pay rise, you hardly feel it.

**Practical points**
- Choose the month after your usual pay rise.
- 5% to 10% is realistic. In the 20th year, 10% has turned ₹10,000 into about ₹61,000 a month.
- Set an upper limit if the fund offers one.
- If the fund has no step-up, a reminder in your calendar does the same.

## 2. STP: the systematic transfer plan

You have a large sum, such as a bonus or the sale of land. Statistically, investing it at once is often better. But a crash in the second month could make you give up for good. An **STP** is the compromise:

1. You put everything into a **liquid fund** of the same company.
2. Each week or month, a fixed amount moves to the share fund.

**Example:** ₹6,00,000, six transfers of ₹1,00,000.

| Month | In the liquid fund | In the share fund (paid in) |
|---|---|---|
| Start | ₹6,00,000 | ₹0 |
| 1 | ₹5,00,000 | ₹1,00,000 |
| 3 | ₹3,00,000 | ₹3,00,000 |
| 6 | ₹0 (plus interest) | ₹6,00,000 |

**Keep in mind**
- Each transfer is a **sale** of the liquid fund. The small gain is taxed at your slab rate.
- 3 to 12 months are enough. A longer time means that the money is just waiting.
- Both funds must belong to the same fund company.
- Do not stop it when prices fall. That is what it is for.

The opposite direction works as well: three years before college, an STP moves money each month from the share fund to a liquid fund.

## 3. SWP: the systematic withdrawal plan

An **SWP** sells some units every month and sends you a fixed amount. It is an SIP in reverse.

The most important question is: *how much can I take?* ₹50 lakh that earns 7% a year, with withdrawals that rise by 6% a year:

| First monthly amount | Money lasts |
|---|---|
| ₹15,000 | about 33 years |
| ₹20,000 | about 24 years |
| ₹25,000 | about 18½ years |
| ₹30,000 | about 15 years |

Without the yearly rise, ₹30,000 would last about 40 years. But by then it would buy less than what ₹3,000 buys today. Do not be misled by calculators that leave out inflation.

### SWP or IDCW?

With IDCW, the fund decides on the amount and the date, and the *whole* payout is taxed. With an SWP, you decide, and only the *gain* in it is taxed.

**Example:** you invested ₹10,00,000, which is now worth ₹12,50,000. You withdraw ₹25,000. A fifth of the value is gain, so about **₹5,000** counts as gain and not ₹25,000. (The exact amount depends on which units are sold. The oldest ones go first.)

### Where should it run from?

From a **calm** fund, not from a share fund. Otherwise you sell automatically in every fall. Hold one to three years of withdrawals in a liquid or short-term fund, and refill it after good years. The bucket lesson in the Retirement category describes the whole system.

## Worked example: Mr and Mrs D'Souza over 25 years

- **2027, aged 38:** step-up SIP of ₹12,000, rising by 8% a year.
- **2034:** they sell a plot for ₹9 lakh. STP over nine months.
- **2047:** three years before they retire, an STP in the other direction moves three years of expenses into a liquid fund.
- **2050:** an SWP of ₹90,000 a month begins, from the liquid fund. That sounds like a lot. In today's money, at 6% inflation, it is about ₹23,500.

In all these years they made about eight decisions. The rest was done by standing orders.

## When these tools do not help

- They do not replace the right **mix** of shares and bonds.
- They do not prevent losses.
- They continue to run if your life changes. If you lose your job, *you* have to pause the SIP.

Check once a year whether amount, bank account and nominee are still right.

## Questions people ask

**Weekly or monthly STP?** It hardly matters. Monthly gives you fewer entries for the tax return.

**Can I run an SIP and an SWP at the same time?** You can, but it is rarely useful to put money in on the left and take it out on the right. Pay down the withdrawal first.

**Does an SWP bring "tax-free income"?** Some adverts say so. It is not free of tax, but the tax is often low at first, because most of the payment is your own capital.

**Can I change the amount of an SWP later?** Yes. You can raise, lower or stop it at any time. Review it once a year, together with your spending.

**What if the bank does not carry out my SIP?** The fund does not mind, but the bank may charge a fee. After several failures the SIP can be cancelled.

## Common mistakes

- **Step-up without looking at your budget**, and cancelling after two years.
- **Stretching an STP over three years.**
- **An SWP of 8% to 10%**, because an advert calls it "monthly income".
- **Forgetting the tax on transfers.**

## Try this today

If you have an SIP, look for the "step-up" or "top-up" option. Set 5%, starting next April. You can always change it.

## Key takeaways

- A step-up SIP lets your savings grow with your income.
- An STP spreads a large sum over a few months with fixed dates.
- An SWP pays you a regular amount, and only the gain is taxed.
- Always calculate withdrawals with inflation.
- Run an SWP from a calm fund, not from a share fund.
$md$
WHERE slug = 'step-up-sip-stp-and-swp-strategies';

UPDATE lessons SET
  title = 'Standard Deviation, Beta, Sharpe and Alpha in Plain Words',
  description = 'Four risk numbers from the factsheet, explained with small examples, and what they cannot tell you.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 10,
  markdown_content = $md$
Two taxis take you to the airport in 40 minutes. One drives calmly. The other brakes, races and jumps two red lights. Same time, same price. Which one will you call next time?

Fund returns tell you only when you arrived. The four numbers in this lesson tell you *how the ride was*.

## 1. Standard deviation: how much does it shake?

It measures how far the yearly returns lie from their average.

| Year | Fund Calm | Fund Wild |
|---|---|---|
| 1 | 12% | 35% |
| 2 | 10% | −18% |
| 3 | 11% | 28% |
| 4 | 13% | −5% |
| 5 | 9% | 22% |
| **Simple average** | **11.0%** | **12.4%** |
| **Standard deviation** | 1.6 | 22.8 |
| **₹1,00,000 becomes** | **₹1,68,400** | **₹1,64,200** |

```visual
{"type":"line","title":"A calm ride and a wild one","unit":"percent","x":["1","2","3","4","5"],"xLabel":"Year","series":[{"name":"Calm","values":[12,10,11,13,9]},{"name":"Wild","values":[35,-18,28,-5,22]}]}
```

Look at the last line. The wild fund has the *higher* average and still leaves you with *less*. Large swings eat returns, because a fall of 18% needs a rise of 22% to recover.

As a rough guide, in about two out of three years the return lies within one standard deviation of the average. Average 12%, standard deviation 18: often between −6% and +30%, and sometimes far outside.

**Compare only similar funds.** A share fund always has more than a bond fund.

## 2. Beta: how does it move with the market?

- Beta **1.0**: like its benchmark
- Beta **1.2**: 20% stronger, up *and* down
- Beta **0.8**: 20% weaker

If the market falls by 10%, you would expect about −12% from a fund with a beta of 1.2.

Beta tells you nothing about quality. A high beta in a rising market looks like genius. It is only more of the same. An index fund has a beta of 1.

## 3. Sharpe ratio: was the risk worth it?

$$\text{Sharpe} = \frac{\text{Return} - \text{safe rate}}{\text{Standard deviation}}$$

It asks: how much *extra* return over a safe investment did I get for each unit of shaking?

| | Fund P | Fund Q |
|---|---|---|
| Return | 13% | 15% |
| Safe rate | 6.5% | 6.5% |
| Standard deviation | 12 | 20 |
| **Sharpe** | **0.54** | **0.43** |

Fund Q earned more. But P gave you more for each unit of risk. If you want, you could have reached a similar result with P and less worry.

A single Sharpe ratio means nothing. Use it to compare funds of the *same type* over the *same time*.

## 4. Alpha: did the manager add something?

Alpha is what is left when you remove the part that came from the market.

$$\text{Expected} = \text{safe rate} + \text{beta} \times (\text{market} - \text{safe rate})$$

> Alpha = real return − expected return

**Example:** safe rate 6.5%, market 12%, beta 1.2. Expected: 6.5 + 1.2 × 5.5 = **13.1%**. The fund earned 14%. Alpha = **+0.9%**.

"14% against 12% for the market" sounds like a lead of 2 points. More than half of it came simply from the higher risk. The skill, or the luck, is worth 0.9.

If alpha is negative, you would have done better with an index fund.

```visual
{"type":"flow","title":"What does each number answer?","steps":[{"title":"Standard deviation","text":"How much does it shake?"},{"title":"Beta","text":"How does it react to the market?"},{"title":"Sharpe","text":"Was the shaking worth it?"},{"title":"Alpha","text":"Is there something beyond the market?"}]}
```

## Better than one return: rolling returns

"14% a year over five years" depends on the *starting day*. If a fund began just after a crash, everything looks wonderful.

**Rolling returns** calculate the result for *every* possible start: January 2015 to January 2020, February to February, and so on. Then you see:

- the average of all five-year periods
- the worst and the best
- in how many of them the fund was ahead of its benchmark

"Ahead in 45% of all periods" is worse than a coin toss. "Ahead in 85%" deserves respect.

Also look at the **maximum fall** (drawdown): how much was lost from the highest to the lowest point? For your nerves, this is often the most honest number.

## Worked example: Harini compares two mid cap funds

| | Fund M | Fund N | Benchmark |
|---|---|---|---|
| Return, 5 years | 16.8% | 15.9% | 15.5% |
| Standard deviation | 21 | 16 | 17 |
| Beta | 1.18 | 0.92 | 1.00 |
| Sharpe | 0.49 | 0.59 | 0.53 |
| Largest fall | −41% | −29% | −33% |
| Ahead of the benchmark in 5-year periods | 52% | 78% | |

The adverts praise M: "The best in its class!" Harini works it out:

- **Alpha of M:** expected 6.5 + 1.18 × 9 = 17.1%. Real 16.8%. **−0.3**.
- **Alpha of N:** expected 6.5 + 0.92 × 9 = 14.8%. Real 15.9%. **+1.1**.

M earned more only because it took more risk. In the crash she would have lost 41% and perhaps sold. She takes N, or the cheap index fund with 15.5% minus costs, which needs no analysis at all. In the end she chooses the index fund for two thirds and N for one third.

## What these numbers cannot do

- **They look back.** A new manager, a new strategy, and they are worthless.
- **They need time.** At least three, better five years.
- **They miss rare events.** A credit risk fund can show a tiny standard deviation for years, until a borrower fails.
- **They do not know your goal.** The best Sharpe ratio does not help if you need the money next year.

A low standard deviation is therefore *not* the same as safety.

## Questions people ask

**What is a good Sharpe ratio?** It depends on the time. In good years many funds have more than 1, in bad ones all are negative. Only the comparison counts.

**Why do websites show different numbers?** They use different periods, safe rates and methods. Compare within *one* source.

**What is the Sortino ratio?** Like Sharpe, but it counts only the downward swings. Nobody complains about upward ones.

**Do I need all this for an index fund?** No. There, tracking difference and cost are enough.

## Common mistakes

- **Choosing by alpha from a single good year.**
- **Comparing the Sharpe ratio of a bond fund with that of a share fund.**
- **Reading a high beta as skill.**
- **Confusing a calm past with safety.**

## Try this today

Open the factsheet of an active fund that you own or have heard of. Find the standard deviation and beta. Does the ride match what you expected?

## Key takeaways

- Standard deviation shows how strongly returns swing, and strong swings cost return.
- Beta shows the reaction to the market and not quality.
- The Sharpe ratio compares return with risk, but only within one type.
- Alpha is what is left after the market and the risk have been subtracted.
- All four look back, so use at least five years and rolling returns.
$md$
WHERE slug = 'evaluating-mutual-fund-risk-alpha-beta-sharpe';

UPDATE lessons SET
  title = 'Selling Funds Wisely: Rebalancing, Exit Loads and Tax',
  description = 'Keep your mix in shape and sell the right units at the right time, so that less goes to charges and tax.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 11,
  markdown_content = $md$
Buying a fund takes two minutes, and everybody helps you with it. Selling is different. Suddenly there are words like exit load, FIFO, short-term gain. People either sell without thinking, or never sell, because they are unsure.

This lesson gives you a small system for both questions: *when* and *which units*.

## Why sell at all?

For three good reasons: the goal is near, the fund no longer does its job, or **your mix has drifted**. The third is called rebalancing.

You wanted 60% in shares and 40% in bonds. After two strong years it is 70/30. You did nothing, and yet you now have a riskier portfolio, just when prices are high.

## Three ways to rebalance

| Method | How | Tax and charges |
|---|---|---|
| **1. New money** | Direct your SIPs to the smaller part | None |
| **2. Payouts** | Use interest, bonus or a maturing deposit | None |
| **3. Selling** | Sell the larger part, buy the smaller one | Possible |

Always go from top to bottom. In the early years new money is enough. If you have ₹20 lakh and invest ₹15,000 a month, you will need to sell now and then.

**When?** Once a year on a fixed date, and only if the drift is more than about 5 points. Doing it more often mainly costs money.

## Exit load: the fee for leaving early

Many share funds charge **1%** if you sell within one year. Liquid funds have a tiny load for the first days. Index funds often have none or a very short one. The factsheet tells you.

The important word is **FIFO**: *first in, first out*. The oldest units are always sold first.

And with an SIP, **each instalment has its own clock**.

**Example:** you have paid ₹10,000 a month for 18 months. The NAV has risen by 1% a month.

| Units from | Paid in | Value now | Exit load of 1% |
|---|---|---|---|
| Months 1 to 6 (older than a year) | ₹60,000 | ₹70,016 | None |
| Months 7 to 18 | ₹1,20,000 | ₹1,28,093 | **₹1,281** |

If you sell only ₹70,000, you pay no load. If you sell everything, you pay ₹1,281, *and* the gain of ₹8,093 on the younger units is short-term, taxed at 20%: another ₹1,619 plus cess. Six months of patience on the younger units is worth quite a lot.

```visual
{"type":"timeline","title":"When is an instalment free?","unitLabel":"Month","rows":[{"name":"SIP of month 1","start":1,"end":13},{"name":"SIP of month 6","start":6,"end":18},{"name":"SIP of month 12","start":12,"end":24}],"caption":"One year each. After that, no exit load in most share funds, and the gain is long-term."}
```

## Tax on funds in one table

Rules for the tax year 2026-27, plus 4% cess:

| Type of fund | Short-term | Long-term |
|---|---|---|
| **Share funds** (65% or more in Indian shares) | 12 months or less: **20%** | More than 12 months: **12.5%** above ₹1.25 lakh a year |
| **Debt funds** bought since April 2023 | Your slab rate | Your slab rate |
| **Most others** (some hybrids, gold and foreign funds of funds) | 24 months or less: slab rate | More than 24 months: **12.5%** |

The free amount of **₹1.25 lakh** applies to *all* long-term gains on shares and share funds together, per person and tax year. The rebate that makes income of up to ₹12 lakh tax-free does **not** cover the special rates of 20% and 12.5%.

## Harvesting: using the free amount

If you do nothing for 15 years, a large gain builds up, and the free amount can be used only once, in the year of the sale. You can use it *every year*:

1. In March, look at the long-term gains.
2. Sell units with up to ₹1.25 lakh of gain (all from shares, together).
3. Buy again, on the next day.

Your purchase price is now higher, and the later tax lower. Each full year saves up to ₹16,250 (13% including cess).

**But:** the clocks for exit load and long-term gain start again for the new units. The market can move between the two days. And it only makes sense if you do not need the money for a year.

**Losses** can help as well. A long-term loss reduces long-term gains, and a short-term loss reduces both kinds. What is left can be carried forward for up to eight years, if you file your return on time.

## Worked example: the Menons rebalance

The Menons have ₹24,00,000. Target: 60/40.

| | Value | Share | Target |
|---|---|---|---|
| Shares | ₹16,80,000 | 70% | ₹14,40,000 |
| Bonds | ₹7,20,000 | 30% | ₹9,60,000 |

₹2,40,000 must move.

**Step 1, new money.** Their SIPs are ₹15,000 for shares and ₹10,000 for bonds. They send everything to bonds for four months. That gives bonds ₹60,000 more than planned.

**Step 2, selling.** About ₹1,80,000 are left. They sell the oldest units of an index fund. 40% of the value is gain, or **₹72,000**, long-term. It is below ₹1.25 lakh, so **no tax**. The units are older than a year, so **no exit load**.

**Step 3, check.** They write date, units and gain into their list for the tax return.

If they had sold the units they bought last (which FIFO does not allow within one account anyway) or taken a younger fund, load and 20% tax could have been due. Total cost of their way: zero. Time: 25 minutes.

```visual
{"type":"bar","title":"The Menons' mix","unit":"inr","x":["Before","After"],"series":[{"name":"Shares","values":[1680000,1440000]},{"name":"Bonds","values":[720000,960000]}]}
```

## Before each sale: a checklist

```visual
{"type":"flow","title":"Five questions before you sell","steps":[{"title":"Why?","text":"Goal, mix or a weak fund"},{"title":"Load?","text":"Are the units old enough?"},{"title":"Tax?","text":"More than a year? How much of ₹1.25 lakh is left?"},{"title":"Date?","text":"Would 1 April be better than 28 March?"},{"title":"Where to?","text":"The next place for the money"}]}
```

## Questions people ask

**Does rebalancing raise the return?** Not necessarily. In a long rise you would even have earned a bit more without it. It keeps the *risk* where you want it.

**Is a switch between two funds of the same company a sale?** Yes, with load and tax. Within a hybrid fund, however, the manager can rebalance without tax for you.

**Can my partner also use ₹1.25 lakh?** Yes, for their own investments, bought with their own money. If you give them the money, the gains may be counted as yours.

**Where do I find my gains?** Fund companies and registrars offer a *capital gains statement* for the tax year.

## Common mistakes

- **Selling everything** when only a part is needed.
- **Selling in month 11** and paying load and 20% tax.
- **Rebalancing every month.**
- **Letting tax decide everything.** A mix that is too risky can cost more than 12.5%.

## Try this today

Look up the exit load of your share fund. Then find out how much of your money is older than one year. That is the part you could use calmly at any time.

## Key takeaways

- Rebalance once a year, first with new money and then by selling.
- The oldest units are sold first, and every SIP instalment has its own clock.
- With share funds, waiting for more than a year saves the load and lowers the tax.
- ₹1.25 lakh of long-term gains from shares a year is free of tax.
- Always know where the money goes next before you sell.
$md$
WHERE slug = 'mutual-fund-rebalancing-and-exit-loads';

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
    s := 'mutual-funds-explained-sip-to-returns';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You invest ₹6,000 at a NAV of ₹50. How many units do you get?',
        '₹6,000 ÷ ₹50 = 120 units (before a very small stamp duty).',
        2, ARRAY['50', '120', '300', '6,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is an SIP?',
        'The SIP is the way of paying. The fund is what you buy.',
        1, ARRAY['A regular automatic investment in a fund', 'A type of company share', 'A guaranteed deposit', 'An insurance policy']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A fund company closes down. What about the shares the fund owns?',
        'A custodian keeps them. They are not the property of the fund company.',
        4, ARRAY['They belong to the company''s lenders', 'They are cancelled', 'They go to the staff', 'They are held separately for the investors']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What decides how risky a fund is?',
        'A fund is a wrapper. A share fund acts like shares, and a short-term bond fund like short-term bonds.',
        3, ARRAY['The colour of its logo', 'The size of your SIP', 'What it invests in', 'The day of the month']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Your NAV was ₹80 when you bought 200 units. Now it is ₹92. What is your gain?',
        '200 × (₹92 − ₹80) = ₹2,400.',
        2, ARRAY['₹12', '₹2,400', '₹18,400', '₹1,200']);

    s := 'types-of-mutual-funds';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does a large cap fund mainly hold?',
        'The size groups are defined for all fund companies in the same way.',
        4, ARRAY['Only government bonds', 'Shares of new companies', 'Gold', 'Shares of the 100 largest companies']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You need money in five months. Which type fits?',
        'Very short-term bonds move very little. The others can fall sharply within months.',
        3, ARRAY['A small cap fund', 'A sector fund', 'A liquid fund', 'A gilt fund with long maturity']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What happens to the NAV when a fund pays out under the IDCW option?',
        'The payout is your own money. Growth is usually better for long goals.',
        2, ARRAY['It doubles', 'It falls by the amount of the payout', 'It stays the same', 'It becomes ₹10']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You own six share funds, and the same banks are the largest holdings in five of them. What does this mean?',
        'The number of funds does not count. The number of different companies does.',
        1, ARRAY['You are less diversified than you think', 'You are perfectly diversified', 'You have no risk', 'The funds will merge']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is special about a life cycle fund?',
        'The change to safety is built in. Still check its cost and mix.',
        4, ARRAY['It holds only one share', 'It guarantees 12%', 'It is only for retired people', 'It moves from shares to bonds as its target year approaches']);

    s := 'mutual-fund-nav-aum-expense-ratios';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Two index funds follow the same index. One has a NAV of ₹15 and the other ₹300. Which one is cheaper?',
        'The NAV is only the size of a slice. The expense ratio tells you the cost.',
        2, ARRAY['The one with ₹15', 'You cannot tell from the NAV', 'The one with ₹300', 'Both cost nothing']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A fund has ₹820 crore, owes ₹20 crore and has 16 crore units. What is the NAV?',
        '(₹820 crore − ₹20 crore) ÷ 16 crore = ₹50.',
        1, ARRAY['₹50', '₹51.25', '₹16', '₹800']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'For which type can a very large AUM become a problem?',
        'Large orders move the prices of small companies and are hard to sell.',
        4, ARRAY['Nifty 50 index funds', 'Overnight funds', 'Large cap index ETFs', 'Small cap funds']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You have ₹3,65,000 in a fund with a TER of 1%. How much do you pay per day, roughly?',
        '₹3,65,000 × 1% = ₹3,650 a year, divided by 365 = ₹10.',
        3, ARRAY['₹1', '₹100', '₹10', '₹3,650']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does the total expense ratio include since April 2026?',
        'The base ratio alone looks lower. Use the total for a comparison.',
        2, ARRAY['Only the salary of the manager', 'The base expense ratio plus brokerage, taxes and other levies', 'Only GST', 'Your own income tax']);

    s := 'direct-vs-regular-mutual-fund-plans';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why is the NAV of a direct plan higher than that of the regular plan?',
        'The portfolio is identical. The missing commission adds up over time.',
        4, ARRAY['It holds better shares', 'It takes more risk', 'It pays a bonus', 'Lower costs leave more in the fund each year']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A fund pays out ₹3 per unit under IDCW. The NAV was ₹60. What is it afterwards, if prices do not change?',
        'The payout comes from the fund''s own value.',
        3, ARRAY['₹63', '₹60', '₹57', '₹3']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You have ₹8,00,000 in a regular plan that costs 0.9% more than the direct plan. How much is that a year?',
        '₹8,00,000 × 0.9% = ₹7,200.',
        2, ARRAY['₹720', '₹7,200', '₹72,000', '₹900']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'How is a switch from the regular to the direct plan treated for tax?',
        'Gains become taxable, and an exit load can apply.',
        1, ARRAY['As a sale and a new purchase', 'It is ignored', 'As a gift', 'As a loan']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'When can a regular plan be reasonable?',
        'Good guidance can prevent expensive mistakes. But you should know what it costs.',
        4, ARRAY['When you want a higher NAV', 'When you want to pay less', 'When you know exactly what to buy', 'When an adviser gives real help that is worth the cost to you']);

    s := 'how-to-read-a-fund-factsheet';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A fund returned 12% a year over 10 years and its benchmark 13.1%. What follows?',
        '12% sounds good, but a cheap index fund would probably have done better.',
        2, ARRAY['The fund was excellent', 'The fund lagged behind its benchmark', 'The benchmark is wrong', 'The fund had no risk']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What does a portfolio turnover of 200% tell you?',
        'Frequent trading causes costs that reduce your return.',
        1, ARRAY['The fund replaces its holdings very often', 'The fund doubled in value', 'The fund has twice as many investors', 'The fund pays 200% tax']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A bond fund shows a much higher yield to maturity than similar funds. What is the likely reason?',
        'Weaker borrowers must pay more interest. The extra yield is paid for risk.',
        4, ARRAY['It has a smarter app', 'It is guaranteed', 'It charges no costs', 'It takes more risk']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Why should you compare a fund with its benchmark?',
        'A 15% gain is weak if the same market rose by 20%.',
        3, ARRAY['To calculate the tax', 'To find the cut-off time', 'To see whether it did better than the market it invests in', 'To learn the manager''s name']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does TRI next to an index mean?',
        'A fund receives dividends too. Only the total return index is a fair comparison.',
        2, ARRAY['Three risks are included', 'Dividends are included in the return', 'It is a tax form', 'It is a trial version']);

    s := 'how-to-choose-and-review-a-fund';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What should you decide before choosing a fund?',
        'A good fund of the wrong type does not help you.',
        4, ARRAY['The colour of the app', 'The day with the lowest NAV', 'Which fund won last year', 'The type that fits your goal and date']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which is a good reason to sell a fund?',
        'Funds are sold for goals, for the mix, or for clear and lasting weakness.',
        3, ARRAY['The market fell by 8%', 'A colleague owns another fund', 'You need the money for the goal soon', 'The NAV is high']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Fund P earned 15% a year and its benchmark 18%. Fund Q earned 7% and its benchmark 6.8%. Which one did its job better?',
        'A fund is judged against its own market. P lagged by 3 points a year.',
        2, ARRAY['Fund P', 'Fund Q', 'Both the same', 'Neither can be judged']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why do many investors earn less than the funds they own?',
        'The timing of purchases and sales costs more than most fees.',
        1, ARRAY['They buy after good years and sell after bad ones', 'Funds hide their returns', 'The NAV is wrong', 'Banks keep the difference']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'How often is a fund review useful for a long-term investor?',
        'Checking more often mainly tempts you to act.',
        4, ARRAY['Every morning', 'Every hour', 'Never', 'About once a year']);

    s := 'debt-mutual-funds-complete-guide';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A fund has a modified duration of 4. Interest rates rise by 0.5 points. What happens to its price, roughly?',
        '4 × 0.5 = 2. Prices fall when rates rise.',
        2, ARRAY['It rises by 2%', 'It falls by about 2%', 'It falls by about 8%', 'Nothing']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You need exactly ₹3,00,000 for fees in six months. What fits best?',
        'The sum and the date are fixed, so a fixed rate is more valuable than a chance of a little more.',
        1, ARRAY['A bank deposit', 'A long gilt fund', 'A credit risk fund', 'A small cap fund']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'How are gains from a debt fund bought in 2026 taxed?',
        'The advantage for long holding ended for units bought after 1 April 2023.',
        4, ARRAY['At 12.5% after one year', 'Not at all', 'At a flat 30%', 'At your normal slab rate, whenever you sell']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why does one debt fund show a YTM of 10% when similar ones show 7.5%?',
        'Higher interest is the price of a higher chance that a borrower fails.',
        3, ARRAY['It has lower costs', 'The government adds 2.5%', 'It probably lends to weaker borrowers', 'It is newer']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'A bond fund gained 11% last year because interest rates fell. What can you conclude for next year?',
        'The gain came from a one-time price effect, which can also go the other way.',
        2, ARRAY['It will gain 11% again', 'Nothing certain, and a rise in rates could bring a loss', 'It is guaranteed to gain', 'It holds only shares']);

    s := 'elss-funds-tax-saving-wealth-building';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who gets a tax deduction for ELSS?',
        'The new regime has no such deduction, but the lock-in still applies.',
        4, ARRAY['Everybody', 'Only people in the new regime', 'Only retired people', 'People in the old regime with room left in the ₹1.5 lakh limit']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You pay an ELSS instalment on 5 June 2027. When can you sell these units?',
        'Each instalment is locked for three years from its own date.',
        3, ARRAY['From June 2028', 'At any time', 'From June 2030', 'From March 2028']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'In the old regime you have ₹1,10,000 EPF and ₹25,000 school fees. How much ELSS still brings a deduction?',
        '₹1,50,000 − ₹1,35,000 = ₹15,000.',
        2, ARRAY['₹1,50,000', '₹15,000', '₹40,000', 'Nothing']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What does the three-year lock-in guarantee?',
        'A share fund can also be in loss after three years. Plan for longer.',
        1, ARRAY['Only that you cannot sell earlier', 'A profit after three years', 'A return of 12%', 'A tax-free payout']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Pooja is in the new regime and wants to invest for 15 years. What is the simplest choice?',
        'Without a deduction, ELSS brings only a lock-in and often higher costs.',
        4, ARRAY['An ELSS fund', 'A tax-saving deposit', 'An insurance policy', 'A low-cost index fund']);

    s := 'step-up-sip-stp-and-swp-strategies';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Your SIP is ₹8,000 with a yearly step of 10%. How much do you pay per month in the third year?',
        '₹8,000 × 1.1 × 1.1 = ₹9,680.',
        2, ARRAY['₹8,000', '₹9,680', '₹10,400', '₹8,800']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'What is the main purpose of an STP into a share fund?',
        'On average, investing at once earns more. An STP limits bad luck and helps you to stay calm.',
        1, ARRAY['To reduce the risk of investing a large sum on a bad day', 'To avoid every loss', 'To raise the return in every case', 'To avoid KYC']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'A fund worth ₹8,00,000 contains ₹2,00,000 of gain. You withdraw ₹20,000 with an SWP. About how much of it is gain?',
        'A quarter of the value is gain. The exact figure depends on which units are sold first.',
        4, ARRAY['₹20,000', '₹2,000', 'Nothing', '₹5,000']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Why should you be careful with a calculator that says "₹30,000 a month for 40 years"?',
        'Without a yearly rise, the payment slowly loses most of its value.',
        3, ARRAY['SWPs are limited to one year', 'Funds always double', 'It may ignore that prices rise', '₹30,000 is not allowed']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'From which fund should a retired person''s SWP run?',
        'A share fund would sell units at low prices in every downturn.',
        2, ARRAY['A small cap fund', 'A calm short-term or liquid fund', 'A sector fund', 'An ELSS fund in its lock-in']);

    s := 'evaluating-mutual-fund-risk-alpha-beta-sharpe';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'The market falls by 15%. What would you expect from a fund with a beta of 0.8?',
        '15% × 0.8 = 12%.',
        4, ARRAY['A fall of about 15%', 'A rise of 8%', 'A fall of about 23%', 'A fall of about 12%']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A fund returned 12.5%, the safe rate was 6.5%, and the standard deviation was 15. What is the Sharpe ratio?',
        '(12.5 − 6.5) ÷ 15 = 0.40.',
        3, ARRAY['0.83', '6.0', '0.40', '1.20']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'Safe rate 6%, market 11%, beta 1.1, fund return 11%. What is alpha?',
        'Expected: 6 + 1.1 × 5 = 11.5%. Real 11%. Alpha is −0.5%.',
        2, ARRAY['+0.5%', '−0.5%', '0%', '+5%']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Why are rolling returns more useful than a single five-year return?',
        'One start date can flatter a fund. Many of them show how reliable it was.',
        1, ARRAY['They show many starting points and not just one lucky one', 'They are always higher', 'They include tax', 'They predict the future']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'A credit risk fund has shown hardly any swings for three years. What can you conclude?',
        'A default is rare but sudden. A calm past does not prove safety.',
        4, ARRAY['It is as safe as a deposit', 'It has no borrowers', 'Its beta must be 2', 'The risk may simply not have appeared yet']);

    s := 'mutual-fund-rebalancing-and-exit-loads';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'What does FIFO mean when you sell fund units?',
        'The oldest units usually have no exit load, and their gains are long-term.',
        2, ARRAY['The newest units are sold first', 'The units you bought first are sold first', 'You can choose freely', 'All units are sold together']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'You have a long-term gain of ₹1,95,000 from share funds and no other gains. How much tax is due, without cess?',
        '(₹1,95,000 − ₹1,25,000) × 12.5% = ₹8,750.',
        1, ARRAY['₹8,750', '₹24,375', '₹39,000', 'Nothing']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'Which way of rebalancing should you try first?',
        'New money corrects the mix without tax or exit load.',
        4, ARRAY['Selling the part that is too large', 'Closing the account', 'Taking a loan', 'Sending new savings to the part that is too small']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'You sell units of a share fund after 11 months with a gain of ₹30,000. What is the tax rate?',
        '12 months or less counts as short-term. Some weeks more could have brought a lower tax.',
        3, ARRAY['12.5%', '0%', '20%', '30% in every case']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Your target is 50/50 and you have ₹7,00,000 in shares and ₹5,00,000 in bonds. How much should move?',
        'Half of ₹12,00,000 is ₹6,00,000. So ₹1,00,000 moves from shares to bonds.',
        2, ARRAY['₹2,00,000', '₹1,00,000', '₹6,00,000', '₹50,000']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
