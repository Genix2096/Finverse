-- ============================================================
-- FinVerse — V47: Longer etfs lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'ETFs Explained: A Whole Basket in One Trade',
  description = 'What an exchange-traded fund is, how it differs from a share and from a normal fund, and when it is a good tool.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Imagine a fruit shop. You can buy single mangoes and check each one. You can also buy a ready-made basket with fifty kinds of fruit, wrapped and with a price tag. You can sell the basket again at any time while the shop is open.

An **ETF** is that basket, and the shop is the stock exchange.

## What is an ETF?

ETF stands for **exchange-traded fund**. It is a mutual fund whose units are bought and sold on the exchange, like shares. Most ETFs follow an **index**, for example the 50 largest companies, a group of bonds or the price of gold.

Nobody tries to guess the winners. The fund simply holds what the list says. That keeps it cheap.

## Three cousins

| | Share | Mutual fund | ETF |
|---|---|---|---|
| What you own | One company | A basket | A basket |
| Where you buy | Exchange | Fund company | Exchange |
| Price | Changes every second | Once a day (NAV) | Changes every second |
| Demat account | Needed | Not needed | Needed |
| Smallest amount | One share | Often ₹100 to ₹500 | One unit |
| Automatic SIP | Rarely | Yes | Only with some brokers |

## How does the price stay honest?

If everybody wants to buy the basket, could it become far more expensive than the fruit inside? Usually not, because of **market makers**. These large firms can swap baskets for fruit with the fund company. If the ETF is too expensive, they create new units and sell them. If it is too cheap, they buy units and exchange them.

```visual
{"type":"flow","title":"How the price is kept in line","steps":[{"title":"Many buyers","text":"The ETF price rises above its true value"},{"title":"Market maker acts","text":"Delivers the shares and receives new units"},{"title":"New units are sold","text":"There is more on offer"},{"title":"Price comes back","text":"Close to the value of the basket"}]}
```

This works very well with large ETFs. With small or foreign ones it can fail. That is why there is a whole lesson about prices.

## What kinds are there?

- **Broad shares:** Nifty 50, Sensex, Nifty Next 50, Nifty 500
- **Medium and small companies**
- **Sectors:** banks, IT, health
- **Bonds:** government bonds, bonds of public companies, often with an end date
- **Liquid ETFs:** for money between two purchases
- **Gold and silver**
- **Foreign markets**

For a beginner, the first line is the most useful one by far.

## What does it cost?

1. **Expense ratio:** broad ETFs often take only 0.03% to 0.2% a year. The legal limit for the base cost of ETFs and index funds is 0.90%.
2. **Brokerage:** from ₹0 to ₹20 per order.
3. **Spread:** the small gap between the buying and the selling price.
4. **Demat account:** sometimes a yearly fee, and a small charge when you sell.
5. **Taxes on the trade:** tiny for share ETFs.

The first cost looks great in every advert. For small amounts, however, the others are often larger. ₹20 on an order of ₹1,000 is **2%**, as much as many years of the expense ratio.

```visual
{"type":"bar","title":"What a ₹20 fee means for one order","unit":"percent","x":["₹1,000","₹5,000","₹20,000"],"xLabel":"Size of the order","series":[{"name":"Fee in percent","values":[2,0.4,0.1]}]}
```

## Tax in short

- **Share ETFs** (Indian shares): 20% on gains within 12 months. After that, 12.5% above ₹1.25 lakh of long-term gains a year.
- **Gold, silver and foreign ETFs**, listed on the exchange: your slab rate up to 12 months, then 12.5%, without the free amount.
- **Bond ETFs** bought since April 2023: usually your slab rate, however long you hold them.

Cess of 4% is added. The rules can change with each budget.

## Is an ETF safe?

There are two different questions here:

**Can the fund company run away with my money?** Very unlikely. The shares are held by a custodian, SEBI supervises, and the units are in *your* demat account.

**Can I lose money?** Certainly. If the 50 companies fall by 30%, the ETF falls by 30% too. The wrapping does not protect the fruit.

## Worked example: Sameer's three ideas

Sameer has ₹30,000 and wants to "do something with shares".

**Idea 1:** three single companies that he knows from advertising. If one of them collapses, a third is gone.

**Idea 2:** a Nifty 50 ETF. The price is ₹290, so he gets 103 units for ₹29,870. If one company fails completely, he loses perhaps 1% to 2% of his money, because there are 49 others.

**Idea 3:** a Nifty 50 index *fund* for the same purpose, without a demat account.

He already has a demat account from a public issue. So he chooses number 2 for this single amount, and number 3 for his monthly ₹2,000. Both follow the same index, and that is completely fine.

## Questions people ask

**Do ETFs pay dividends?** Most Indian share ETFs keep the dividends and invest them again. You see them in the price.

**What happens if an ETF is closed?** You receive the value of your units. It is annoying, mainly because of tax, but the money is not lost.

**Can I give ETFs to my children?** Yes, by transferring the units from your demat account to theirs. The later gain is then calculated from your original price.

**What if my broker closes?** The units are in your demat account and not with the broker. You can move them to another one.

**Can I buy an ETF in the evening?** You can enter the order. It will be carried out when the exchange opens. Trading hours are 9:15 a.m. to 3:30 p.m. on working days.

**Do I need several?** One broad ETF is already a complete share investment. More is not automatically better.

**Is a cheap price per unit better?** No. As with the NAV, ₹29 or ₹290 only shows how the cake has been cut.

## Common mistakes

- **Buying very small amounts very often** with a fixed fee.
- **Trading back and forth** just because it is possible every second.
- **Choosing an ETF by its exciting name.**
- **Taking an ETF that hardly anyone trades.**

## Try this today

Look up a Nifty 50 ETF on the NSE website. Find the price, the number of units traded today, and the expense ratio. You do not need to buy anything.

## Key takeaways

- An ETF is a basket that you can buy on the exchange like a share.
- Most follow an index and are very cheap to hold.
- You need a demat account, and small orders can become expensive.
- Market makers keep the price close to the real value, best with large ETFs.
- It spreads your risk, but it does not protect you from falling markets.
$md$
WHERE slug = 'etfs-the-smart-investors-best-friend';

UPDATE lessons SET
  title = 'Investing in the Nifty 50: The Simple Strategy That Is Hard to Beat',
  description = 'What is in the index, how it changes by itself, what the past shows honestly, and where its limits are.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
Suppose somebody said to you, "You may own a piece of the 50 largest companies in India. When one becomes weak, it is replaced by a stronger one automatically. You do nothing. The cost is almost zero."

It sounds like a sales trick. But this has existed for a long time, and it is simply called an index fund on the **Nifty 50**.

## What is the Nifty 50?

It is a list of 50 large, much-traded companies on the National Stock Exchange. Together they make up a large part of the value of the whole Indian market. Banks and finance have the largest share, followed by IT, energy, consumer goods, cars and others.

Two rules make it clever:

**1. Weight by size.** Large companies count more. If company A is worth ten times as much as company B (counting only shares that are freely traded), it has ten times the weight.

**2. Regular checks.** Twice a year the list is reviewed. Companies that have shrunk go out, and companies that have grown come in. Many names of the first list from the 1990s are gone. The index did not mind.

The **Sensex** works in the same way with 30 companies of the BSE. The two move almost alike.

## Why is it hard to beat?

It seems strange that a simple list should beat clever managers. But the calculation is simple:

- All investors together *are* the market. Before costs, they earn the market return on average.
- Active funds cost perhaps 1% to 2% a year. Index funds cost 0.1% to 0.3%.
- So after costs, the average active rupee *must* lag behind the index rupee.

A long-running study, SPIVA, checks this regularly. Over the ten years to June 2026, about **74% of active large company funds** in India earned less than their comparison index. About a quarter did better. But ten years ago, nobody could say *which* quarter.

What does the cost difference mean? ₹5,000 a month for 20 years, 11% before costs:

```visual
{"type":"bar","title":"What costs leave you","unit":"inr","x":["0.2% cost","1.5% cost"],"series":[{"name":"Value after 20 years","values":[3982000,3412000]}],"caption":"₹12 lakh paid in. Assumes 11% a year before costs in both cases."}
```

**₹5.7 lakh** more, only through lower costs.

## What does the past show?

Including dividends, the Nifty 50 has earned roughly **11% to 12.5% a year** over the last 20 years, depending on the exact dates and source. But the path was rough:

- 2008: a loss of more than 50% within the year
- 2009: a gain of more than 75%
- Early 2020: down almost 40% within weeks, and then a fast recovery

Over ten years, the worst period so far brought about 6% a year, and the best more than 20%.

Please read this in the right way. *It is what was, and not what will be.* A sensible plan uses 9% to 10% and is happy if it is more.

## The limits

An honest lesson has to mention these as well:

- **Concentration.** The ten largest companies make up more than half. Banks and finance alone are about a third.
- **Only large companies.** Young, fast-growing ones are missing.
- **Only India.**
- **You always get the average**, never more. And in a crash you get all of it.

You can round it off:

| Building block | What it adds |
|---|---|
| **Nifty Next 50** | The 50 companies after the first 50 |
| **Nifty Midcap 150** | Medium-sized companies, with more swings |
| **Nifty 500** | Nearly the whole market in one product |

Many people are happy for decades with the Nifty 50 alone, or with 80% Nifty 50 and 20% Next 50.

## Core and satellite

If you would like to do something more exciting, limit it:

```visual
{"type":"share","title":"A calm core with small extras","unit":"percent","parts":[{"name":"Core: Nifty 50","value":80},{"name":"Medium companies","value":15},{"name":"Own ideas","value":5}]}
```

If your own ideas fail completely, 95% is still in place.

## Choosing the product

1. **ETF or index fund?** For monthly payments, usually the fund. The next lesson compares them.
2. **Tracking difference:** how far behind the index per year?
3. **Total cost:** below 0.3% for a fund in the direct plan, below 0.1% for large ETFs
4. **Size:** the larger ones are usually more exact.

All follow the same list. After these checks, any good one will do.

## Worked example: Kishore's ten years of doing nothing

Kishore, a bus driver, began to invest ₹2,500 a month in January 2017. He knew nothing about shares and said so openly.

- **2020:** his balance fell by about a third within a few weeks. He was busy with other worries and did not look.
- **2021:** a passenger told him about a "hot" small company. He asked, "Is it in my list?" It was not.
- **2026:** he has paid in ₹3,00,000. At an average of 11% a year, he has about **₹5.3 lakh**.

His brother-in-law, who trades daily, knows a lot more about shares. He has less.

Kishore's strength is that he knows what he does not know.

## Questions people ask

**The index is at its highest level ever. Isn't it too late?** An index that grows over decades often stands at a new high. For somebody who invests for 15 years, the starting day matters little, especially with monthly payments.

**Is one fund enough?** For the share part of a beginner, yes. You also need deposits or bonds for the calm part.

**What if a large company in the index fails?** It loses weight as its price falls, and is then replaced. In the past the index has survived several such cases.

**What does TRI mean?** Total return index. It includes dividends. The number in the news does not. That is why your fund can do better than "the Nifty" on television.

## Common mistakes

- **Finding it too boring** and adding six other funds.
- **Buying five Nifty 50 funds** "to spread the risk". They are all the same.
- **Stopping in the first crash.**
- **Expecting 15%**, because someone showed you a lucky period.

## Try this today

Look up the ten largest companies in the Nifty 50 today. How many of them did you pay money to this month? You could own a small part of that.

## Key takeaways

- The Nifty 50 holds 50 large companies, weighted by size and renewed twice a year.
- Low costs are the main reason why it beats most active funds.
- Past returns of about 11% to 12.5% came with falls of up to half.
- It is concentrated in large companies, and banks above all.
- One index fund, monthly payments and patience are a complete share strategy.
$md$
WHERE slug = 'nifty-50-index-investing-simplest-strategy';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'etfs'),
  'ETF or Index Fund: Two Doors to the Same Room',
  'etf-or-index-fund',
  'Both follow the same index. See which one is cheaper and simpler for your amounts and your habits.',
  $md$
You have decided: the Nifty 50 it shall be. Then the search shows you two things with nearly the same name. "XYZ Nifty 50 **Index Fund**" and "XYZ Nifty 50 **ETF**". Online, people argue about them as if it were a question of faith.

It is not. Both own the same 50 companies. They are two doors to the same room. The question is only which door is more practical for you.

## The differences at a glance

| | Index fund | ETF |
|---|---|---|
| Buy from | Fund company | Exchange, from another investor |
| Price | NAV at the end of the day | Market price at this moment |
| Demat account | No | Yes |
| Automatic SIP | Yes, simple | Only with some brokers |
| Any amount | ₹500 is ₹500 | Only whole units |
| Yearly cost | Often 0.1% to 0.3% (direct) | Often 0.03% to 0.1% |
| Cost per purchase | None | Brokerage, spread |
| Selling | Always at NAV | You need a buyer |

## What the yearly cost hides

At first sight the ETF wins: 0.05% against 0.20%. But let us calculate for a year.

**Case 1: ₹3,000 a month**

- *Index fund:* average value in the first year about ₹18,000 × 0.20% = **₹36**
- *ETF:* ₹18,000 × 0.05% = ₹9. Plus 12 × ₹20 brokerage = ₹240. Plus the spread of 0.05%: ₹18. Total **₹267**

**Case 2: ₹10,00,000 invested, no new purchases**

- *Index fund:* **₹2,000** a year
- *ETF:* **₹500** a year

```visual
{"type":"bar","title":"Cost in one year","unit":"inr","x":["₹3,000 a month","₹10 lakh held"],"series":[{"name":"Index fund, 0.20%","values":[36,2000]},{"name":"ETF, 0.05%","values":[267,500]}],"caption":"Assumes ₹20 brokerage per order for the ETF. Without brokerage, its cost in the first case is about ₹27."}
```

So: **many small payments → fund. One large amount for many years → ETF.** With a broker that charges nothing for deliveries, the ETF catches up in the first case too.

## Price: end of day or this second?

With an ETF you can buy at 11:42 at exactly the price that you see. Is this an advantage?

For somebody who invests for 15 years, hardly. It may even be a *disadvantage*. If you can trade at any second, you will be tempted to. "I'll wait until this afternoon, maybe it gets cheaper." An index fund takes away this game.

There is also the **premium**. An ETF can cost a little more, or less, than its contents. With large ETFs, it is often a few hundredths of a percent. In hectic markets it can be 1% or more. With a fund, you always get exactly the NAV.

## Selling in a storm

An index fund must take back your units at the day's NAV. An ETF needs someone who buys. For large ETFs that is no problem on normal days. In a panic, the price can fall below the real value for a while. If you do not *have* to sell just then, it does not affect you.

## Which one suits me?

```visual
{"type":"flow","title":"Three questions","steps":[{"title":"Do I have a demat account?","text":"No: index fund"},{"title":"Do I invest monthly?","text":"Yes, below about ₹10,000 to ₹20,000: index fund"},{"title":"Does trading tempt me?","text":"Yes: index fund"},{"title":"Three times no trouble?","text":"A large ETF is cheap and good"}]}
```

For most beginners, all roads lead to the **index fund**. This changes later, when the sums are larger.

## Worked example: Lata and Mohsin

**Lata**, a nurse, saves ₹4,000 a month. She wants to think about it as little as possible. She chooses an index fund with an automatic payment on the 2nd. In five years she has done exactly nothing.

**Mohsin**, a shop owner, has irregular income. After festivals he sometimes has ₹80,000 left, and then nothing for months. He has a demat account with a broker who charges ₹15 per order. He buys an ETF two or three times a year with a limit order. ₹15 on ₹80,000 is 0.02%.

Each of them once tried the other way. Lata forgot the ETF purchase in four of twelve months. Mohsin's bank returned three automatic payments, and he paid fees. The best product is the one that fits your life.

## Tax: almost no difference

Share index funds and share ETFs are taxed alike: 20% for up to 12 months, then 12.5% above ₹1.25 lakh of gains a year.

With *gold* there is a difference. A listed gold ETF becomes long-term after 12 months. A gold *fund* (fund of funds) needs 24 months.

## What about a "fund of funds"?

Some funds buy only an ETF, for example a gold ETF, and offer it with an SIP and without a demat account. This is convenient. But you pay twice: the ETF's cost and the fund's own. Add both.

## Changing from one to the other

You cannot simply convert a fund into an ETF. You would have to sell and buy again, with tax on the gain. So leave the old units where they are, and send only new money through the other door. Two products on the same index are not a problem at all.

## Questions people ask

**Which one follows the index better?** Look at the *tracking difference* of the last years. Good ETFs lag by about 0.05 to 0.1 points, and good index funds by about 0.2 to 0.3.

**Which one is safer?** Both are mutual funds under SEBI, with a custodian. No difference.

**Does one of them pay out dividends?** Most index funds in the growth option and most ETFs on Indian shares keep dividends and invest them again. In both cases you see them in the price.

**Can I set up an SIP in an ETF?** Some brokers buy automatically on a fixed day. Check the fee per order and what happens to money that is not enough for a whole unit.

**My app recommends only ETFs. Why?** Brokers earn money when you trade on the exchange. That does not make the ETF bad, but you should know it.

## Common mistakes

- **Comparing only the expense ratio.**
- **Buying ETFs in tiny amounts** and with a fixed fee.
- **Selling a good index fund** and paying tax to save 0.1%.
- **Waiting for months** because you cannot decide.

## Try this today

Write down how much you want to invest per month and what your broker charges per order. Divide the second by the first. If the result is above 0.3%, take the fund.

## Key takeaways

- An index fund and an ETF on the same index own the same companies.
- Small monthly amounts are usually cheaper and easier in an index fund.
- Large amounts held for a long time are often cheaper in an ETF.
- ETFs have a spread and a premium, and need a demat account.
- The better product is the one you will use without effort.
$md$,
  'BEGINNER', 6, 3, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'etfs'),
  'Buying Your First ETF, Step by Step',
  'how-to-buy-an-etf-step-by-step',
  'From choosing the right ticker to the limit order and the first check of your account, without expensive beginner''s mistakes.',
  $md$
You have a demat account and money in it. In front of you is a screen with flashing numbers, two columns in green and red, and a button marked BUY. Your heart beats a little faster. Quite normal. We will go through it slowly, once.

## Before you open the app

Decide three things on paper:

1. **What?** For example, a broad Nifty 50 ETF
2. **How much?** ₹15,000
3. **For how long?** At least seven years

Anyone who decides in front of flashing numbers usually buys too much, too fast, or the wrong thing.

## Step 1: Find the right ETF

There are more than ten ETFs on the Nifty 50 alone. Each has a short code, called the **ticker**. Compare:

| Check | Good sign |
|---|---|
| Follows which index? | Exactly the one you want |
| Expense ratio | Low for its type |
| Size (AUM) | Several hundred crore or more |
| Units traded per day | Many thousands, every day |
| Tracking difference | Small and steady |

Be careful with similar names. "Nifty 50", "Nifty 50 Equal Weight" and "Nifty Next 50" are three different things.

## Step 2: Read the order book

You see something like this:

| Buyers (bid) | Units | Sellers (ask) | Units |
|---|---|---|---|
| ₹289.95 | 4,200 | ₹290.05 | 3,100 |
| ₹289.90 | 6,000 | ₹290.10 | 5,500 |

- If you want to buy at once, you pay the lowest **ask**: ₹290.05.
- If you want to sell at once, you get the highest **bid**: ₹289.95.
- The gap of ₹0.10 is the **spread**, here 0.03%. Excellent.

If the gap is ₹4, or if there are only 20 units on offer, stop. Choose another ETF.

## Step 3: Compare with the real value

The **iNAV** shows what the basket is worth right now. You find it on the website of the fund company or the exchange. If the iNAV is ₹289.98 and the price ₹290.05, everything is fine. If the price is ₹298, you would pay 2.8% too much.

## Step 4: Choose the order type

**Market order:** "Buy now, at any price." Quick, but the price can jump, especially in thinly traded ETFs.

**Limit order:** "Buy at ₹290.10 or less." You keep control. If nobody sells at this price, nothing happens.

For ETFs, use a **limit order**. Always. Set the limit at the ask price or slightly above it.

There is also a choice between *delivery* (sometimes "CNC") and *intraday* ("MIS"). Choose **delivery**. Intraday means that everything is sold again on the same day.

## Step 5: Calculate the number

₹15,000 ÷ ₹290.05 = 51.7. Only whole units are possible: **51 units** = ₹14,792.55. The rest stays in your account.

## Step 6: Choose a good time

- **Not in the first 15 minutes** after 9:15. Prices jump around.
- **Not in the last minutes** before 3:30.
- **Not** when shocking news is just coming in.
- For ETFs on foreign markets: the prices abroad are often from yesterday. Take special care.

Late morning to early afternoon is usually calm.

```visual
{"type":"flow","title":"The order in six steps","steps":[{"title":"Ticker","text":"The right index, much traded"},{"title":"Order book","text":"Small gap?"},{"title":"iNAV","text":"Price close to the value?"},{"title":"Limit order","text":"Delivery, not intraday"},{"title":"Check and confirm","text":"Number, price, total"},{"title":"Next day","text":"Units in the demat account?"}]}
```

## Step 7: After the purchase

- The order status changes to **executed**, sometimes in parts.
- By evening you receive a **contract note** by email. It lists price, brokerage and taxes. Keep it.
- The next working day, the units are in your **demat account** (this is called T+1).
- Then do the hardest thing: **close the app.**

## What did it cost?

For Sana's purchase of 51 units at ₹290.05:

| Item | Amount |
|---|---|
| Value | ₹14,792.55 |
| Brokerage | ₹0 to ₹20 |
| Exchange fees, stamp duty, GST | about ₹3 to ₹7 |
| **Total cost** | **about 0.02% to 0.2%** |

When she sells one day, a small demat charge of about ₹15 to ₹25 is added, and tax on the gain.

## Worked example: Two buyers, one minute

It is 9:16 a.m., and Rakesh and Sana want to buy the same small, little-traded ETF. The iNAV is ₹100.

**Rakesh** presses "market order" for 500 units. Only 60 units are on offer at ₹100.40. The next sellers want ₹102, ₹104 and ₹107. His average price is **₹103.60**. In the afternoon the ETF stands at ₹100.10. He has lost ₹1,750 without the market having moved.

**Sana** places a limit order at ₹100.50. She gets 60 units, and at 11 a.m. the rest. Average **₹100.45**.

She was not lucky. She simply said what she was willing to pay.

## Price limits

Exchanges stop trading in an ETF beyond certain daily limits. Since September 2026 these limits have been tighter and move in steps: for share ETFs 10% at first and then up to 20%, and for gold and silver 6% at first. If you see a message like "price outside the permitted range", this is the reason.

## Questions people ask

**My limit order was not carried out. What now?** Look at the current price. If it has moved only a little, change the limit. If it has moved a lot, you may wait, but for a goal in ten years, ₹2 per unit hardly matters.

**How long does it take to get my money after selling?** The money is usually available one working day after the sale. From the broker's account you can then send it to your bank.

**Can I give an order for several days?** Usually an order ends at 3:30 p.m. Some brokers offer orders that stay valid longer (GTT).

**Should I set a stop-loss?** For a long-term ETF, normally not. It would sell automatically in the middle of a fall.

**Can I buy with borrowed money?** Some apps offer it. Do not do it. Falls then hit you several times over, and you may be forced to sell.

## Common mistakes

- **Market orders** in small ETFs.
- **"Intraday" instead of "delivery".**
- **A typing error in the number:** 510 instead of 51. Read it twice.
- **Buying at 9:15** because of the morning news.

## Try this today

Open the order page of a large Nifty 50 ETF, without buying. Find bid, ask and volume, and calculate the spread in percent.

## Key takeaways

- Decide what, how much and for how long before you open the app.
- Look at volume, spread and iNAV.
- Use limit orders and "delivery".
- Avoid the first and last minutes of the day.
- Check the contract note and the demat account, and then leave it alone.
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'Tracking, Spread and iNAV: How to Tell a Good ETF From a Poor One',
  description = 'Three hidden costs that no advert mentions, how to measure them, and a scorecard for comparing two ETFs.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
Two ETFs follow the same index. Both show an expense ratio of 0.05%. After five years, one investor has 3% less than the other. How can that be?

Because the expense ratio is only the price on the label. This lesson is about three things that are *not* on it.

## 1. Tracking difference: how much is missing?

> Tracking difference = return of the index (TRI) − return of the ETF

If the index earned 12.00% and the ETF 11.92%, 0.08 points are missing. This number contains *everything*: costs, taxes within the fund, cash that lay idle, and mistakes when shares were swapped. That is why it is more honest than the expense ratio.

**Good:** close to the expense ratio, and similar every year.
**Bad:** several times larger than the expense ratio.

What does it cost? ₹10,00,000 for 15 years, index 11%:

| Missing per year | Value |
|---|---|
| 0.05 points | ₹47.5 lakh |
| 0.20 points | ₹46.6 lakh |
| 0.60 points | ₹44.1 lakh |

## 2. Tracking error: how *steadily* does it follow?

The name sounds similar, but it is something else. The **tracking error** measures how much the daily gap *varies*. It is a standard deviation.

A picture: a dog on a lead.
- *Tracking difference* is how far behind you the dog is at the end of the walk.
- *Tracking error* is how much it ran around on the way.

For large share ETFs it should be very small. SEBI has set an upper limit of 2% for most of them, but good ones are far below 0.1%.

For long-term investors, the **difference** is more important. The error is a warning sign that something is not running cleanly.

## 3. Premium and discount: what do you pay today?

An ETF has *two* prices:

- the **iNAV**: what the basket is worth right now (recalculated all the time during trading)
- the **market price**: what buyers and sellers agree on

$$\text{Premium} = \frac{\text{Price} - \text{iNAV}}{\text{iNAV}} \times 100$$

**Example:** iNAV ₹120, price ₹126 → premium of **5%**.

Where do large premiums occur?
- **Foreign ETFs.** Funds in India may invest only limited sums abroad. If the limit is full, no new units can be created. But the demand is still there, so the price climbs. In 2026 there were premiums of around 20% on single products.
- **Gold and silver** on hectic days
- **Small ETFs** with few traders

And why is it dangerous? Because the premium can disappear overnight.

**Example:** you buy at a premium of 15%, i.e. at ₹115 for ₹100 of value. In the following year the index rises by 10%, and the premium falls to zero. Your units are worth ₹110. The market gained 10%, and you **lost 4.3%**.

```visual
{"type":"bar","title":"The index rose by 10%, and you still lost","unit":"inr","x":["Price you paid","Value a year later"],"series":[{"name":"Per unit","values":[115,110]}],"caption":"Bought at a premium of 15%, which then disappeared."}
```

## 4. Spread and depth: what does the door cost?

The **spread** is the gap between buying and selling price. You pay half of it on the way in and half on the way out.

**Depth** means how many units are waiting at each price. A spread of ₹0.05 does not help you if only ten units are available there.

| | Large ETF | Small ETF |
|---|---|---|
| Traded per day | ₹80 crore | ₹3 lakh |
| Spread | 0.02% | 0.9% |
| ₹1 lakh in and out | ₹20 | ₹900 |

₹900 are many years of expense ratio.

## The scorecard

```visual
{"type":"flow","title":"Compare two ETFs in this order","steps":[{"title":"Same index?","text":"Otherwise the comparison is pointless"},{"title":"Tracking difference","text":"Over 1, 3 and 5 years"},{"title":"Traded value","text":"Per day, over a month"},{"title":"Spread","text":"At a calm time of day"},{"title":"Premium","text":"Now, and on bad days"}]}
```

## Worked example: Nandini compares

Nandini wants to invest ₹2,00,000 for ten years.

| | ETF A | ETF B |
|---|---|---|
| Expense ratio | **0.04%** | 0.07% |
| Tracking difference, 5 years | 0.21 | **0.09** |
| Traded per day | ₹40 lakh | **₹55 crore** |
| Spread | 0.35% | **0.02%** |
| Premium today | +0.6% | **+0.03%** |

A has the lower label price. Let us count:

- *Entry:* A costs half the spread plus the premium: 0.175% + 0.6% = 0.78%, or **₹1,550**. B: 0.04%, or **₹80**.
- *Per year:* A is missing 0.21% (₹420), B 0.09% (₹180).

Over ten years, B saves her several thousand rupees, although its label is more expensive. She takes B, with a limit order at 11:30 a.m.

## Where to find the numbers

- **Tracking difference and error:** website of the fund company and AMFI. They must be published.
- **iNAV:** website of the fund company and NSE
- **Traded value and order book:** in your broker's app or on NSE

If you cannot find a number after five minutes, treat that as an answer too.

## Questions people ask

**A small discount: is that a bargain?** Slightly. If you buy at −0.2%, you save a little. But if you sell at a discount, you lose it again.

**My ETF shows a large premium. Should I sell?** If you no longer need the ETF, a high premium is a good moment, because you receive more than it is worth. Check the tax first. If you want to keep it for ten years, you can also simply wait.

**How often should I check these numbers?** Before each larger purchase, and once a year for what you own. Checking them every day brings nothing.

**Is a new ETF worse?** Not necessarily, but it has no history of following its index. Wait until it has at least a year of figures, or take an older one on the same index.

**Why is the iNAV of a foreign ETF often "wrong"?** Because the foreign exchange is closed while ours is open. The iNAV uses yesterday's prices, while the market price already guesses tomorrow's. A small premium can then be normal. 15% is not.

**Does all this apply to index funds?** The tracking difference does. Spread and premium do not, because you always buy at NAV.

**Can an ETF do better than its index?** For a short time, yes, for example by lending shares or by chance. Do not count on it.

## Common mistakes

- **Choosing only by the expense ratio.**
- **Confusing difference and error.**
- **Buying foreign ETFs without looking at the iNAV.**
- **Looking at volume on one single day.**

## Try this today

Choose any ETF. Find the expense ratio and the one-year tracking difference. Is the second number much larger? Then ask yourself why.

## Key takeaways

- The tracking difference shows what you really lose each year.
- The tracking error shows how steadily the ETF follows.
- A premium is money that you pay for nothing, and it can disappear.
- Much trading and a small spread make entry and exit cheap.
- Compare all of these and not only the price on the label.
$md$
WHERE slug = 'tracking-error-liquidity-and-inav-in-etfs';

UPDATE lessons SET
  title = 'Gold as an Investment: Jewellery, Coins, ETFs and Gold Bonds',
  description = 'Compare the ways to own gold, know what changed for Sovereign Gold Bonds, and decide how much gold makes sense.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
In many Indian families, gold is more than metal. It is a grandmother's bangle, a wedding, an emergency reserve. No table of returns can measure that, and it does not have to.

But if you buy gold *as an investment*, you may ask the same questions as with everything else: What does it cost? What does it bring? How do I get out?

## What gold can and cannot do

**It can**
- keep its value over long periods
- rise when shares or the rupee fall (often, not always)
- be sold almost anywhere

**It cannot**
- earn anything. A company makes profit, and a bond pays interest. A gold bar just lies there.
- rise all the time. From 2012 to 2018 the price in India hardly moved for years.

Its strength is that it often behaves *differently* from shares. That makes a mix calmer. A share of **5% to 10%** is enough for that.

## Four ways to own gold

| | Jewellery | Coins and bars | Gold ETF | Sovereign Gold Bond |
|---|---|---|---|---|
| Extra cost when buying | Making charge 8% to 25%, plus GST | 2% to 6%, plus GST | Brokerage | Brokerage |
| Purity | Hallmark needed | Hallmark needed | Guaranteed | Not relevant |
| Storage | Locker, theft | Locker, theft | Demat | Demat or RBI records |
| Income | None | None | None | 2.5% a year |
| Selling | Often with a deduction | Often with a deduction | In seconds | Often little trade |
| Yearly cost | Locker | Locker | about 0.3% to 0.8% | None |

### The jewellery calculation

You buy a chain with gold worth ₹1,00,000. Making charge 12%, GST 3%: you pay **₹1,15,360**. If you sell it the next day, the shop gives you perhaps ₹97,000 for the metal.

You are down **16%** before the gold price has moved at all. For jewellery that you wear with joy, that is fine. As an investment, it is a poor start.

```visual
{"type":"bar","title":"₹1 lakh of gold as jewellery","unit":"inr","x":["You pay","Shop pays back"],"series":[{"name":"Amount","values":[115360,97000]}],"caption":"Example with a making charge of 12%, 3% GST and a deduction of 3% on sale."}
```

## Gold ETFs

A gold ETF buys real gold bars of high purity and stores them. One unit often stands for 0.01 gram, so you can begin with less than a few hundred rupees.

- You need a demat account.
- Since April 2026 the funds value their gold at **Indian** market prices, and no longer at converted London prices. That makes the NAV easier to compare.
- Check the premium to the iNAV on hectic days.

**Without a demat account** there are gold *funds* (funds of funds) with an SIP. They cost a little more.

## Sovereign Gold Bonds: what is left?

SGBs were government bonds whose value followed the gold price, with 2.5% interest a year on top. For a long time they were the best form of gold investment. That has changed:

1. **There are no new ones.** The last issue was in February 2024.
2. You can buy **old ones** from other investors on the exchange.
3. **Tax since April 2026:** only somebody who bought the bond *when it was issued* and holds it to maturity gets the gain free of tax. If you buy it on the exchange, you pay tax on the gain, also at maturity.
4. Many old series are hardly traded. The price can be above or below the gold value.

**Do you own SGBs from the first issue?** Then they are a small treasure: interest, no costs, and a tax-free gain at the end. Usually it makes sense to keep them until maturity.

**Would you like to buy some now?** Then compare exactly: price against gold value, remaining years, tax. In most cases a gold ETF is simpler.

## Tax

| | Short-term | Long-term |
|---|---|---|
| Gold ETF (listed) | 12 months or less: slab rate | More than 12 months: **12.5%** |
| Jewellery, coins, digital gold, gold fund of funds | 24 months or less: slab rate | More than 24 months: **12.5%** |
| SGB interest | Slab rate each year | |

The free amount of ₹1.25 lakh for shares does **not** apply to gold.

## And "digital gold" in payment apps?

You can buy gold for ₹10 with a tap. That is convenient. But it is **not regulated** by SEBI or RBI, GST of 3% is due when you buy, and the gap between the buying and selling price is often another few percent. For more than a trial, choose a gold ETF.

## Worked example: Padma's savings for a wedding

Padma wants to give her niece gold at her wedding in eight years, about 40 grams. She thinks of buying a chain now, "before it gets more expensive".

- **Jewellery now:** a high making charge, a locker for eight years, and perhaps a design that nobody likes in 2034.
- **A gold ETF, a little each month:** the value follows the gold price. In eight years she sells, pays 12.5% tax on the gain, and her niece chooses the design *herself*.

She buys ETF units for ₹6,000 every two months. If gold becomes more expensive, her units do too. That is what matters: she is protected against the price she fears.

For her own retirement she keeps only 7% in gold. The rest has to earn something.

## Why not more gold?

After years of strong prices, everybody wants gold. Remember two things. First, past winners often take a break. Second, gold does not pay you anything while you wait. Somebody with 50% in gold is betting on one single price.

## Questions people ask

**Is gold a protection against inflation?** Over decades, roughly. Over five years, you cannot rely on it.

**Can I get real gold for my ETF units?** Practically not with small amounts. You sell and get money.

**Is a gold ETF safe?** The gold lies with a custodian and is checked. Your risk is the price.

**Should I sell my family's jewellery?** That is not only a question of money. Pieces that nobody wears and nobody loves could serve you better in another form.

## Common mistakes

- **Counting jewellery as an investment** and forgetting the making charge.
- **Buying after a big rise** out of fear of missing out.
- **Buying SGBs on the exchange** because of the old tax advantage.
- **Gold without a hallmark.** Look for the BIS mark and the six-digit HUID number.

## Try this today

Estimate the value of the gold in your household, without pieces that you would never sell. What share of your total wealth is it? Many are surprised.

## Key takeaways

- Gold keeps value and calms a mix, but it earns nothing.
- 5% to 10% is enough for most people.
- Jewellery costs you 10% to 25% before you even begin.
- Gold ETFs are the simplest way to invest today.
- There are no new Sovereign Gold Bonds, and the tax advantage belongs only to the first buyers.
$md$
WHERE slug = 'gold-etfs-sovereign-gold-bonds';

UPDATE lessons SET
  title = 'Sector and Theme ETFs: Exciting, Expensive Lessons',
  description = 'Why hot sectors usually look best just before they cool down, and how to limit the damage if you still want to try.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
Defence. Electric cars. Artificial intelligence. Pharma. Every year has its story, and every story has an ETF. "The future belongs to X" is often even true. And still, many people who bought X lost money.

How can you be right about the future and wrong about the investment? That is the heart of this lesson.

## What are these ETFs?

- **Sector ETFs** hold only one branch: banks, IT, health, energy, consumer goods.
- **Theme ETFs** follow an idea across branches: infrastructure, public companies, electric mobility, tourism, "digital India".

Both have only a small number of companies, which all depend on the same things.

| | Nifty 50 ETF | Sector ETF |
|---|---|---|
| Companies | 50 | Often 10 to 20 |
| Largest three | About a quarter | Often half or more |
| Depends on | The whole economy | One branch |
| Fall in a bad phase | About 40% to 55% | 50% to 75% possible |
| Expense ratio | Often below 0.1% | Often 0.2% to 0.5% |

## A good story is not a good price

Everybody knows that people will need medicines. So this has long been included in the price of the shares. To earn *more* than the market, it is not enough that a branch grows. It has to grow **more than everybody already expects**.

**Example:** a branch grows by 15% a year. Investors were expecting 25%. The profits rise, and the shares fall.

In the year 2000, people said, "The internet will change everything." They were right. Many internet shares nevertheless lost 80% or more, and some needed 15 years to recover.

## The usual cycle

```visual
{"type":"flow","title":"How most people meet a hot sector","steps":[{"title":"Quiet","text":"Nobody is interested. Prices are low."},{"title":"Rise","text":"First profits, first articles"},{"title":"Everywhere","text":"New ETFs, videos, neighbours"},{"title":"Late buyers","text":"\"Up 80% last year!\""},{"title":"Cooling","text":"Growth is only good, not fantastic"}]}
```

Look at step 3. Fund companies launch new theme products *when people ask for them*. And people ask after prices have risen. So the launch of many ETFs on one theme is more of a late sign than an early one.

A calculation: a sector rises from 100 to 180 and then falls by 45% to 99.

- Someone who was there from the beginning: **−1%**
- Someone who bought at 180, after all the articles: **−45%**
- The adverts said: "+80%".

```visual
{"type":"line","title":"One sector, two buyers","unit":"number","x":["Year 0","Year 1","Year 2","Year 3","Year 4"],"series":[{"name":"Sector","values":[100,130,180,135,99]}],"caption":"An invented example. The early buyer is back at the start. The late buyer lost 45%."}
```

## Four risks

1. **Concentration.** One new law, and all 15 companies fall on the same day.
2. **Cycles.** Banks, metals and property swing with the economy, often over many years.
3. **Timing twice.** You must know when to go in *and* when to get out.
4. **Overlap.** A bank ETF next to a Nifty 50 ETF means that you own banks twice. They already make up about a third of the index.

## Is there any reasonable use?

A few:

- **You know a branch from the inside** and are honest about what you do not know.
- **You want to learn**, with money whose loss does not hurt.
- **You use a fixed rule** and not a feeling.

But not for: retirement, children's education, or "I have to catch up".

If you work in IT, an IT ETF is an especially bad idea. In a crisis, you could lose your job and your savings at the same time.

## Rules for people who still want to

1. **At most 10%** of your share money in all sector bets *together*, and at most 5% in one.
2. **Write down** why you buy and what would prove you wrong.
3. **Set an exit** in advance: a date, a target or a loss limit.
4. **Never add more** because it is rising.
5. **After three years**, compare honestly with your Nifty 50 ETF.

Rule 5 cures most people.

## Worked example: Arjun and the defence story

In 2024, Arjun reads that defence orders will double. He has ₹5,00,000 and wants to put everything into a theme ETF. His sister asks him to try 20%.

- ₹4,00,000 stays in the Nifty 50.
- ₹1,00,000 goes into the theme.

Suppose that the theme then loses 45%, while the Nifty 50 gains 8%.

| | All in the theme | 80 / 20 | All in the Nifty 50 |
|---|---|---|---|
| Value afterwards | ₹2,75,000 | ₹4,87,000 | ₹5,40,000 |

With 20% the mistake cost him ₹53,000 compared with the simple way. With 100% it would have been ₹2,65,000. The orders, by the way, *did* double. It had just been in the price already.

(It could also have gone the other way. Then the theme would have doubled, and Arjun would have told everybody. We rarely hear from those with the 45% loss.)

```visual
{"type":"bar","title":"Arjun's ₹5 lakh after the bad phase","unit":"inr","x":["All theme","80 / 20","All Nifty 50"],"series":[{"name":"Value","values":[275000,487000,540000]}],"caption":"Example: theme −45%, Nifty 50 +8%."}
```

## Theme ETFs and the small print

Look inside before you buy. An "electric mobility" ETF can contain normal car makers, metal producers and chemical companies. A theme is a *name*. The index rules decide what is in it. Two ETFs with the same theme can own quite different companies.

## Questions people ask

**Aren't sectors a good way of spreading risk?** Only if you own many different ones, and then you are nearly back at the broad index, just at a higher cost.

**Are banks safe because they are always needed?** Banks are always needed, but not every bank, and not at every price. In crises, bank shares often fall more than others.

**What is the difference from a sector fund?** Only the wrapping. A sector fund is bought at NAV, often with a manager and higher costs. The risk is the same.

**What is sector rotation?** The attempt to always be in the right sector at the right time. It sounds logical, and even professionals rarely manage it over many years.

**A sector is down 60%. Is it cheap now?** Perhaps. It can fall by another 60%. "Has fallen a lot" is not a reason on its own.

## Common mistakes

- **Buying after the best year.**
- **Confusing a good company with a good investment.**
- **Betting on the branch in which you work.**
- **Three theme ETFs** that own the same five companies.

## Try this today

Think of the "hot" theme of three years ago. Look up how its index has done since then, compared with the Nifty 50.

## Key takeaways

- A sector ETF spreads money across companies but not across risks.
- What everybody knows is already in the price.
- New theme products often appear near the peak.
- If you want to try it, use at most 10% of your share money, with written rules.
- You do not need sector ETFs for a good portfolio.
$md$
WHERE slug = 'sectoral-thematic-etfs-high-risk-high-reward';

UPDATE lessons SET
  title = 'Going Further: International, Factor and Silver ETFs',
  description = 'What investing abroad adds, how factor ETFs choose their shares, and which costs and traps wait beyond the simple index.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
You already have a broad index and a calm part. Now you ask: "Should I invest abroad? And what are Momentum, Quality and Low Volatility?" Good questions. This lesson describes three additions, including their dark sides. None of them is a *must*.

## 1. International ETFs

India makes up only a few percent of the value of all share markets in the world. If you own only Indian shares, your job, your home, your currency and your savings all depend on one country.

**What investing abroad adds**

- **Other companies.** Large makers of chips, medicines and software are hardly found on Indian exchanges.
- **Another rhythm.** Markets do not always fall together, although they often do in a world crisis.
- **Another currency.** Over long periods the rupee has often lost value against the US dollar, on average by about 3% to 4% a year.

How currency works: a US index rises by 8%, and the dollar by 3%. Your return in rupees: 1.08 × 1.03 = **11.2%**. If the dollar falls by 5%, only 1.08 × 0.95 = **2.6%** is left.

This is valuable if you will have costs abroad, for example a child's studies.

### The three ways

| Way | Advantage | Disadvantage |
|---|---|---|
| **ETF on NSE/BSE** | Simple, in rupees | Can cost far more than its value |
| **Indian fund with foreign shares** | SIP, always at NAV | Can close to new money |
| **Directly abroad (LRS)** | Large choice | TCS above ₹10 lakh a year, currency costs, extra tax forms, possible foreign estate tax |

India limits how much all mutual funds together may invest abroad: 7 billion dollars, plus 1 billion for ETFs. When the limit is reached, funds stop accepting money, and ETFs become scarce. In 2026, some foreign ETFs traded for around **20% more** than their contents. So **always check the iNAV** first. If the premium is above 2% to 3%, wait or choose another way.

**How much?** Many people who do it choose 10% to 20% of their share money.

## 2. Factor ETFs ("smart beta")

A normal index weights companies by size. A **factor ETF** chooses by a fixed rule:

| Factor | Chooses companies that … | Weak when … |
|---|---|---|
| **Momentum** | have risen strongly in the past months | the market turns suddenly |
| **Quality** | have high profits and little debt | cheap, weak companies recover |
| **Value** | are cheap compared with profit or assets | growth is in fashion, often for years |
| **Low volatility** | swing less | the market rises quickly |
| **Equal weight** | gives every company the same weight | the giants lead |

The idea stands between an index fund and an active fund: rules instead of feelings, but a deliberate difference from the market.

Studies found that some of these factors did better than the market over *decades*. But:

1. **They have long dry spells.** Value lagged for about ten years in many countries. Would you hold on for ten years?
2. **Backtests flatter.** The brochure shows how the rule *would have done*. Out of a hundred rules, the best one is always published.
3. **More trading, more cost.** Momentum changes its shares often.
4. **What everybody knows** often works less well later.

```visual
{"type":"line","title":"A factor can lag for years","unit":"number","x":["0","2","4","6","8","10"],"xLabel":"Years","series":[{"name":"Broad index","values":[100,124,152,189,231,285]},{"name":"Factor","values":[100,118,136,165,230,301]}],"caption":"An invented example. The factor wins in the end, after about eight years of being behind. Most people have sold by then."}
```

If you want to use a factor, treat it as a part that you hold for ten years or more, and not as a replacement for the core.

## 3. Silver ETFs

Silver is partly a precious metal and partly an industrial metal, for solar cells and electronics. It swings about twice as much as gold. Since April 2026, silver ETFs have also been valued at Indian prices. As with gold, there is no income.

If you already own gold, silver adds little calm and a lot of movement. If you want it, keep it to a few percent, *inside* the 5% to 10% for precious metals.

## Tax

- **Indian factor ETFs** are share funds: 20%, or 12.5% after 12 months above ₹1.25 lakh.
- **Foreign, gold and silver ETFs** listed in India: your slab rate up to 12 months, then 12.5%, without the free amount.
- **Foreign funds that are not listed:** 24 months instead of 12.
- **Shares held directly abroad** must be listed in the tax return, even without a sale.

## Worked example: Leena extends her portfolio

Leena, 37, has ₹12,00,000 in shares, all in a Nifty 50 fund. She would like to add three things and asks what each one is *for*.

| Idea | Purpose | Decision |
|---|---|---|
| US index | Her son may study abroad in 11 years | **Yes, 15%** |
| Momentum | "It earned 24% a year in the backtest" | **Small, 5%**, with a rule: hold for ten years |
| Silver | "Everybody is talking about it" | **No** |

On Monday, the US ETF costs ₹188, and the iNAV is ₹162. That is a premium of **16%**. She does not buy. Instead, she finds an Indian fund with the same index that is accepting SIPs at present, and starts with ₹10,000 a month at NAV.

If she had bought for ₹1,80,000 on Monday, she would have paid about ₹25,000 too much.

```visual
{"type":"share","title":"Leena's target for her share money","unit":"percent","parts":[{"name":"India, broad","value":80},{"name":"International","value":15},{"name":"Momentum","value":5}]}
```

## Do I need all this?

Ask yourself in this order:

```visual
{"type":"flow","title":"Before you add something","steps":[{"title":"Is the core in place?","text":"Broad index, calm part, buffer"},{"title":"What is it for?","text":"One sentence, not \"more return\""},{"title":"Is it large enough to matter?","text":"Less than 5% changes nothing"},{"title":"Will I hold on?","text":"Even after five weak years?"}]}
```

If one answer is no, leave it. A simple portfolio of two or three parts is not a beginner's version. Many professionals have exactly that at home.

## Questions people ask

**US or world?** A world index is more widely spread, but the US makes up well over half of it anyway. The Nasdaq 100 is a technology bet and not a spread.

**Should I hedge the currency?** For a goal in rupees, it reduces swings and costs money. Most private investors leave it.

**Which factor is the best?** The one of the past five years is known. The one of the next five is not. If you cannot decide, stay with the broad index.

**Can I combine several factors?** There are multi-factor ETFs. The more you mix, the closer you get to the normal index, only more expensive.

## Common mistakes

- **Buying foreign ETFs at a high premium.**
- **Believing backtests.**
- **Selling a factor after two weak years.**
- **Collecting eight additions at 3% each.**

## Try this today

Look up a foreign ETF on NSE. Compare the price with the iNAV. How high is the premium today?

## Key takeaways

- Foreign shares spread your money over countries and currencies, and 10% to 20% is common.
- Because of overseas limits, foreign ETFs in India can be far too expensive, so check the iNAV.
- Factor ETFs follow rules and can lag behind for many years.
- Silver swings about twice as much as gold and brings no income.
- Add something only if you can say in one sentence what it is for.
$md$
WHERE slug = 'gold-etfs-international-etfs-and-smart-beta';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'etfs'),
  'Building a Simple Portfolio With Two to Four ETFs',
  'build-a-simple-etf-portfolio',
  'Ready-made patterns for careful, balanced and bold investors, with buying order, yearly care and honest expectations.',
  $md$
You now know the pieces: broad index, bonds, gold, foreign markets. What is missing is the recipe. Many people believe that a good portfolio must be complicated. The opposite is true. Two or three pieces, well chosen and held for years, beat most collections.

Everything in this lesson works just as well with **index funds** instead of ETFs.

## Three patterns

| Part | Careful | Balanced | Bold |
|---|---|---|---|
| Indian shares, broad | 25% | 45% | 65% |
| Foreign shares | 0% to 5% | 10% | 15% |
| Bonds and deposits | 65% | 37% | 12% |
| Gold | 5% to 10% | 8% | 8% |
| **For goals in** | 4 to 7 years | 8 to 12 years | 13 years or more |

Count EPF and PPF as "bonds". Many employees do not need a bond ETF at all.

## What to expect

Suppose there is a very bad year: Indian shares −45%, foreign shares −30%, bonds +6%, gold +10%.

| | ₹10,00,000 becomes |
|---|---|
| Careful (25 / 0 / 65 / 10) | ₹9,36,500 |
| Balanced | ₹7,97,700 |
| Bold | ₹6,77,700 |

```visual
{"type":"bar","title":"₹10 lakh after a very bad year","unit":"inr","x":["Careful","Balanced","Bold"],"series":[{"name":"What is left","values":[936500,797700,677700]}],"caption":"Shares in India −45%, foreign −30%, bonds +6%, gold +10%."}
```

Choose the pattern by asking, "Which of these numbers could I look at without selling?"

## The smallest version

**Two pieces:** one Nifty 50 (or Nifty 500) ETF, plus deposits, PPF or a bond ETF. That's it. With it you have done about 90% of the work. Each further piece improves things only a little.

## Choosing a bond piece

- **Target maturity ETFs** hold government or public company bonds that end in a certain year. Choose a year close to your goal.
- **Government bond ETFs with a long duration** swing strongly. Not suitable as the "calm part".
- **Liquid ETFs** are a parking place and not an investment.
- **PPF, EPF and deposits** do the job as well, without a demat account and with a fixed rate.

## In which order do I buy?

You need not own everything on the first day.

```visual
{"type":"flow","title":"Step by step","steps":[{"title":"Buffer","text":"Emergency fund in the bank"},{"title":"The broad core","text":"Until it reaches ₹50,000 or so"},{"title":"The calm part","text":"Bonds or PPF, up to your target"},{"title":"Additions","text":"Gold or foreign, if you want them"}]}
```

With ₹3,000 a month, four pieces of ₹750 each make no sense. Buy *one* piece each month, always the one that is furthest below its target. This saves fees, and you rebalance automatically.

**Example:** target 60 / 30 / 10. You have ₹55,000 in shares, ₹33,000 in bonds and ₹12,000 in gold, ₹1,00,000 in total. Shares are 5 points below their target. The next purchases go there.

## Care: once a year

1. Write down the value of each part.
2. Calculate the shares in percent.
3. If a part is more than **5 points** off, correct it. First with new money, and then by selling.
4. Check costs, tracking difference and nominee.
5. Is the goal closer than seven years? Then move one step in the direction of "careful".

An hour a year. Really.

## Worked example: Farhan and Elsa, both with ₹8,00,000

**Elsa** has three ETFs: Nifty 50 (55%), foreign (10%) and gold (10%), plus PPF (25%). Average cost of the ETFs: 0.15%. Once a year she spends an hour on it.

**Farhan** has 14 ETFs: Nifty 50, Sensex, Next 50, midcap, smallcap, banks, IT, pharma, consumer goods, defence, momentum, gold, silver and Nasdaq. "Now I'm safe on all sides."

They look at it together:

- Nifty 50 and Sensex are nearly the same.
- Banks and IT are already in the Nifty 50.
- 92% are shares and metals. *Calm part: none.*
- He makes about 40 purchases a year. At ₹20 each, that is ₹800, or 0.1% of everything, on top.
- He no longer knows which part is for which goal.

When shares fall by 40%, Farhan's collection falls by about 38%. The 14 names did not protect him. Elsa loses about 25%, because PPF does not fall.

He sells the small positions step by step, looks at tax, and ends up with four pieces. "It feels as if I were doing less," he says. Yes. That is the idea.

## Writing the recipe down

> *Goal:* retirement, 2050. *Pattern:* bold.
> *Pieces:* Nifty 50 ETF 65%, world fund 15%, EPF/PPF 12%, gold ETF 8%.
> *Buying:* on the 5th of each month, always the part that is furthest below target.
> *Check:* first Sunday in April.
> *In a crash:* I keep buying.

Five lines. Hang them inside your cupboard door.

## Questions people ask

**Is it bad to have everything with one fund company?** No. The assets are held separately. But you may choose the cheapest product for each piece, whoever offers it.

**Nifty 50 or Nifty 500?** The Nifty 500 also contains medium and small companies. The large ones dominate both, so the difference is small. Take whichever is cheaper and follows more closely.

**Which broker do I need for this?** Any that is registered with SEBI and has low, clear fees. With twelve purchases a year, the differences are small. Good, simple statements are worth more than a fancy app.

**My partner has a portfolio as well. Do we plan together?** Yes, that makes sense. Add up both and set one target for the household. Then one of you can hold the PPF and the other the ETFs, and the mix is still right.

**Should I buy more when prices have fallen?** Your rule does it for you: after a fall, the share part is below its target, so the next purchases go there. You need no courage, only the list.

**Do I need midcap?** You can replace a part of the core with it, 10% to 20%. Expect stronger swings.

**I have ₹20,000. Is it worthwhile?** Yes, with *one* piece. Spreading begins inside the ETF and not with the number of ETFs.

**How do I use it when I reach the goal?** Three years before, move the money for the goal into deposits, step by step.

## Common mistakes

- **Counting products instead of risks.**
- **Forgetting the calm part.**
- **Copying someone else's percentages** without their goal and nerves.
- **Changing the recipe each year** to fit last year's winners.

## Try this today

Write your target in one line with at most four numbers that add up to 100. Then add your present percentages below. The largest gap is your next purchase.

## Key takeaways

- Two to four pieces are enough.
- The share of the calm part decides how a bad year feels.
- Buy one piece at a time, always the one furthest below target.
- One hour a year is enough for care.
- More products do not automatically mean less risk.
$md$,
  'INTERMEDIATE', 6, 9, TRUE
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
    s := 'etfs-the-smart-investors-best-friend';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is an ETF?',
        'It holds a basket, and its units can be bought and sold like shares.',
        2, ARRAY['A single company''s share', 'A fund whose units are traded on the exchange', 'A bank account', 'An insurance policy']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What do you need to buy an ETF?',
        'ETF units are kept in a demat account. A normal index fund needs only KYC.',
        1, ARRAY['A demat and trading account', 'Only a savings account', 'A credit card', 'A locker']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You pay a fee of ₹20 on an order of ₹2,000. What is that in percent?',
        '₹20 ÷ ₹2,000 = 1%. With small orders, the fixed fee is the largest cost.',
        4, ARRAY['0.1%', '2%', '10%', '1%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Who keeps the price of an ETF close to the value of its basket?',
        'They create and return units when the price moves away from the real value.',
        3, ARRAY['The police', 'Small investors', 'Market makers', 'The tax office']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'The Nifty 50 falls by 18%. What happens to a Nifty 50 ETF?',
        'The ETF contains the same companies. It spreads risk between them, but not away from the market.',
        2, ARRAY['Nothing, because it is a fund', 'It falls by about 18%', 'It rises by 18%', 'It is closed']);

    s := 'nifty-50-index-investing-simplest-strategy';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What happens when a company in the Nifty 50 becomes much smaller?',
        'The list is reviewed twice a year, so the index renews itself.',
        4, ARRAY['The index closes', 'All investors must sell', 'It keeps its place for ever', 'It is replaced by another at a regular review']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Why do most active large company funds lag behind the index over ten years?',
        'Before costs, all investors together earn the market return. Higher costs push the average below it.',
        3, ARRAY['They are not allowed to buy shares', 'The index is guaranteed', 'Their higher costs come off the market return', 'Managers do not work in the rain']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'You own four different Nifty 50 index funds. How well are you spread?',
        'All four hold the same 50 companies.',
        2, ARRAY['Four times better', 'Just as well as with one of them', 'Not at all', 'Twice as well']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which statement about the Nifty 50 is true?',
        'In 2008 it fell by more than 50%. It is for long-term money only.',
        1, ARRAY['It has lost more than half within a year before', 'It has never lost money', 'It contains only small companies', 'It guarantees 12% a year']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why can your index fund do better than "the Nifty" in the news?',
        'The total return index (TRI) includes dividends and is the fair comparison.',
        4, ARRAY['The fund takes loans', 'The news is always late', 'The fund has no costs', 'The fund also receives dividends, which the news figure leaves out']);

    s := 'etf-or-index-fund';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Dev has no demat account and wants to invest ₹1,500 a month automatically. What is the simplest choice?',
        'No demat account, no fee per order, and an automatic payment.',
        2, ARRAY['An ETF', 'An index fund', 'Fifty single shares', 'Options']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You hold ₹5,00,000. The index fund costs 0.25% and the ETF 0.05% a year. How much does the ETF save each year?',
        '₹5,00,000 × 0.20% = ₹1,000, before brokerage and spread.',
        1, ARRAY['₹1,000', '₹100', '₹10,000', '₹250']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'At which price do you buy an index fund?',
        'The price is calculated after the market closes and is the same for everybody that day.',
        4, ARRAY['Whatever the seller asks', 'Always ₹10', 'The highest price of the week', 'The NAV of the day']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'When does an ETF make the most sense?',
        'The low yearly cost matters most when the sum is large and orders are few.',
        3, ARRAY['For ₹500 a week with a ₹20 fee', 'For people without a demat account', 'For larger amounts that stay invested for a long time', 'For an emergency fund']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You own an index fund with a large gain and would now prefer an ETF. What is sensible?',
        'Selling would trigger tax. Two products on the same index can exist side by side.',
        2, ARRAY['Sell everything today', 'Keep the old units and send new money to the ETF', 'Convert it at the bank counter', 'Stop investing']);

    s := 'how-to-buy-an-etf-step-by-step';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does a limit order do?',
        'You keep control. If no one sells at your price, nothing happens.',
        4, ARRAY['It buys at any price', 'It limits your tax', 'It buys only on Mondays', 'It buys only at your price or better']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Bid ₹199.80, ask ₹200.20. How large is the spread, roughly?',
        '₹0.40 ÷ ₹200 = 0.2%.',
        3, ARRAY['2%', '0.02%', '0.2%', '40%']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'The iNAV is ₹150 and the ETF costs ₹156. What does that mean?',
        '₹6 ÷ ₹150 = 4%. When the premium disappears, you lose it.',
        2, ARRAY['You would get a discount of 4%', 'You would pay about 4% more than the basket is worth', 'The ETF is better than others', 'The ETF is about to be closed']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'You want to keep your ETF for ten years. Which setting is right?',
        'Intraday positions are closed on the same day. Delivery puts the units into your demat account.',
        1, ARRAY['Delivery', 'Intraday', 'Options', 'Margin loan']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'You have ₹10,000 and one unit costs ₹310. How many units can you buy?',
        '₹10,000 ÷ ₹310 = 32.26. Only whole units are possible.',
        4, ARRAY['33', '31', '310', '32']);

    s := 'tracking-error-liquidity-and-inav-in-etfs';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'The index earned 13.0% and the ETF 12.7%. What is the tracking difference?',
        '13.0 − 12.7 = 0.3 percentage points.',
        2, ARRAY['13%', '0.3 points', '25.7 points', '3 points']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'iNAV ₹80, price ₹84. How high is the premium?',
        '₹4 ÷ ₹80 = 5%.',
        1, ARRAY['5%', '4%', '84%', '0.5%']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why can foreign ETFs in India have large premiums?',
        'More buyers meet a fixed number of units, so the price rises above the value.',
        4, ARRAY['Foreign shares are always better', 'The government adds a tax', 'Their iNAV is secret', 'When overseas limits are full, no new units can be created']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What does the tracking error measure?',
        'It shows steadiness. The tracking difference shows the total amount that is missing.',
        3, ARRAY['How many mistakes the staff made', 'The brokerage', 'How much the gap to the index varies', 'The dividend']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'An ETF has a spread of 1%. You buy and sell ₹50,000. What does the spread cost you, roughly?',
        'You pay about half on entry and half on exit: together 1% of ₹50,000.',
        2, ARRAY['₹50', '₹500', '₹5,000', 'Nothing']);

    s := 'gold-etfs-sovereign-gold-bonds';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Why is jewellery a weak investment?',
        'With a 12% charge, GST and a deduction on sale, about 16% is lost at the start.',
        4, ARRAY['Gold has no value', 'It is illegal to sell it', 'It pays too much interest', 'Making charges and deductions cost a large part of the value']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You buy an old Sovereign Gold Bond on the exchange in 2027 and keep it to maturity. What about the gain?',
        'Since April 2026, only original buyers who hold to maturity get the gain tax-free.',
        3, ARRAY['It is free of tax for everybody', 'It is paid in coins', 'It is taxable, because you did not buy it when it was issued', 'It is limited to 2.5%']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'After how long does the gain on a listed gold ETF become long-term?',
        'Physical gold needs more than 24 months. A listed ETF needs more than 12.',
        2, ARRAY['24 months', 'More than 12 months', '36 months', '8 years']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What does gold pay you while you own it?',
        'You can only gain if the price rises. That is why it should be a small part.',
        1, ARRAY['Nothing', '7% interest', 'A dividend every year', 'Rent']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which share of gold does the lesson consider enough for most people?',
        'A small part calms the mix. A large one is a bet on a single price.',
        4, ARRAY['0.1%', '50%', '90%', '5% to 10%']);

    s := 'sectoral-thematic-etfs-high-risk-high-reward';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A branch grows by 12%, but investors had expected 20%. What can happen to its shares?',
        'Prices contain expectations. Disappointment lowers them, even when business is good.',
        2, ARRAY['They must rise by 12%', 'They can fall although profits rise', 'They must rise by 20%', 'Nothing at all']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Someone owns a Nifty 50 ETF and adds a bank ETF. What happens?',
        'Overlap increases concentration instead of spreading risk.',
        1, ARRAY['Banks, already a large part of the index, become even larger', 'The risk becomes zero', 'Nothing changes', 'They now own no banks']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why is a wave of new theme ETFs often a warning sign?',
        'Companies offer what people ask for, and people ask after good years.',
        4, ARRAY['They are forbidden', 'They have no companies inside', 'They are only for banks', 'They are launched when demand is high, often after a big rise']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A sector rises by 80% and then falls by 45%. Where does it stand compared with the start?',
        '100 × 1.8 × 0.55 = 99.',
        3, ARRAY['35% above', '45% below', 'About 1% below', 'Exactly double']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You work for a software company. Which extra investment adds the most risk to your life?',
        'Your salary already depends on IT. A crisis would hit your job and your savings together.',
        2, ARRAY['A government bond', 'An IT sector ETF', 'A broad index fund', 'A bank deposit']);

    s := 'gold-etfs-international-etfs-and-smart-beta';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'A foreign index rises by 10%, and the foreign currency loses 4% against the rupee. What is your return in rupees, roughly?',
        '1.10 × 0.96 = 1.056.',
        4, ARRAY['14%', '10%', '6.0% exactly', '5.6%']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'What does a momentum ETF buy?',
        'It follows a fixed rule. It is weak when the market turns suddenly.',
        3, ARRAY['The cheapest shares', 'Only government bonds', 'Shares that have risen strongly in recent months', 'Shares with the smallest swings']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'An international ETF costs ₹230, and its iNAV is ₹200. What should you do?',
        'If the premium disappears, you lose it, even when the market abroad rises.',
        2, ARRAY['Buy quickly', 'Not buy now, because the premium is 15%', 'Place a market order', 'Buy twice as much']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Why should you be careful with backtests?',
        'If you try enough rules, some will look brilliant by chance.',
        1, ARRAY['Only rules that worked in the past are shown', 'They are illegal', 'They always show losses', 'They include future prices']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which addition fits a clear purpose best?',
        'The costs will be in a foreign currency, so foreign shares fit the goal.',
        4, ARRAY['Silver, because everybody is talking about it', 'Five new theme ETFs', 'A factor because of last month''s return', 'A foreign index fund for a child''s planned studies abroad']);

    s := 'build-a-simple-etf-portfolio';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Your target is 60% shares, 40% bonds. You have ₹54,000 in shares and ₹46,000 in bonds. Where does the next purchase go?',
        'Shares are at 54%, 6 points below their target.',
        2, ARRAY['Into bonds', 'Into shares', 'Into gold', 'Half and half for ever']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What decides most how strongly a portfolio falls in a crisis?',
        'Fourteen share ETFs fall together. Bonds and deposits soften the fall.',
        1, ARRAY['How much is in shares', 'The number of ETFs', 'The name of the broker', 'The day of purchase']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which pair brings hardly any extra spread?',
        'Both contain nearly the same large companies.',
        4, ARRAY['Nifty 50 ETF and a government bond ETF', 'Nifty 50 ETF and PPF', 'Nifty 50 ETF and a world fund', 'Nifty 50 ETF and Sensex ETF']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        '₹10,00,000 is split into 50% shares and 50% deposits. Shares fall by 40%, and deposits earn 6%. What is left?',
        '₹5,00,000 × 0.6 = ₹3,00,000 and ₹5,00,000 × 1.06 = ₹5,30,000.',
        3, ARRAY['₹6,00,000', '₹10,60,000', '₹8,30,000', '₹7,00,000']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'How should a beginner with ₹3,000 a month buy a portfolio of three pieces?',
        'It saves fees and keeps the mix in balance.',
        2, ARRAY['All three every day', 'One piece each month, the one furthest below its target', 'Only the piece that rose most', 'None until ₹1 lakh is saved']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
