-- ============================================================
-- FinVerse — V50: Longer cryptocurrency lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Blockchain and Cryptocurrency: The Idea Behind the Noise',
  description = 'How a shared list without a boss works, what it is good at, and why a clever technology does not make every coin valuable.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
When you send ₹500 by UPI, you trust your bank. It keeps a list: who has how much? It takes ₹500 from your line and passes it on. If something goes wrong, there is somebody you can call.

In 2008, an unknown person using the name Satoshi Nakamoto asked a strange question. Could there be such a list *without* a bank? One that belongs to nobody, that everybody can read and nobody can cheat? The answer was the **blockchain**, and with it the first cryptocurrency, Bitcoin.

## A village without a bank

Imagine a village where everybody keeps the *same* notebook. When Asha gives Babu ten coins, she calls it out loudly. All of them write it down.

If Babu later claims that it was a hundred, the others look in their notebooks and shake their heads. To cheat, he would have to change more than half of all the notebooks at the same time.

That is a blockchain: **one list, thousands of copies, and a rule for how all of them agree.**

## Why "blocks" and why "chain"?

Payments are collected in a **block**, like a page in the notebook. Each full page gets a **fingerprint** (called a hash), calculated from everything on it. If you change a single letter, the fingerprint is completely different.

The trick is that each page also contains the fingerprint of the *previous* page.

```visual
{"type":"flow","title":"Why old pages are so hard to change","steps":[{"title":"Block 100","text":"Payments + fingerprint of block 99"},{"title":"Block 101","text":"Payments + fingerprint of block 100"},{"title":"Block 102","text":"Payments + fingerprint of block 101"},{"title":"Somebody changes block 100","text":"Its fingerprint no longer fits, and every later block becomes invalid"}]}
```

A cheat would have to recalculate all the later pages, faster than all the others together. In large networks that is practically impossible. In small ones it has happened.

## Who may write the next page?

There is no boss, so a rule is needed.

- **Proof of work** (Bitcoin): computers all over the world solve a kind of puzzle. Whoever is first may write the page and receives new coins. This costs a great deal of electricity. That is the protection: cheating would be too expensive.
- **Proof of stake** (Ethereum since 2022): people deposit their own coins as security. The network chooses who writes. Those who cheat lose their deposit. This needs a tiny fraction of the electricity.

## Three words that are often confused

| Word | What it is |
|---|---|
| **Blockchain** | The technology, the shared list |
| **Cryptocurrency / coin** | An entry in this list that can be sent and traded |
| **Digital rupee (e₹)** | Money of the Reserve Bank, in digital form. *Not* a cryptocurrency |

A good comparison: the internet was a great invention. Nevertheless, most internet companies of the year 2000 went bankrupt. **A useful technology does not make every product built on it valuable.**

## What is it good at, and what not?

**Strengths**
- works around the clock, across borders, without permission
- entries are practically impossible to change
- everybody can check them

**Weaknesses**
- *slow:* Bitcoin manages about seven payments a second. UPI has handled many thousands per second.
- *no help desk:* a wrong address, a lost password: the money is gone.
- *the list only knows what it is told.* If somebody enters "100 kg of real saffron", the blockchain does not check the bag.
- *often unnecessary:* if there is a trustworthy party in the middle, a normal database is faster and cheaper.

The last point is worth remembering. When a company says, "We use blockchain!", ask, "What for? What would be worse without it?"

## Where does the price come from?

A share is a part of a company with profits. A bond pays interest. A Bitcoin pays *nothing*. Its price depends only on what the next person is willing to pay.

That does not automatically mean that the price must be zero. Gold pays nothing either. But it means that there is **no yardstick** with which you could say "cheap" or "expensive". This is one reason why prices swing so wildly.

## Worked example: the tea seller and the consultant

A consultant tells Ramu, who has a tea stall, "Put your business on the blockchain! Every cup will be recorded for ever!"

Ramu asks simple questions:

- *Who would check it?* "Everybody!" But nobody wants to know who drank tea on Tuesday.
- *What does it cost?* ₹40,000 for the set-up and a fee per entry.
- *What can it do that my notebook can't?* Silence.
- *And if a customer pays by mistake twice?* "That can't be reversed." With UPI, he can send it back.

He keeps his notebook and his QR code.

Then he thinks of a case that would make sense: six tea dealers from three countries who do *not* trust one another and want to keep a common list of deliveries. "For them it might be something."

He has understood blockchain better than many a brochure.

## Questions people ask

**Is it anonymous?** No. Every Bitcoin payment is public for ever. Only the *name* behind the address is missing, and it can often be found.

**What is "mining"?** The work of the computers in a proof of work network. They compete to write the next block and are paid in new coins.

**Can a blockchain be hacked?** The large ones themselves hardly ever. What is stolen from are *exchanges, wallets and people*. That is where most losses happen.

**Is crypto legal in India?** Buying and selling is not forbidden, but it is not legal tender and hardly regulated. A separate lesson covers this.

**Do I need to understand it if I don't want to buy any?** A little. You will meet the subject in adverts, and in fraud attempts.

## Common mistakes

- **"Blockchain is the future, so I'm buying this coin."** Two different things.
- **Confusing the digital rupee with crypto.**
- **Thinking that something is true** because it is on a blockchain.
- **Believing that technology protects you from fraud.**

## Try this today

Next time you read "blockchain" in an advert, ask the question, "What would be worse with a normal database?" Write down the answer.

## Key takeaways

- A blockchain is one list with many copies and no central boss.
- Fingerprints link the pages, so that old entries can hardly be changed.
- Proof of work uses electricity as protection, and proof of stake uses deposits.
- A good technology says nothing about the value of a coin.
- Coins pay no interest and no profit, so there is no clear yardstick for their price.
$md$
WHERE slug = 'blockchain-and-cryptocurrency-fundamentals';

UPDATE lessons SET
  title = 'Bitcoin, Ethereum and Stablecoins: Three Very Different Things',
  description = 'What each of them was made for, how they differ from meme coins, and why "stable" is a promise and not a fact.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
"I have crypto" says about as much as "I have a vehicle". It could be a bicycle or a truck. There are thousands of coins. Most of them have disappeared or are worth practically nothing. This lesson sorts them into four groups.

## Group 1: Bitcoin

Started in January 2009, the oldest and largest.

**The idea:** digital scarcity. There will never be more than **21 million** Bitcoins. That is written into the program. About every four years, the reward for new blocks is halved. In 2024 it fell to 3.125 Bitcoins.

**What supporters say:** "Digital gold." It cannot be increased, and no government can print more of it.

**What critics say:** scarcity alone does not create value. My childhood drawings are scarce too. Bitcoin brings no income, and its price depends on mood.

Both have a point. The past shows how violent the mood can be:

```visual
{"type":"bar","title":"Bitcoin's large falls from peak to low","unit":"percent","x":["2013–15","2017–18","2021–22","2025–26"],"series":[{"name":"Fall","values":[-84,-84,-77,-68]}],"caption":"Rounded, in US dollars. The last value is the fall up to mid-December 2026."}
```

After a fall of 84%, a price must rise by 525% just to get back to where it was.

You need not buy a whole Bitcoin. It can be divided into 100 million parts.

## Group 2: Ethereum and similar networks

Started in 2015. If Bitcoin is a list of *payments*, Ethereum is a list on which *programs* also run.

These programs are called **smart contracts**: "If A happens, do B automatically." No human is needed, like a vending machine: coin in, drink out.

**What it is used for:** exchanging coins, lending against security, digital collectibles, stablecoins.

**The catch:** the machine does exactly what is in the program, *including the mistakes*. Programming errors have cost billions. And nobody presses the "undo" button.

For each action you pay a fee (**gas**). It can be cheap or, in busy times, more expensive than the payment itself.

The coin **Ether** has no fixed upper limit as Bitcoin does. Its price has often swung even more strongly.

## Group 3: Stablecoins

They want to be worth **one dollar** each, always. That makes them the "cash" of the crypto world.

There are two very different kinds:

| | Backed | Algorithmic |
|---|---|---|
| Behind it | Dollars and short-term US government bonds at a company | A program and trust |
| Weak point | Are the reserves really there? | If trust disappears, everything does |
| Example of trouble | One large coin fell to about 88 cents for a short time in March 2023, when its bank failed | TerraUSD, May 2022: from 1 dollar to almost zero within days |

With TerraUSD, investors worldwide lost tens of billions of dollars. Many had put their savings there because it promised **about 20% interest a year** and was called "stable".

> "Stable" is a *goal*. It is not a property and not a guarantee.

For someone in India there is a second point: a dollar coin moves against the *rupee* with the exchange rate, and each sale is taxed.

## Group 4: Everything else

- **Altcoins:** thousands of other projects. A few have uses, and most do not survive five years.
- **Meme coins:** created as a joke, with a dog or a frog. Anyone can create one in ten minutes for a few dollars. A handful of early buyers hold a large part and sell to those who come late.
- **Tokens of an exchange or game:** depend on one single company. If it fails, its token usually fails within hours.

For a company on the stock exchange there are audited accounts, duties and a supervisor. For a token there is often only a website.

## Compared with things you know

| | Share fund | Gold | Bitcoin | Meme coin |
|---|---|---|---|---|
| Behind it | Profits of companies | Metal with uses | Scarcity and belief | Attention |
| Income | Yes | No | No | No |
| Fall of 70% | Very rare | Rare | Several times | Normal |
| Supervision in India | SEBI | Hallmarks, SEBI for ETFs | Hardly any | None |

## Worked example: Faizal sorts his "crypto"

Faizal, 24, says he has "₹30,000 in crypto, well spread". He sorts it:

| Coin | Group | Paid | Worth today |
|---|---|---|---|
| Bitcoin | 1 | ₹8,000 | ₹5,100 |
| Ether | 2 | ₹7,000 | ₹3,400 |
| A "stable" coin with 14% interest | 3? | ₹5,000 | withdrawal blocked |
| MoonPuppy | 4 | ₹6,000 | ₹90 |
| GalaxyPlay | 4 | ₹4,000 | ₹310 |

"Five coins" was no spreading. When the market fell, all of them fell. A "stable" coin that pays 14% was also no savings account. Nobody pays 14% on something safe.

From ₹30,000, about ₹8,900 are left, plus a hope. He is glad that it was not his emergency fund. In future he asks of each coin: *which group? What is behind it? Who earns if I buy?*

## Questions people ask

**Is it too late for Bitcoin?** Nobody knows. That is the honest answer to "too early" as well. Without income there is no calculation, only opinions.

**What is a Bitcoin ETF?** A fund that holds Bitcoin, for example on US exchanges. In India there is no such fund for private investors on our exchanges at present. It would change the wrapping and not the risk.

**Why do all the prices move together?** Because the same people trade them, often with borrowed money. When fear comes, they sell everything at once.

**Are NFTs still a thing?** They are entries that show who "owns" a digital object. After the hype of 2021, most lost nearly all of their value.

**Can I earn interest with crypto?** "Staking" and "earn" programmes offer it. The interest comes from new coins or from risky loans. Several providers have gone bankrupt with their customers' coins.

## Common mistakes

- **Thinking that a coin for ₹0.002 is cheap.** What counts is the price × the number of all coins.
- **Taking "stable" literally.**
- **Believing that five coins are diversification.**
- **Following famous people.** They are often paid for it.

## Try this today

Choose any coin that somebody has recommended to you. Which of the four groups does it belong to? Can you say in one sentence what is behind it?

## Key takeaways

- Bitcoin is about digital scarcity, and Ethereum about programs that run by themselves.
- Stablecoins aim at one dollar and can miss it completely.
- Most other coins disappear.
- None of them pays you a profit from a business.
- Falls of 70% to 80% have happened again and again, even with the largest ones.
$md$
WHERE slug = 'bitcoin-ethereum-and-stablecoins-explained';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'cryptocurrency'),
  'Crypto in India: What Is Allowed, What Is Taxed and Who Protects You',
  'how-india-treats-crypto',
  'Sort out the confusing mix of "legal", "regulated" and "taxed", and know where you stand if something goes wrong.',
  $md$
"Crypto is banned in India." "Crypto has been legalised, because it is taxed." You hear both sentences, and both are wrong. The truth lies in between, and it has a very practical consequence: **you may do it, but you are largely on your own.**

(This lesson describes the situation at the end of December 2026. Rules can change quickly here.)

## Three different words

```visual
{"type":"flow","title":"Legal, regulated, taxed: not the same","steps":[{"title":"Is it forbidden?","text":"No. You may buy, hold and sell."},{"title":"Is it money?","text":"No. Nobody has to accept it. It is not legal tender."},{"title":"Is it regulated like shares?","text":"No. There is no SEBI or RBI protection for buyers."},{"title":"Is it taxed?","text":"Yes. 30% on gains, plus 1% deducted on sales."}]}
```

Tax does not mean approval. Other risky things are also taxed.

## How we got here

- **2018:** the RBI tells banks not to serve crypto businesses.
- **2020:** the Supreme Court cancels that order.
- **2022:** the special tax of 30% and the 1% deduction begin.
- **2023:** crypto platforms come under the law against money laundering. They must register with the **FIU** (Financial Intelligence Unit).
- **December 2026:** the finance ministry tells Parliament that it is *not* planning a comprehensive law for crypto, including stablecoins. Tax and money laundering rules continue to apply.

The RBI has been warning for years that private cryptocurrencies can be a danger to the financial system.

## What FIU registration means, and what it doesn't

Registered platforms must check your identity (KYC), watch for suspicious payments and report them.

**It does not mean**
- that the platform is financially healthy
- that your coins are kept separately and safely
- that anyone will compensate you

It is a rule *against criminals*, and not a protection for *customers*. Still, it is a minimum: do not even look at platforms that are not registered. Several foreign ones have been blocked in India for this reason.

## What protects you elsewhere is missing here

| If this happens … | Bank deposit | Shares | Crypto |
|---|---|---|---|
| The company fails | Insured up to ₹5 lakh | Shares are in *your* demat account | You are a creditor among many |
| Fraud by the provider | RBI Ombudsman | SEBI, exchange, investor protection fund | Police and courts |
| Wrong transfer | Bank can try to get it back | – | Usually lost |
| Complaint | A clear process | SCORES, dispute platform | The company's own support |

In July 2024 a large Indian exchange lost coins worth about 230 million dollars to hackers. Customers could not get at their balances for *more than a year*, and the solution ran through a court in Singapore. There was no fund to step in.

## What are your duties?

1. **Pay tax** on every gain. No minimum, no lower rate for long holding. There is a separate lesson on this.
2. **Declare** all transactions in the tax return, in a special schedule (VDA).
3. **Foreign platforms and wallets** can fall under the duty to declare foreign assets. Mistakes there can be expensive. Ask a tax adviser.
4. **Do not lend your account.** If someone moves money through your account, *you* get into trouble.

And assume that the tax office knows: platforms report, 1% is deducted under your PAN, and countries are increasingly exchanging such data.

## The danger of frozen bank accounts

Many people sell coins directly to strangers (**P2P**), because the price is a little better. The stranger pays by UPI. If this money comes from a fraud, the police can block *your* bank account, although you knew nothing. Unblocking can take weeks or months, with your salary inside.

That is why: no P2P trades with strangers.

## What is not allowed at all

- paying employees or invoices as if it were legal money
- using crypto to send money abroad past the foreign exchange rules
- collecting money from the public with a promise of fixed returns in coins
- hiding income in it

## Worked example: Swati asks before she buys

Swati, 27, wants to buy crypto for ₹10,000 "to understand it". She makes a list.

| Question | Answer |
|---|---|
| Is the platform on the FIU's list? | Yes |
| How do I get rupees out? Have I tested it? | She buys for ₹500 and withdraws it. It works after a day. |
| Who holds the coins? | The platform. So only small sums. |
| What if it fails? | I lose the money. Can I live with that? Yes. |
| Tax? | 31.2% of every gain. Losses do not count. |
| Does somebody know about it? | She writes platform and amount in the family folder. |

Her friend uses a foreign app with a "100% bonus" that is not registered. When he wants to withdraw ₹60,000, the app asks for an "Indian tax of 18% in advance". Swati tells him about 1930, the cybercrime helpline. That "tax" is part of the fraud.

## Where can you get help?

- **Fraud:** call **1930** at once and report it at cybercrime.gov.in.
- **Trouble with a platform:** first in writing to its complaints officer. After that, consumer court or police.
- **SEBI and RBI** cannot order a payment in crypto disputes.

## Questions people ask

**Will India ban crypto?** Nobody knows. There have been proposals in both directions. Do not invest an amount for which a new rule would be a disaster.

**Can a court help me if a platform does not pay?** You can sue. But if the company is abroad, it becomes slow, expensive and uncertain. That is one more reason for small sums.

**May I accept crypto as payment for work?** It is a legal and tax grey area. The value counts as income, and later gains are taxed again. Rupees are easier.

**Is an influencer allowed to recommend coins?** Advertising must carry a warning. But nobody checks whether the advice is any good.

**Are my coins safe because the company is Indian?** It makes legal action easier. It does not replace a deposit insurance.

## Common mistakes

- **"It is taxed, so it is approved."**
- **Taking FIU registration for a quality mark.**
- **Leaving large sums on a platform.**
- **P2P with strangers** for 2% more.

## Try this today

If you use a platform, check whether it is on the FIU's list of registered providers. If not, plan your exit.

## Key takeaways

- Crypto is not forbidden in India, but it is not legal tender and is hardly regulated.
- Tax duties are strict, and protection for buyers is thin.
- FIU registration fights money laundering and does not insure customers.
- Trades with strangers can get your bank account blocked.
- Invest only what you could lose completely, without outside help.
$md$,
  'BEGINNER', 6, 3, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'cryptocurrency'),
  'Digital Rupee, UPI and Crypto: What Is the Difference?',
  'e-rupee-crypto-and-upi-compared',
  'Three things that all live on your phone and are completely different. Learn who stands behind each and when the e-rupee is useful.',
  $md$
You tap on your phone, and money moves. Was that UPI? A digital rupee? A cryptocurrency? From the outside, all three look alike. But the question "Who owes me this money?" has a completely different answer for each.

## The key question: who stands behind it?

- **UPI** is not money at all. It is a *road*. The money moves from one **bank account** to another. Your *bank* owes you this money.
- **The digital rupee (e₹)** is *cash in digital form*. The **Reserve Bank of India** stands behind it, as with a banknote.
- **Crypto** has **nobody** behind it. Its worth is whatever others will pay.

```visual
{"type":"flow","title":"Who owes you the money?","steps":[{"title":"Banknote","text":"The Reserve Bank"},{"title":"Digital rupee","text":"The Reserve Bank"},{"title":"Bank balance, moved by UPI","text":"Your bank"},{"title":"Wallet balance in an app","text":"The company behind the app"},{"title":"Cryptocurrency","text":"Nobody"}]}
```

## What is the digital rupee?

The RBI started tests in 2022. In official English it is called **CBDC**, central bank digital currency. In 2026 it is still a *pilot project*: 19 banks offer wallets for private people, and by the summer about 1.2 crore people had tried it. It is still small compared with cash or UPI.

**How it works:** you install the e₹ app of a participating bank and load it from your account. Then you have digital notes and coins in the wallet. You pay by phone number or QR code. One e₹ is always worth ₹1.

**What is special about it**
- There is **no interest**, as with cash.
- If your bank failed, your e₹ would not be affected, because the RBI owes it.
- It can be made **programmable**: money that can only be used for a certain purpose, for example fertiliser or a travel allowance.
- Payments **without the internet** are being developed. Reports differ on how far this has come, so check with your bank.

## Side by side

| | UPI | Digital rupee | Crypto |
|---|---|---|---|
| What is it? | A way to pay | Money of the RBI | A traded asset |
| Value | ₹1 = ₹1 | ₹1 = ₹1 | Changes every second |
| Interest | Your account pays some | None | None |
| Works with | A bank account | A wallet from a bank | A wallet or platform |
| Legal tender? | It moves rupees | Yes | No |
| Wrong payment | Bank can help | Difficult, like cash | Usually lost |
| Tax when paying | None | None | 30% on the gain, even when you only *pay* with it |
| Supervision | RBI, NPCI | RBI | Hardly any |

Look at the tax line. If you paid for a phone with Bitcoin that had gained in value, that would be a *sale*, with 30% tax on the gain.

## Do I need the digital rupee?

For most people, nothing changes at the moment. UPI works brilliantly and is accepted everywhere. The e₹ could be useful

- if payments without the internet become common
- if you would like to keep some digital cash outside your bank
- if a government benefit is paid in this form

You lose nothing if you wait. If you are curious, try it with ₹100.

**A word about privacy:** cash leaves no traces. Digital payments always leave some. The RBI says that small e₹ payments should be similar to cash. How that works in detail is still being worked out.

## The frauds around the name

Because hardly anyone knows it exactly, fraudsters like to use it:

- "**Invest in e-rupee now, before the price rises!**" Nonsense. One e₹ is worth ₹1, today and in ten years. It cannot rise.
- "**The government is replacing old rupees. Exchange them here.**" False.
- "**RBI crypto coin, first issue.**" The RBI does not sell any.
- **Fake apps** with an RBI logo. Install only the app of your own bank, from the official store.

> Whoever promises a *profit* with the digital rupee is lying. Without exception.

## Worked example: three payments in Kochi

Annie runs a small bakery. On one morning, three customers want to pay ₹240.

**Customer 1** scans the UPI code. Two seconds later the soundbox speaks. The money is in Annie's bank account and earns a little interest.

**Customer 2** pays with the e₹ app. Annie's wallet shows ₹240. In the evening she moves it to her account, because it earns nothing in the wallet.

**Customer 3** offers "crypto worth ₹300, because I'm in a hurry". Annie thinks about it. By the evening it could be worth ₹280 or ₹330. She would need a wallet, would have to record it for tax, and could not pay the flour with it. She smiles and says, "Rupees, please."

She did not need a course in computer science. She asked: *what is it worth tomorrow, and who guarantees it?*

## And stablecoins?

They look like the digital rupee, because they too want to hold a fixed value. But a *private company* stands behind them, usually abroad, and the value is tied to the dollar. If the company has problems, the central bank does not help.

## Questions people ask

**Will the e-rupee replace cash?** The RBI says that it should *add to* cash and not replace it.

**Is my money in the e₹ wallet lost if I lose the phone?** Usually it can be restored through the bank and your phone number, but ask your bank how. Do not keep large amounts in it.

**Can I send e-rupees to someone without a wallet?** That depends on the app of your bank. Ask before you rely on it.

**Does UPI cost anything?** For normal payments from your bank account to people and shops, it is free for you.

**Is the e-rupee on a blockchain?** It uses related technology in parts. But there is a boss: the RBI. That is the decisive difference from crypto.

## Common mistakes

- **Taking the digital rupee for an investment.**
- **Calling UPI a currency.**
- **Believing that everything digital is crypto.**
- **Installing an "RBI app" from a link.**

## Try this today

Explain the difference between UPI and the digital rupee to someone in your family, in two sentences. If it works, you have understood it.

## Key takeaways

- UPI is a road, and the money on it belongs to bank accounts.
- The digital rupee is digital cash from the RBI and always worth ₹1.
- Nobody stands behind a cryptocurrency, and its value swings.
- There is no profit to be made with the digital rupee.
- Ask of every kind of money: who owes it to me?
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'Wallets, Keys and Seed Phrases: Who Really Holds the Coins?',
  description = 'Understand what a wallet does, compare platform, app and hardware storage, and learn the mistakes that cost everything.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
If you forget your bank password, you go to the branch. If your broker closes, your shares lie safely in the demat account. With crypto there is no branch and no demat system. There is only a secret number. Whoever knows it owns the coins. Whoever loses it owns nothing.

This lesson is not a recommendation to buy. But anyone who has coins should know it by heart.

## There are no coins in a wallet

The name is misleading. The coins are entries in the public list. Your wallet stores only the **keys** with which you can move them.

| Term | Compare it with | May I share it? |
|---|---|---|
| **Address / public key** | Your UPI ID | Yes, to receive |
| **Private key** | Your signature and PIN in one | **Never** |
| **Seed phrase** (12 or 24 words) | The master key to everything | **Never, to nobody, not even once** |

With the seed phrase, you can restore the wallet on any device in the world. So can a thief.

## Three ways of storing

| | On the platform | App on your phone (hot wallet) | Hardware device (cold wallet) |
|---|---|---|---|
| Who has the key? | The company | You | You |
| Easy to use? | Very | Medium | More difficult |
| Password forgotten | Support helps | Only the seed phrase helps | Only the seed phrase helps |
| Main danger | The company is hacked or fails | Malware, false approvals | Loss of device *and* seed phrase |
| Fits | Small sums | Small sums, with practice | Larger sums, with great care |

"**Not your keys, not your coins**" is an old saying. In November 2022 the large exchange FTX collapsed, and in July 2024 an Indian one was robbed. In both cases customers waited for years or months.

But the opposite is just as true: *your keys, your responsibility*. It is estimated that several million Bitcoins are lost for ever because somebody threw away a hard disk or a piece of paper.

```visual
{"type":"flow","title":"Which kind of storage?","steps":[{"title":"An amount you could lose","text":"Registered platform, two-step login"},{"title":"More than a month's income","text":"First ask: why so much?"},{"title":"Still yes","text":"Hardware device, seed phrase on paper in two places"},{"title":"In every case","text":"A person you trust knows that it exists"}]}
```

## How to handle the seed phrase

**Do**
- Write it by hand on paper, or stamp it in metal.
- Keep it in **two** different places.
- Check once, with a tiny amount, whether you can restore the wallet with it.

**Never**
- as a photo, screenshot or email
- in the cloud, in notes apps or messages
- typed into a website
- given to "support", even if they are friendly

> Nobody who is honest will *ever* ask you for the seed phrase. Not once. There is no exception.

## Before each transfer

There is no "undo". Therefore:

1. **Copy** the address. Do not type it.
2. **Compare** the first six and the last six characters. Some malware secretly swaps the address in the clipboard.
3. **Choose the right network.** The same coin can exist on several. The wrong network often means a total loss.
4. **Send a small amount first.** Wait. Has it arrived? Then the rest.
5. Never copy addresses from your *history*. Fraudsters send you tiny amounts from an address that looks like yours.

## False approvals

If you use a wallet with websites, they ask you to **sign**. Some signatures allow the site to take *all* your coins of one type, at any time later. This is how many wallets are emptied, *without* a stolen seed phrase.

- Do not click on "free coins" (airdrops).
- Use a separate, almost empty wallet for experiments.
- Remove old approvals regularly.

If you do not know what you are signing, do not sign.

## Which protection do you need on a platform?

- registered with the FIU
- a password that you use nowhere else
- two-step login with an **app**, and not by SMS
- a list of permitted withdrawal addresses
- a withdrawal limit
- Test the withdrawal **before** you put in larger sums.

## Worked example: Karan's three mistakes

Karan has coins worth ₹70,000 in an app wallet.

**Mistake 1:** a screenshot of the seed phrase is in his photo cloud.
**Mistake 2:** when the app has a problem, he writes in a public forum. "Support" answers in two minutes and sends a link.
**Mistake 3:** the page says, "Enter your 12 words to synchronise your wallet." He does it.

After forty seconds the wallet is empty. The transfer is public, for the whole world to see. Nobody can reverse it.

Karan calls 1930 and files a report. That is right and important. But the honest prospect is: the money is probably gone.

His sister Meena has coins worth ₹15,000 on a registered platform with app-based two-step login. "Isn't it risky that the platform has the keys?" Yes. But for this sum it is the smaller risk for her, because she knows that she would make mistakes 1 to 3 as well. The best storage is the one *you* can handle.

## If something happens to you

Without instructions, your family will never get the coins. And nobody will tell them that they exist.

- Write down *that* you own something, *where*, and *whom* they can ask for help.
- **Do not** put the seed phrase in the will. It is read by many people. Say where it is kept.
- Practise it once together, with a tiny amount.

If that is too complicated for you, it is a good sign that the sum should be small.

## Questions people ask

**Is a hardware device unbreakable?** No. But an attacker usually needs both the device and the PIN. Buy it only from the manufacturer, never used.

**What if the manufacturer closes?** With the seed phrase you can restore the coins in another wallet.

**Can the police get coins back?** Sometimes, if they land on a platform quickly. Every hour counts. That is why you should call 1930 immediately.

**Is fingerprint login enough?** It protects the phone. It does not protect you from entering the seed phrase on a false page.

## Common mistakes

- **A screenshot of the seed phrase.**
- **Trusting "support" in chats.**
- **Large sums without a test transfer.**
- **Telling nobody about it.**

## Try this today

If you own coins: where is your seed phrase? If the answer is "in my phone", move them to a new wallet with a new phrase, written on paper. If you own none: tell a friend who does.

## Key takeaways

- A wallet stores keys and not coins.
- Whoever has the seed phrase has everything, so never photograph or enter it.
- Platforms can fail, and people can make mistakes. Both are real risks.
- Transfers cannot be reversed. Test with a small amount.
- Make sure that your family knows it exists.
$md$
WHERE slug = 'crypto-wallets-private-keys-and-custody-security';

UPDATE lessons SET
  title = 'Tax on Crypto in India: 30%, 1% and No Pity for Losses',
  description = 'The four strict rules, worked through with real numbers, plus what to declare and why frequent trading hardly pays.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
Two friends each make a profit of exactly ₹0 with crypto in a year. One pays no tax. The other pays ₹12,480. Is that possible? In India, yes. This lesson explains why, and how to avoid becoming the second friend.

(The rules are those for the tax year 2026-27. The government confirmed in December 2026 that it was not planning a change for now. The next budget can still bring one.)

## What counts as a VDA?

The law speaks of **virtual digital assets** (VDA). These include cryptocurrencies, stablecoins, NFTs and similar tokens. The digital rupee is *not* one of them.

## The four strict rules

**1. A flat 30% on each gain, plus 4% cess = 31.2%.**
It does not matter whether you earn ₹3 lakh or ₹30 lakh, or whether you held it for ten minutes or ten years. The basic exemption and the ₹12 lakh rebate of the new regime do not help.

**2. Only the purchase price may be deducted.**
Trading fees, network fees, hardware, courses: none of it.

**3. Losses do not count.**
Not against other crypto gains, not against shares, not against salary.

**4. Losses cannot be carried forward.**

In addition there is **1% TDS** on the sale value.

## A simple calculation

Bought for ₹1,00,000, sold for ₹1,50,000. Fees: ₹1,200.

| | |
|---|---|
| Gain for tax | ₹50,000 (fees do not count) |
| Tax 31.2% | **₹15,600** |
| TDS already deducted (1% of ₹1,50,000) | −₹1,500 |
| Still to pay | ₹14,100 |
| What remains of the real profit of ₹48,800 | **₹33,200** |

## Rule 3 hurts the most

| | Trade A | Trade B | Together |
|---|---|---|---|
| Purchase | ₹1,00,000 | ₹1,00,000 | |
| Sale | ₹60,000 | ₹1,40,000 | |
| Result | −₹40,000 | +₹40,000 | **₹0** |
| Tax | ₹0 | ₹12,480 | **₹12,480** |

You have earned nothing and still pay ₹12,480.

```visual
{"type":"bar","title":"No profit, but tax to pay","unit":"inr","x":["Loss, trade A","Gain, trade B","Tax due"],"series":[{"name":"Amount","values":[-40000,40000,12480]}]}
```

With shares, you could offset the loss against the gain and would owe ₹0.

## When is it a taxable event?

More often than many people think:

- selling for rupees
- **swapping** one coin for another
- **paying** with a coin
- receiving coins as salary, prize, from *staking* or an *airdrop*: often income in your slab at the value on that day. A later gain is taxed again at 30%.
- **Gifts** above ₹50,000 a year from people who are not relatives: the *receiver* pays tax.

**Not taxable:** buying with rupees, holding, moving coins between your *own* wallets.

**Example of a swap:** you bought Bitcoin for ₹50,000. It is now worth ₹80,000, and you swap it for Ether. You have not seen a rupee. Still, ₹30,000 is gain, and ₹9,360 is due in tax. If Ether then falls by half, you still owe the tax.

## The 1% deduction

- The platform keeps 1% of the **whole sale value**, not of the profit.
- For most private people it applies when sales reach ₹50,000 a year (for others ₹10,000).
- It appears in your tax account and your annual information statement. The tax office therefore *knows* that you have traded.
- It is only an *advance payment*. You can set it against your tax or get it back with the return.

For people who trade a lot, however, the money melts away. Twenty sales of ₹50,000 each mean **₹10,000** in TDS, which is tied up until your return has been processed.

If you buy directly from a private person, *you* may have to deduct the 1%. One more reason to avoid it.

## In the tax return

1. Use form **ITR-2**, or ITR-3 if you have business income. ITR-1 is not possible.
2. Fill in the **Schedule VDA**: date of purchase, date of sale, cost, sale value. *Each* sale is a line.
3. Compare it with the TDS in your tax account.
4. **Coins abroad** or on foreign platforms may also have to be declared as foreign assets.
5. With a tax of ₹10,000 or more in the year, *advance tax* is due as well.

**Keep:** a yearly statement from each platform, as a file. If a platform closes, you can no longer get at it.

## How much must a trade bring?

Suppose that you make ten trades with ₹10,000 each. Five gain 20%, and five lose 20%.

- Result before tax: ₹10,000 − ₹10,000 = ₹0
- Tax: 31.2% of ₹10,000 = **−₹3,120**
- Fees, say 0.5% per purchase and sale: about **−₹1,000**

You lose ₹4,120, although you were right half the time. To reach just zero, you would have to be right clearly more often than you are wrong. Frequent trading fails here because of arithmetic, not because of talent.

## Worked example: Nikita's year

Nikita, salary ₹9,00,000, new regime. Without crypto she pays no income tax, because of the rebate.

- January: 0.01 Bitcoin sold, gain ₹18,000
- March: Ether sold, loss ₹11,000
- July: a coin swapped for another, gain ₹6,000

"My profit is ₹13,000. That's below ₹12 lakh, so I pay nothing." Two mistakes:

1. The loss does not count. Taxable: ₹24,000.
2. The rebate does not cover this tax. She owes 31.2% of ₹24,000 = **₹7,488**.

In truth she has ₹13,000 − ₹7,488 = **₹5,512** left for a year of excitement. She had not known about the swap in July at all, but the platform's statement showed it.

## Questions people ask

**I have only losses. Must I declare them?** Yes, the transactions belong in the schedule. Otherwise questions will follow because of the TDS.

**Is there really no advantage for long holding?** None. But if you do not sell, you also pay no tax.

**I haven't declared the past years. What now?** You can often submit an *updated return* with an additional payment. Speak to a tax adviser before you receive a notice.

**Does a foreign platform help to avoid it?** No. Residents are taxed on their worldwide income, and hiding it can become very expensive.

## Common mistakes

- **Offsetting losses** as with shares.
- **Forgetting swaps.**
- **Relying on the ₹12 lakh rebate.**
- **Thinking that 1% TDS was the whole tax.**

## Try this today

If you have ever sold or swapped coins, download the statement for the year. Add up only the *gains* and multiply by 0.312. Is this money set aside?

## Key takeaways

- Each crypto gain costs 31.2%, whatever your income and holding period.
- Losses and fees do not count.
- Swapping and paying are sales too.
- 1% TDS is an advance payment and tells the tax office about your trades.
- Frequent trading is a bad business for tax reasons alone.
$md$
WHERE slug = 'indian-vda-taxation-30-percent-tax-and-1-percent-tds';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'cryptocurrency'),
  'How to Check a Crypto Claim Before It Costs You Money',
  'how-to-check-a-crypto-claim',
  'Take apart typical promises with seven questions, simple sums and a look behind the project.',
  $md$
"This coin will do 100x." "Backed by real gold." "Our AI bot earns 1.5% a day." "Listed on a big exchange soon, only 200 places left."

Such sentences reach you through friends, videos and messages. You do not have to be an expert to test them. You only need seven questions and a calculator, and the courage to be the boring one.

## Seven questions

```visual
{"type":"flow","title":"From the promise to the facts","steps":[{"title":"Who says it?","text":"And what do they earn from it?"},{"title":"Where does the money come from?","text":"Who pays the return?"},{"title":"Do the sums","text":"What would it be in one year?"},{"title":"Who owns the coins?","text":"How many belong to the founders?"},{"title":"Who is behind it?","text":"Real names, real history?"},{"title":"Can I get out?","text":"Really, today, in rupees?"},{"title":"What do critics say?","text":"Search for name + \"problem\""}]}
```

If you find no answer to a question, *that is the answer*.

## Question 2 is the most important one

Every return comes from somewhere:

- with shares, from the profits of companies
- with bonds, from the interest of borrowers
- with rent, from tenants

And with a coin that "pays 18% a year"? The possible answers are:

1. New coins are created. Then each one becomes worth less. You get more slices of a pizza that is not growing.
2. The coins are lent to risky borrowers.
3. It is paid from the money of **new investors**. That is a Ponzi scheme.

"Our AI trades it" is not an answer. If the AI could do that, its owners would not need you.

## Question 3: let the calculator speak

**"1.5% a day"** sounds modest. With compounding, ₹10,000 becomes after one year:

10,000 × 1.015³⁶⁵ = about **₹23 lakh**. After two years, more than ₹52 crore.

**"100x"**: a coin has a total value of ₹5,000 crore. A hundred times that is ₹5,00,000 crore, more than most of the largest Indian companies are worth. For a picture of a dog?

$$\text{Total value} = \text{price} \times \text{number of all coins}$$

"It costs only ₹0.01, it can easily go to ₹1!" With 10 lakh crore coins, ₹1 each would mean a total value of ₹10 lakh crore. The low price only means that there are very many of them.

## Question 4: who holds the coins?

For many tokens you can look up the distribution publicly. Warning signs:

- The ten largest addresses own more than half.
- The team can create new coins whenever it likes.
- The founders' coins will be **released** soon. Then a wave of sales is coming.
- The money that makes trading possible (*liquidity*) is not locked. Then the makers can take it out overnight, and your coin can no longer be sold. This is called a **rug pull**.

```visual
{"type":"share","title":"A typical small token: who owns it?","unit":"percent","parts":[{"name":"Founders and friends","value":62},{"name":"Early investors","value":20},{"name":"Everybody else","value":18}],"caption":"An invented but typical example. If the founders sell, the price has no chance."}
```

## Words that should slow you down

| They say | It often means |
|---|---|
| "Guaranteed" | A lie. Nobody can guarantee this. |
| "Audited" | A company looked at the *program*, not at the honesty of the people |
| "Partnership with a big company" | They use its software, like millions of others |
| "Community project" | Nobody is responsible |
| "Presale, only today" | You are being hurried |
| "Backed by gold" | Where? Who checks? Can *you* collect it? |
| "Not financial advice" | They know exactly what they are doing |

## Proof that proves nothing

- **Screenshots of profits.** Made in one minute.
- **A price chart going up.** The makers can trade with themselves (*wash trading*).
- **A listing on an exchange.** Some list almost everything for a fee.
- **Stars and celebrities.** They were paid, or the video is forged.
- **A friend who has been paid.** In a Ponzi scheme, everybody is paid, until the last day.

## Worked example: ten minutes with "GreenVolt Coin"

Aman gets a message from an old school friend: "GreenVolt! Every coin is backed by solar power. 2% a week, for life!" Aman takes ten minutes.

1. *Who?* The friend gets 10% for each new member. He honestly mentions it.
2. *Where from?* "From solar parks." Which ones? No address. A solar park earns perhaps 10% to 14% a *year*. Here they promise 2% a *week*.
3. *Sums:* 1.02⁵² = 2.8. So **180% a year**.
4. *Coins:* 71% at three addresses.
5. *People:* the "director" has a photo that also appears on a website for stock pictures.
6. *Out?* "Withdrawal after 180 days."
7. *Critics:* two warnings in forums, one from another country with the same website under a different name.

Seven questions, seven bad answers. Aman does not write, "You're an idiot." He writes, "Look, I checked this. Can you withdraw *everything* today? Please try it. And please don't bring anyone else in until you have."

The friend tries. "System under maintenance." After that they call 1930 together.

## Is there anything serious at all?

There are projects with real developers, open code and years of history. Even there: serious does not mean *profitable*. A good team can build a useful thing whose coin nevertheless falls by 90%. The seven questions protect you from fraud. They do not protect you from normal, large losses.

## Questions people ask

**What is a "whitepaper"?** The description of a project. Many have been copied. Look for concrete dates, names and *risks*.

**How do I recognise paid recommendations?** Ask directly, "Are you paid for this, and do you own the coin yourself?" Look at older recommendations. What has become of them?

**Does it help if the project has an app in the official store?** No. Fraudulent apps get in there again and again, often with thousands of bought reviews. The store checks for viruses and not for honest returns.

**What if I miss a real chance?** That will happen. There will always be another one. Money that has been lost does not come back so easily.

**May I warn others publicly?** Yes, with facts and questions. Report fraud at cybercrime.gov.in.

## Common mistakes

- **Checking only the price** and not the source of the return.
- **Trusting a friend** who has not checked anything either.
- **Testing with a small withdrawal** and then paying in a lot.
- **Staying silent** out of embarrassment.

## Try this today

Take any promise from your messages and work out what it would be in a year. For a monthly rate r: (1 + r)¹². Write the result next to it and show it to somebody.

## Key takeaways

- Ask first where the return comes from.
- A small daily or weekly rate becomes an impossible number in a year.
- Look at the total value and at who owns the coins.
- Screenshots, celebrities and listings prove nothing.
- If a question remains unanswered, keep your money.
$md$,
  'INTERMEDIATE', 6, 7, TRUE
);

UPDATE lessons SET
  title = 'Crypto in a Portfolio: Swings, Limits and a Plan for the Exit',
  description = 'Work out what a crash would do to your whole wealth, set a limit, and decide the rules before you buy.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
This lesson does not tell you to buy crypto. It does not tell you that you must not. It answers another question: *if* somebody wants to, how can it be done so that the worst case remains a story and does not become a catastrophe?

The short answer: small, with rules, and with money you have already said goodbye to in your mind.

## How deep can it fall?

| Largest falls of Bitcoin | From peak to low | Rise needed to get back |
|---|---|---|
| 2013 to 2015 | −84% | +525% |
| 2017 to 2018 | −84% | +525% |
| 2021 to 2022 | −77% | +335% |
| 2025 to Dec 2026 | −68% | +213% |

And that is the *largest* coin. Many smaller ones fell by 95% or more and never came back.

Broad share indices also fell by 50% to 60% in very bad times. But behind them are companies that go on earning. With crypto there is no profit that pulls the price up again. A recovery is possible, but there is no reason why it *must* come.

In four of these phases, people heard, "This time it's different. The large investors are in now."

## The limit: do the sum backwards

Do not ask, "How much could I earn?" Ask, **"How much could disappear without changing my life?"**

You have ₹10,00,000. Crypto falls by 70%:

| Share in crypto | Loss | Effect on everything |
|---|---|---|
| 1% | ₹7,000 | −0.7% |
| 2% | ₹14,000 | −1.4% |
| 5% | ₹35,000 | −3.5% |
| 20% | ₹1,40,000 | **−14%** |
| 50% | ₹3,50,000 | **−35%** |

```visual
{"type":"bar","title":"Crypto falls by 70%. What happens to your wealth?","unit":"percent","x":["1%","2%","5%","20%","50%"],"xLabel":"Share held in crypto","series":[{"name":"Effect","values":[-0.7,-1.4,-3.5,-14,-35]}]}
```

A reasonable range for people who want to take part is **0% to 2%**, and at most **5%** for experienced ones with strong nerves. **0% is a completely good answer.** Nobody has missed retirement because they had no Bitcoin.

And even a small share is allowed only when the base is in place: no costly debts, an emergency fund, insurance, running investments.

## What does a small share bring?

If 2% triples, your wealth grows by 4%, before tax. Pleasant, but not a new life. If somebody says that you must take part in order to become rich, this calculation shows that they really mean *a large share*. And with that, the large risk is back.

After tax it looks even more modest: from a gain of ₹40,000, you keep ₹27,520.

## Five rules before you buy

> 1. **Upper limit:** at most __% of my wealth, and never more than ₹____.
> 2. **Source:** only money that is left over at the end of the month. *Never* a loan, an emergency fund or a goal.
> 3. **What:** only the largest ones. No tips, no presale, no lending, no futures.
> 4. **Trimming:** if it grows to more than double my limit, I sell back down to the limit.
> 5. **No top-up:** if it falls, I do *not* add beyond the limit.

Rule 4 is the hardest one. After a threefold rise, everyone feels clever.

```visual
{"type":"flow","title":"The plan for the exit","steps":[{"title":"Risen above twice the limit","text":"Sell down to the limit, set aside 31.2% tax"},{"title":"Fallen by 70%","text":"Do nothing. The loss was planned."},{"title":"I check it several times a day","text":"The sum is too large. Halve it."},{"title":"I need the money","text":"Then it should not have been there"}]}
```

## Leverage: the fastest way to zero

Some platforms offer futures with "20x". With 20 times leverage, a move of **5%** in the wrong direction is enough, and your stake is *gone completely*. Bitcoin moves by 5% on many ordinary days.

You can be right about the direction and still lose everything, because the price dips for ten minutes first. Do not touch it.

## The worst losses are not price falls

- **"Pig butchering":** weeks of friendly messages, often romantic, and then a "secret" trading platform. The profits are shown. The money is gone. People have lost their houses this way.
- **False recovery services** that promise to get lost coins back
- **Fake apps** and fake support
- **Clouds and "mining contracts"** with daily payouts
- **Rug pulls**

The scam lesson in Investing Basics and the lesson on checking claims show how to recognise them. The most important sentence: **if someone you have never met in person talks about crypto, it is a fraud.** That is true almost without exception.

## Worked example: two cousins, one boom

At the beginning of 2025, both have ₹8,00,000.

**Rohit** puts in ₹4,00,000, half of it in small coins. In October 2025 he has ₹7,00,000 in crypto and feels like a genius. He does not sell, "because of the tax". By December 2026 it is ₹1,30,000. He had also borrowed ₹1,00,000 at 18%.

**Devi** has a rule: 2%, i.e. ₹16,000. In October 2025 it is worth ₹22,000, not yet double her limit. She does nothing. By December 2026 it is ₹7,000. She has lost ₹9,000, shrugs, and her index fund has long since made up for it.

| | Start | Dec 2026 (crypto) | Lost |
|---|---|---|---|
| Rohit | ₹4,00,000 | ₹1,30,000 | **₹2,70,000** + interest |
| Devi | ₹16,000 | ₹7,000 | ₹9,000 |

Both had the same opinion about crypto. Both were wrong about the timing. The only difference was the *size*.

(If prices had risen further, Rohit would have been the hero of the family. It was never skill, in neither case.)

## When it is no longer an investment

Do you check prices at night? Do you hide losses? Do you borrow money to "get it back"? Then it is no longer about money. Talk to someone: Tele-MANAS on **14416**, free and around the clock. This is not weakness. These platforms are built so that people cannot let go.

## Questions people ask

**Should I sell now that it has fallen so far?** Ask: is the sum above my limit? Do I need the money? If twice no, you can wait. If yes, the past price does not matter.

**Is it a protection against inflation?** In 2022, when prices rose sharply worldwide, Bitcoin fell by about two thirds. As protection, that did not work.

**Do large companies and funds hold it?** Some do. Large investors make large mistakes too, and with other people's money.

**What about an SIP in Bitcoin?** It spreads the purchase dates. It does not change the fact that the whole can fall by 80%. The upper limit still applies.

## Common mistakes

- **The limit rises with the price.**
- **Borrowing money.**
- **Not selling because of the tax.** 31.2% of a gain is less than 100% of it.
- **Comparing yourself with winners.** The losers do not post.

## Try this today

Fill in rule 1: "At most __%, never more than ₹____." If you write 0, you are finished with this subject, and that is a good decision too.

## Key takeaways

- Falls of 70% to 85% are a normal part of crypto.
- Decide on the size by the loss you could bear.
- 0% to 2% is enough for people who want to take part, and 0% is fine.
- Leverage can take everything within minutes.
- Anyone you know only online who talks about crypto is after your money.
$md$
WHERE slug = 'assessing-crypto-volatility-scams-and-portfolio-caps';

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
    s := 'blockchain-and-cryptocurrency-fundamentals';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is a blockchain?',
        'Everybody keeps the same list, and a rule decides how new entries are added.',
        2, ARRAY['A bank in another country', 'A shared list with many copies and no central boss', 'A type of share', 'A mobile app by the RBI']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'Why is it so hard to change an old entry?',
        'A change would make all the later blocks invalid.',
        1, ARRAY['Each block contains the fingerprint of the previous one', 'The police watch it', 'It is printed on paper', 'Old blocks are deleted']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What protects a proof of stake network from cheats?',
        'The deposit is the security. Cheating would cost their own money.',
        4, ARRAY['They must pay a fine to the RBI', 'They need a licence', 'They use more electricity', 'They can lose the coins they deposited']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which statement about the digital rupee is right?',
        'One e-rupee is always worth one rupee.',
        3, ARRAY['It is the Indian name for Bitcoin', 'Its price changes every minute', 'It is issued by the Reserve Bank and is not a cryptocurrency', 'It is mined by private computers']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A blockchain says that a bag contains real saffron. What does this prove?',
        'The technology protects the entry from later changes. It does not check whether it was true.',
        2, ARRAY['That the saffron is real', 'Only that somebody entered it', 'That the bag exists', 'That the seller is honest']);

    s := 'bitcoin-ethereum-and-stablecoins-explained';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is special about the number of Bitcoins?',
        'The limit is written into the program. Scarcity alone does not guarantee value.',
        4, ARRAY['It doubles every year', 'The RBI decides it', 'It has no limit', 'It is limited to 21 million']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What is a smart contract?',
        '"If A happens, do B." It also carries out programming errors.',
        3, ARRAY['A contract signed by a lawyer', 'An insurance policy', 'A program that carries out rules automatically', 'A bank loan']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What does the case of TerraUSD show?',
        'It depended on a program and on trust. When trust vanished, so did the value.',
        2, ARRAY['Stablecoins are insured', 'A "stable" coin can lose almost everything', '20% interest is normal', 'Dollars are worthless']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'A coin costs ₹0.001. Is it cheap?',
        'Price × number of coins shows the total value. There can be trillions of coins.',
        1, ARRAY['You cannot tell without knowing how many coins exist', 'Yes, very', 'Yes, because it can rise to ₹1', 'No, coins below ₹1 are illegal']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Someone owns five different coins. Why is this not much diversification?',
        'In a slump the whole market falls, and the small coins fall most.',
        4, ARRAY['Five is an odd number', 'Coins never fall', 'Each has its own bank', 'Coins usually fall together']);

    s := 'how-india-treats-crypto';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the status of crypto in India at the end of 2026?',
        'You may trade it, but nobody has to accept it, and buyers have hardly any protection.',
        2, ARRAY['Completely banned', 'Not forbidden, not legal tender, and taxed', 'Official money', 'Regulated by SEBI like shares']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What does FIU registration of a platform mean?',
        'It is a minimum and not a mark of quality.',
        1, ARRAY['It must follow rules against money laundering', 'Your coins are insured', 'The government guarantees its profits', 'Its coins cannot fall']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why are P2P sales to strangers risky?',
        'You may have to prove for weeks that you knew nothing.',
        4, ARRAY['They are always too cheap', 'UPI does not work at night', 'You must meet at a bank', 'The buyer''s money may come from a crime, and your account can be blocked']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'A crypto platform fails. Who pays you back up to ₹5 lakh?',
        'The deposit insurance covers bank deposits only.',
        3, ARRAY['DICGC', 'SEBI', 'Nobody', 'Your state government']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'An app asks for "18% tax in advance" before you can withdraw. What is it?',
        'Tax is paid to the government and never to an app in order to release your money.',
        2, ARRAY['A normal rule', 'A fraud', 'The 1% deduction', 'A bank charge']);

    s := 'e-rupee-crypto-and-upi-compared';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who stands behind the digital rupee?',
        'It is a direct promise of the RBI, like a banknote.',
        4, ARRAY['Your phone company', 'A private crypto firm', 'Nobody', 'The Reserve Bank of India']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is UPI?',
        'The money itself lies in bank accounts. UPI is the road.',
        3, ARRAY['A new currency', 'A cryptocurrency', 'A way of moving money between bank accounts', 'A type of loan']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Someone offers "e-rupee at a discount, the price will double". What is it?',
        'One e-rupee is always worth one rupee.',
        2, ARRAY['A good chance', 'A fraud', 'An RBI scheme', 'A bank deposit']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You keep ₹1,000 in an e-rupee wallet for a year. How much interest do you earn?',
        'It is like cash. Money for longer belongs in an account or deposit.',
        1, ARRAY['None', '₹35', '₹70', '₹120']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You pay for a watch with a coin that has gained ₹5,000 in value. What happens for tax?',
        'Using crypto to pay is treated as a transfer, with tax on the gain.',
        4, ARRAY['Nothing, because you did not get rupees', 'The shop pays the tax', 'You receive a refund', 'The gain counts as a sale and is taxed']);

    s := 'crypto-wallets-private-keys-and-custody-security';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does a crypto wallet really store?',
        'The coins are entries in the public list. The key proves that you may move them.',
        2, ARRAY['The coins themselves', 'The keys that move your coins', 'Rupees', 'Your tax return']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A support employee asks for your 12 words to solve a problem. What do you do?',
        'No honest company ever needs the seed phrase.',
        1, ARRAY['Give nothing, because it is a fraud', 'Send only six words', 'Send them by voice message', 'Send them if the logo is right']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What is the best place for a seed phrase?',
        'Everything that is online can be stolen online.',
        4, ARRAY['In the photo gallery', 'In an email to yourself', 'In a public chat', 'On paper or metal in two safe places']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why should you first send a small amount?',
        'The test costs a small fee and can save everything.',
        3, ARRAY['Small amounts are tax-free', 'It is faster', 'A transfer to a wrong address or network cannot be reversed', 'The platform requires it by law']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What does "not your keys, not your coins" mean?',
        'If the platform is hacked or fails, you are only one of its creditors.',
        2, ARRAY['You must keep coins at home', 'If a platform holds the keys, you depend on it', 'Keys cost extra', 'Coins belong to the bank']);

    s := 'indian-vda-taxation-30-percent-tax-and-1-percent-tds';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You make a gain of ₹20,000 with one coin and a loss of ₹20,000 with another. How much tax is due, with cess?',
        'The loss does not count: ₹20,000 × 31.2% = ₹6,240.',
        4, ARRAY['₹0', '₹12,480', '₹200', '₹6,240']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which of these is not a taxable event?',
        'Nothing has been transferred to someone else. The other three count as transfers.',
        3, ARRAY['Swapping Bitcoin for Ether', 'Paying for a phone with Bitcoin', 'Moving coins between your own wallets', 'Selling for rupees']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What may you deduct from the sale value?',
        'The law allows only the cost of buying.',
        2, ARRAY['Trading fees and internet costs', 'Only the purchase price', 'The price of a hardware wallet', 'Losses from last year']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You sell coins for ₹2,00,000 with a loss. The platform deducts 1%. What happens to these ₹2,000?',
        'TDS is an advance payment. Claim it in your return.',
        1, ARRAY['They count as tax already paid and can be refunded', 'They are lost', 'They are a fee of the platform', 'They go to the buyer']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Someone earns ₹8 lakh in the new regime and has a crypto gain of ₹30,000. Which tax applies to the gain?',
        'Crypto gains are taxed at a special rate, outside the rebate.',
        4, ARRAY['None, because income is below ₹12 lakh', '5%', '12.5% above ₹1.25 lakh', '31.2%, because the rebate does not cover it']);

    s := 'how-to-check-a-crypto-claim';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A bot promises 5% a week. What does this mean in a year with compounding?',
        '1.05⁵² is about 12.6. No honest business can do this.',
        2, ARRAY['5%', 'More than twelve times the money', '60%', '260% exactly']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What is the first question about a coin that pays "20% interest"?',
        'If there is no real source, it usually comes from new investors or new coins.',
        1, ARRAY['Who pays this return, and from what?', 'What does the logo look like?', 'How many followers does it have?', 'Which colour is the app?']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A coin costs ₹0.02, and there are 5 lakh crore of them. What is the total value?',
        '5,00,000 crore × ₹0.02 = ₹10,000 crore. A low price per coin does not mean small or cheap.',
        4, ARRAY['₹0.02', '₹2 crore', '₹5 lakh crore', '₹10,000 crore']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'What is a rug pull?',
        'It is easy when a few people hold most coins or control the liquidity.',
        3, ARRAY['A tax on crypto', 'A kind of wallet', 'The makers take out the money, and the coin can no longer be sold', 'A price rise']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'A friend shows a screenshot with a profit of ₹2 lakh. What does it prove?',
        'Images and even whole apps are easily forged. Only a full withdrawal counts.',
        2, ARRAY['That the app is honest', 'Nothing', 'That you will earn the same', 'That the tax has been paid']);

    s := 'assessing-crypto-volatility-scams-and-portfolio-caps';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'You hold 4% of your wealth in crypto. It falls by 75%. What is the effect on the whole?',
        '4% × 75% = 3%.',
        4, ARRAY['−75%', '−4%', '−30%', '−3%']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A price falls by 80%. How large must the rise be to get back?',
        'From 20 back to 100 is a rise of 80 ÷ 20 = 400%.',
        3, ARRAY['80%', '100%', '400%', '180%']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'With 10 times leverage, which move against you wipes out your stake, roughly?',
        '10 × 10% = 100%. Such moves happen in crypto within days or hours.',
        2, ARRAY['100%', '10%', '50%', '1%']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your limit is 2%, and your crypto has grown to 5% of your wealth. What does rule 4 say?',
        'It is more than double the limit. Trimming keeps a lucky gain from becoming a large risk.',
        1, ARRAY['Sell back down to the limit', 'Raise the limit to 5%', 'Borrow and buy more', 'Ignore it']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A friendly stranger online shows you a "secret" crypto platform. What is it, almost certainly?',
        'This is the typical beginning of "pig butchering". Stop all contact.',
        4, ARRAY['A good opportunity', 'A registered broker', 'A bank service', 'A fraud']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
