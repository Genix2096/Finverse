-- ============================================================
-- FinVerse — V45: Longer investing basics lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Your First Steps Into Investing: The Complete Beginner''s Guide',
  description = 'What investing is, when you are ready, what you can buy, and a simple first plan without jargon.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Investing looks like a club with secret words. NAV, demat, alpha, bull. People on television shout numbers. So many of us decide, "This is for rich people," and leave everything in a savings account for thirty years.

The truth is much quieter. For most people, good investing is boring, needs one hour a year and can begin with ₹500.

## Saving and investing are different

- **Saving** keeps money safe for the near future. You know what you will have.
- **Investing** puts money to work for the distant future. You do *not* know exactly what you will have, and you are paid for accepting that.

Why accept uncertainty at all? Because of prices. At 6% inflation, ₹1,00,000 under the mattress buys only what ₹31,000 buys today, after 20 years. Safe deposits roughly keep up. To get ahead, some of your money has to grow faster.

Here is what ₹1,00,000 becomes at different steady rates:

| Yearly rate | 5 years | 10 years | 20 years |
|---|---|---|---|
| 4% | ₹1.22 lakh | ₹1.48 lakh | ₹2.19 lakh |
| 7% | ₹1.40 lakh | ₹1.97 lakh | ₹3.87 lakh |
| 10% | ₹1.61 lakh | ₹2.59 lakh | ₹6.73 lakh |

In the first years, the difference is small. After 20 years it is huge. That is why investing is a matter of time.

```visual
{"type":"calculator","name":"compounding","title":"Try it with your own numbers","caption":"Shows a steady return. Real investments rise and fall on the way."}
```

## Are you ready?

```visual
{"type":"flow","title":"Tick these off first","steps":[{"title":"No costly debt","text":"Card balances and app loans are gone"},{"title":"Emergency fund","text":"At least three months of essentials"},{"title":"Insurance","text":"Health cover, and life cover if others depend on you"},{"title":"Time","text":"You will not need this money for five years or more"}]}
```

If one is missing, start there. Paying off a card at 42% is better than any investment in the world.

## What can you buy?

**Shares (equity):** you own a tiny part of a company. Over long periods they have grown the most, with large falls on the way.

**Bonds and deposits (debt):** you lend money and receive interest. Calmer, and with lower growth.

**Gold:** pays no income, but often behaves differently from shares.

**Property:** can bring rent and gains. It needs a lot of money, and you cannot sell one room.

Most beginners do not buy these one by one. They buy a **fund** that holds many at once.

## The easiest beginning

An **index fund** buys the shares of a whole list, for example the 50 largest companies in India. No one tries to guess the winners. So the costs are low, and you own a piece of many businesses with one payment.

A simple first plan:

1. Choose one broad, low-cost index fund.
2. Invest a fixed amount every month, automatically. This is called an **SIP**.
3. Leave it alone for at least five to seven years.
4. Raise the amount once a year.

That's it. You can learn more later, and you should. But this plan is good enough to begin with, and many people never need another one.

## What to expect

Expect your investment to be **down** at some point. That is not a sign of a mistake. In 2008, large Indian shares lost more than half of their value. In early 2020 they fell by almost 40% within weeks. Both times, those who sold made the loss real. Those who waited saw prices recover, after months in 2020 and after some years following 2008.

Before you invest ₹50,000, imagine reading ₹30,000 on the screen. If that would make you sell, invest less, or keep a larger part in deposits.

Nobody can promise that the future will be like the past. That is why the first rule stands: only money you do not need for years.

## Worked example: Divya begins

Divya is 26 and earns ₹38,000. She has three months of expenses saved and health insurance from her employer. Her plan is ₹3,000 a month in a broad index fund.

- **Month 3:** the value is ₹8,700, less than the ₹9,000 she paid in. She is nervous and reads her own note: "Not before 2033."
- **Year 2:** up 14%. Friends tell her to buy a "hot" share. She doesn't.
- **Year 4:** the market falls by 22%. She continues. The same ₹3,000 now buys more units.
- **Year 7:** she has paid in ₹2,52,000. At an average of 10% a year, she has about **₹3.6 lakh**.

Most of the time she did nothing. That *was* the skill.

## Six rules for a calm investor

1. If you do not understand it, do not buy it.
2. If it promises high, certain returns, it is a lie.
3. Spread your money over many companies.
4. Keep costs low.
5. Decide when you are calm, and follow it when you are not.
6. Compare yourself with your plan and not with your colleague.

## Questions people ask

**How much do I need?** Many funds accept ₹100 to ₹500 a month.

**Is it gambling?** Betting on a share for a week is close to it. Owning hundreds of real businesses for fifteen years is not.

**When is a good moment to start?** When the four boxes above are ticked. Nobody knows the perfect day.

**Should I invest in one fund or several?** One broad fund already holds dozens of companies. A second one is useful only if it adds something different, such as bonds or shares from abroad.

**When do I sell?** When the goal is near. Begin moving the money to a deposit two or three years before you need it, a part at a time.

**Do I need an adviser?** For a simple plan, no. If you want one, choose a person registered with SEBI who is paid by you, and not by the product.

**Can I lose everything?** With one single share, yes. With a broad fund, all the companies would have to fail at once.

## Common mistakes

- **Investing the emergency fund.**
- **Checking the value every day.**
- **Starting with futures and options.** Most individual traders lose money there.
- **Buying ten funds** in the first month.
- **Stopping when prices fall.**

## Try this today

Write one sentence: "I am investing for ______, and I will not need this money before ______." If you can fill in both blanks, you are ready for the next lessons.

## Key takeaways

- Saving protects the near future, and investing builds the distant one.
- First clear costly debt, build a buffer and get insurance.
- One broad, low-cost fund and a monthly payment are enough to begin.
- Falls are normal. Time and patience do the work.
- Never invest money that you may need within five years.
$md$
WHERE slug = 'beginners-complete-guide-to-investing';

UPDATE lessons SET
  title = 'Risk and Return: Understanding the Four Main Types of Investment',
  description = 'Why higher returns always come with something uncomfortable, how the main asset types behave, and why mixing them helps.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
"I want high returns, no risk, and the money whenever I need it." Everybody does. Such an investment does not exist. If someone offers it to you, one of the three is a lie, and you will find out later which one.

Once you accept this, investing becomes much easier. The question is no longer "What is the best?" but "Which discomfort can I live with?"

## What is risk?

Many people say risk and mean "prices go up and down". There is more to it:

- **Ups and downs:** the value moves. Annoying, but often temporary.
- **Permanent loss:** the company fails or the borrower does not pay. The money is gone.
- **Inflation risk:** the money is there, but buys less.
- **Liquidity risk:** it has value, but you cannot sell it now.

A deposit has almost no ups and downs, but it has inflation risk. A share fund has large ups and downs, but over long periods less inflation risk. Each type of investment has *some* risk. You only choose which.

## The four main types

| | Growth over long periods | Biggest worry | Good for |
|---|---|---|---|
| **Cash and deposits** | About the same as prices | Inflation | Less than 3 years |
| **Bonds** | A little above prices | Rates rise, borrower fails | 3 to 7 years, stability |
| **Shares** | The highest in the past | Deep falls | 7 years or more |
| **Gold** | Uneven, with long pauses | No income, wide swings | A small balance |

**Property** is a fifth type for many families. It brings rent and a place to live, but it is large, slow to sell and concentrated in a single address.

## Why do shares pay more?

Because someone has to accept being last. When a company earns money, it pays its workers, suppliers, banks and taxes first. The owners get the rest. In good years that is a lot. In bad years it is nothing.

If shares were as steady as deposits, everybody would buy them, prices would rise, and the extra return would disappear. **The discomfort is the reason for the reward.**

But this does not mean that *every* risk is rewarded. Betting on a single small company adds much risk and no reliable extra return. Spreading your money removes the kind of risk that nobody pays you for.

## A hard fact about losses

A fall and a rise of the same size do not cancel out.

| Fall | Rise needed to get back |
|---|---|
| −10% | +11% |
| −20% | +25% |
| −30% | +43% |
| −50% | **+100%** |

```visual
{"type":"bar","title":"The climb back is steeper than the fall","unit":"percent","x":["−10%","−20%","−30%","−40%","−50%"],"xLabel":"Fall","series":[{"name":"Rise needed","values":[11.1,25,42.9,66.7,100]}]}
```

₹1,00,000 falls by 50% to ₹50,000. A rise of 50% brings only ₹75,000. That is why avoiding very large losses is worth more than chasing the last percent of gain.

## The magic of mixing

Different types do not fall at the same moment. In 2008, large shares lost more than half, while government bonds and gold held up or rose. In other years it was the other way round.

Suppose you have ₹1,00,000 and a year like this: shares −30%, bonds +7%.

- all in shares: **₹70,000**
- half and half: ₹35,000 + ₹53,500 = **₹88,500**
- all in bonds: ₹1,07,000

And in a good year with shares at +25% and bonds at +7%: ₹1,25,000, ₹1,16,000 and ₹1,07,000. The mix never wins, and it never breaks you. For many people that is just right, because they stay invested.

## Time changes risk

In a single year, shares can bring −50% or +75%. Over ten-year periods in the past, a broad index of large Indian companies has ranged from roughly 6% to over 20% a year, dividends included. The range gets narrower with time.

The past is not a guarantee. But it shows why the *same* fund is risky for a goal next year and reasonable for a goal in 2041.

```visual
{"type":"flow","title":"Let the date decide","steps":[{"title":"Less than 3 years","text":"Deposits"},{"title":"3 to 7 years","text":"Mostly bonds and deposits, some shares"},{"title":"More than 7 years","text":"Shares can take the larger part"}]}
```

## Worked example: three offers

Ravi has ₹2,00,000 and gets three suggestions.

**A: a bank deposit at 6.5%.** He will have about ₹2,74,000 in five years, before tax. *Risk: inflation.*

**B: a broad share fund.** Perhaps ₹3,20,000 after five years, perhaps ₹1,60,000. *Risk: ups and downs.*

**C: "Our gold trading plan pays 2% a month, guaranteed, withdraw any time."** 24% a year, certain and always available. All three wishes at once. *Risk: total loss.* The company has no registration. Ravi reports it.

He needs ₹1,20,000 for a wedding in two years. That part goes into A. The other ₹80,000 is for "one day", so it goes into B. He did not search for the best investment. He matched each rupee with its date.

## The iron rule against fraud

> **High return + no risk = fraud.** Always.

Compare any offer with the safest one. If government bonds pay a little over 7%, somebody who promises you 15% *for certain* would have to be a magician. Why would they need your ₹50,000 instead of borrowing from a bank at 10%?

## Questions people ask

**Which type is best?** The one that fits the date of your goal. Most people need at least two.

**Is gold safe?** It has never become worthless, but it has lost a third or more in some periods and needed years to recover.

**Does a longer time make shares safe?** Safer, but never safe. Time reduces the chance of a loss. It does not remove it. That is why you move to deposits before the goal arrives.

**Are government bonds without risk?** The government will very probably pay. But if you sell early, the price can be lower.

**I'm afraid of any loss. What should I do?** Begin with 20% in shares. Watch yourself for a year. Fear shrinks with experience and small amounts.

## Common mistakes

- **Calling only shares risky**, and never thinking about inflation.
- **Judging by last year's winner.**
- **Taking risk with money that has a near date.**
- **Believing that risk always pays.** Only broad, patient risk has done so.

## Try this today

Write your savings in four lines: cash and deposits, bonds, shares, gold and property. Next to each, note its biggest worry. Is everything exposed to the same one?

## Key takeaways

- Every investment has some kind of risk, also a deposit.
- Shares pay more over time because they are uncomfortable.
- After a 50% fall, you need a rise of 100%.
- A mix of types makes bad years easier to bear.
- High and certain returns together mean fraud.
$md$
WHERE slug = 'the-risk-return-tradeoff-and-asset-classes-explained';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'investing-basics'),
  'KYC, Demat and Your First Investment: How to Open the Right Accounts',
  'kyc-demat-and-getting-started',
  'Which account you need for what, how the process works, which charges to compare, and how to keep it all safe.',
  $md$
Many people want to invest and get stuck at the door. Demat, trading account, folio, KYC, nominee: it sounds like a visit to a government office in 1985. In fact, it usually takes less than an hour on a phone. You only need to know which door is yours.

## Which account for what?

| You want to buy | You need |
|---|---|
| Mutual funds | KYC and a **folio** with the fund. No demat needed |
| ETFs and shares | **Demat** and **trading** account |
| Government bonds directly | A free **RBI Retail Direct** account |
| PPF, SCSS and similar | A bank or post office |
| NPS | A PRAN account |

If you want to begin with an index *fund*, you do not need a demat account. This saves many beginners a step and a yearly fee.

## KYC: once for everything

**KYC** means "know your customer". It proves who you are and helps to prevent crime. You need:

- PAN
- Aadhaar, linked to your phone number
- a bank account in **your own name**
- a photo and a signature, often by phone camera and a short video

Once your KYC is recorded, other companies in the securities market can use it. If your address or phone number changes, update it. Your PAN and Aadhaar must be linked. If your status says "on hold", you cannot invest until it is solved.

## Demat and trading account

Imagine a shop with a store room.

- The **demat account** is the store room. It holds your shares and ETFs electronically. It is kept by one of two central institutions, **NSDL** or **CDSL**.
- The **trading account** is the counter. There you place orders.
- Your **bank account** is the wallet.

```visual
{"type":"flow","title":"What happens when you buy","steps":[{"title":"Bank","text":"You move money to your broker"},{"title":"Trading account","text":"You place the order"},{"title":"Exchange","text":"Finds a seller"},{"title":"Demat account","text":"The shares arrive the next working day"}]}
```

Important: the shares lie in the demat account **in your name** and not with the broker. If the broker closes, they still belong to you.

## What it costs

Compare these five items before you choose:

1. **Opening fee:** often zero
2. **Yearly maintenance (AMC):** often ₹0 to ₹400 plus GST
3. **Brokerage:** per order, for delivery often ₹0 to ₹20
4. **Selling charge (DP charge):** about ₹15 to ₹25 for each share you sell on a day
5. **Taxes and exchange fees:** the same everywhere

**A small account is cheaper.** If you own only one demat account and its value is below certain limits, it can be a *Basic Services Demat Account*. Up to ₹4 lakh, there is normally no yearly fee, and up to ₹10 lakh only a small one. Ask for it.

On a purchase of ₹500, a fixed fee of ₹20 is 4%. For small monthly amounts, a fund without brokerage is usually cheaper than an ETF.

## Choosing a broker or platform

Look for:
- registration with **SEBI**, with a number that you can check on the SEBI website
- clear charges on one page
- a simple app that does not push you to trade every day
- good answers when you call with a question

Be careful with apps that send you "tips", celebrate each order with confetti or offer loans to buy more shares. Their income grows when you trade often. Yours usually does not.

For funds, you can invest on the fund company's own website, or on platforms that offer **direct plans**. The Mutual Funds category explains the difference.

## Set it up safely

- **Nominee:** enter one at once, or state clearly that you do not want one.
- **Two-step login:** switch it on.
- **Your own email and phone number.** Never those of an agent.
- **No blanket power of attorney.** Modern accounts use a limited electronic permission for sales (DDPI) or a code for each sale.
- **Segments:** open only "equity delivery". You can leave out futures and options. What is closed cannot tempt you.
- **Statements:** NSDL and CDSL send you a monthly or half-yearly statement of all your holdings. Compare it with the app.

Nobody from a broker, an exchange or SEBI needs your password, PIN or OTP.

## Worked example: Joseph's first hour

Joseph, 29, wants to invest ₹2,500 a month in an index fund. A friend says, "First you need a demat account with my broker. I get a bonus!"

Joseph compares:

| | Index fund, direct plan | ETF with a demat account |
|---|---|---|
| Opening | KYC, 20 minutes | KYC + demat, 40 minutes |
| Yearly fee | ₹0 | ₹0 to ₹300 |
| Automatic monthly payment | Yes | Not always |
| Cost of a ₹2,500 purchase | ₹0 | Up to ₹20 |

He chooses the fund. He enters his sister as nominee, sets up an automatic payment for the 5th, and stops. Two years later he wants to try single shares with a small amount. *Then* he opens a demat account.

## Your first order

1. Transfer a small amount first, such as ₹500, and check that it arrives.
2. Buy one small position. This is practice and not a profit.
3. Wait until it appears in the account.
4. Download the contract note or statement. It lists price, charges and tax.
5. Sell a small part one day, so that you know how the money comes back.

After that you will never be afraid of the buttons again.

## Questions people ask

**Can I have several demat accounts?** Yes, but each can cost a yearly fee, and your family has to find them all one day. One is enough for most people.

**Can I open an account for my child?** Yes, a minor's account with a parent as guardian. There are limits, and the income is usually counted with a parent's.

**I live abroad. Can I invest?** Yes, with special NRI accounts and rules. Tell the bank and the broker about your status.

**My broker's app failed on a busy day. What now?** That happens. If you invest for years, one day makes no difference. That is another reason not to trade.

## Common mistakes

- **Opening a demat account through a stranger's link** in a chat group.
- **Letting an "expert" trade in your account.** This is not allowed without a special licence, and it often ends badly.
- **Using a relative's bank account.**
- **Activating every segment** because the form suggests it.

## Try this today

Check the KYC status of your PAN on the website of a KYC registration agency. If it says "validated" or "registered", you could invest this week.

## Key takeaways

- For mutual funds you need only KYC and no demat account.
- Shares and ETFs need a demat account in your own name.
- Compare yearly fees, brokerage and selling charges.
- Enter a nominee, use two-step login, and leave risky segments closed.
- Make a very small first order for practice.
$md$,
  'BEGINNER', 6, 3, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'investing-basics'),
  'Investment Scams: How They Work and How to Stay Safe',
  'spot-investment-scams',
  'Look behind the scenes of fake apps, tip groups and "guaranteed" schemes, and learn five checks that take two minutes.',
  $md$
The group is called "Wealth Circle VIP 7". Somebody added you. A friendly "professor" posts share tips each morning. Forty members thank him with screenshots of their profits. After two weeks you download his special app and put in ₹10,000. By Friday it shows ₹13,400. You withdraw ₹2,000, and it works! So you send ₹2,00,000.

You will never see it again. The professor, the forty members and the app were all created by the same people.

This happens to engineers, doctors, teachers and bankers. Not because they are stupid, but because the trick is professional.

## How the trap is built

```visual
{"type":"flow","title":"The stages of a fake trading app","steps":[{"title":"Contact","text":"An advert, a wrong number, a group"},{"title":"Trust","text":"Free tips, polite talk, false screenshots"},{"title":"Small success","text":"You see gains and can withdraw a little"},{"title":"Large payment","text":"\"Special IPO, only today\""},{"title":"Blocked","text":"\"Pay tax first to get your money\""}]}
```

Look at stage three. **Being able to withdraw a small amount proves nothing.** It is bait.

And stage five: real brokers never ask you to send *more* money to release your own. Every such payment is lost as well.

## The most common types

| Type | What they say | What it is |
|---|---|---|
| **Fake app or website** | "Institutional account, special prices" | The numbers on the screen are invented |
| **Ponzi scheme** | "5% a month, ask your neighbour" | Old members are paid with new members' money |
| **Tip group** | "Buy this small share now" | They bought earlier and sell to you |
| **Friendship or love** | "My uncle trades crypto, I'll show you" | Weeks of chat, then one large transfer |
| **Copycat** | A famous person or company recommends it | A stolen name, a false video |
| **Recovery scam** | "We get your lost money back for a fee" | The second robbery |

Videos can be forged today. A minister, a famous investor or your own cousin can appear to say something they never said.

## Why do smart people believe it?

- **Greed** plays a part, but not the largest.
- **Fear of missing out:** "Everybody is earning but me."
- **Authority:** a logo, a certificate, a professor.
- **Social proof:** forty people cannot be wrong. But they can be false.
- **Hurry:** no time to ask anyone.
- **Loneliness.** Somebody writes to you every morning.

If you notice hurry and secrecy together, stop. Honest investments can wait until tomorrow, and you can discuss them with your family.

## Five checks in two minutes

1. **Who is it?** Look for the registration number on the **SEBI** website. Then call the company on the number *from that website* and not from the chat.
2. **Where does the money go?** SEBI's tool **"SEBI Check"** (on its website and in the Saarthi app) shows whether a bank account or UPI ID really belongs to a registered company. The official UPI IDs contain the word **"valid"**. A private person's account is always wrong.
3. **Is the app real?** Use only official stores. Many genuine broker apps now carry a "Verified" label in the Google Play Store. Never install a file from a link.
4. **What is promised?** Certain profit means fraud. SEBI forbids registered firms to promise returns.
5. **What does an outsider say?** Show it to one person who does not profit from it.

If one check fails, it is over. No exceptions "just this once".

## Do the maths

Numbers unmask many schemes.

**"5% a month"** sounds modest. Over a year it is 80%. ₹1,00,000 would be ₹18.7 lakh after five years, and ₹3.5 crore after ten. If someone could really do this, they would not need your money or anyone else's.

```visual
{"type":"bar","title":"What ₹1 lakh would become in five years","unit":"inr","x":["Deposit, 6.5%","Shares, 11%","\"5% a month\""],"series":[{"name":"After five years","values":[137000,169000,1868000]}],"caption":"The third bar is not an offer. It is a warning sign."}
```

A **Ponzi scheme** needs ever more new people. Suppose that each member must bring two. After 20 rounds, more than ten lakh people are needed, and after 30 rounds more than 100 crore. That is why each one collapses, and most members lose.

## Worked example: Kavita says no

Kavita, 52, receives a call. A man with a perfect accent offers "pre-IPO shares of a famous company at 40% below the price, reserved for bank customers". He sends a certificate with the SEBI logo.

She says, "I will call you back." Then she checks:

- The registration number belongs to a real company, but with another phone number.
- She calls the real company. It has never heard of the man.
- SEBI Check does not know the bank account.

It took nine minutes. She reports the number at cybercrime.gov.in and tells her sister, who had been called the day before and wanted to pay that evening. ₹3,00,000 saved with one question.

## If it has already happened

**Every hour counts.** Money moves quickly through many accounts.

1. Call **1930** at once, day or night. Then report it on **cybercrime.gov.in**.
2. Call your bank, report the transfer and ask it to block it.
3. Save everything: chats, numbers, receipts, app name, web address.
4. Do not pay any "release fee" or "tax".
5. If you installed an app, disconnect the phone from the internet and change your passwords from another device.
6. Report the group or the app to SEBI as well. Its **SCORES** portal takes complaints about *registered* firms.

Tell your family. Shame helps only the thieves. You were attacked by professionals. If it weighs heavily on you, call Tele-MANAS on **14416**.

## Questions people ask

**The company has an office and a GST number. Isn't that proof?** No. Both are easy to get. Only the right licence for *this* activity counts.

**My friend has really been paid for eight months. How can it be fake?** That is how a Ponzi scheme looks from the inside, until the day it stops.

**Are finance influencers trustworthy?** Some teach well. But only registered advisers and analysts may give advice on specific shares. Ask how the person earns money.

**What about chit funds?** Registered ones are legal and still have risks. Unregistered ones have no protection.

## Common mistakes

- **Believing screenshots.**
- **Testing with a small amount** and trusting the result.
- **Being too polite to hang up.**
- **Keeping quiet**, so that friends fall into the same trap.

## Try this today

Leave every group that sends you share tips. Then tell one older relative about the "release fee" trick. It could be the most valuable conversation of the month.

## Key takeaways

- High, certain and urgent together mean fraud.
- A successful small withdrawal is bait and not proof.
- Check the registration and the bank account through SEBI's own tools.
- Never pay more to get your own money back.
- After a loss, call 1930 immediately and tell your family.
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'Monthly Investing or Waiting for the Right Moment?',
  description = 'See what regular investing does in falling and rising markets, when a lump sum is better, and why waiting usually costs more than it saves.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
"The market is too high now. I'll wait for the crash." You have probably heard this in every single year. Sometimes a crash comes. Often prices are then *still* higher than on the day the person began to wait.

This lesson compares three ways: investing every month, investing everything at once, and waiting for the perfect moment.

## What monthly investing does

With an **SIP** (systematic investment plan) you invest the same amount each month. When the price is high, you get fewer units. When it is low, you get more. This is **rupee cost averaging**.

Look at ₹5,000 a month in a market that falls and recovers:

| Month | Price | Units bought |
|---|---|---|
| 1 | ₹100 | 50.0 |
| 2 | ₹90 | 55.6 |
| 3 | ₹80 | 62.5 |
| 4 | ₹70 | 71.4 |
| 5 | ₹80 | 62.5 |
| 6 | ₹95 | 52.6 |
| 7 | ₹105 | 47.6 |
| 8 | ₹110 | 45.5 |
| **Total** | average ₹91.25 | **447.7** |

You paid ₹40,000 for 447.7 units, or **₹89.35** each. That is less than the average price. At ₹110 they are worth ₹49,246. The fall in the middle *helped* you, because you bought the most units there.

```visual
{"type":"line","title":"The price falls, and your ₹5,000 buys more","unit":"number","x":["1","2","3","4","5","6","7","8"],"xLabel":"Month","series":[{"name":"Price in ₹","values":[100,90,80,70,80,95,105,110]},{"name":"Units bought","values":[50,55.6,62.5,71.4,62.5,52.6,47.6,45.5]}]}
```

## It is not magic

In a market that rises steadily, early money wins. Suppose the price rises over six months: 100, 105, 110, 118, 125, 130.

- ₹30,000 at once in month 1: 300 units, worth **₹39,000**
- ₹5,000 a month: 263.9 units, worth **₹34,308**

Because markets have risen more often than they have fallen, investing a lump sum *at once* has beaten spreading it out in most past periods, in many countries. The monthly plan is not better on average. It has other strengths:

- It fits your salary. Most of us do not have a lump sum.
- It runs without decisions.
- It protects you from the worst luck: putting in everything the day before a crash.

## Why waiting fails

To time the market, you must be right **twice**: when to get out and when to get back in. The second is harder. The best days often come right in the middle of bad news, close to the worst days. If you sit outside then, you miss a large part of the recovery.

There are also psychological traps. Prices fall by 10%: "It will fall further." By 20%: "Now I'm afraid." They rise again: "I missed it, I'll wait for the next fall." Many people have waited like this for ten years, with their money at 3%.

## Worked example: three colleagues over 15 years

Each has ₹10,000 a month. Assume that the fund earns 11% a year on average.

- **Meher** invests every month: about **₹44 lakh**.
- **Nikhil** collects cash at 3% and tries to buy after big falls. He does it well twice, but is out of the market about half of the time. His average is about 7%: **₹31 lakh**.
- **Omar** waits for a crash, never dares, and leaves everything at 3%: about **₹23 lakh**.

```visual
{"type":"bar","title":"Fifteen years, ₹10,000 a month","unit":"inr","x":["Every month","Tries to time it","Keeps waiting"],"series":[{"name":"Value","values":[4414000,3145000,2272000]}],"caption":"Illustration with assumed average returns of 11%, 7% and 3%. All three paid in ₹18 lakh."}
```

Meher was not cleverer. She simply made *one* decision instead of 180.

## You have a lump sum. What now?

A bonus, an inheritance, the sale of a plot. Three questions:

```visual
{"type":"flow","title":"Lump sum: at once or in steps?","steps":[{"title":"Is it long-term money?","text":"If you need it within 5 years: not in shares at all"},{"title":"Is the sum large for you?","text":"If it is under half a year's income: at once is fine"},{"title":"Would a 25% fall make you sell?","text":"If yes: in 6 to 12 equal parts"}]}
```

Spreading costs you a little return on average and buys peace of mind. That can be a good deal, *if* you set the dates in advance and keep to them. "I'll invest it bit by bit when it feels right" is just waiting with a nicer name.

Do not spread over more than about a year. Meanwhile keep the money in a safe place. The Mutual Funds category explains how an automatic transfer (STP) does this.

## What to do when the market falls

- **Do not stop the SIP.** This is when it does its best work.
- **Do not check daily.**
- If you have spare money *beyond* your emergency fund, you may add some. But don't feel that you must.
- **Read your own plan** and not the news.

If you stop in every fall and start again in every rise, you turn averaging upside down: you buy only when things are expensive.

## Does the date matter?

The 1st, 5th or 25th: over 15 years the difference is tiny. Choose the day after your salary. Weekly or daily SIPs bring no real advantage, just more lines in your statement.

## Questions people ask

**The market is at a record high. Shouldn't I wait?** A market that grows over time is at a new high quite often. That alone tells you nothing about tomorrow.

**My SIP is in loss after two years. Is it broken?** No. That has happened many times. Over short periods, luck decides. Check whether the fund still follows its index or its task. Then continue.

**What happens if I miss a payment?** The fund does not charge a penalty, but your bank may charge a fee if the automatic payment fails. Keep enough in the account on that day, or pause the SIP in advance.

**Can I stop at any time?** Yes. An SIP is an order and not a contract. The units you own stay invested until you sell them.

**Should I raise my SIP when prices fall?** If you can afford it, it helps. Raising it with every pay rise helps more, and it is easier to plan.

**Do I need an SIP for deposits or gold?** For a deposit it is called a recurring deposit. For gold the principle is the same.

## Common mistakes

- **Stopping in the first fall.**
- **Believing that an SIP cannot lose money.** It can, especially in the first years.
- **Keeping large sums in cash for years.**
- **Changing the fund each time** another one did better.

## Try this today

If you have an SIP, note its start date and the number of payments so far. If you are waiting with a lump sum, write today's date and the reasons on a sheet, and set the dates for the parts now.

## Key takeaways

- With a fixed monthly amount you buy more units when prices are low.
- In steadily rising markets a lump sum does better, but few people have one.
- Timing the market means being right twice, and few manage it.
- Spread a large sum over 6 to 12 fixed dates if a fall would scare you.
- Never stop your plan because prices have fallen.
$md$
WHERE slug = 'rupee-cost-averaging-vs-market-timing';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'investing-basics'),
  'The Quiet Thief: What Costs Do to Your Returns',
  'what-costs-do-to-returns',
  'Follow the small percentages that nobody sends you a bill for, and see what they add up to over twenty years.',
  $md$
Suppose a restaurant charged you 1.5% of your *entire savings* every year for dinner. You would leave at once. Many investments do just that. You do not notice, because nobody sends you a bill. The money is taken before you see the return.

You cannot control the market. You can control costs. This is the rare case in investing where a small effort brings a certain gain.

## The costs you meet

| Cost | When | Typical size |
|---|---|---|
| **Expense ratio** of a fund | Every year, hidden in the price | 0.1% to over 2% |
| **Brokerage** | Each order | ₹0 to ₹20, sometimes a percentage |
| **Exit load** | When you leave early | Often 1% within a year |
| **Spread** | Each purchase and sale of shares and ETFs | 0.02% to 1% or more |
| **Tax** | When you sell with a gain | 12.5% or 20% for shares |
| **Entry and policy charges** | Insurance-type products | Can be very high in the first years |
| **Adviser's fee** | Yearly or per hour | Varies |

The first line is the most important, because it comes back every year and grows with your wealth.

## A small percentage, a large sum

Two funds earn 11% a year before costs. You invest ₹10,000 a month for 20 years. In total, you pay in ₹24 lakh.

| Yearly cost | Value after 20 years | Lost to costs |
|---|---|---|
| 0.2% | ₹79.6 lakh | ₹1.9 lakh |
| 1.0% | ₹72.4 lakh | ₹9.2 lakh |
| 1.5% | ₹68.2 lakh | ₹13.3 lakh |
| 2.0% | ₹64.3 lakh | ₹17.2 lakh |

```visual
{"type":"bar","title":"Same market, different costs","unit":"inr","x":["0.2%","1.0%","1.5%","2.0%"],"xLabel":"Yearly cost","series":[{"name":"Value after 20 years","values":[7963000,7240000,6824000,6435000]}],"caption":"₹10,000 a month, 11% a year before costs."}
```

Between 0.2% and 2% there are **₹15 lakh**. That is more than half of all the money you ever paid in.

## Why does 1% hurt so much?

Because it is not 1% of your *return*. It is 1% of your *whole investment*, every year.

If the fund earns 11% and inflation is 6%, your real gain is 5%. A cost of 1.5% takes away **30% of your real gain**. And the money that is gone can never earn anything again. Costs compound, just like returns, only in the wrong direction.

## Is expensive better?

With shoes or food, a higher price often means better quality. With funds, studies in many countries, including India, have found again and again that most actively managed funds do *not* beat a simple index over long periods. Costs are a main reason: before costs the average investor earns the market return, so after costs it must be less.

Some funds do beat the index. But nobody can reliably say *in advance* which ones. The cost, on the other hand, is certain.

## The same fund at two prices

Most funds exist in two versions:

- **Regular plan:** a distributor or bank receives a commission every year, out of your money
- **Direct plan:** no commission, and therefore cheaper

The portfolio is identical. The difference is often 0.5% to 1% a year. If somebody gives you good advice for it, fine. If nobody has called you since 2019, you are paying for silence.

## Reading the expense ratio since 2026

Since April 2026, funds show their costs in a new way:

- **Base expense ratio:** what the fund company itself takes. SEBI sets upper limits. For large share funds they are lower than before, and for index funds and ETFs the limit is 0.90%. Many charge far less.
- **Plus:** brokerage, taxes such as GST and other levies, shown separately.
- **Total expense ratio (TER):** everything together. **Compare this number.**

## Trading is a cost too

Every purchase and sale costs something: brokerage, taxes, the spread, and later capital gains tax. For shares, a tax of 0.1% is due on the purchase and again on the sale.

**Example:** you change your whole portfolio of ₹5,00,000 twice a year. Each round costs perhaps 0.4%. That is ₹4,000 a year, or 0.8%. If you had short-term gains of ₹60,000 as well, 20% tax is another ₹12,000. Being busy feels like work. For your money it is a brake.

## Worked example: Parul's yearly check

Parul has ₹8,00,000 in four investments.

| Investment | Value | Cost a year | In rupees |
|---|---|---|---|
| Active fund, regular plan | ₹3,00,000 | 1.9% | ₹5,700 |
| Index fund, direct plan | ₹2,50,000 | 0.2% | ₹500 |
| ULIP | ₹1,50,000 | 2.3% | ₹3,450 |
| Gold ETF | ₹1,00,000 | 0.6% | ₹600 |
| **Total** | **₹8,00,000** | **1.28%** | **₹10,250** |

₹10,250 a year. She never saw a bill. Her changes:

- New money goes into the index fund only.
- She checks tax and exit load before she sells the active fund. Within two years she moves it in parts.
- The ULIP is past its fifth year. She compares it as described in the insurance category and gives it up.

Her average cost falls to about 0.25%, or ₹2,000. ₹8,250 a year stay with her, and next year more, because her wealth is growing.

## Where saving is the wrong idea

- **Do not chase the last hundredth.** Between 0.15% and 0.20% other things matter more.
- **Do not sell a good investment in a rush** if the tax is higher than years of savings.
- **Pay for good advice.** An honest adviser with a fixed fee who stops you from selling in a crash can be worth far more than the price.
- **Pay for your own learning.** A book costs ₹400.

```visual
{"type":"flow","title":"The cost check, once a year","steps":[{"title":"List","text":"Every investment with its yearly cost"},{"title":"Convert","text":"Percent × value = rupees"},{"title":"Ask","text":"What do I get for it?"},{"title":"Act slowly","text":"New money first, old money after looking at tax"}]}
```

## Questions people ask

**Does the fund deduct the cost from my bank account?** No. A small part is taken each day from the value of the fund. The published price is already after costs.

**Are deposits free of costs?** They have no visible ones. The bank earns on the difference between what it pays you and what it charges borrowers.

**My agent says, "Direct plans are only for experts."** The fund is the same. The only thing missing is the commission.

## Common mistakes

- **Asking only about returns.**
- **Comparing base cost with total cost.**
- **Trading often** because the app says "zero brokerage".
- **Forgetting the exit load.**

## Try this today

Look up the TER of one fund you own. Multiply it by your value. Would you hand over this amount in cash every year?

## Key takeaways

- Costs are taken from your whole investment every year and add up.
- Between 0.2% and 2% can lie more than half of what you paid in.
- An expensive fund is not a better fund.
- Compare the total expense ratio, and prefer direct plans if you decide for yourself.
- Trade rarely, because each change costs money and tax.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Your Mix of Investments: Dividing Money by Goal and Temperament',
  description = 'Decide how much belongs in shares, bonds and cash for each goal, and why this one decision matters more than picking funds.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 5,
  display_order = 7,
  markdown_content = $md$
People spend weeks choosing between Fund A and Fund B. They spend no time on a question that matters far more: *how much* should be in shares at all? If you have 80% in deposits, even the best share fund in the country hardly changes your life. If you have 100% in shares, the most careful choice does not protect you in a crash.

Dividing money between shares, bonds, cash and gold is called **asset allocation**.

## Three questions

**1. When do you need the money?** This is the most important one.

**2. How much loss can you *afford*?** This is your risk **capacity**. It depends on facts: a secure job, few debts, other savings, no one who depends on you.

**3. How much loss can you *stand*?** This is your risk **tolerance**. It depends on your nerves.

The lower of the last two decides. Someone with a government job and no family could afford a 40% fall. If they cannot sleep after a 10% fall, it does not help them. And a fearless freelancer with two children and a loan has strong nerves but little capacity.

## Start with the date

| Time until you need it | Shares | Bonds and deposits |
|---|---|---|
| Under 3 years | 0% | 100% |
| 3 to 5 years | 0% to 25% | 75% to 100% |
| 5 to 7 years | 25% to 50% | 50% to 75% |
| 7 to 15 years | 50% to 70% | 30% to 50% |
| Over 15 years | 60% to 80% | 20% to 40% |

These ranges are a guide. Choose the lower end if your capacity or your nerves are weak, and the upper end if both are strong.

A small part in gold, about 5% to 10%, can replace some of the bonds or shares, if you want it. It is not a must.

## Different goals, different mixes

You do not have *one* mix. Each goal has its own. That is why "100 minus your age in shares" is too simple. A 30-year-old who is buying a home in two years should have none of that money in shares.

```visual
{"type":"timeline","title":"One person, three goals","unitLabel":"Year","rows":[{"name":"Car: deposits only","start":0,"end":2},{"name":"Home: a third in shares","start":0,"end":6},{"name":"Retirement: 70% in shares","start":0,"end":28}]}
```

## What a bad year does to different mixes

Suppose shares fall by 40% and bonds gain 6%. You had ₹10,00,000.

| Mix (shares / bonds) | After the bad year |
|---|---|
| 80 / 20 | ₹6,92,000 |
| 60 / 40 | ₹7,84,000 |
| 40 / 60 | ₹8,76,000 |
| 20 / 80 | ₹9,68,000 |

```visual
{"type":"bar","title":"₹10 lakh after a very bad year","unit":"inr","x":["80/20","60/40","40/60","20/80"],"xLabel":"Shares / bonds","series":[{"name":"What is left","values":[692000,784000,876000,968000]}],"caption":"Shares −40%, bonds +6%."}
```

Read the numbers slowly, as if they were *yours*. In which line would you still sleep and not sell? That is a better test than any questionnaire.

If you have never lived through a crash, choose one line lower than you think. Courage is easy in good years.

## Moving to safety in time

A goal comes closer every year, so its mix has to change. This is called a **glide path**.

For a child's college in 12 years, for example:
- years 1 to 5: 65% in shares
- years 6 to 8: 50%
- years 9 and 10: 30%
- the last two years: 0% to 10%

If you stay at 65% until the end and the market falls by 35% in the last year, a fifth or more of the college money is gone. This is one of the most common and most painful mistakes. You need not hit the perfect moment. Move a part every year, whatever the market is doing.

## Worked example: Farzana's three pots

Farzana is 32, earns ₹70,000 and has an emergency fund. She can invest ₹20,000 a month.

| Goal | When | Mix | Per month |
|---|---|---|---|
| Used car, ₹3,00,000 | 2 years | 100% recurring deposit | ₹11,800 |
| Home, own share | 7 years | 40% shares, 60% bonds | ₹4,200 |
| Retirement | 28 years | 75% shares, 25% EPF | ₹4,000 + EPF |

Over all her money she has perhaps 30% in shares at first. A friend says, "At 32 you need 70%!" But the car money must not fall, whatever her age is. When the car has been bought, ₹11,800 a month become free, and most of it goes to retirement. Then her total share of equities rises by itself.

## What belongs inside each part?

- **Shares:** one or two broad funds. First large companies through an index, perhaps a part in medium-sized ones or abroad.
- **Bonds:** EPF, PPF, deposits, government bonds, short-term debt funds. Count your EPF!
- **Cash:** the emergency fund stays *outside* this calculation.

Many employees already have a large bond part without knowing it. If you have ₹8 lakh in EPF and ₹2 lakh in a share fund, your mix is 20/80 and not "all shares".

## Keep it in shape

After a good year for shares, a 60/40 mix may be 67/33. Once a year, bring it back. The simplest way is to send new money to the part that is too small. The IPS lesson and the Mutual Funds category show the details.

## Questions people ask

**What is a hybrid or balanced fund?** It holds shares and bonds and rebalances by itself. That is comfortable for a single goal. Look at the cost and the mix.

**I have a secure pension. Does that change anything?** Yes. A lifelong pension is like a large bond. You can afford more shares in the rest, if your nerves agree.

**Should I hold fewer shares when they are expensive?** A yearly correction does that gently. Large bets on the future rarely work.

**Is property part of the mix?** The home you live in is a home first. A flat that you rent out counts as an investment.

## Common mistakes

- **Choosing funds before the mix.**
- **One mix for all goals.**
- **Overestimating your nerves** after three good years.
- **Forgetting EPF and PPF** in the calculation.

## Try this today

Add up everything you have, including EPF. What share is in equities today? Compare it with the table of dates for your most important goal.

## Key takeaways

- The mix of shares, bonds and cash matters more than the choice of fund.
- The date of the goal comes first, then what you can afford, then your nerves.
- Each goal has its own mix.
- Move to safety step by step as the goal comes closer.
- Count EPF and PPF as part of your bonds.
$md$
WHERE slug = 'asset-allocation-by-age-risk-profile-and-goal-horizon';

UPDATE lessons SET
  title = 'Write Your Own Investment Rules on One Page',
  description = 'Build a personal investment policy that tells you what to do on the days when you least trust yourself.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
It is March 2020. Your fund has fallen by 35% in five weeks. Every headline says "crash". Your brother-in-law has sold everything. You have the app open and your thumb over the button.

At this moment, you should not have to *decide*. You should be able to *look it up*: what did I promise myself when I was calm?

Large pension funds use a document for this: the **investment policy statement**, or IPS. You can have one too. It fits on one page and may be the most valuable page in your folder.

## Why write it down?

Because there are two of you. One makes plans on a quiet Sunday with tea. The other reads the news at midnight. The first one is wiser, and the second one has the password. A written page lets the first speak to the second.

It also protects you from the opposite mood: "Everybody is getting rich with small companies, let me double my share."

## The five parts

```visual
{"type":"flow","title":"One page, five parts","steps":[{"title":"Foundations","text":"Buffer, insurance, debt"},{"title":"Goals","text":"Amount, date, purpose"},{"title":"Mix","text":"Shares, bonds, cash, with limits"},{"title":"Shopping list","text":"What I buy, and what I never buy"},{"title":"Rules","text":"When I check, change or sell"}]}
```

### 1. Foundations

"I invest only if I have six months of expenses, health and life cover, and no debt above 12%."

### 2. Goals

Three or four are enough. Each needs an amount, a date and a reason.

### 3. Mix

For each goal: how much in shares, how much in bonds. Add **limits**, for example: "60% shares. If it falls below 55% or rises above 65%, I correct it."

### 4. Shopping list

A list of what you use keeps you from collecting. "One large-company index fund, one fund for medium-sized companies, EPF, PPF. At most five products."

And a list of what you do **not** buy: "No futures and options. No tips from groups. Nothing I cannot explain in two sentences. At most 5% for experiments."

### 5. Rules

- **When do I look?** "On the first Sunday in April and October."
- **When do I sell?** "For the goal, to correct the mix, or if the product changes its nature. *Not* because prices have fallen."
- **What do I do in a crash?** "Nothing for 30 days. The SIP continues. I read this page."

## How the correction works

You start with ₹5,00,000: ₹3,00,000 in shares, ₹2,00,000 in bonds. After a good year, shares are up 30% and bonds 7%.

| | Start | After one year | Share | Target 60/40 |
|---|---|---|---|---|
| Shares | ₹3,00,000 | ₹3,90,000 | 65% | ₹3,62,400 |
| Bonds | ₹2,00,000 | ₹2,14,000 | 35% | ₹2,41,600 |
| **Total** | **₹5,00,000** | **₹6,04,000** | | |

Shares are above the target. You move **₹27,600** to bonds, or send your new money there for some months. The second way costs no tax.

This **rebalancing** forces you to do what is hard: sell a little of what has done well and buy what is unloved. Its main purpose is not a higher return. It keeps your risk where you wanted it.

```visual
{"type":"bar","title":"Bringing the mix back","unit":"inr","x":["Before","After"],"series":[{"name":"Shares","values":[390000,362400]},{"name":"Bonds","values":[214000,241600]}]}
```

## A complete example

> **Investment rules of Aditi and Rohan, 5 January 2027**
>
> **Foundations.** Six months of expenses (₹3,60,000) in deposits. Health cover of ₹10 lakh plus super top-up. Term cover of ₹1 crore each. No debt except the home loan.
>
> **Goals.** (1) Zoya's college, ₹30 lakh, June 2038. (2) Retirement, ₹3.2 crore, 2052.
>
> **Mix.** College: 60/40 until 2033, then 10 points less in shares each year. Retirement: 70/30. Limit: 5 points up or down.
>
> **What we buy.** One Nifty 50 index fund, one Nifty Next 50 index fund, EPF, PPF. Nothing else.
>
> **What we never buy.** Options, tips, products with a lock-in above five years, except PPF and EPF.
>
> **Rhythm.** SIPs on the 3rd. Check in the first week of April and October. Every April, SIPs go up by 8%.
>
> **In a crash.** We do nothing for 30 days. Then we talk, with this page on the table. Both must agree before we sell.
>
> **Changes** to these rules only in April, and only after sleeping on them for a week.

The last line is important. A policy that you can change in the middle of a panic is no policy.

## Worked example: the page does its job

In August, the market falls by 24%. Rohan wants to sell the college money. Aditi takes out the page.

- *Is there a new date for the goal?* No, 2038.
- *Has the fund changed?* No, it still follows its index.
- *What do we do?* Nothing for 30 days.

After 30 days, the mix is 52/48. That is outside the limit. The rule says: correct it. So they send the next months' savings to the share fund. They have done the opposite of what felt right in August. Whether that brings a profit, nobody knows on that day. But they acted with a plan.

Without the page, it would have been an argument at 11 p.m.

## Adding a little freedom

Rules that are too strict get broken. If you enjoy picking shares, give yourself a **play account** of at most 5%. It has its own rule: "If it is empty, it stays empty until next April."

## Questions people ask

**How often should I change the policy?** When your *life* changes: a baby, a job loss, an inheritance, an illness. Not when the market changes.

**Is it too early at 25 with ₹20,000?** No. A page with three lines is enough: goal, mix, and what I do in a crash.

**Should my adviser write it?** They can help. But the sentences must be yours, or you will not follow them.

**What if I break my own rule?** Write down the date and the reason. After three such entries you will see a pattern, and know yourself better.

## Common mistakes

- **Ten pages that nobody reads.**
- **Goals without a date.**
- **A mix without limits**, so that you never know when to act.
- **Keeping it only in your head.**

## Try this today

Write a single sentence: "If the market falls by 30%, I will ______." Sign it, add the date, and take a photo. The rest of the page can follow next Sunday.

## Key takeaways

- An investment policy is a letter from your calm self to your worried self.
- It has five parts: foundations, goals, mix, shopping list, rules.
- Limits show when the mix must be corrected.
- Sell for a goal or to rebalance, and not because of fear.
- Change the rules only at a fixed time and with a clear head.
$md$
WHERE slug = 'designing-a-goal-based-investment-policy-statement';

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
    s := 'beginners-complete-guide-to-investing';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What should come before investing in shares?',
        'Without a buffer you may have to sell at a bad time. Costly debt grows faster than most investments.',
        2, ARRAY['Buying a new phone', 'Clearing costly debt and building an emergency fund', 'Learning to trade every day', 'Taking a personal loan']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is an index fund?',
        'It follows a list such as the 50 largest companies, which keeps costs low and risk spread.',
        1, ARRAY['A fund that buys all the shares in a given list', 'A fund that guesses the best share', 'A savings account', 'A type of insurance']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You need ₹2 lakh for a course in 14 months. Where should it be?',
        'Fourteen months is too short to recover from a fall. Investing is for money you will not need for years.',
        4, ARRAY['In a share fund', 'In a single company''s shares', 'In options', 'In a safe deposit']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Your fund is down 20% after a year, and your goal is 12 years away. What fits the plan?',
        'Falls are normal, and your payments now buy more units.',
        3, ARRAY['Sell everything', 'Double your money with a loan', 'Continue with the monthly payments', 'Switch to a lottery']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Someone offers "a guaranteed 3% a month". What is the right conclusion?',
        'High and certain returns do not exist together. 3% a month would be over 40% a year.',
        2, ARRAY['It is a normal fund', 'It is almost certainly a fraud', 'It is a bank deposit', 'It is an index fund']);

    s := 'the-risk-return-tradeoff-and-asset-classes-explained';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        '₹1,00,000 falls by 40%. How large must the rise be to get back to ₹1,00,000?',
        '₹60,000 must grow by ₹40,000. 40 ÷ 60 = 67%.',
        4, ARRAY['40%', '50%', '20%', 'About 67%']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is the main risk of keeping everything in deposits for 25 years?',
        'The number grows, but after tax it may not keep up with prices.',
        3, ARRAY['The bank changes its logo', 'Prices of shares rise', 'Inflation reduces what the money can buy', 'Interest is paid twice']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which offer is most likely a fraud?',
        'High, certain and always available do not go together.',
        2, ARRAY['6.5% in a bank deposit', '20% a year, guaranteed, withdraw at any time', 'A share fund that may rise or fall', 'A government bond at 7%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You have half in shares and half in bonds. Shares fall by 20%, and bonds gain 6%. What happens to ₹1,00,000?',
        '₹50,000 × 0.80 = ₹40,000 and ₹50,000 × 1.06 = ₹53,000. Together ₹93,000.',
        1, ARRAY['It becomes ₹93,000', 'It becomes ₹80,000', 'It becomes ₹1,06,000', 'It stays the same']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why do shares usually earn more than deposits over long periods?',
        'The extra return is the reward for uncertainty. Without it, nobody would accept the falls.',
        4, ARRAY['The government adds a bonus', 'Companies never fail', 'They are insured up to ₹5 lakh', 'Owners are paid last and accept uncertainty']);

    s := 'kyc-demat-and-getting-started';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You want to invest only in a mutual fund. What do you need?',
        'Funds keep your units in a folio. A demat account is optional.',
        2, ARRAY['A demat and an options account', 'KYC, but no demat account', 'A credit card', 'A loan account']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What does a demat account do?',
        'Orders are placed through the trading account. The demat account is the store room.',
        1, ARRAY['It holds your shares electronically in your name', 'It lends you money', 'It pays your salary', 'It insures you against losses']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You buy ETFs for ₹1,000 a month and pay ₹20 brokerage each time. How high is the cost of buying?',
        '₹20 ÷ ₹1,000 = 2%. Small orders with a fixed fee are expensive.',
        4, ARRAY['0.2%', '20%', 'Nothing', '2%']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'A "helper" asks for your trading password to earn profits for you. What should you do?',
        'Nobody needs your password. You are responsible for what happens in the account.',
        3, ARRAY['Share it for one week', 'Share it, but change the bank account', 'Refuse and never share it', 'Ask for a guarantee and share it']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Your broker shuts down. What about the shares in your demat account?',
        'The records are kept by NSDL or CDSL. You can move them to another broker.',
        2, ARRAY['They belong to the broker''s bank', 'They still belong to you', 'They are cancelled', 'They go to the government']);

    s := 'spot-investment-scams';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'A trading app let you withdraw ₹2,000 of profit. What does that prove?',
        'Small payouts build trust before a large payment. Check the registration instead.',
        4, ARRAY['The app is safe', 'Your next ₹2 lakh is insured', 'The app is registered with SEBI', 'Nothing, because fraudsters often allow small withdrawals']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You must "pay 15% tax first" to withdraw your balance. What should you do?',
        'Real brokers never ask for extra money to release yours. This is the last stage of the trap.',
        3, ARRAY['Pay half', 'Pay with a credit card', 'Pay nothing and report it', 'Ask for a discount']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What is a Ponzi scheme?',
        'There is no real profit. It collapses when too few new people join.',
        2, ARRAY['A fund that follows an index', 'Earlier members are paid with the money of new members', 'A government bond', 'A bank deposit with a high rate']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'How can you check whether a UPI ID belongs to a registered investment firm?',
        'The tool on SEBI''s website and in its Saarthi app verifies bank accounts and UPI IDs.',
        1, ARRAY['With the SEBI Check tool', 'By asking the group''s administrator', 'By sending ₹1', 'By counting the letters in the name']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'You notice that you sent money to a fraudster an hour ago. What comes first?',
        'The faster you report, the better the chance to stop the money on its way.',
        4, ARRAY['Waiting a week', 'Writing a review of the app', 'Sending more money to stay in the group', 'Calling 1930']);

    s := 'rupee-cost-averaging-vs-market-timing';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You invest ₹4,000 a month. When do you receive the most units?',
        '₹4,000 ÷ ₹80 = 50 units, but ₹4,000 ÷ ₹100 = 40 units.',
        2, ARRAY['When the price is highest', 'When the price is lowest', 'Always the same number', 'Only in December']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'In a market that rises steadily for six months, which does better?',
        'Money that is invested earlier takes part in the full rise.',
        1, ARRAY['Investing everything at the start', 'Spreading the money over six months', 'Keeping it in cash', 'All are equal']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why is timing the market so difficult?',
        'The best days often come close to the worst ones, when most people are still afraid.',
        4, ARRAY['Exchanges are open only once a week', 'It is illegal', 'Prices never fall', 'You must be right about both selling and buying back']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'The market falls by 20% in the second year of your 15-year plan. What fits best?',
        'Low prices give you more units. Stopping would remove exactly this benefit.',
        3, ARRAY['Stop until prices have risen', 'Sell and wait', 'Continue the monthly payments', 'Change the fund every week']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You inherit ₹12 lakh, long-term money, and are nervous. What is a sensible method?',
        'Fixed dates remove the need to guess and limit the effect of bad luck.',
        2, ARRAY['Waiting until you feel certain', 'Twelve parts of ₹1 lakh on dates fixed in advance', 'Investing it all in one share', 'Keeping it in cash for ten years']);

    s := 'what-costs-do-to-returns';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You have ₹6,00,000 in a fund with a total cost of 1.5%. About how much do you pay a year?',
        '₹6,00,000 × 1.5% = ₹9,000, taken a little each day.',
        4, ARRAY['₹900', '₹90,000', 'Nothing', '₹9,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A fund earns 10% before costs, inflation is 6%, and the cost is 1%. Which share of your real gain do costs take?',
        'The real gain before costs is 4%. A cost of 1% is a quarter of it.',
        3, ARRAY['A tenth', 'One percent', 'A quarter', 'Nothing']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What is the difference between a direct and a regular plan of the same fund?',
        'The portfolio is the same. Only the cost is different.',
        2, ARRAY['The direct plan buys other shares', 'The regular plan contains a commission for the seller', 'The regular plan is safer', 'The direct plan has no price']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which number should you use to compare two funds?',
        'Since April 2026 there is a base ratio and a total one. Only totals can be compared fairly.',
        1, ARRAY['The total expense ratio', 'The base expense ratio of one and the total of the other', 'The price of one unit', 'The number of employees']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Selling an expensive old fund would cost ₹40,000 in tax and save ₹3,000 a year. What is sensible?',
        'It would take more than 13 years to recover the tax. Costs matter, but so does the price of changing.',
        4, ARRAY['Sell everything today', 'Take a loan to pay the tax', 'Buy more of the expensive fund', 'Send new money to a cheaper fund and move the old one slowly']);

    s := 'asset-allocation-by-age-risk-profile-and-goal-horizon';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You have ₹5,00,000 with 60% in shares and 40% in bonds. Shares fall by 30%, bonds are unchanged. What is left?',
        '₹3,00,000 × 0.7 = ₹2,10,000, plus ₹2,00,000 in bonds = ₹4,10,000.',
        2, ARRAY['₹3,50,000', '₹4,10,000', '₹4,70,000', '₹3,00,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What is the difference between risk capacity and risk tolerance?',
        'The lower one should decide.',
        1, ARRAY['Capacity is what you can afford, tolerance is what you can stand', 'They are the same', 'Capacity is for bonds and tolerance is for shares', 'Tolerance depends only on age']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'A home purchase is planned in 18 months. How much of this money belongs in shares?',
        'There would be no time to recover from a fall.',
        4, ARRAY['70%', '100 minus your age', 'Everything', 'None']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Kiran has ₹9 lakh in EPF and ₹3 lakh in a share fund. What share of the total is in equities?',
        '₹3 lakh ÷ ₹12 lakh = 25%. EPF counts as the bond part.',
        3, ARRAY['100%', '75%', '25%', '33%']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'College starts in two years. The money is 65% in shares, and the market has been good. What is sensible?',
        'Close to the date, protecting the money is more important than a little more return.',
        2, ARRAY['Wait for even higher prices', 'Move most of it to safe investments now', 'Raise it to 90%', 'Borrow to add more shares']);

    s := 'designing-a-goal-based-investment-policy-statement';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What is the main purpose of a written investment policy?',
        'Decisions made in calm times are usually better than those made in a panic.',
        4, ARRAY['To predict the market', 'To save stamp duty', 'To impress your bank', 'To guide you when emotions are strong']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'The target is 60% shares with limits of 5 points. Shares are now at 68%. What does the rule say?',
        '68% is above the limit of 65%, so the mix should be corrected.',
        3, ARRAY['Do nothing until 80%', 'Sell everything', 'Bring the share back towards 60%', 'Raise the target to 68%']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'A portfolio has ₹4,80,000 in shares and ₹1,20,000 in bonds. The target is 70/30. How much should move from shares to bonds?',
        '70% of ₹6,00,000 is ₹4,20,000. ₹4,80,000 − ₹4,20,000 = ₹60,000.',
        2, ARRAY['₹1,20,000', '₹60,000', '₹1,80,000', '₹30,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which is a good reason to change your policy?',
        'The policy should follow your life and not the market.',
        1, ARRAY['You have a baby', 'The market fell this week', 'A friend made a quick profit', 'A new fund was advertised']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'How can you rebalance without paying tax on gains?',
        'New money corrects the mix without a sale, so no gain is realised.',
        4, ARRAY['Sell the losing part', 'Close the account', 'Change your bank', 'Send new savings to the part that is too small']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
