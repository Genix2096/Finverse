-- ============================================================
-- FinVerse — V48: Longer stocks lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Getting Started With Shares: What You Buy When You Buy a Stock',
  description = 'Ownership, profit and price in plain words, plus an honest test of whether single shares are right for you.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
When you buy a share, a green number appears in an app. It is easy to forget what stands behind it: a real company, with workers, machines, customers and debts. You now own a small part of it.

This is the most important sentence of the whole category. People who think of shares as *numbers* get nervous when the numbers move. People who think of *businesses* ask better questions.

## What is a share?

Suppose a bakery is worth ₹10,00,000 and is divided into 10,000 shares of ₹100 each. You buy 50 of them for ₹5,000. You own 0.5% of the bakery.

- If it makes a profit of ₹1,00,000, then ₹500 of that is "yours". The bakery can pay it out or buy a new oven with it.
- If it grows and is worth ₹15,00,000 one day, your part is worth ₹7,500.
- If it has to close, the bank and the suppliers are paid first. You get what is left, and often that is nothing. But you never lose more than your ₹5,000.

## Two ways to earn

1. **The price rises**, because the company becomes more valuable, or because people *believe* that it will.
2. **Dividends:** the company pays part of its profit to the owners.

Over a few weeks, the mood decides the price. Over ten years, profits do. A famous saying compares the market in the short run to a voting machine and in the long run to a pair of scales.

```visual
{"type":"line","title":"Price dances around the business","unit":"number","x":["1","2","3","4","5","6","7","8","9","10"],"xLabel":"Year","series":[{"name":"Profit per share (start = 100)","values":[100,112,121,136,148,166,181,204,226,250]},{"name":"Share price (start = 100)","values":[100,140,118,95,150,210,175,190,260,248]}],"caption":"An invented company. The price swings far more than the profit, but in the end it follows."}
```

## Words you will meet

| Word | Meaning |
|---|---|
| **NSE, BSE** | The two large exchanges in India |
| **Nifty 50, Sensex** | Lists of 50 and 30 large companies, used as a thermometer |
| **Market capitalisation** | Share price × number of shares = what the whole company costs |
| **Large, mid, small cap** | The 100 largest companies, the next 150, and all the rest |
| **Bull / bear market** | Prices rising / falling for a long time |
| **Volume** | How many shares were traded |

**A common mistake:** "This share costs only ₹20, that one ₹2,000. The first is cheap." No. A company with 500 crore shares at ₹20 costs ₹10,000 crore. One with 1 crore shares at ₹2,000 costs ₹2,000 crore. The *second* is the smaller company. A low price per share says nothing.

## Should you buy single shares at all?

An honest answer: most people do not need to. A broad index fund gives you a piece of the best companies, without homework. Single shares are for you if you can say yes to **all** of these:

```visual
{"type":"flow","title":"Four questions before your first share","steps":[{"title":"Is the base in place?","text":"Buffer, insurance, no costly debt, a running index fund"},{"title":"Do I have time?","text":"Some hours a year for each company"},{"title":"Can I lose it?","text":"Half of this money, without a problem"},{"title":"Do I enjoy it?","text":"Reading reports and thinking about businesses"}]}
```

If you say yes four times, limit it at first to **5% to 10%** of your share money.

## How to begin

1. Open a demat and trading account. Activate only *delivery*.
2. Choose one company whose products you know, and that you can explain in two sentences.
3. Read the later lessons on financial statements and value *first*.
4. Buy a small amount.
5. Write down **why** you are buying, and what would have to happen for you to sell.

Point 5 separates investors from gamblers.

## What to stay away from

- **Futures and options.** According to a SEBI study for 2025-26, almost **88%** of individual traders lost money there.
- **Intraday trading.** Buying and selling on the same day. Most people lose here too, and pay fees each time.
- **Penny stocks** at ₹3 with "huge potential". They are easy to manipulate and hard to sell.
- **Tips** from groups, videos and colleagues.
- **Shares on credit.**

## Worked example: Zoya's first share

Zoya, 31, invests ₹8,000 a month in an index fund. She would like to understand how companies work, so she sets aside ₹12,000 for "learning".

She chooses a maker of household goods. Before buying, she writes:

> *Why?* People buy soap in every crisis. Little debt. Profit has risen in eight of ten years.
> *What worries me?* The share is expensive compared with its profit.
> *I sell if* profit falls for three years in a row or debt rises strongly. *Not* because the price falls.

After five months the price is down 14%. Her cousin says, "Sell, quickly!" She reads her note. Profit is up, debt is unchanged. She keeps it.

She does not know whether this share will do well. But she knows why she owns it. That is worth more than a lucky hit.

## Taxes and charges in short

- **On sale with a gain:** 20% for up to 12 months. After that 12.5%, with the first ₹1.25 lakh of long-term gains a year free. Plus cess.
- **Dividends:** taxed at your slab rate.
- **On each trade:** 0.1% securities transaction tax when buying and when selling, plus small charges.

## Questions people ask

**How much do I need?** The price of one share, sometimes ₹50. But with a fixed fee per order, very small orders are expensive.

**Can I lose more than I invest?** With shares that you have paid for in full: no. With futures, options and borrowed money: yes.

**Do I have to watch the prices every day?** If you have to, you own too much or the wrong thing.

**Are dividends better than growth?** Neither is better. A company that can invest its profit well should keep it.

**What happens to my shares if I die?** They go to the nominee in your demat account, who holds them for your legal heirs. Enter a nominee today if there is none.

**What does "blue chip" mean?** A large, established company. It is often more stable, but not safe.

## Common mistakes

- **Buying a name** instead of a business.
- **Judging cheap or expensive by the price per share.**
- **Putting everything into one or two companies.**
- **Learning with the emergency fund.**

## Try this today

Choose a product you used today. Find out which company makes it, whether it is listed on the exchange, and what it costs as a whole (market capitalisation).

## Key takeaways

- A share is a part of a real business.
- In the short run mood moves the price, and in the long run profit does.
- A low price per share does not mean cheap.
- Most people are well served with an index fund.
- If you buy single shares, start small and write down your reasons.
$md$
WHERE slug = 'getting-started-with-stock-market-investing';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'stocks'),
  'Behind the Buy Button: How Orders and Exchanges Work',
  'how-stock-orders-and-exchanges-work',
  'Follow one order from your phone to your demat account, understand prices, order types and trading hours, and see what each trade costs.',
  $md$
You press "Buy". Half a second later: "Order executed". What happened in this half second? Who sold to you? And why did you pay ₹502 although the screen said ₹501?

Knowing this makes you calmer, and it saves money.

## A market without shouting

An exchange is a computer that collects two lists:

- **Buyers** and the highest price they will pay (bid)
- **Sellers** and the lowest price they will accept (ask)

When the two meet, there is a trade. The "price" on your screen is just the price of the *last* trade. It is not a promise for the next.

| Buyers | Number | Sellers | Number |
|---|---|---|---|
| ₹500.90 | 120 | ₹501.10 | 80 |
| ₹500.80 | 300 | ₹501.40 | 150 |
| ₹500.50 | 450 | ₹502.00 | 600 |

You want 300 shares at once. You get 80 at ₹501.10, 150 at ₹501.40 and 70 at ₹502.00. Average: **₹501.46**. Your own order has pushed the price up a little. With large companies you hardly notice it. With small ones you do, painfully.

## Order types

| Type | You say | Good for | Danger |
|---|---|---|---|
| **Market** | "At once, at any price" | Very large shares, small amounts | A bad price in thin trading |
| **Limit** | "At this price or better" | Almost everything | May not be carried out |
| **Stop-loss** | "If it falls to X, sell" | Traders | Can sell in a short dip |
| **GTT** | "Keep my order until …" | Patient buyers | You forget it |

For investors, the **limit order** is the standard.

## Delivery or intraday?

- **Delivery (CNC):** the shares are placed in your demat account, and you keep them as long as you like.
- **Intraday (MIS):** you must sell on the same day. If you forget, the broker does it for you. It is often offered with borrowed money.

For everything in this course, you need **delivery**.

## Trading hours

- **9:00 to 9:15 a.m.:** a pre-opening phase, in which the first price is found
- **9:15 a.m. to 3:30 p.m.:** normal trading
- **After that:** a short closing auction, which sets the official closing price. The exact times were changed in 2026.

There is no trading on weekends or exchange holidays. In the evening you can place an order for the next day.

The first and last minutes are often hectic. If you are an investor, you have time. Trade in between.

## The journey of your order

```visual
{"type":"flow","title":"From the tap to the share","steps":[{"title":"Broker","text":"Checks your money and passes the order on"},{"title":"Exchange","text":"Finds a seller"},{"title":"Clearing corporation","text":"Stands between both and guarantees the trade"},{"title":"Next working day","text":"Money to the seller, shares to you (T+1)"},{"title":"Demat account","text":"The share is registered in your name"}]}
```

You never know who sold to you, and you need not know. The **clearing corporation** makes sure that you get your shares even if the other side fails.

**T+1** means: trade day plus one working day. For some large shares there is also an optional same-day settlement, but it is hardly used.

## What does a trade cost?

You buy shares for ₹50,000 and sell them later for the same price, brokerage ₹0:

| Item | Buying | Selling |
|---|---|---|
| Securities transaction tax (0.1%) | ₹50.00 | ₹50.00 |
| Stamp duty (0.015%) | ₹7.50 | – |
| Exchange and SEBI charges | about ₹1.60 | about ₹1.60 |
| Demat charge | – | about ₹15 to ₹20 |
| GST on the charges | about ₹0.30 | about ₹4 |
| **Total** | **about ₹59** | **about ₹75** |

"Zero brokerage" still means **about ₹135**, or 0.27%, for one round. Do that once a month with your whole portfolio, and 3% a year is gone. Then tax comes on top.

## When trading stops

- **Price bands:** most single shares may move only by 2%, 5%, 10% or 20% a day. If a share is at the lower limit, there are often *only sellers*. You then cannot get out.
- **Market-wide stop:** if the Nifty or Sensex moves by 10%, 15% or 20%, trading in the whole market pauses.

A tip share that hits its lower limit every day is a trap without a door. That is why trading volume matters more than any promise.

## Worked example: Hari's two lessons

**Lesson 1.** Hari reads about a small company in the morning and places a *market order* for 1,000 shares at 9:15. The last price was ₹48. There are few sellers, and he pays ₹51.70 on average. At 10:30 the share is at ₹48.20. **₹3,500** lost, simply by being in a hurry.

**Lesson 2.** A month later he wants shares of a large bank. The price is ₹842. He places a *limit order* at ₹842 at 11 a.m. It is carried out after two minutes. By evening the price is ₹836. He is annoyed for a moment. Then he does the sum: 20 shares × ₹6 = ₹120. For an investment over ten years, that is nothing.

He writes two rules in his notes: *Never a market order for small companies. Never look again on the same day.*

## The contract note

By the evening you receive a **contract note**: company, number, price, time, every charge. It is your receipt. Compare it with the app once, and keep it for tax.

If you find trades that you did not place, contact the broker *in writing* at once. If that does not help, the exchange and SEBI's SCORES portal will.

## Questions people ask

**Why does the price jump overnight?** News arrives while the exchange is closed. In the morning, all the new orders meet. A limit protects you.

**What is short selling?** Selling first and buying back later, to earn from falling prices. The loss can be unlimited. Not for private investors.

**Can the exchange fail?** Technical breakdowns happen and usually last some hours. For long-term investors, they do not matter.

**NSE or BSE?** For large companies, no difference. Choose the one with more trading.

## Common mistakes

- **Market orders in thin trading.**
- **Choosing "intraday" by mistake.**
- **Haggling over 20 paise** and missing a purchase for ten years.
- **Trusting the app and never reading a contract note.**

## Try this today

Open the order book of a large company and of a very small one. Compare the gap between bid and ask in percent. Now you know what "thin trading" means.

## Key takeaways

- The price on the screen is the last trade and not an offer.
- Use limit orders and delivery.
- The shares are in your demat account on the next working day.
- Every round costs you about a quarter of a percent, even without brokerage.
- With small companies, getting out can be harder than getting in.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'Is This a Good Business? How to Judge a Company',
  description = 'Look at the business before the numbers: how it earns, what protects it, who runs it, and which red flags end the search.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
Your neighbour wants to sell you half of his shop. What would you ask? Surely not "How has the price moved over the last 200 days?" You would ask: What does it sell? Who buys? Does the money really come in? Are there debts? Can I trust you?

That is **fundamental analysis**. It only sounds complicated.

## The six questions

```visual
{"type":"flow","title":"From the business to the price","steps":[{"title":"Understand","text":"How does it earn money?"},{"title":"Protection","text":"Why don't others take its customers?"},{"title":"Numbers","text":"Does it grow, and does cash come in?"},{"title":"Debt","text":"Does it survive two bad years?"},{"title":"People","text":"Are they honest and capable?"},{"title":"Price","text":"What do I pay for it?"}]}
```

The order matters. Most people begin with question 6.

### 1. How does it earn money?

Explain it in two sentences to a twelve-year-old. "They make paint. Shops sell it to painters, who recommend it to families." If you cannot do it, leave the company alone. There are thousands of others.

### 2. What protects it?

If a business is very profitable, others want to copy it. What stops them?

- **Brand:** people ask for it by name.
- **Cost:** it can produce more cheaply than the others.
- **Switching is difficult:** who changes the accounting software of a whole company for fun?
- **Network:** the more users, the more useful, as with a marketplace.
- **Licence or location:** a port, a mine, an airport.

"Good quality" and "hard-working employees" are not protection. Everybody claims to have them.

### 3. Do the numbers fit?

Look at **five to ten years**, not at one.

| Question | A good sign |
|---|---|
| Do sales grow? | Steadily, faster than inflation |
| Does the margin hold? | Stable or rising |
| Does profit become *cash*? | Cash from operations is similar to profit over the years |
| What does it earn on the money invested? | Return on capital (ROCE) above 15% for years |

The next two lessons show where to find these.

### 4. Would it survive bad times?

- **Debt compared with equity** below 1 is comfortable for most industries.
- **Interest cover:** operating profit ÷ interest. Above 5 is calm, below 2 is dangerous.

For banks other rules apply, because debt is their raw material. Beginners should start with simpler industries.

### 5. Who runs it?

- Do the main owners (*promoters*) hold a meaningful share?
- Have they **pledged** their shares for loans? Large pledges are a warning.
- Do they do what they announced three years ago? Read an *old* annual report.
- Are there many deals with companies that belong to their own family?
- Do their salaries rise although profit falls?

### 6. The price

A wonderful company can be a bad investment if you pay too much. The lesson on value explains how to check that.

## Red flags

If you see one of these, look very closely. With two, stop.

1. Profit rises for years, but **no cash** comes in.
2. The **auditor resigns** in the middle of the year.
3. Customers owe more and more money while sales hardly grow.
4. **Debt grows faster than sales.**
5. Large pledged promoter shares.
6. New "one-off" costs every year.
7. A sudden change into a fashionable industry. A textile company suddenly does AI.
8. The finance chief changes for the third time.

Frauds often had excellent profits on paper. What was missing was the cash.

## Worked example: two companies, one afternoon

Aisha compares two makers of kitchen appliances.

| | Steady Ltd | Rocket Ltd |
|---|---|---|
| Sales growth, 5 years | 11% a year | 34% a year |
| Profit growth, 5 years | 12% a year | 41% a year |
| Cash from operations ÷ profit | 0.95 | **0.15** |
| Debt ÷ equity | 0.2 | **1.9** |
| Interest cover | 14 | 2.1 |
| Pledged promoter shares | 0% | **46%** |
| Return on capital | 21% | 13% |

```visual
{"type":"bar","title":"Of ₹100 profit, how much arrived as cash?","unit":"inr","x":["Steady","Rocket"],"series":[{"name":"Cash","values":[95,15]}]}
```

At first sight, Rocket is the star. But of every ₹100 of profit, only ₹15 arrived in the bank. The rest is money that dealers still owe. Growth is paid for with loans, and the owner has pledged almost half of the shares.

Perhaps it goes well. But if one large dealer cannot pay, everything shakes at the same time.

Steady is boring. For Aisha, that is a compliment. Now she checks what it costs.

## Where do you find this?

- **Annual report** on the company's website. Begin with the letter of the chair, the report of the auditor and the cash flow statement.
- **Exchange websites:** quarterly results, promoter holdings, pledges.
- **Conference calls:** written records in which analysts ask uncomfortable questions.
- **Your own eyes:** ask dealers, use the product, read complaints.

An afternoon per company is enough for a first decision. Most of the time the answer is no. That is a good result too.

## A checklist to copy

1. I can explain the business in two sentences.
2. It has a clear protection.
3. Sales and profit have grown over at least five years.
4. Profit becomes cash.
5. It would survive two bad years.
6. No serious red flag.
7. The price is reasonable.
8. I know what would make me sell.

## Questions people ask

**Doesn't everybody know this already?** Mostly yes. That is why it is so difficult to beat the market. Analysis protects you above all from *bad* companies.

**How long should I hold a good company?** As long as it stays good and is not absurdly expensive. That can be decades.

**How many companies should I look at?** Many briefly, and a few closely. Most drop out after question one or two, and that saves you time.

**Are analysts' target prices useful?** Read their *reasons*. The number itself is often wrong, and few analysts dare to say "sell".

**I like a product. Is that enough?** It is a good beginning. But a great product with a loss on every sale is not a great business.

## Common mistakes

- **Falling in love** with a company.
- **Looking only at profit** and not at cash.
- **Reading only good news** after the purchase.
- **Trying to understand banks and insurers first.** They are the most difficult.

## Try this today

Choose a company you know. Write two sentences on how it earns money and one on what protects it. If you get stuck, you have learnt something important.

## Key takeaways

- Business first, then numbers, and price last.
- Lasting protection against competitors is worth more than one good year.
- Profit without cash is the most important warning.
- Little debt means time to survive mistakes.
- The most common result of good analysis is "no, thank you".
$md$
WHERE slug = 'fundamental-analysis-read-company-financial-health';

UPDATE lessons SET
  title = 'Reading Financial Statements: Three Pages That Tell a Company''s Story',
  description = 'Follow one simple company through the profit and loss account, the balance sheet and the cash flow statement.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
An annual report can have 300 pages. Most of them are photos, promises and small print. The truth is mainly on **three** pages. Once you know them, you can check a company in half an hour.

Here is a picture to remember. A family has:
- an **income list** for the year: salary, spending, what was left → *profit and loss*
- a **list of possessions and debts** on 31 March → *balance sheet*
- a **bank statement**: what really came in and went out → *cash flow*

A company is no different. Our example is the invented **Sunrise Foods Ltd**.

## 1. Profit and loss: did it earn money this year?

| Sunrise Foods, in ₹ crore | |
|---|---|
| **Sales (revenue)** | **500** |
| Raw materials, wages, rent, advertising | −410 |
| **EBITDA** (profit before wear, interest, tax) | **90** |
| Wear of machines (depreciation) | −15 |
| **EBIT** (operating profit) | **75** |
| Interest | −10 |
| Tax | −16 |
| **Net profit** | **49** |

Read from top to bottom and ask at each step, "Is it more or less than last year, in percent of sales?"

- **Operating margin:** 75 ÷ 500 = 15%
- **Net margin:** 49 ÷ 500 = 9.8%

If sales grow by 20% but profit by only 2%, growth has been bought with discounts or higher costs.

Look out for **"other income"**. If a third of the profit comes from selling a plot of land, it will be missing next year.

## 2. Balance sheet: what does it own, what does it owe?

It is a photo on a single day.

| Owns (assets) | ₹ crore | Owes and equity | ₹ crore |
|---|---|---|---|
| Factories, machines | 250 | Loans | 100 |
| Stock | 80 | Owed to suppliers | 70 |
| Customers still owe | 60 | **Equity** (belongs to the owners) | **280** |
| Cash and deposits | 60 | | |
| **Total** | **450** | **Total** | **450** |

Both sides are always equal:

> Assets = debts + equity

```visual
{"type":"share","title":"Who paid for Sunrise's assets? (₹ crore)","unit":"number","parts":[{"name":"Owners (equity)","value":280},{"name":"Banks (loans)","value":100},{"name":"Suppliers","value":70}]}
```

Useful checks:

- **Debt ÷ equity:** 100 ÷ 280 = 0.36. Comfortable.
- **Current ratio:** what becomes cash within a year ÷ what is due within a year. 200 ÷ 70 = 2.9. Safe.
- **Days until customers pay:** 60 ÷ 500 × 365 = 44 days. If this rises to 80 next year, somebody is not paying.
- **Goodwill:** a large amount means that the company has bought others at a high price. It can vanish one day.

## 3. Cash flow: did the money really arrive?

| Sunrise Foods, in ₹ crore | |
|---|---|
| **From operations** | **+55** |
| **Investing** (new machines) | −30 |
| **Financing** (loans repaid −8, dividend −12) | −20 |
| **Change in cash** | **+5** |

A healthy pattern: *plus* in the first line, *minus* in the second, and a minus or small plus in the third. The business earns, invests and pays back.

An unhealthy pattern: *minus* from operations and *plus* from new loans, year after year. That is living on credit.

**Free cash flow** = operations − investments = 55 − 30 = **₹25 crore**. This is what is left for debts, dividends and new ideas.

And the most important test:

> Cash from operations ÷ net profit = 55 ÷ 49 = **1.1**

Over several years, a value close to 1 or above is good. Depreciation reduces profit but costs no cash, which is why it can be above 1.

## How the three belong together

```visual
{"type":"flow","title":"One sale through three statements","steps":[{"title":"Sold on credit for ₹100","text":"Profit and loss: sales +100"},{"title":"Not paid yet","text":"Balance sheet: customers owe +100"},{"title":"Cash flow","text":"0 for now"},{"title":"The customer pays","text":"Balance sheet: cash +100, owed −100. Cash flow: +100"}]}
```

A company can therefore show a large profit and still run out of money. Many bankruptcies happened just like that.

## The rest of the annual report in ten minutes

1. **Auditor's report:** the word "unqualified" is good. "Qualified", "emphasis of matter" or doubts about the "going concern" are alarm signals.
2. **Management discussion:** what do they say about *problems*? If there are none, be careful.
3. **Related party transactions:** business with relatives' companies.
4. **Contingent liabilities:** lawsuits and guarantees that could become expensive.
5. **Notes on revenue:** *when* does the company count a sale as a sale?

Use the **consolidated** figures. They include the subsidiaries.

## Worked example: Sunrise, one year later

| | Year 1 | Year 2 |
|---|---|---|
| Sales | 500 | 620 |
| Net profit | 49 | 60 |
| Customers owe | 60 | 135 |
| Cash from operations | +55 | **−8** |
| Loans | 100 | 165 |

"Record profit!" says the press release. Sales +24%, profit +22%.

Manoj reads on. Customers owe for 135 ÷ 620 × 365 = **79 days** instead of 44. Cash from operations is negative. Loans have risen by 65.

A possible explanation: Sunrise pressed goods onto its dealers in March, on credit, to reach the target. The sales are in the books, and the money is not. Perhaps it will arrive in April. Perhaps the goods will come back.

Manoj does not sell in a panic. He writes, "Check the next two quarters: do customers pay?" But he does not buy more either. The headline had told him half of the story.

## Questions people ask

**Where do I start as a beginner?** With the cash flow statement. It is the shortest and the hardest to embellish.

**What is the difference between standalone and consolidated?** Standalone shows only the parent company. Consolidated adds all the companies that it controls. A parent can look healthy while a subsidiary is full of debt.

**What are "adjusted" profits?** Profits from which the company has removed costs that it calls unusual. Once is fine. If something "unusual" happens every year, it is a normal cost.

**Can figures be forged?** Yes, it has happened, even in well-known companies. It is hardest to forge cash and taxes that were really paid. So compare profit with both.

**Are quarterly results important?** For single quarters, not very. Seasons and chance play a large part. Compare with the *same quarter last year*.

**Is a loss always bad?** Young companies can make losses while they build something. Ask how long the cash will last.

**Why do banks look so different?** Their goods are money. Beginners should start with makers of simple products.

## Common mistakes

- **Reading only the headline.**
- **Looking at one year** instead of five.
- **Ignoring the notes.**
- **Comparing the margins of different industries.** A supermarket with 3% can be excellent.

## Try this today

Download the annual report of a company you know. Find just two numbers: net profit and cash from operations, for two years. Do they fit together?

## Key takeaways

- Profit and loss shows a year, and the balance sheet shows a day.
- Cash flow shows whether the money really arrived.
- Watch how many days customers take to pay.
- Free cash flow is what is left after investments.
- Read the auditor's report before the chair's letter.
$md$
WHERE slug = 'reading-financial-statements-and-annual-reports';

UPDATE lessons SET
  title = 'Cheap or Expensive? P/E, P/B, ROE and ROCE Explained',
  description = 'Four ratios with one running example, when they mislead, and why a great company can be a poor purchase.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
A kilo of tomatoes at ₹40: cheap or expensive? You know at once, because you know the usual price. A share at ₹98: cheap or expensive? For that you need something to compare it with. This is what valuation ratios are for.

We continue with **Sunrise Foods**: net profit ₹49 crore, equity ₹280 crore, 10 crore shares, price ₹98.

## P/E: how many years of profit do I pay?

First, the profit per share (**EPS**): ₹49 crore ÷ 10 crore = **₹4.90**.

$$\text{P/E} = \frac{\text{Price}}{\text{Profit per share}} = \frac{98}{4.90} = 20$$

You pay ₹20 for each rupee of yearly profit. If profits never changed, you would need 20 years to earn back your price.

Turned around: 1 ÷ 20 = **5%**. This is the *earnings yield*. You can compare it with a government bond, which pays about 7%. Why would anybody accept 5%? Only because profits should *grow*.

**What is normal?** Compare with:
- the company's own past
- similar companies
- the whole market

A low P/E can mean a bargain, or that the market expects trouble. A high P/E can mean great expectations, or madness.

## P/B: what do I pay for what is there?

**Book value per share** = equity ÷ shares = 280 ÷ 10 = ₹28.

P/B = 98 ÷ 28 = **3.5**

You pay 3.5 times the value in the books. This ratio is useful for **banks** and companies with many machines or buildings. For software companies it says little, because their most valuable things (people, code, brand) are hardly in the books.

## ROE: how well does the owners' money work?

> ROE = net profit ÷ equity = 49 ÷ 280 = **17.5%**

For every ₹100 of the owners' money, Sunrise earns ₹17.50 a year. Above 15% for many years is good.

**But be careful:** a company can push up its ROE with *debt*. The less equity, the higher the number.

## ROCE: how well does all the money work?

> ROCE = operating profit (EBIT) ÷ (equity + loans) = 75 ÷ 380 = **19.7%**

ROCE includes loans and cannot be made prettier with them. If a company pays 9% for its loans and earns 20% with them, growth makes it richer. If it earns 7%, growth makes it *poorer*.

| | Company A | Company B |
|---|---|---|
| Equity / loans (₹ crore) | 280 / 100 | 80 / 300 |
| EBIT | 75 | 50 |
| Net profit | 49 | 17 |
| **ROE** | 17.5% | **21.3%** |
| **ROCE** | **19.7%** | 13.2% |

```visual
{"type":"bar","title":"ROE flatters companies with a lot of debt","unit":"percent","x":["Company A","Company B"],"series":[{"name":"ROE","values":[17.5,21.3]},{"name":"ROCE","values":[19.7,13.2]}]}
```

By ROE, B looks better. ROCE shows that A has the better business. B only has more loans.

## When a good company is a bad purchase

A company increases its profit per share by **12% a year** for five years. Excellent. You bought at a P/E of 60, because everybody loved it. After five years enthusiasm has faded, and the P/E is 25.

Price change = 1.12⁵ × 25 ÷ 60 = 1.76 × 0.42 = **0.73**

You have lost **27%**, although the company did everything right.

```visual
{"type":"bar","title":"Profit up, price down","unit":"number","x":["Profit per share","Share price"],"series":[{"name":"At the start","values":[100,100]},{"name":"After five years","values":[176,73]}],"caption":"Profit grows by 12% a year. The P/E falls from 60 to 25."}
```

The price you pay is part of the quality of an investment.

## Traps

1. **Cyclical companies.** Steel, cement and cars earn a lot in good years. Then the P/E looks low, *at the peak*. In bad years it looks high, at the bottom.
2. **One-off profits.** If a building was sold, the profit is too high and the P/E too low.
3. **Losses.** Without profit there is no meaningful P/E.
4. **Forecasts.** A "forward P/E" uses *expected* profits. These are often too optimistic.
5. **Comparing across industries.** Consumer goods at 50 and a power company at 12: both can be normal.

## A few more helpers

- **PEG** = P/E ÷ profit growth. 20 ÷ 15 = 1.3. Around 1 is thought of as reasonable. Very rough.
- **Dividend yield** = dividend ÷ price. ₹12 a year at ₹480 is 2.5%.
- **EV/EBITDA** includes debts and suits comparisons of companies with different loans.

## Worked example: Sneha's comparison table

Sneha compares three food companies.

| | Sunrise | Moon | Star |
|---|---|---|---|
| P/E | 20 | 9 | 64 |
| Profit growth, 5 years | 11% | −4% | 19% |
| ROCE | 19.7% | 8% | 31% |
| Debt ÷ equity | 0.36 | 1.6 | 0.1 |
| Cash ÷ profit | 1.1 | 0.5 | 1.0 |

- **Moon** looks cheap. But profit is falling, debt is high and little cash comes in. It is cheap *for a reason*. This is called a **value trap**.
- **Star** is the best business. But the price expects many more years of 19% growth. If one is weaker, the price can fall sharply.
- **Sunrise** is neither the best nor the cheapest. The parts fit together.

Sneha puts Sunrise on her list, writes next to Star "interesting at P/E 35", and crosses out Moon. A ratio did not make the decision. It asked the right questions.

## Questions people ask

**Is a P/E below 15 a buy signal?** No. It is a reason to ask *why*.

**Where do I find these numbers?** On exchange websites and in many free tools. Calculate them yourself once, and you will notice errors.

**Can a P/E be negative?** If a company makes a loss, the calculation gives a negative number. It has no meaning. Look at sales, cash and the path to profit instead.

**Is there one best ratio?** No. If you want only two: ROCE over ten years for the quality, and P/E compared with its own history for the price.

**What is the P/E of the Nifty 50?** It is published every day. Long-term it has often been around 18 to 25. It says little about next year.

## Common mistakes

- **Buying the lowest P/E** on a list.
- **Looking at ROE without debt.**
- **Mixing single and consolidated profits.**
- **Believing in precision.** Value is a range and not a number.

## Try this today

Take a company from your list. Look up price, EPS and equity per share. Work out P/E and P/B yourself. Then compare the P/E with the average of the last five years.

## Key takeaways

- P/E shows what you pay for one rupee of profit.
- P/B is mainly useful for banks and companies with large assets.
- ROE can be inflated by debt, so check ROCE as well.
- Even an excellent company can be too expensive.
- Cheap often has a reason. Look for it first.
$md$
WHERE slug = 'valuation-ratios-pe-pb-roe-and-roce';

UPDATE lessons SET
  title = 'Dividends, Bonus Shares, Splits, Rights and Buybacks',
  description = 'What companies do with their shares, which of it makes you richer, and which only looks like a gift.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
One morning your app shows: −50%. Your heart stops. Then you read the news: "Bonus issue 1:1". You have twice as many shares, each worth half. Nothing has happened to your money.

Companies often do things with their shares that look dramatic. After this lesson you will know which of them matter.

## Dividend: the company pays you

Sunrise pays ₹5 per share. You own 200 shares and receive **₹1,000**.

Is it a gift? No. The money was in the company before, and it belonged to you as an owner. Now it is in your bank account. On the **ex-date**, the share price normally falls by about the amount of the dividend.

**Example:** price ₹400, dividend ₹20. On the ex-date the share opens at about ₹380. You have ₹380 + ₹20 = ₹400, and you owe tax on the ₹20.

That is why it makes no sense to buy a share the day before, "to catch the dividend".

**Tax:** dividends are added to your income. If a company pays you more than ₹10,000 in a year, it usually deducts 10% in advance (TDS).

**Dividend yield** = yearly dividend ÷ price. An unusually high value of 9% or more is often a *warning*: the price has fallen because people expect that the dividend will be cut.

## Important dates

```visual
{"type":"flow","title":"Who gets the dividend?","steps":[{"title":"Announcement","text":"The company names the amount and dates"},{"title":"Last day to buy","text":"The working day before the ex-date"},{"title":"Ex-date","text":"If you buy from now on, you do not get it"},{"title":"Record date","text":"Who is in the register? Often the same day"},{"title":"Payment","text":"Within about 30 days, to your bank account"}]}
```

## Split: the same pizza, more slices

A share has a **face value**, for example ₹10. In a split of 1 into 5, one share with a face value of ₹10 becomes five of ₹2.

| | Before | After |
|---|---|---|
| Shares | 100 | 500 |
| Price | ₹1,200 | ₹240 |
| **Value** | **₹1,20,000** | **₹1,20,000** |

Why do companies do it? So that one share is affordable for small investors and more trading takes place.

## Bonus shares: also only slices

"Bonus 1:1" means one new share free for each old one. It sounds like a present. But the company has only moved a figure from one line of its balance sheet to another. 100 shares at ₹1,200 become 200 at ₹600.

**For tax, bonus shares have a purchase price of ₹0**, and their holding period starts when they are allotted. This matters when you sell them.

A bonus can be a *signal* that the management is confident. It does not change the value.

```visual
{"type":"bar","title":"Your value before and after a 1:1 bonus","unit":"inr","x":["Before","After"],"series":[{"name":"100 shares at ₹1,200 → 200 at ₹600","values":[120000,120000]}]}
```

## Rights issue: the company asks for money

The company needs money and offers you new shares, often at a discount. "1:4 at ₹300" means that for every four shares, you may buy one at ₹300.

You have three options:
1. **Buy**, if you believe in the plan.
2. **Sell the right** on the exchange during the time allowed.
3. **Do nothing.** Then the right *expires*, and you lose its value. This is the worst option.

Ask what the money is for. A new factory? Good. Old debts? Be careful.

## Buyback: the company buys its own shares

The company offers to buy back some shares, often above the current price. After that there are fewer shares, and each remaining one gets a larger part of the profit.

**Example:** profit ₹100 crore, 10 crore shares: EPS ₹10. After a buyback of 1 crore shares: 100 ÷ 9 = **₹11.11**. That is 11% more per share, without the business having grown.

**Tax since 1 April 2026:** you pay tax only on your *gain*, as with a normal sale. (Between October 2024 and March 2026, the whole payment was treated as a dividend.) So old articles on this are often wrong.

A buyback is good if the share is cheap and the company has money to spare. It is bad if it takes on debt for it or only wants to support the price.

## Mergers and demergers

- **Merger:** you receive shares of the new company in a fixed ratio.
- **Demerger:** a part becomes a company of its own. You then hold shares in both. Your purchase price is divided between them. The company publishes the ratio. Keep that letter for tax.

## What really makes you richer?

| Action | Value on that day | What counts |
|---|---|---|
| Dividend | Unchanged, before tax | Can the company afford it? |
| Split, bonus | Unchanged | Nothing |
| Rights issue | Depends on whether you act | What is the money for? |
| Buyback | Slightly up or down | Price and source of the money |

## Worked example: Deepak's strange year

Deepak owns 100 shares of a company, bought at ₹800 = ₹80,000.

- **March:** dividend of ₹8 per share: **₹800**. In the 20% slab he pays about ₹166 in tax.
- **June:** a 1:1 bonus. He now has 200 shares. The app shows "−50%" for two days, until it has been corrected.
- **September:** a split of ₹10 into ₹5. Now he has **400** shares.
- **December:** price ₹235. Value: 400 × ₹235 = **₹94,000**.

His colleague says, "You're lucky, four times as many shares!" Deepak works it out: ₹94,000 + ₹800 − ₹80,000 = **₹14,800** gain, or 18.5%. It comes from the company's rising profit. The bonus and the split did nothing for it.

To compare old prices with new ones, he has to divide the old ones by 4. His ₹800 correspond to ₹200 today.

## Questions people ask

**Do I have to do something for a dividend or bonus?** No. Both arrive automatically, if your bank account and PAN are correct in the demat account.

**What about old dividends that nobody claimed?** After seven years, dividends and often the shares go to a government fund, the **IEPF**. You or your heirs can claim them back.

**Is a company without a dividend bad?** No. If it earns 25% on every rupee it keeps, you should be glad that it keeps it.

**Can I buy cheaply before a bonus?** The price usually rises when the bonus is announced and not when it is paid. There is nothing free here.

## Common mistakes

- **Buying for a bonus or split.**
- **Panicking at the "−50%"** in the app.
- **Letting a right expire.**
- **Chasing the highest dividend yield.**

## Try this today

Look in your bank statement or demat account for a dividend from the past year. Compare it with the price of the share. What is the yield?

## Key takeaways

- A dividend moves money from the company to you, and it is taxed.
- Splits and bonus shares only cut the pizza into more slices.
- With a rights issue, you must act or sell the right.
- A buyback raises the profit per share. Since April 2026, only your gain is taxed.
- In the long run, only the growing profit makes you richer.
$md$
WHERE slug = 'corporate-actions-dividends-splits-and-buybacks';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'stocks'),
  'IPOs: How Companies Come to the Stock Market',
  'how-ipos-work',
  'Why companies go public, how to apply, how allotment works, and how to read the prospectus without being dazzled.',
  $md$
"Oversubscribed 87 times!" "Listing gain of 60% expected!" When a well-known company goes to the stock market, the whole country talks about it. People who have never owned a share open a demat account.

Behind the excitement is a simple process, and one uncomfortable question: *why are the owners selling now?*

## What is an IPO?

IPO stands for **initial public offering**. A company sells shares to the public for the first time. After that they are traded on the exchange.

There are two kinds of shares in an IPO:

- **Fresh issue:** new shares. The money goes *into the company*, for factories, loans or growth.
- **Offer for sale (OFS):** existing owners sell their shares. The money goes to *them*. The company gets nothing.

Many IPOs are a mixture. If 90% is OFS, early investors want to cash in. That is allowed. But you should know it.

```visual
{"type":"share","title":"An example: where does ₹1,000 crore go? (₹ crore)","unit":"number","parts":[{"name":"To the old owners (OFS)","value":700},{"name":"To the company (fresh issue)","value":300}]}
```

## The process

```visual
{"type":"flow","title":"From the plan to the first trade","steps":[{"title":"Draft prospectus","text":"SEBI and the public can read it"},{"title":"Price band","text":"For example ₹380 to ₹400"},{"title":"Three days for applications","text":"Usually by UPI"},{"title":"Allotment","text":"Decided within about a day"},{"title":"Listing","text":"Three working days after the end"}]}
```

## How to apply

1. You need a demat account and a bank account or UPI ID **in your own name**.
2. In your broker's or bank's app, choose the IPO and the number of **lots**. A lot is the smallest amount, usually ₹14,000 to ₹15,000 for normal IPOs.
3. Choose **"cut-off"**. This means: "I accept the final price." Otherwise, you may miss out.
4. Approve the request in your UPI app.

Your money stays in your account and is only **blocked** (this is called ASBA). You even continue to earn interest. If you get no shares, it is released.

**Groups:** in the *retail* group, you can apply for up to **₹2 lakh**. In many IPOs this group gets at least 35% of the shares. Large investors have their own groups.

## Why you often get nothing

If there are more applications than shares, a **draw** decides. Everybody in the retail group who is successful gets *one lot* as far as possible.

**Example:** there are 1,00,000 lots for retail investors and 18,00,000 applications. Your chance is 1 in 18, or about **5.6%**. Applying for five lots does not help you, because each application counts only once.

Several applications with the same PAN are *all* rejected. Family members can apply, each with their own PAN, demat and bank account, and with their own money.

This brings an unpleasant logic: you nearly always get shares in the IPOs that **nobody wants**, and rarely in the popular ones.

## The grey market

Before the listing, people talk about the **GMP** (grey market premium). It is an unofficial trade, without rules and supervision. Numbers can be invented to attract buyers. It is not a forecast. Leave it alone.

## Listing day and after

Some IPOs jump on the first day. Others fall below the issue price. The newspapers write about the first kind.

What happens later? Many studies from many countries found that new companies did *worse* than the market on average over the following three to five years. There are good reasons:

- The owners choose a time when prices are *high*.
- Companies look their best shortly before the sale.
- After some months, a ban on sales (**lock-in**) ends for early investors. Then many shares can come onto the market.

You never have to buy at the IPO. A good company will also be on the exchange next year, with four more quarterly reports, and often cheaper.

## Reading the prospectus in 30 minutes

The **RHP** has 400 pages. Read these:

1. **Objects of the offer:** what is the money for? "General corporate purposes" for a large part is vague.
2. **Fresh issue or OFS?**
3. **Risk factors:** the *first ten*. The company has to be honest here.
4. **Profit and cash flow** over three years. Did the profit appear suddenly in the last one?
5. **Comparison with similar companies:** P/E, growth, debt.
6. **What did early investors pay?** If somebody bought at ₹60 a year ago and you are to pay ₹400, ask why.

## Small company (SME) IPOs

They run on special platforms with easier rules. The minimum is **₹2 lakh** at present. In December 2026, SEBI decided to lower it to ₹1 lakh, but the change still has to take effect. Trading is thin, information is limited, and there have been cases of manipulation. Not for beginners.

## Worked example: Ishita looks closely

An online shop goes public at ₹400. Everybody in the office applies. Ishita opens the RHP.

- 78% is OFS. Two large funds are selling.
- Loss in years 1 and 2, small profit in year 3, mainly because of lower advertising.
- Cash from operations: negative for all three years.
- P/E: 190. Similar companies: 45 to 70.
- A year ago, one fund paid ₹155 per share.

She does not apply. On the first day the share rises to ₹520. Her colleagues laugh, and three of them have one lot each. Eight months later, after the end of the lock-in and two weak quarters, it stands at ₹265.

It could have gone differently. But Ishita had not been guessing. She had a reason. And she keeps the company on her list: "Look again when cash flow is positive."

## Questions people ask

**Is an IPO safer because SEBI approved it?** SEBI checks whether the information is *complete*, and not whether the company is good or the price fair.

**When do I get my money back without an allotment?** The block is usually lifted within a few days of the end.

**What happens if I sell on the first day?** The gain is short-term: 20% tax plus cess.

**What does "oversubscribed 87 times" mean?** Much demand. Large investors often apply for more than they want, because they expect to receive only a part. It is no proof of quality.

## Common mistakes

- **Applying to every IPO**, like a lottery.
- **Looking at the GMP** instead of the prospectus.
- **Borrowing money** for a larger application.
- **Buying on the first day at any price**, because there was no allotment.

## Try this today

Look at an IPO from two years ago that everybody talked about. What was the issue price, what does the share cost today, and what did the Nifty 50 do in the same time?

## Key takeaways

- With a fresh issue the company gets the money, and with an OFS the old owners do.
- Your money is only blocked until the allotment.
- In popular IPOs a draw decides, and more lots do not improve your chance.
- The grey market premium is not a reliable sign.
- You can always buy later, when more is known.
$md$,
  'INTERMEDIATE', 6, 7, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'stocks'),
  'Reading a Price Chart Without Pretending to See the Future',
  'reading-a-price-chart-without-predicting',
  'What charts honestly show, what they do not, and how to avoid the tricks that scales and time frames play on you.',
  $md$
People love charts. They look scientific. A line goes up, somebody draws an arrow, and it seems clear where it is heading. But a price chart shows only one thing with certainty: **what other people paid in the past**.

That is useful. You can learn a lot from it, as long as you do not ask it the wrong question.

## The building blocks

**Line chart:** one point per day, usually the closing price. It is best for a long-term view.

**Candlestick chart:** each candle shows four prices for one period.

| Part | Shows |
|---|---|
| Body | Opening and closing price |
| Upper line | Highest price |
| Lower line | Lowest price |
| Colour | Green: closed higher than it opened. Red: lower |

**Volume:** the columns at the bottom. How many shares were traded? A jump of 8% with high volume means that many people took part. With tiny volume, it can be a coincidence.

## What a chart really tells you

1. **How rough was the ride?** How deep were the falls? How long did they last? *Could you have stood it?*
2. **Is it more nervous than others?** Compare with the index.
3. **When did something happen?** A sudden jump leads you to the news.
4. **Where is the price today** compared with the past years? That is no reason to buy, but it is a reason to ask questions.

## Three ways in which charts deceive

### 1. The time frame

The same share, three pictures: down 6% in a week, up 20% in a year, down 30% in five years. Each one is *true*. In an advert you will see the prettiest.

**Always look at the longest period first.**

### 2. The axis

If the vertical axis begins at ₹980 instead of ₹0, a movement from ₹990 to ₹1,010 looks like a rocket. It is 2%.

### 3. Rupees instead of percent

From ₹100 to ₹200 is +100%. From ₹1,000 to ₹1,100 is +10%. On a normal chart both steps look *the same size*. For long periods, choose the **logarithmic** scale ("log"). There, equal percentages have equal height.

```visual
{"type":"line","title":"Steady growth of 12% a year","unit":"inr","x":["0","5","10","15","20","25","30"],"xLabel":"Years","series":[{"name":"Price","values":[100,176,311,547,965,1700,2996]}],"caption":"On a normal axis it looks as if the price had exploded at the end. In fact it grew by 12% in every single year. On a log scale it would be a straight line."}
```

## Moving averages

A **200-day average** is the average of the last 200 closing prices. It smooths the noise.

- *Useful:* you see the broad direction more easily.
- *Not useful:* as a magic line. It always comes **late**, because it consists only of the past.

"The 50-day line crosses the 200-day line!" sounds dramatic. It says: *in the past weeks prices were higher than in the past months.* You knew that already.

## Support, resistance, patterns

Some people see "support at ₹480" or a "head and shoulders". Two honest remarks:

- Our brain finds patterns *everywhere*, in clouds as well. If you draw a line by tossing a coin 500 times, you will also find trends and shoulders in it.
- If a pattern reliably brought money, many computers would use it until the advantage was gone.

Many studies have tested simple chart rules. After costs and tax, little or nothing was usually left for private investors.

## A small experiment

Toss a coin 20 times. Start at 100. Heads +2, tails −2. Draw the line. Then show it to a friend and ask, "Would you buy this share?" You will get surprisingly detailed answers.

```visual
{"type":"line","title":"A share? No, 20 tosses of a coin","unit":"number","x":["0","2","4","6","8","10","12","14","16","18","20"],"xLabel":"Tosses","series":[{"name":"Level","values":[100,104,104,108,112,112,108,104,108,112,116]}],"caption":"It looks like a trend with a dip and a recovery. It is pure chance."}
```

## How long-term investors use charts

```visual
{"type":"flow","title":"Five minutes with a chart","steps":[{"title":"Longest period","text":"Log scale, 10 years or more"},{"title":"Compare","text":"Add the Nifty 50 (TRI)"},{"title":"Largest fall","text":"How deep, how long?"},{"title":"Look for jumps","text":"What happened then?"},{"title":"Close it","text":"And read the annual report"}]}
```

## Worked example: Varun and the "breakout"

Varun gets a message: "Breakout! Buy above ₹312, target ₹380, stop ₹300!" With it comes a three-month chart with arrows.

He takes his five minutes:

1. **Ten years:** the share was at ₹640 in 2018. It has lost half since then.
2. **Comparison:** the Nifty 50 has more than doubled in the same time.
3. **Largest fall:** 71%, and it has not recovered in eight years.
4. **Jumps:** three times +15% in a day with small volume, each time followed by a slow slide.
5. **Annual report:** debt is rising, cash from operations is negative.

The three-month chart was not forged. It had only been cut out very carefully. Three weeks later the share is at ₹268. The sender of the message had written "target reached" about another tip and never mentioned this one.

It could have risen. But then it would have been luck, and not the arrow.

## And what about professional traders?

There are people who live from trading. They have rules for risk, low costs, fast computers and years of experience. And they are few. The SEBI studies on derivatives show how it goes for most private traders: almost nine out of ten lose. Somebody who sells a chart course for ₹4,999 may be earning more from the course than from trading.

## Questions people ask

**So are charts useless?** No. They show risk, history and mood. They just do not show the future.

**What is an "all-time high"?** The highest price ever paid. A company that grows for decades reaches many of them. It is neither a warning nor a promise.

**Which chart should a beginner use?** A line chart with monthly prices over the longest period available. Everything shorter mainly shows noise.

**What does "52-week high" mean?** The highest price of the past year. It is a fact and not a warning or a signal.

**Should I buy at a round number, such as ₹500?** No reason to. Price levels have no memory. People do, and they are hard to predict.

**Does a falling share always come back?** An *index* has often done so. A single company need not.

## Common mistakes

- **Beginning with the one-month chart.**
- **Overlooking the axis.**
- **Seeing only the patterns that fit** your wish.
- **Buying because "it has fallen so far".**

## Try this today

Open a chart of any company. Look at one month, one year and the maximum, one after another. Write one sentence about each. Do the three sentences tell the same story?

## Key takeaways

- A chart shows what was paid in the past.
- Look at the longest period first, on a log scale and next to the index.
- Time frame and axis can make the same facts look completely different.
- Patterns also appear by pure chance.
- Use charts to feel the risk, and annual reports to judge the business.
$md$,
  'INTERMEDIATE', 6, 8, TRUE
);

UPDATE lessons SET
  title = 'Diversification: Why Many Companies Beat One Favourite',
  description = 'See what spreading your money removes and what it does not, how many shares are enough, and how to spot false diversity.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
In the nineties and later, whole families invested in the company where the father worked. They knew it, they trusted it. When it went well, everyone was proud. When it failed, they lost the job, the savings and the pension at once.

"Don't put all your eggs in one basket" is an old saying. In finance, it can even be measured.

## Two kinds of risk

**Company risk:** the factory burns down, the boss cheats, a product fails. This affects *one* company.

**Market risk:** a world crisis, rising interest rates, a war. This affects *all* of them.

Spreading your money makes company risk almost disappear. Market risk remains. And the important point is: the market pays you, on average, for market risk. **Nobody pays you for company risk**, because you could have avoided it for free.

## How much does it help?

```visual
{"type":"line","title":"More companies, smaller swings","unit":"number","x":["1","2","5","10","20","30","50"],"xLabel":"Number of different companies","series":[{"name":"Swings (one share = 100)","values":[100,81,66,61,58,57,56]}],"caption":"A simple model with equal parts and typical similarity between shares. Real portfolios differ."}
```

- From 1 to 5 companies: a huge step
- From 5 to 20: still useful
- From 30 to 50: hardly any difference

It never falls to zero. What is left is the market risk. Only *other* types of investment, such as bonds, reduce it.

And there is another reason for more companies. In the long run, a small number of excellent shares earns most of the market's return, while many do poorly. If you own only five, you probably do *not* own the excellent ones. With an index you always do.

## False diversity

The number alone does not help.

**Ten shares, one risk:** five banks, two housing lenders, two insurers and a broker. If a credit crisis comes, they all fall together.

**Six funds, the same content:** the same large companies in each.

**Your whole life in one branch:** an IT job, IT shares and a flat in the IT district.

Ask of any two investments, "Which event would hit both?" If you find an answer quickly, they are not very different.

## Spread across what?

| Level | Example |
|---|---|
| **Companies** | 20 or more, or one index fund |
| **Industries** | Banks, consumer goods, health, IT, industry, energy |
| **Sizes** | Mainly large, some medium, few small |
| **Countries** | India and abroad |
| **Types** | Shares, bonds, deposits, some gold |
| **Time** | Monthly purchases instead of a single day |

The fifth line has the strongest effect of all.

## A possible split by industry

For somebody who wants to hold single shares, this is an orientation, *not* a recommendation:

- no industry above 25% to 30%
- at least five to six different industries
- some that people always need (food, medicine, electricity) and some that move with the economy (cars, steel, banks)

## What does diversification cost?

You give up something: the dream of the one hit. Somebody who put everything into *the* share of the decade became rich. We read about them. We do not read about the thousands who put everything into another one.

**A calculation:** you have ₹5,00,000 and one company fails completely.

| Shares in your portfolio | Loss |
|---|---|
| 1 | ₹5,00,000 (100%) |
| 5 | ₹1,00,000 (20%) |
| 20 | ₹25,000 (5%) |
| 50 (index, average weight) | ₹10,000 (2%) |

```visual
{"type":"bar","title":"One company fails. What do you lose of ₹5 lakh?","unit":"inr","x":["1 share","5 shares","20 shares","50 shares"],"series":[{"name":"Loss","values":[500000,100000,25000,10000]}]}
```

With 20 shares, a complete failure is annoying. With one, it is a catastrophe.

## Too much of a good thing

With 60 single shares you have built your own index fund, only with more work, more fees and more tax returns. If you own more than about 25 to 30 companies, you can hardly follow them. Then take the fund.

## Worked example: Gopal opens his eyes

Gopal, 44, is an engineer at a car maker. He is proud of his "well-spread" ₹10,00,000:

| Investment | Amount |
|---|---|
| Shares of his employer | ₹4,00,000 |
| Shares of two car parts companies | ₹2,00,000 |
| Car theme fund | ₹1,00,000 |
| Bank shares (3) | ₹1,50,000 |
| Deposit | ₹1,50,000 |

"Seven positions and a deposit!" He asks the question: *which event would hit several of them?*

A weak year for cars hits his employer, the suppliers, the fund, probably his bonus and perhaps his job. That is **70%** of his money *plus* his income.

His new plan, over two years because of tax:
- employer shares down to 5%
- one broad index fund as the core
- deposit and bonds up to 35%
- the theme fund goes

"But I know the car industry!" says his wife's brother. Gopal answers, "That's why. I already depend on it from nine to six."

## Shares from your employer

Many companies give their staff shares or options. That is good pay, but it is also concentration. A simple rule: when they are yours and you can sell them, ask, "If I had this amount in cash, would I buy these shares today?" If not, sell some of them regularly. A common limit is 5% to 10% of your wealth.

## Questions people ask

**Isn't it better to know a few companies very well?** Some great investors do that, as a full-time job, and still make mistakes. For the rest of us, a wide spread is honest about what we do not know.

**Did diversification help in 2008?** Among shares, only a little, because everything fell. Bonds and gold helped. That is why you need several *types*.

**Should I also spread across brokers?** One is enough for most people, because the shares lie in your demat account. With large sums, a second broker can be handy if one has a breakdown.

**Is one index fund really enough?** For the share part, yes. Together with bonds or deposits, it is a complete portfolio.

**What about crypto as diversification?** It has often fallen together with shares, only much further. That does not make it a good balance.

## Common mistakes

- **Counting names** instead of risks.
- **Too much of your own employer.**
- **"Diversifying" after a crash** from shares into cash.
- **60 small positions** that nobody watches.

## Try this today

Write down your three largest investments and your employer's industry. Is there one event that would hit all four?

## Key takeaways

- Spreading removes the risk of single companies, for which nobody pays you.
- Most of the effect comes from the first 15 to 20 different companies.
- Different names do not mean different risks.
- Only bonds, deposits and gold soften a crash of the whole market.
- Limit shares of your own employer to a small part.
$md$
WHERE slug = 'diversification-portfolio-construction-india';

UPDATE lessons SET
  title = 'How Much of Each Share? Position Sizes and Rules',
  description = 'Set the size of each holding before you buy, limit the damage of being wrong, and know when to add, trim or sell.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 10,
  markdown_content = $md$
Two investors pick the same ten shares. Five do well and five do badly. One of them makes a good profit, the other a loss. How? One had large amounts in the winners, the other in the losers.

"What should I buy?" is asked by everybody. "**How much?**" is asked by few. Yet it often decides the result.

This lesson assumes that you already have an index fund, a buffer and bonds, and *additionally* want to choose shares yourself.

## The framework: core and satellite

```visual
{"type":"share","title":"A possible frame for your share money","unit":"percent","parts":[{"name":"Core: index funds","value":80},{"name":"Single shares","value":17},{"name":"Experiments","value":3}]}
```

- The **core** runs by itself.
- **Single shares**: 8 to 15 companies that you follow.
- **Experiments**: money whose complete loss changes nothing.

If your single shares together fall by 50%, you lose 8.5% of your share money. That can be repaired.

## How large should one position be?

Three simple methods:

**1. Equal parts.** Ten companies, 10% each of the satellite. Honest, because you do not know in advance which will be the best.

**2. By conviction, with limits.** Small, normal, large: 3%, 5%, 8% (of all your share money). Never more than 10%.

**3. By possible loss.** You set how much you can lose on *one* idea.

$$\text{Number} = \frac{\text{Largest loss allowed}}{\text{Purchase price} - \text{Exit price}}$$

**Example:** you have ₹5,00,000 and want to lose at most 1% on an idea = ₹5,000. You buy at ₹200 and would admit your mistake at ₹160.
Number = ₹5,000 ÷ ₹40 = **125 shares** = ₹25,000, i.e. 5% of the portfolio.

If the exit is further away, the position automatically becomes smaller. Risky shares therefore get less money.

*But:* the exit price is not guaranteed. After bad news, a share can open 30% lower. So a cap on the size is needed as well.

## What does one mistake do?

A share falls by **60%**.

| Size of the position | Effect on everything |
|---|---|
| 3% | −1.8% |
| 5% | −3% |
| 10% | −6% |
| 25% | **−15%** |
| 50% | **−30%** |

```visual
{"type":"bar","title":"One share falls by 60%","unit":"percent","x":["3%","5%","10%","25%","50%"],"xLabel":"Size of the position","series":[{"name":"Loss for the whole portfolio","values":[-1.8,-3,-6,-15,-30]}]}
```

Up to 5%, a mistake is a lesson. From 25%, it is a turning point in your life.

## Buying in steps

You need not buy everything on one day. A common way is **thirds**:

1. The first third, when your analysis is done.
2. The second after the next two quarterly reports, if the *business* confirms your reasons.
3. The last third after about a year.

You add because the **business** does what you expected, not because the price has fallen or risen.

## Averaging down: medicine or poison?

A share falls from ₹500 to ₹300. "I'll buy more, then my average is lower!" Your average falls, yes. But the question is a different one: *would I buy this share today if I did not own it?*

- **Yes**, because the business is healthy and the whole market fell: possible, up to your limit.
- **No**, because the reasons have changed: then adding only makes the mistake larger.

A fixed upper limit protects you from putting your whole savings into a dying company step by step. That is how many of the largest private losses happened.

## When to trim, when to sell?

**Trim** when a position has grown beyond your limit, for example from 5% to 13%. Bring it back to 8% or 10%. You may leave winners some room, but you should not bet everything on them.

**Sell completely** when:
1. your written reasons are no longer true
2. you find a red flag
3. the price expects miracles
4. you need the money, or have found something *clearly* better

**Not a reason:** "It has already gained 40%." And not: "I'll wait until I'm back at my purchase price." The market does not know your purchase price.

## Rules on half a page

> - Single shares at most 20% of my share money.
> - 8 to 15 companies. No industry above 30%.
> - One position: at most 5% when I buy, at most 10% later.
> - I buy in three steps.
> - Each purchase has a written reason and an exit.
> - Check every quarter: business yes, price no.
> - Once a year I compare the whole with my index fund.

## Worked example: Rhea and Sagar

Both have ₹10,00,000 in shares and the same five ideas. A: +80%, B: +20%, C: 0%, D: −30%, E: −60%.

**Sagar** is "completely convinced" by E: ₹4,00,000. The rest: ₹1,50,000 each.
**Rhea** gives each idea ₹40,000. The other ₹8,00,000 are in an index fund, which gains 10%.

| | Sagar | Rhea |
|---|---|---|
| A (+80%) | ₹2,70,000 | ₹72,000 |
| B (+20%) | ₹1,80,000 | ₹48,000 |
| C (0%) | ₹1,50,000 | ₹40,000 |
| D (−30%) | ₹1,05,000 | ₹28,000 |
| E (−60%) | ₹1,60,000 | ₹16,000 |
| Index | – | ₹8,80,000 |
| **Total** | **₹8,65,000** | **₹10,84,000** |

The same five ideas. Sagar has lost 13.5%, and Rhea has gained 8.4%. She was not cleverer. She just did not act as if she *knew*.

## Keep the score honestly

Once a year, write down:

- the result of your single shares, *including* the ones you sold, after costs and tax
- the result of the same money in the index fund
- the hours you spent

If you are behind after five years, you have bought an expensive hobby. That is all right, if you enjoy it. But then keep it small.

## Questions people ask

**What is a stop-loss, and should I use one?** An automatic sale at a set price. For long-term investors, written reasons are better, because a short dip sells good companies too.

**Is 5% not too little to become rich?** Your wealth comes from saving, time and the core. Single shares are the spice.

**How do I start with ₹50,000?** With the index fund. Below about ₹3 to ₹5 lakh of share money, single shares hardly make a difference.

## Common mistakes

- **The largest amount in the strongest feeling.**
- **Adding without a limit** when prices fall.
- **Selling winners quickly and keeping losers.**
- **Never comparing with the index.**

## Try this today

Work out for each of your holdings: what share of the total is it? What would be left if the largest one fell by 60%?

## Key takeaways

- The size of a position often matters more than the choice.
- At most 5% when you buy and 10% later is a sensible limit.
- Add only when the business confirms your reasons.
- Sell when the reasons are gone, not because of your purchase price.
- Compare yourself honestly with your index fund each year.
$md$
WHERE slug = 'portfolio-construction-and-position-sizing';

UPDATE lessons SET
  title = 'Your Own Worst Enemy: The Mind Traps of Investing',
  description = 'Recognise the feelings that make investors buy high and sell low, and build simple barriers against them.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 11,
  markdown_content = $md$
If investing were a question of intelligence, professors would be the richest people. But the greatest danger is not in the market. It sits in front of the screen and has a pulse.

Our brain was made for a world with tigers and berries. If everybody runs, run too. If you find something sweet, eat it now. In the stock market, both are expensive.

## The gap

A fund earns 12% a year over 15 years. Its average investor earns 9%. The difference does not come from fees. It comes from *when* people bought and sold.

₹10,00,000 over 15 years:

- the fund: **₹54.7 lakh**
- its average investor: **₹36.4 lakh**

```visual
{"type":"bar","title":"The price of bad timing","unit":"inr","x":["The fund, 12%","Its investors, 9%"],"series":[{"name":"₹10 lakh after 15 years","values":[5474000,3642000]}],"caption":"An illustration. Studies find such a gap in many countries. Its size varies a lot."}
```

₹18 lakh, lost through feelings.

## Trap 1: Losses hurt twice

Losing ₹1,000 hurts about twice as much as gaining ₹1,000 feels good. This is **loss aversion**. The results:

- We sell *winners* too early, to secure the good feeling.
- We keep *losers* too long, to avoid admitting the pain.
- We sell in a crash, to make it stop.

**Barrier:** Ask of each share, "Would I buy it today?" And look less often. If you check daily, you see red on almost half of the days. If you check once a year, in far fewer.

## Trap 2: The herd

If everybody is getting rich, standing aside feels stupid. **FOMO**, the fear of missing out, drives people into the market at the very top. In a crash, the herd runs the other way.

**Barrier:** when your hairdresser, your uncle and your phone all recommend the same thing, wait 30 days. Good investments will still be there.

## Trap 3: Yesterday continues for ever

After three good years, we believe in a fourth. After a crash, we believe that it will never end. This is **recency bias**. People like to buy *last* year's best fund.

**Barrier:** look at the longest chart you can find. And increase your SIP by your calendar, not by the news.

## Trap 4: I already know that

Once we have bought, we collect only confirmations. We follow people who share our opinion. This is **confirmation bias**.

**Barrier:** before each purchase, write down *three reasons against it*. If you find none, you have not looked.

## Trap 5: I'm better than the others

Most drivers think they drive better than average. Most investors too. **Overconfidence** leads to positions that are too large and too much trading. In a well-known study of tens of thousands of private accounts, those who traded the *most* earned clearly the *least*.

After a lucky hit, this is especially dangerous. Luck feels just like skill.

**Barrier:** keep a list of *all* your decisions, with the reason. After two years, read it.

## Trap 6: The anchor

"I paid ₹800, so it must get back to ₹800." The market does not know your ₹800. We hold on to a number that means nothing. Highs work the same way: "It was at ₹1,500 once!"

**Barrier:** cover the purchase price in your app with your thumb. Then decide.

## Trap 7: Throwing good money after bad

You have lost ₹60,000 and put in another ₹40,000 "to rescue it". The first money is gone, whatever you do (**sunk cost**). Only the question about the ₹40,000 is open: is this the best place for it?

## The cycle of feelings

```visual
{"type":"flow","title":"How it feels, and what it usually is","steps":[{"title":"Hope","text":"\"This could go well\""},{"title":"Excitement at the top","text":"\"I should have bought more\": the highest risk"},{"title":"Denial","text":"\"Just a small dip\""},{"title":"Panic at the bottom","text":"\"Out, at any price\": often the lowest price"},{"title":"Regret","text":"\"Never again\", while prices recover"}]}
```

If an investment *feels* comfortable, it is often already expensive.

## Build barriers, not willpower

Willpower fails at 11 at night. Barriers do not.

1. **Automate:** SIPs run without asking you.
2. **Write down rules:** the one-page policy.
3. **48-hour rule:** no sale or purchase outside your plan before two nights have passed.
4. **Fewer looks:** delete the app from your home screen, switch off price alerts.
5. **A second signature:** agree with your partner or a friend that you will call before large decisions.
6. **A play account:** 3% to 5% for the itch in your fingers.

## Worked example: two sisters in the same crash

The market falls by 34%. Both have ₹6,00,000 in the same index fund. It becomes ₹3,96,000.

**Mira** has price alerts on her phone and is in three groups. On the worst day she sells. "I'll get back in when things calm down." Five months later the market has already risen by 30%. Now it feels safe again, and she buys back. When the market reaches its old level, she has about **₹4,60,000**.

**Nila** has written a rule: "In a crash I do nothing for 30 days, and then I call Mira." She swears, bakes a cake and leaves everything as it is. When the market is back at its old level, she has **₹6,00,000** again. And her SIPs in the bad months have earned a little extra.

They knew exactly the same about shares. The difference of ₹1,40,000 was a rule on a piece of paper.

## Check yourself

Which of these have you done in the past two years?

- Sold a share just because it was in profit
- Held on to a loser "until it is back"
- Bought something because friends earned money with it
- Checked prices more than once a day for a week
- Not told anyone about a loss

Almost everybody finds at least one. The people who say "none" are in trap 5.

## Questions people ask

**Can I train these feelings away?** Hardly. Professionals have them too. But you can arrange things so that they decide less.

**Is it always wrong to sell in a crash?** Not if you need the money soon. Then it should not have been in shares. For long-term money, it has usually been expensive.

**When does trading become an addiction?** If you hide losses, borrow money or cannot sleep, please talk to someone. Tele-MANAS on **14416** is free and available around the clock.

## Common mistakes

- **Thinking that only others are affected.**
- **Making rules in the middle of a crisis.**
- **Confusing activity with control.**
- **Judging a decision only by its result.** A good decision can have bad luck.

## Try this today

Switch off all price alerts on your phone for one month. Notice how often you want to look, and what for.

## Key takeaways

- Bad timing usually costs more than bad funds.
- Losses hurt about twice as much as gains please, and that leads to wrong sales.
- What feels comfortable is often expensive already.
- Rules, automation and waiting times are stronger than willpower.
- Your purchase price does not matter to the market.
$md$
WHERE slug = 'behavioral-traps-stock-investing';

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
    s := 'getting-started-with-stock-market-investing';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'A company has 2,00,000 shares. You own 1,000. How much of the company is yours?',
        '1,000 ÷ 2,00,000 = 0.5%.',
        2, ARRAY['1%', '0.5%', '5%', '0.05%']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Company A has 10 crore shares at ₹50, and company B has 1 crore shares at ₹400. Which one costs more as a whole?',
        'A: ₹500 crore. B: ₹400 crore. The price per share alone says nothing.',
        1, ARRAY['Company A', 'Company B', 'Both the same', 'It cannot be calculated']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What moves share prices most over many years?',
        'In the short run it is mood. In the long run, prices follow profits.',
        4, ARRAY['The weather', 'The logo', 'The number of tips', 'The profits of the business']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Why should you write down why you buy a share?',
        'When the price falls, the note tells you whether your reason is still true.',
        3, ARRAY['Because the exchange requires it', 'To avoid tax', 'So that later you can decide by facts and not by mood', 'To get a dividend']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What should a beginner leave alone completely?',
        'By far the most individual traders lose money there.',
        2, ARRAY['An index fund', 'Futures and options', 'Reading annual reports', 'Delivery purchases']);

    s := 'how-stock-orders-and-exchanges-work';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the price on your screen?',
        'The next trade depends on the buyers and sellers who are there now.',
        4, ARRAY['A guaranteed price for you', 'The price of tomorrow', 'The value fixed by the government', 'The price of the last trade']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Sellers offer 100 shares at ₹200 and 100 at ₹204. You place a market order for 200. What do you pay on average?',
        '100 × ₹200 + 100 × ₹204 = ₹40,400. Divided by 200 = ₹202.',
        3, ARRAY['₹200', '₹204', '₹202', '₹201']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What does T+1 mean?',
        'T is the trade day. Settlement follows on the next working day.',
        2, ARRAY['You must hold the share for one year', 'Shares and money change hands one working day after the trade', 'One percent tax', 'The exchange opens an hour later']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A small share has hit its lower price limit for five days. What is the problem?',
        'At the lower limit, sellers wait in a queue. Low volume is a serious risk.',
        1, ARRAY['There are hardly any buyers, so you may not be able to sell', 'It becomes cheaper to buy a house', 'You get a dividend', 'The company pays the difference']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does "zero brokerage" not include?',
        'The other charges make a round of buying and selling cost about a quarter of a percent.',
        4, ARRAY['The name of the broker', 'The number of shares', 'Your bank balance', 'Taxes, exchange charges and demat charges']);

    s := 'fundamental-analysis-read-company-financial-health';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Profit has risen for four years, but hardly any cash comes in. What does this suggest?',
        'Profit is partly an opinion. Cash in the bank is a fact.',
        2, ARRAY['The company is excellent', 'Be careful, because customers may not be paying or profits may be overstated', 'The company pays no tax', 'The share is cheap']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Operating profit is ₹90 crore and interest ₹15 crore. What is the interest cover?',
        '₹90 crore ÷ ₹15 crore = 6. The profit could fall a lot before interest becomes a problem.',
        1, ARRAY['6', '75', '0.17', '105']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which one is real protection against competitors?',
        'High switching costs keep customers even when others are cheaper.',
        4, ARRAY['A nice office', 'Friendly employees', 'A new logo', 'Customers who find it hard to switch']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why is a large pledge of promoter shares a warning?',
        'The shares serve as security for loans. If the price falls, lenders may sell them.',
        3, ARRAY['It increases dividends', 'It means more employees', 'Falling prices can force their sale and push the price down further', 'It is required by law']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What should you do if you cannot explain how a company earns money?',
        'What you do not understand, you cannot judge or hold through a crisis.',
        2, ARRAY['Buy only a little more', 'Leave it alone', 'Ask a chat group and buy', 'Buy it because it must be clever']);

    s := 'reading-financial-statements-and-annual-reports';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Cash from operations is ₹70 crore, and the company spends ₹45 crore on machines. What is the free cash flow?',
        '70 − 45 = 25.',
        4, ARRAY['₹115 crore', '₹45 crore', '₹70 crore', '₹25 crore']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Assets are ₹800 crore and debts ₹500 crore. How large is equity?',
        'Assets = debts + equity, so equity is 800 − 500.',
        3, ARRAY['₹1,300 crore', '₹500 crore', '₹300 crore', '₹800 crore']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Sales are ₹730 crore, and customers owe ₹120 crore. How many days do they take to pay on average?',
        '120 ÷ 730 × 365 = 60.',
        2, ARRAY['120 days', '60 days', '30 days', '365 days']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A company reports a high profit but negative cash from operations for three years. What does that suggest?',
        'This is one of the strongest warning signs in a report.',
        1, ARRAY['The profit has not arrived as money', 'The company has no customers', 'It pays high dividends from cash', 'Everything is in order']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which statement is a photo of a single day?',
        'The other two cover a whole period.',
        4, ARRAY['The profit and loss account', 'The cash flow statement', 'The press release', 'The balance sheet']);

    s := 'valuation-ratios-pe-pb-roe-and-roce';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A share costs ₹360 and the profit per share is ₹15. What is the P/E?',
        '₹360 ÷ ₹15 = 24.',
        2, ARRAY['15', '24', '345', '0.04']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Why can ROE be misleading?',
        'With less equity, the same profit gives a higher ROE. ROCE includes the loans.',
        1, ARRAY['High debt can make it look better', 'It ignores profit', 'It is only for banks', 'It includes the share price']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'EBIT is ₹60 crore, equity ₹200 crore and loans ₹100 crore. What is the ROCE?',
        '60 ÷ (200 + 100) = 20%.',
        4, ARRAY['30%', '60%', '12%', '20%']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Profit per share doubles, but the P/E falls from 40 to 20. What happens to the price?',
        'Twice the profit × half the P/E = the same price.',
        3, ARRAY['It doubles', 'It halves', 'It stays the same', 'It rises by 20%']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is a value trap?',
        'A low P/E alone is not a bargain. Falling profits can make it even cheaper.',
        2, ARRAY['A share with a high dividend', 'A share that looks cheap because the business is getting weaker', 'A new tax', 'A very expensive share']);

    s := 'corporate-actions-dividends-splits-and-buybacks';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You own 60 shares at ₹900. The company splits them 1 into 3. What do you have now?',
        'The value stays at ₹54,000. There are only more slices.',
        4, ARRAY['180 shares at ₹900', '60 shares at ₹300', '20 shares at ₹2,700', '180 shares at about ₹300']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A share costs ₹250 and pays a dividend of ₹10. What happens on the ex-date, other things being equal?',
        'The money leaves the company, so the share is worth that much less.',
        3, ARRAY['It opens at about ₹260', 'Nothing', 'It opens at about ₹240', 'It doubles']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You do nothing in a rights issue at a discount. What happens?',
        'Buy or sell the right. Doing nothing is usually the worst choice.',
        2, ARRAY['You receive the shares free of charge', 'The right expires, and you lose its value', 'The company pays you double', 'You lose all your shares']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Profit is ₹120 crore with 12 crore shares. After a buyback there are 10 crore shares. What is the new EPS with the same profit?',
        '₹120 crore ÷ 10 crore = ₹12. Before, it was ₹10.',
        1, ARRAY['₹12', '₹10', '₹120', '₹1.20']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is the purchase price of bonus shares for tax?',
        'The full sale price of bonus shares counts as gain. Their holding period starts at allotment.',
        4, ARRAY['The highest price of the year', 'The face value times ten', 'The price of the original shares', 'Zero']);

    s := 'how-ipos-work';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Who gets the money from an offer for sale (OFS)?',
        'Only a fresh issue brings money into the company.',
        2, ARRAY['The company', 'The existing owners who are selling', 'SEBI', 'The new employees']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What happens to your money when you apply through UPI?',
        'The amount stays in your bank account until the allotment.',
        1, ARRAY['It is blocked and released if you get no shares', 'It is sent to the company at once', 'It is lost if you get no shares', 'It is doubled']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'There are 50,000 retail lots and 10,00,000 applications. What is the chance of one lot, roughly?',
        '50,000 ÷ 10,00,000 = 5%.',
        4, ARRAY['50%', '20%', '0.5%', '5%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What does SEBI''s review of an IPO mean?',
        'SEBI does not judge the quality of the company or the price.',
        3, ARRAY['That the price is fair', 'That you will make a profit', 'That the required information was given', 'That losses will be refunded']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why can waiting a year after the IPO be sensible?',
        'More reports are available, and the pressure from the end of the lock-in is over.',
        2, ARRAY['Shares always become free', 'You will know more, and early owners can then have sold their shares', 'The tax falls to zero', 'IPO shares may not be sold before']);

    s := 'reading-a-price-chart-without-predicting';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does a price chart show with certainty?',
        'Everything beyond this is interpretation.',
        4, ARRAY['The price next month', 'The profit of the company', 'The right time to buy', 'The prices that were paid in the past']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Why use a logarithmic scale for a 20-year chart?',
        'From 100 to 200 and from 1,000 to 2,000 are both +100% and look the same.',
        3, ARRAY['It makes losses invisible', 'It shows dividends', 'Equal percentage changes have equal height', 'It predicts better']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'An advert shows a chart that begins at ₹995 and ends at ₹1,010. It looks steep. How large is the rise?',
        '₹15 ÷ ₹995 = 1.5%. The axis did not start at zero.',
        2, ARRAY['About 15%', 'About 1.5%', 'About 50%', '100%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What is a weakness of a 200-day average?',
        'It smooths the past and cannot see a turn in advance.',
        1, ARRAY['It reacts late, because it contains only past prices', 'It includes future prices', 'It is secret', 'It works only on Mondays']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does the coin experiment teach?',
        'Our brain finds patterns even where there are none.',
        4, ARRAY['Coins are better than shares', 'Prices always rise after a fall', 'Every pattern is reliable', 'Chance can look like a trend']);

    s := 'diversification-portfolio-construction-india';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Which risk does not disappear even with 100 different shares?',
        'Company risks cancel out. Market risk remains.',
        2, ARRAY['Fraud in one company', 'A crisis that hits the whole market', 'A fire in one factory', 'A failed product']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You have ₹8,00,000 in 20 equal positions. One company fails completely. How much do you lose?',
        '₹8,00,000 ÷ 20 = ₹40,000, or 5%.',
        1, ARRAY['₹40,000', '₹8,00,000', '₹4,000', '₹1,60,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Which portfolio is really spread?',
        'Different types react to different events.',
        4, ARRAY['Eight different banks', 'Five Nifty 50 funds', 'Shares of your employer and its suppliers', 'A broad index fund, government bonds and some gold']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Why is it risky to hold many shares of your own employer?',
        'If the company gets into trouble, both can disappear at the same time.',
        3, ARRAY['It is forbidden', 'Such shares pay no dividends', 'Job and savings depend on the same company', 'They cannot be sold']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'From which point does adding more companies hardly help?',
        'The largest effect comes at the beginning. After that, a fund is simpler.',
        2, ARRAY['From 2', 'From about 20 to 30', 'From 3', 'From 500']);

    s := 'portfolio-construction-and-position-sizing';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'A position is 8% of your portfolio and falls by 50%. What is the effect on the whole?',
        '8% × 50% = 4%.',
        4, ARRAY['−8%', '−50%', '−0.4%', '−4%']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'You want to lose at most ₹6,000. Purchase price ₹150, exit ₹120. How many shares can you buy?',
        '₹6,000 ÷ ₹30 = 200 shares.',
        3, ARRAY['40', '50', '200', '6,000']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'A share has fallen by 40%. Which question is the right one?',
        'The market does not know your purchase price. Only the business today counts.',
        2, ARRAY['How do I get back to my purchase price?', 'Would I buy it today if I did not own it?', 'What does the chat group say?', 'How can I borrow to buy more?']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'A share has grown from 5% to 14% of your portfolio. What do sensible rules say?',
        'One company should not decide your future, even if it has done well.',
        1, ARRAY['Trim it to your limit', 'Double it', 'Sell everything else', 'Ignore it for ever']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What is the best yearly test for your own share picking?',
        'Only the comparison of everything, including sold losers, shows whether the effort is worth it.',
        4, ARRAY['Count the winners', 'Look at the best share', 'Ask a friend', 'Compare the result after costs with your index fund']);

    s := 'behavioral-traps-stock-investing';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'You refuse to sell a weak share until it is "back at ₹900", your purchase price. Which trap is this?',
        'Your purchase price says nothing about the future of the company.',
        2, ARRAY['The herd', 'The anchor', 'Diversification', 'Compounding']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'What does loss aversion lead to?',
        'We want to secure good feelings and avoid the pain of a real loss.',
        1, ARRAY['Selling winners too early and keeping losers too long', 'Buying only bonds', 'Better decisions in a crash', 'Lower taxes']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'What helps against confirmation bias?',
        'It forces you to look for what you would rather not see.',
        4, ARRAY['Following only people who agree with you', 'Buying faster', 'Checking the price more often', 'Writing down reasons against a purchase']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why are barriers better than willpower?',
        'Automatic payments and waiting times act before the feeling does.',
        3, ARRAY['They guarantee profits', 'They are required by SEBI', 'They work even when you are tired or afraid', 'They remove market risk']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'Why can a fund earn 12% a year and its average investor only 9%?',
        'The gap comes from the timing of purchases and sales.',
        2, ARRAY['The fund keeps 3% secretly', 'Many buy after rises and sell after falls', 'Investors pay no tax', 'The fund is a fraud']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
