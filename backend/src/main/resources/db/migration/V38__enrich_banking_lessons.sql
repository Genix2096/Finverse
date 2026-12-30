-- ============================================================
-- FinVerse — V38: Longer banking lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Understanding Bank Accounts and Interest Rates',
  description = 'What each type of account is for, how interest is worked out, and how to stop money from sitting idle.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Most of us opened our first bank account because someone told us to: a parent, a college or an employer. We signed where the pencil cross was, and have used the same account ever since. That is fine for receiving a salary. But an account chosen by accident rarely does the best job with your money.

This lesson explains which account does what, and how banks work out the interest they pay you.

## What a bank does with your money

When you deposit ₹10,000, the bank does not put it in a box with your name on it. It lends most of it to others, such as home buyers and shops, at a higher rate. It pays you a part of what it earns and keeps the difference.

That is why a deposit is really **a loan from you to the bank**. You are paid for lending, and how much depends on how long you promise to leave the money there.

## The main types of account

| Account | What it is for | Interest | Access |
|---|---|---|---|
| **Savings** | Salary, daily use, a buffer | Low, often 2.5% to 3.5% | Any time |
| **Current** | Businesses with many payments | Usually none | Any time |
| **Fixed deposit (FD)** | A lump sum you can leave alone | Higher, about 6% to 7% | Early exit costs a little |
| **Recurring deposit (RD)** | A fixed sum saved each month | Similar to an FD | Early exit costs a little |
| **Basic savings (BSBD)** | People who need a no-frills account | Same as savings | Any time, with limits on free cash withdrawals |

A **salary account** is a savings account with extras while your employer pays into it. When you leave the job, it normally turns into a regular account. Then minimum balance rules may start to apply.

A **basic savings account** has no minimum balance. Every bank must offer it. From April 2026 it includes a debit card, internet and mobile banking, and at least four free withdrawals a month.

## How savings interest is worked out

Banks calculate interest on your **balance at the end of each day**. They add it to your account every quarter, or more often.

> One day's interest = balance × yearly rate ÷ 365

₹1,00,000 at 2.5% earns about ₹6.85 a day. If you withdraw ₹60,000 on the 10th, you still earn on the full amount for the first nine days.

Rates are usually shown "per annum", which means per year. A six-month deposit at 6% does not pay 6%. It pays about half of that.

## Simple and compound interest

With **simple interest** you earn only on the amount you put in. With **compound interest** the interest is added, and then earns interest too.

₹1,00,000 at 7% for five years becomes:

- ₹1,35,000 with simple interest
- ₹1,40,255 when it is compounded once a year

Most Indian banks compound fixed deposits every quarter. If you choose to have the interest paid out each month, you receive an income, but the deposit itself does not grow.

## The cost of doing nothing

The most common banking mistake is not a wrong choice. It is leaving a large sum in a savings account for years.

Suppose ₹3,00,000 sits untouched for five years.

```visual
{"type":"bar","title":"₹3,00,000 left alone for five years","unit":"inr","x":["Savings account at 2.5%","Fixed deposits at 6.5%"],"series":[{"name":"Interest earned","values":[39422,111026]}],"caption":"Interest added once a year, before tax. Rates change, so check the current ones."}
```

The gap is more than ₹71,000. Nothing risky was needed, only a decision.

It does not mean that you should lock everything away. Money you may need this month belongs in savings. A useful split is:

- **One month of expenses** in the savings account
- **The rest of your emergency money** in deposits you can break, or a sweep-in account
- **Money for later goals** wherever those goals need it

A *sweep-in* account moves extra balance into a deposit automatically and brings it back when you need it. The Saving category explains it in detail.

## Is my money safe?

Deposits in Indian banks are insured by the **DICGC**, a part of the Reserve Bank of India. The cover is **₹5 lakh for each person in each bank**, including interest. All your savings, current, fixed and recurring deposits in that bank are added together.

So ₹12 lakh in one bank has ₹5 lakh insured. The same sum across three banks, ₹4 lakh in each, is fully covered. Two branches of the same bank count as one bank.

Bank failures are rare. But insurance is free and already there, so it makes sense to use it well.

## Worked example: Ramesh reorganises

Ramesh has ₹4,20,000 in a savings account at 2.5%. It earns about ₹10,500 a year. His monthly expenses are ₹35,000.

He makes one change:

- ₹50,000 stays in savings.
- ₹1,60,000 goes into four FDs of ₹40,000 as emergency money. He can break one without touching the others.
- ₹2,10,000 goes into a two-year FD for his daughter's college admission.

At 6.5%, the deposits earn about ₹24,050 a year. With ₹1,250 from savings, that makes ₹25,300. He has more than doubled his interest in one afternoon, and he can still reach the emergency money the same day.

## Tax on interest

Interest is income, and it is taxed at your slab rate. For FDs, the bank deducts tax (TDS) once the interest from that bank passes ₹50,000 in a year, or ₹1 lakh if you are 60 or older. No deduction does not mean that no tax is due. You still report the interest in your return.

## How many accounts do you need?

Two or three are plenty for most people: one for salary and bills, one for savings, and perhaps one joint account. Each extra account is another password, another balance to maintain and another thing for your family to find. Close the ones you do not use. If you close an account within the first year, some banks charge a fee.

## Common mistakes

- **Comparing only the rate.** A 0.5% higher rate on ₹50,000 is ₹250 a year. Good service and nearby branches may matter more.
- **Choosing a long FD for money you need soon.**
- **Leaving an old salary account open** with no balance and growing charges.
- **Not adding a nominee.** It takes a minute, and it can save your family months.

## Try this today

Open your banking app and note your balance and its interest rate. Subtract one month of expenses. The rest is money that could be working harder.

## Key takeaways

- A deposit is a loan to the bank. The longer the promise, the higher the rate.
- Savings interest is worked out every day on the closing balance.
- Keep about a month of expenses in savings, and move the rest.
- Insurance covers ₹5 lakh per person per bank.
- Interest is taxable, whether or not the bank deducts TDS.
$md$
WHERE slug = 'understanding-bank-accounts-interest-rates';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'banking'),
  'Bank Charges and Minimum Balance: Stop Paying for Your Own Money',
  'bank-charges-and-minimum-balance',
  'Find the small fees hiding in your statement, understand average balance rules, and learn how to avoid most of them.',
  $md$
₹295 here, ₹27 there, ₹17.70 every quarter. Bank charges are like mosquitoes: each one is small, and you notice them only when you look. A person who never looks can easily pay a few thousand rupees a year for the privilege of using their own money.

Most of these charges can be avoided. You only need to know what triggers them.

## The usual suspects

| Charge | What triggers it | How to avoid it |
|---|---|---|
| **Low balance** | Average balance below the required level | Choose an account with no minimum |
| **ATM withdrawals** | More than the free number each month | Withdraw less often, use your own bank |
| **Debit card** | Yearly fee, even if unused | Ask for a basic card, or give the card back |
| **SMS alerts** | Quarterly fee in some banks | Ask about free app or email alerts |
| **Failed autopay** | Not enough balance on the due date | Keep a small cushion |
| **Cheque return** | A cheque you wrote bounces | Check your balance before writing one |
| **Branch services** | Extra cheque books, cash handling, statements | Use the app where possible |

Banks add **18% GST** to most charges. A ₹250 card fee becomes ₹295.

## Average balance, explained

Many people think the rule is "never go below ₹10,000". Usually it is not. Banks look at the **average monthly balance**, or AMB: your closing balances for every day of the month, added up and divided by the number of days.

> Average balance = sum of all daily closing balances ÷ days in the month

Suppose an account needs an average of ₹10,000 in a 30-day month.

- You keep ₹30,000 for 10 days and ₹0 for 20 days.
- The sum is 10 × ₹30,000 = ₹3,00,000.
- The average is ₹3,00,000 ÷ 30 = **₹10,000**.

You have met the rule, even though the account was empty for most of the month. It works the other way too. If you usually hold ₹12,000 but drop to ₹1,000 for half the month, your average is ₹6,500, and you may be charged.

If you are short near the end of the month, a larger deposit for a few days can lift the average. But check first. Moving ₹60,000 around to avoid a ₹300 charge is only worthwhile if the money is free anyway.

## You may not need a minimum at all

The rules have changed in favour of customers. The State Bank of India dropped the penalty in 2020, and most other government banks have followed for ordinary savings accounts. Many private banks still require a balance, sometimes a high one in cities.

Three ways to stop worrying about it:

1. **A government bank account** with no penalty.
2. **A digital or "zero balance" account.** Check the other fees too.
3. **A basic savings account (BSBD).** Every bank must offer it with no minimum. It includes a card, digital banking and at least four free withdrawals a month. You can hold only one basic account across all banks.

You can also ask your present bank to change your account to a basic one.

## ATM withdrawals

At your own bank's machines you usually get five free transactions a month. At other banks' machines it is often three in the largest cities and five elsewhere. After that, a cash withdrawal costs up to **₹23 plus GST**, which is about ₹27. At many banks, even checking your balance uses up a free transaction.

Plan ahead: two larger withdrawals a month are cheaper than eight small ones. For payments of any size, UPI is free for ordinary people.

## Worked example: Salim's yearly total

Salim never looks at his statement. A friend asks him to search for the word "charges". These are the results for twelve months:

| Charge | How it adds up | Per year |
|---|---|---|
| Low balance | 4 months × ₹354 | ₹1,416 |
| ATM | 4 extra a month × ₹27.14 × 12 | ₹1,303 |
| Debit card | Once | ₹295 |
| SMS | 4 quarters × ₹17.70 | ₹71 |
| **Total** | | **₹3,085** |

```visual
{"type":"bar","title":"What Salim paid in one year","unit":"inr","x":["Low balance","ATM","Debit card","SMS"],"series":[{"name":"Charges","values":[1416,1303,295,71]}],"caption":"Example charges including GST. Your bank's list will differ."}
```

His savings account paid him ₹410 of interest in the same year. In effect, he paid the bank ₹2,675 to look after his money.

Salim opens an account without a minimum balance, plans two ATM visits a month and gives up a second card he never uses. The next year he pays ₹295.

## How to find your charges

```visual
{"type":"flow","title":"A ten-minute check","steps":[{"title":"Download","text":"Get your last 12 months as a PDF or spreadsheet."},{"title":"Search","text":"Try: CHG, CHRG, AMB, MAB, GST, FEE, SMS, AMC."},{"title":"Add up","text":"Group by type and total the year."},{"title":"Act","text":"Change a habit, change the account, or ask for a refund."}]}
```

Every bank must publish its charges. Look for "schedule of charges" or "service charges" on its website.

## Asking for a refund

It is worth asking, especially if you are a long-term customer, if it is the first time, or if the bank did not warn you. Banks should inform you when your balance falls below the minimum and give you time to correct it.

Keep it short and polite:

> "On 3 November I was charged ₹354 for low balance. I did not receive a warning. I have been a customer for six years. Please reverse the charge."

Write through the app or by email so that you have a record. If the bank refuses and you believe the charge breaks its own rules, you can take the complaint further. A later lesson in this category shows you how.

A bank cannot push an ordinary savings account below zero with low-balance penalties alone. If you see a negative balance because of them, complain.

## The charges you agreed to by accident

Some deductions are not bank fees at all:

- insurance added when you opened the account
- subscriptions paid by card or UPI autopay
- a "premium" account upgrade offered on the phone

Look at the autopay or mandates section of your app. Cancel whatever you do not recognise, and ask the bank to explain it in writing.

## Questions people ask

**Is a premium account worth it?** Only if you use its benefits and would keep the large balance anyway. ₹1,00,000 held at 2.5% instead of 6.5% costs you about ₹4,000 a year in lost interest.

**Can I just leave an unused account at zero?** Close it instead. Charges can build up, and forgotten accounts are attractive to fraudsters.

**Are transfers free?** UPI is free for people. NEFT made online from a savings account is free too. IMPS and transfers made at a branch may cost a few rupees.

## Common mistakes

- **Opening accounts for a joining gift** and forgetting them.
- **Confusing average with minimum.** One bad day will not ruin the month, but two bad weeks may.
- **Paying for alerts that the app gives free.**
- **Never reading a message** that says "revision of charges".

## Try this today

Search the last three months of your statement for "CHG" and "GST". Multiply what you find by four. That is roughly what your bank account costs you each year.

## Key takeaways

- Small charges, plus 18% GST, can cost thousands a year.
- The usual rule is about your average balance and not your lowest one.
- Accounts without a minimum balance are easy to find.
- Plan cash withdrawals to stay within the free limit.
- Ask for unfair charges to be reversed, in writing.
$md$,
  'BEGINNER', 6, 2, TRUE
);

UPDATE lessons SET
  title = 'UPI, NEFT, RTGS, IMPS: Which Transfer Method Should You Use?',
  description = 'Four ways to send money, what makes each one different, and what to do when a payment goes wrong.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 3,
  markdown_content = $md$
You split a bill by UPI, pay a deposit by NEFT, and one day a builder asks for "RTGS only". They all move money from one bank to another. So why are there four systems, and does it matter which one you choose?

For small payments, hardly. For large or urgent ones, very much.

## The four at a glance

| | UPI | IMPS | NEFT | RTGS |
|---|---|---|---|---|
| **Speed** | Seconds | Seconds | In half-hour batches | Usually within minutes |
| **Smallest amount** | ₹1 | ₹1 | No minimum | ₹2 lakh |
| **Largest amount** | Usually ₹1 lakh a day, more for some payments | ₹5 lakh | No general limit | No general limit |
| **You need** | UPI ID, phone number or QR code | Account number and IFSC | Account number and IFSC | Account number and IFSC |
| **Works** | Day and night | Day and night | Day and night | Day and night |

Your own bank may set lower limits, especially for new payees or a new phone.

## What each one is good at

**UPI** is for everyday life: shops, friends, auto fares, bills. The general limit is ₹1 lakh a day. Some payments to verified businesses, such as tax, hospitals, education, insurance and investments, can go up to ₹5 lakh each.

**IMPS** sends money instantly to a bank account. Use it when the amount is above your UPI limit and up to ₹5 lakh, or when the other person does not use UPI. Some banks charge a few rupees.

**NEFT** collects payments and settles them every half hour. It is ideal when an hour's delay does not matter. Made online from a savings account, it is free.

**RTGS** moves large sums one by one, in real time. It is made for property, vehicles and business payments of ₹2 lakh and more.

```visual
{"type":"flow","title":"A quick way to choose","steps":[{"title":"Up to ₹1 lakh","text":"UPI is simplest."},{"title":"₹1 to 5 lakh, urgent","text":"IMPS arrives in seconds."},{"title":"Any amount, no rush","text":"NEFT is free online."},{"title":"₹2 lakh or more, urgent","text":"RTGS is built for it."}]}
```

## Worked example: Neelam pays for a car

Neelam is buying a used car for ₹4,60,000. The seller will hand over the keys when the money arrives.

- **UPI** will not work, because the amount is above her daily limit.
- **IMPS** could work, since it is below ₹5 lakh. But her bank allows only ₹2 lakh by IMPS in the app.
- **NEFT** would arrive in about half an hour to an hour. That is fine, but the seller would have to wait.
- **RTGS** suits it best: above ₹2 lakh, and usually complete within minutes.

She prepares the day before. She adds the seller as a payee, because banks often limit payments to a new payee for the first day. She checks that the **name shown by the bank matches** the name on the car's registration. Then she sends ₹1 as a test. On the day itself, the rest takes three minutes.

## Before you press send

1. **Check the name.** Your app shows the account holder's name before you confirm. If it is not the person or shop you expect, stop.
2. **Check the amount.** An extra zero is easy to type.
3. **Test large payments** with a small sum first.
4. **Never pay in a hurry** because a stranger on the phone says so.

A PIN is needed only to **send** money. You never have to enter a PIN, scan a code or share an OTP to *receive* it. Anyone who tells you otherwise is trying to steal from you.

## When something goes wrong

### Money left, but did not arrive

This happens when one of the banks or the network is slow. Do not pay again at once. Check the status in your app. Most failed UPI and IMPS payments return on their own, often within minutes and usually by the next working day. If the money is not back, raise a complaint inside the app against that transaction. Banks must pay compensation of ₹100 a day for delays beyond the allowed time in many of these cases.

### You sent it to the wrong person

- Contact your bank or app at once with the transaction number.
- Ask the bank to contact the other bank. It cannot simply take the money back without the receiver's agreement.
- If you know the person, ask politely in writing.
- If the bank does not resolve it, you can complain to NPCI for UPI payments, and later to the banking ombudsman.

This is why the name check matters more than anything else on this page.

### Someone sent you money by mistake

Do not send it back to a stranger who calls you. It may be a trick, or the payment message may be false. First check your real balance. Then tell your bank and let it reverse the payment.

## UPI extras worth knowing

- **UPI Lite** is a small wallet inside the app for tiny payments without a PIN. It keeps your bank statement short.
- **AutoPay** allows regular payments, such as a subscription. Review the list twice a year and cancel what you do not need.
- **Credit cards on UPI.** Some cards can be linked for payments to shops. It is still borrowing, so pay the full bill.
- **UPI Circle** lets you allow a family member to pay from your account within a limit. It is much safer than sharing your PIN.

## Keep a record

Every transfer has a reference number, called UTR or RRN. For rent, deposits, loans to friends and anything above ₹10,000, take a screenshot or note this number, and write a clear message such as "Rent March 2027, flat 4B". It has settled many arguments.

## Questions people ask

**Will my UPI payments be taxed?** Moving your own money, or splitting a bill, is not income. But if customers pay you for goods or work, that is income, however it arrives.

**Is there a charge for UPI?** Not for ordinary people paying from a bank account.

**Is a bank transfer safer than UPI?** All four are secure. The danger is nearly always in *whom* you pay, not in how.

**Which one should I use for rent?** UPI if it is within your limit. If not, a monthly NEFT standing instruction works well, because you never forget it.

## Common mistakes

- **Paying twice** because the first payment showed "pending".
- **Typing an account number from memory.** Copy it, then compare the last four digits.
- **Trusting a screenshot as proof of payment.** Pictures are easy to fake. Check your own account.
- **Leaving a large transfer to the last hour**, when a new-payee limit can stop you.

## Try this today

Open your UPI or bank app and look up two numbers: your daily UPI limit and your IMPS limit. Finding out now is better than at a hospital counter.

## Key takeaways

- UPI for daily payments, IMPS for urgent sums up to ₹5 lakh, NEFT when there is no rush, and RTGS for ₹2 lakh and more.
- Always check the name before you confirm.
- You need a PIN to send money, never to receive it.
- If a payment is pending, wait and check before trying again.
- Keep the reference number for anything important.
$md$
WHERE slug = 'upi-neft-rtgs-imps-which-to-use';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'banking'),
  'Staying Safe From Payment Fraud',
  'stay-safe-from-payment-fraud',
  'Learn the few patterns behind almost every scam, the rules that stop them, and exactly what to do in the first hour if it happens to you.',
  $md$
"Madam, I am calling from the police. A parcel in your name contains drugs. Do not tell anyone. Stay on this video call." Within three hours, a retired teacher had moved her life's savings to a "safe account". There was no parcel. There was no police officer.

People who are cheated like this are not stupid. Doctors, bankers and engineers have all fallen for it. Fraudsters do not break into your bank. They persuade **you** to open the door. The good news is that nearly all of them use the same few tricks.

## The pattern behind every scam

```visual
{"type":"flow","title":"How a scam is built","steps":[{"title":"Surprise","text":"A call, message or offer you did not expect."},{"title":"Strong feeling","text":"Fear, greed, love or worry for family."},{"title":"Hurry","text":"\"In the next ten minutes\" and \"tell nobody\"."},{"title":"The ask","text":"Pay, click, install, share a code."}]}
```

If you notice the first three, you do not have to work out the fourth. **Hang up.** A real bank, court or company will still be there in an hour.

## Common forms

| What you hear or see | What is really going on |
|---|---|
| "Your KYC has expired, click here" | A false page collects your login |
| "Scan this code to receive money" | Codes and PINs only *send* money |
| "This is the police, you are under digital arrest" | No such thing exists in Indian law |
| "Earn ₹3,000 a day for liking videos" | Small payouts first, then a large "deposit" that you lose |
| "Install this app so that I can help you" | The app shows them your screen |
| "Mum, I lost my phone, send money to this number" | A stranger, or a copied voice |
| "Our group made 40% last month" | A false trading app with invented profits |
| "Your power will be cut off tonight" | A scare to make you call a false number |

Search results can be traps as well. Fraudsters publish false customer care numbers. Take the number from the back of your card or from the official app.

## Seven rules that stop most fraud

1. **Never share** an OTP, PIN, CVV or password. No bank employee needs it.
2. **A PIN is for paying.** Never enter it to receive.
3. **Do not install apps** because a caller asks you to, and never share your screen with a stranger.
4. **Do not use links** in messages. Open the bank's app yourself.
5. **Call back** on a number you already have. If "your son" is in trouble, ring his old number or ask a question only he can answer.
6. **Wait and tell someone.** A scam depends on secrecy. Two minutes with a friend breaks the spell.
7. **Lower your limits.** Set your card and UPI limits to what you normally use, and switch off international payments when you do not travel.

Print these for your parents. Agree on a **family word** that only you know, to be used in any call for urgent help.

## Set up your phone

- Use a screen lock, and a different PIN for payments.
- Turn on alerts for every transaction, by SMS and in the app.
- Keep your bank's block-card number in your contacts.
- If your phone suddenly loses its network for hours, call your provider from another phone. Someone may have copied your SIM.
- Update your phone, and install apps only from the official store.

## If it happens: the first hour

Speed matters more than anything else. Money moves through several accounts within minutes, and it can sometimes be frozen on the way.

```visual
{"type":"flow","title":"Act in this order","steps":[{"title":"Call 1930","text":"The national cybercrime helpline. Have the transaction number ready."},{"title":"Call your bank","text":"Block the card, UPI and net banking. Note the complaint number."},{"title":"File online","text":"cybercrime.gov.in, with screenshots."},{"title":"Change passwords","text":"Email first, then banking, from a clean phone."}]}
```

Do not delete the messages, however ashamed you feel. They are evidence. Do not pay anyone who promises to "recover" your money for a fee, because this is often the same gang again.

## Who bears the loss?

It depends on how the money was taken, and on **how quickly you report it**.

Until the end of 2026, the older RBI rules on unauthorised payments apply. New rules cover payments made from **1 January 2027**. In outline:

- If the bank is at fault, you do not pay.
- If the fault lies elsewhere in the system, and not with you or the bank, you have no loss if you report within **five calendar days**.
- After you have reported, further losses are the bank's.
- It is the bank's job to prove that you were responsible.
- For smaller frauds, there is a new compensation scheme with limits and conditions.

If you gave away the OTP or approved the payment yourself, getting the money back is much harder. So the best protection is still not to pay. But report it anyway, and quickly.

## Worked example: Harish and the refund

Harish sells a table online for ₹4,000. The buyer says, "I am from the army, I will pay by QR code." Harish receives a code and is told to scan it and enter his PIN "to accept". The screen says **Pay ₹4,000**.

He stops, because of one rule: *a PIN is for paying*. He replies, "Please send it to my UPI ID." The buyer becomes angry, says that Harish is wasting an officer's time, and then disappears.

Look at the parts. A uniform to win trust. A hurry. A confusing step. Anger when questioned. Real buyers do not get angry because you want to be paid in the normal way.

## Helping someone who was cheated

Do not say "How could you fall for that?" Shame is the reason why many victims stay silent for days, and days are what the thief needs. Sit beside them, call 1930 together, and write down what happened while the memory is fresh.

## Questions people ask

**Is it dangerous to share my account number or UPI ID?** No. People need them to pay you. The danger is in PINs, OTPs, passwords and card details.

**Can my account be emptied by just answering a call?** Not by answering alone. They need you to do something next.

**Someone sent a message saying my account was credited.** Check your real balance. A text message is not money.

**My account was frozen because of a payment I received.** Fraud money may have passed through it. Speak to your bank, ask which police unit asked for the freeze, and explain the payment with documents. Never let others use your account "for a commission". It is a crime.

## Common mistakes

- **Believing you are too clever for it.** Confidence is what a good fraudster looks for.
- **Trusting the name on the screen.** Caller names and numbers can be faked.
- **Waiting until Monday** to report. The helpline works day and night.
- **Using one password everywhere.**

## Try this today

Save **1930** in your phone as "Cyber fraud help", and do the same on your parents' phones. Then open your UPI and card settings and lower the limits you do not need.

## Key takeaways

- Surprise, strong feeling and hurry are the signs of a scam.
- You never need a PIN, an OTP or a QR code to receive money.
- There is no such thing as a digital arrest.
- In the first hour: call 1930, call your bank, file online.
- Reporting quickly protects both your money and your rights.
$md$,
  'BEGINNER', 6, 4, TRUE
);

UPDATE lessons SET
  title = 'How to Use Credit Cards Well: Benefits Without Debt',
  description = 'How the free period works, what the minimum due really costs, and the simple habits that let you use a card without paying interest.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 5,
  markdown_content = $md$
A credit card is a strange product. For some people it is free, helpful and even pays a little back. For others it is the most expensive loan they will ever take. It is the same piece of plastic. The difference is a single habit: **paying the full bill, every month, on time**.

This lesson shows how that works, and what happens when the habit breaks.

## A debit card spends your money. A credit card spends the bank's.

When you use a debit card, the money leaves your account at once. With a credit card, the bank pays the shop and sends you one bill later. Until the due date, you are using its money for free.

## How the free period works

Two dates matter:

- **Statement date:** the bank closes the month and prepares the bill.
- **Due date:** the last day to pay, usually 15 to 20 days later.

Suppose your statement closes on the 10th and is due on the 30th.

```visual
{"type":"timeline","title":"Free days depend on when you buy","unitLabel":"Day","rows":[{"name":"Bought on day 1","start":0,"end":50,"note":"about 50 free days"},{"name":"Bought on day 15","start":15,"end":50,"note":"about 35 free days"},{"name":"Bought on day 30","start":30,"end":50,"note":"about 20 free days"}],"caption":"Day 0 is the start of the billing month, the statement comes on day 30, and payment is due on day 50."}
```

A purchase just after the statement date gets the longest free period. This works **only if you paid the previous bill in full**. If you did not, new purchases start to cost interest from the day you make them.

## The trap: "minimum amount due"

Your bill shows two figures. For example: total due ₹50,000, minimum due ₹2,500. Paying the minimum avoids a late fee. It does not avoid interest.

At 3.5% a month, look at what happens to ₹50,000 if you stop using the card and pay only 5% each month.

```visual
{"type":"line","title":"₹50,000, paying only the minimum","unit":"inr","x":["0","6","12","18","24","30","36"],"xLabel":"Months","series":[{"name":"Still owed","values":[50000,45181,40826,36891,33335,30122,27219]}],"caption":"Interest at 3.5% a month, payment of 5% of the balance. Taxes and fees would add more."}
```

After **three years** you have paid about ₹70,400, and you still owe ₹27,219. Nearly ₹47,600 of what you paid was interest.

Now pay ₹5,000 a month instead. The debt is gone in 13 months, with about ₹12,600 of interest. Same debt, different habit.

3.5% a month sounds small. Over a year, with interest on interest, it is about **51%**. There is GST on the interest as well.

## Three things a card is bad at

1. **Cash withdrawals.** You pay a fee, often 2.5% to 3.5%, and interest from the first day. There is no free period.
2. **Paying in another currency.** Many cards add 2% to 3.5%. If a machine abroad asks, choose to pay in the local currency.
3. **Turning purchases into EMIs without reading.** "No-cost" may hide a processing fee or a lost discount. Ask for the total.

## What a card is good at

- **Building a credit history**, if you pay on time
- **Protection.** If a shop does not deliver, you can dispute the charge before your own money is gone
- **Timing.** One bill a month instead of thirty payments
- **Hotel and travel deposits**, which block credit and not your cash
- **Rewards**, as a small extra

## Rewards: keep them in proportion

Rewards of 1% to 2% are typical. On ₹20,000 a month, 1% is ₹2,400 a year. That is pleasant, but one missed payment can wipe it out.

Rewards are worth having only on money you would have spent anyway. If a card makes you spend ₹3,000 more a month to "earn" ₹200, the card has won.

When you compare cards, look at:

| Check | Ask yourself |
|---|---|
| Yearly fee | Do I earn more than this in benefits? |
| Fee waiver | Would I spend that much anyway? |
| Reward limits | Are fuel, rent and wallets left out? |
| Expiry of points | Will I remember to use them? |
| Interest and late fees | What if I slip once? |

A simple card with no yearly fee is enough for most people. You do not need three.

## Worked example: Pooja's system

Pooja spends about ₹22,000 a month on groceries, fuel, bills and online orders. She pays with her card, and does three things:

1. **Autopay for the full amount**, not the minimum, three days before the due date.
2. **A weekly transfer.** Every Sunday she moves what she spent on the card into a separate account. The bill is always covered.
3. **A lower limit for online use**, set in the app.

She earns about ₹2,600 a year in cashback, pays no interest and has a strong credit history. Her card is boring. That is what success looks like.

## If you already have card debt

1. **Stop using the card.** Remove it from your apps.
2. **List every card** with its balance and rate.
3. **Pay the minimum on all, and everything extra on the most expensive.**
4. **Ask for a cheaper loan.** A personal loan at 14% that clears a card at 42% saves a lot, but only if the card stays empty afterwards.
5. **Talk to the bank early.** Do not wait for calls. If you negotiate a "settlement" for less than you owe, remember that it marks your credit report for years.

The Loans category covers the order of repayment in more detail.

## Questions people ask

**Does keeping a small balance help my credit score?** No. That is a myth, and it costs interest. Pay in full.

**What if I miss the due date by a day?** Pay at once. Banks charge a late fee and report you as past due only when the payment is more than three days late. But interest may still apply from the original date.

**Should I accept a higher limit?** It can help your score, because you use a smaller share of it. Say no if it would tempt you.

**Do I need a card at all?** No. If you know that credit makes you spend more, a debit card and UPI do everything you need.

## Common mistakes

- **Setting autopay for the minimum.** Check yours now.
- **Seeing the limit as income.**
- **Sharing card photos on chat**, even with family.
- **Ignoring the statement.** Unknown charges must be reported quickly.
- **Closing the oldest card first**, which can shorten your credit history.

## Try this today

Open your card app and find the autopay setting. Change it to "total amount due". If you have no autopay, set it up. It takes two minutes and prevents the costliest mistake.

## Key takeaways

- Pay the total due, not the minimum, and the card costs you almost nothing.
- At 3.5% a month, unpaid balances grow at about 51% a year.
- If you carry a balance, new purchases lose the free period.
- Never use a credit card for cash.
- Rewards are a small extra and never a reason to spend.
$md$
WHERE slug = 'credit-cards-rewards-without-debt';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'banking'),
  'KYC, Forgotten Accounts and Complaints: Getting Your Bank to Work for You',
  'nominees-kyc-and-bank-complaints',
  'Keep your account from being frozen, bring an old one back to life, and take a complaint all the way to the ombudsman for free.',
  $md$
Banks are large, and you are one customer. When an account is frozen or a refund does not come, it is easy to feel powerless. In fact you have clear rights and a free route to an independent decision. You just need to know the steps.

This lesson covers the paperwork that prevents trouble and the process for when trouble comes anyway.

## KYC: why they keep asking

KYC means "know your customer". By law, banks must know who you are and where you live, and must check again from time to time. How often depends on the risk they see: about every two years for high risk, eight for medium and ten for low.

If nothing has changed, a short declaration through the app, by email or at the branch is usually enough. If you have moved, you will need proof of the new address.

If you ignore repeated reminders, the bank can restrict your account. Your salary may still arrive while your payments fail.

**How to tell a real request from a false one:**

- A real request never asks for a PIN, an OTP or your card's CVV.
- It does not threaten to close the account "tonight".
- You can check by opening the bank's app or visiting the branch. Do not use a link from a message.

## Keep these four things up to date

1. **Mobile number and email.** Alerts and OTPs go there. If you give up a number, change it at the bank *first*, because the number may be given to a stranger.
2. **Address**
3. **PAN.** Without it, banks deduct more tax on interest.
4. **Nominee**, for each account and deposit. You can now name up to four people for a deposit. The lesson on estate planning explains what a nominee can and cannot do.

## Sleeping accounts

If you make no transaction for **two years**, the bank marks the account as inoperative. Interest the bank adds does not count as activity. The money is still yours and a savings account still earns interest, but you cannot use it normally until you reactivate it.

After **ten years** without activity, the bank transfers the money to a fund run by the Reserve Bank. Even then it is not lost. You or your heirs can still claim it through the bank.

```visual
{"type":"timeline","title":"What happens to an unused account","unitLabel":"Year","rows":[{"name":"Active","start":0,"end":2,"note":"normal use"},{"name":"Inoperative","start":2,"end":10,"note":"KYC needed to restart"},{"name":"RBI's fund","start":10,"end":14,"note":"still claimable"}],"caption":"Time since the last transaction made by you."}
```

**To bring it back:** submit fresh KYC at any branch or through video, where the bank offers it, and then make a small transaction. Banks may not charge a fee for this, or penalise an inoperative account for low balance.

**To find old accounts:** search the RBI's **UDGAM** portal by name and PAN or date of birth. It covers many banks. Ask about your parents' accounts too.

## When something goes wrong

Follow the ladder one step at a time. Skipping a step usually means starting again.

```visual
{"type":"flow","title":"The complaint ladder","steps":[{"title":"Branch or app","text":"Explain, and get a complaint number."},{"title":"Senior officer","text":"The bank's nodal officer, if the reply is poor."},{"title":"Wait up to 30 days","text":"From the date of your first written complaint."},{"title":"RBI ombudsman","text":"Free, online, independent."}]}
```

### Write a complaint that works

A good complaint is short and full of facts. Compare these:

> *"Your bank is the worst. You stole my money and nobody helps."*

> *"On 14 October 2026, ₹4,720 was debited from my account ending 3391 with the note 'INS PREM'. I did not agree to any policy. I complained on 16 October (number 88213) and have had no answer. Please refund ₹4,720 and cancel the policy by 15 November."*

The second one has five things: **date, amount, account, what went wrong and what you want**. Attach the statement and screenshots. Do not include your PIN or full card number.

## The ombudsman

If the bank rejects your complaint, gives you an answer that does not satisfy you, or says nothing for 30 days, you can go to the RBI ombudsman. A new version of the scheme began on **1 July 2026**.

- It is **free**. You do not need a lawyer or an agent.
- Complain online at **cms.rbi.org.in**. For help, call 14448.
- It covers banks, many finance companies, payment apps with wallets and credit bureaus.
- You usually have **90 days** after the bank's final answer, or after its 30 days have run out.
- The ombudsman can order the bank to put things right and award compensation: up to ₹30 lakh for losses, and up to ₹3 lakh for your time, expenses and stress.

It will not normally help if you never complained to the bank, if a court is already dealing with the case, or if you simply disagree with a business decision, such as being refused a loan.

## Worked example: Anita's insurance

Anita finds that ₹12,000 has left her account for a policy she never asked for. An employee had told her to "sign here for the FD".

- **Day 1:** she writes to the branch by email and gets a number.
- **Day 12:** the branch says that she signed the form. She writes to the nodal officer, asks for a copy of the form, and explains that it was presented as an FD.
- **Day 31:** there is no answer. She files online with the ombudsman, and attaches the emails and her FD request.
- **Weeks later:** the bank returns the money.

She did three things right. She put everything in writing, kept every number and date, and did not give up on day 12. If she had acted sooner, there would have been an even faster way. New life and health policies have a **free-look period** of 30 days, in which you can cancel and get most of the premium back.

## Your basic rights

- You can say no to insurance, a card or a mutual fund. A bank may not make them a condition for an account, a locker or a loan.
- Charges must be published, and you must be told about changes in advance.
- Recovery agents must not threaten you or call at unreasonable hours.
- People over 70 or with limited mobility can ask for basic banking at home.
- You can ask for services and forms in Hindi, English or the regional language.

## Questions people ask

**Will the bank be angry if I complain?** Branches handle complaints daily. Stay polite and factual. Most problems are solved on the first or second step.

**Does this work for insurance or mutual funds?** They have their own systems: Bima Bharosa and the insurance ombudsman for insurance, and SEBI's SCORES for investments. The ladder is the same. Company first, then the regulator.

**Should I complain on social media?** A public post may speed up an answer. Never include account details, and beware: fraudsters watch for such posts and reply as "customer care".

## Common mistakes

- **Complaining only by phone**, with no number or date.
- **Waiting a year.** Time limits are real.
- **Paying an agent** to file a free complaint.
- **Changing your phone number** without telling the bank.

## Try this today

Open your bank's app and check four things: phone number, email, address and nominee. Then list any account you have not used for a year, and either use it or close it.

## Key takeaways

- Answer KYC requests through the app or branch, never through a link.
- An account goes to sleep after two years. The money is still yours.
- Complain in writing with date, amount, account, problem and request.
- After 30 days, the RBI ombudsman is free and open to you.
- No bank may force you to buy insurance.
$md$,
  'INTERMEDIATE', 6, 6, TRUE
);

UPDATE lessons SET
  title = 'Small Finance Banks: Higher Interest and How to Use Them Safely',
  description = 'Why smaller banks often pay more, what deposit insurance does and does not cover, and a simple way to use them without losing sleep.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
An advert offers 7.5% on a fixed deposit. Your usual bank pays 6.5%. The other bank has a name you have only seen on a bus stop. Is this a good deal or a trap?

Often it is a perfectly good deal, **if** you respect one number: ₹5 lakh. This lesson explains why.

## What is a small finance bank?

Small finance banks (SFBs) are full banks with a licence from the Reserve Bank of India. They were created about ten years ago to serve people that larger banks often overlooked: small shops, farmers, workers and small towns. At least part of their lending must go to these groups.

For a depositor, they look like any other bank. They have savings accounts, FDs, apps, cards and UPI. They are supervised by the RBI, and they must keep reserves.

They are **not** the same as:

- **Payments banks**, which hold only small balances and do not lend
- **Cooperative banks**, which belong to their members and are organised differently
- **Finance companies (NBFCs)**, whose deposits have **no** deposit insurance

## Why do they pay more?

There is a reason behind every higher rate, and you should know it.

1. **They need your money more.** Big banks have crores of salary accounts that cost them little. A younger bank must attract deposits.
2. **They lend at higher rates.** Loans to small businesses and individuals without security earn more.
3. **Those loans carry more risk.** In a bad year, more of them are not repaid.

So the extra interest is not a gift. It is a payment for accepting a little more uncertainty. Deposit insurance removes most of that uncertainty, up to a limit.

## The ₹5 lakh rule

Deposits in SFBs are insured by the DICGC in exactly the same way as in the largest banks: **₹5 lakh per person per bank, including interest**.

Two details are often missed.

**Interest counts.** If you deposit exactly ₹5,00,000 at 7.5% for two years, you will have about ₹5,80,000 at the end. The last ₹80,000 is not insured. Deposit about ₹4,30,000 instead, and the total stays below ₹5 lakh for two years.

**Insurance is not instant.** If the RBI stops withdrawals at a bank, insured money is meant to be paid within about 90 days. You would get it back, but not tomorrow. So never keep *all* your emergency money in one place.

It has happened. In 2025 the RBI stopped withdrawals at a cooperative bank in Mumbai, and customers with insured deposits were paid by the DICGC some months later. People with much larger sums had a harder time.

## How much more do you earn?

Suppose the difference is one percentage point.

```visual
{"type":"bar","title":"Extra interest in a year from 1% more","unit":"inr","x":["₹50,000","₹2 lakh","₹4.5 lakh"],"xLabel":"Amount deposited","series":[{"name":"Extra interest before tax","values":[500,2000,4500]}]}
```

On ₹50,000 you gain ₹500 a year. That may not be worth another app and another password. On ₹4.5 lakh, it is ₹4,500 a year for an hour of work. Decide with the amount in rupees and not with the percentage.

Remember tax. In the 30% slab, ₹4,500 becomes about ₹3,100.

## Read the savings rate carefully

You may see "savings account up to 7%". The words "up to" matter. Many banks use **slabs**: perhaps 3% on the first ₹1 lakh and more above it. A headline rate may apply only to balances over ₹5 lakh, which is exactly where your insurance ends.

Ask: *what would I earn on the balance I actually plan to keep?*

## A check before you deposit

```visual
{"type":"flow","title":"Five minutes of homework","steps":[{"title":"Is it a bank?","text":"Find it in the list of insured banks on the DICGC website."},{"title":"Any restrictions?","text":"Search the bank's name with \"RBI directions\"."},{"title":"Bad loans","text":"Look for \"net NPA\" in its latest results. Lower is better."},{"title":"Your total","text":"Deposits plus interest under ₹5 lakh."}]}
```

A net NPA is the share of loans in serious trouble after money has been set aside for them. Under about 1% is comfortable. Above 3%, ask more questions.

## Worked example: Shabnam splits her savings

Shabnam has ₹14 lakh from selling a plot, and will need it in about two years for a house. Everything is in one large bank at 6.5%.

| Where | Amount | Rate | Fully insured? |
|---|---|---|---|
| Large bank | ₹4,30,000 | 6.5% | Yes |
| Small finance bank A | ₹4,30,000 | 7.5% | Yes |
| Small finance bank B | ₹4,30,000 | 7.4% | Yes |
| Savings account, a fourth bank | ₹1,10,000 | 2.5% | Yes |

Before, only ₹5 lakh of her ₹14 lakh was insured. Now all of it is, and she also earns more on two of the deposits. She did not take *more* risk. She took less.

She also names a nominee for each deposit, and writes a list for her husband with the bank names and maturity dates.

## Which money belongs there?

**Good uses**
- Fixed deposits for goals one to three years away
- A *part* of your emergency fund
- Spreading a large sum across several banks

**Less good uses**
- Your main salary account, if you need many branches and ATMs
- All your emergency money in a single small bank
- Any sum above the insured limit, only to earn a little more

Before you make it your everyday bank, test it for three months. How are the app, the customer service and the nearest branch?

## Questions people ask

**Has anyone lost insured deposits in a scheduled bank in India?** The insurance has paid out in the past, and in several cases stronger banks took over weak ones. The limit is ₹5 lakh, so treat larger sums with care.

**What about joint accounts?** An account held by A and B is counted separately from A's own account in the same bank. The order of names matters too. If you depend on this for a large sum, ask the bank to confirm it in writing.

**Do senior citizens get more?** Usually about 0.5% extra, as in other banks.

**Can a small finance bank become a normal bank?** Yes. The RBI allows strong ones to apply for a full licence. Your deposit would continue as before.

## Common mistakes

- **Looking only at the highest rate** on a comparison website.
- **Forgetting that several deposits in one bank are added together.**
- **Confusing a finance company's deposit with a bank's.** Always ask, "Is this covered by DICGC?"
- **Locking in for five years** because the rate is highest there. Match the time to your goal.
- **Letting it renew automatically**, perhaps at a lower rate.

## Try this today

Add up everything you hold in each bank, including interest to come. If one total is above ₹5 lakh, plan where the extra will go when the next deposit matures.

## Key takeaways

- Small finance banks are real banks, supervised by the RBI.
- Their higher rates pay you for a little more risk.
- Insurance covers ₹5 lakh per person per bank, *including interest*.
- Payment after a failure can take about three months, so spread your emergency money.
- Judge the benefit in rupees after tax, not in percentages.
$md$
WHERE slug = 'small-finance-banks-higher-interest-same-safety';

UPDATE lessons SET
  title = 'RBI Monetary Policy: What the Repo Rate Means for Your Loans and Deposits',
  description = 'Follow one decision from a meeting room in Mumbai to your home loan and your fixed deposit, and learn how to respond.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
On 4 December 2026, the Reserve Bank of India raised the repo rate by half a percentage point to 6%. News channels shouted about it for a day. Most people shrugged. A few weeks later, many of them received a message from their bank: "Your home loan tenure has been revised."

This lesson connects those two events, and shows you what to do about it.

## Who decides, and why

Every two months, six people on the RBI's **Monetary Policy Committee** meet. Their main task is to keep inflation close to **4%**, and within 2% to 6%, while also caring about growth.

Their most important tool is the **repo rate**: the interest rate at which the RBI lends to banks for short periods. Think of it as the wholesale price of money. When the wholesale price rises, shop prices follow.

- **Prices rising too fast?** Raise the rate. Loans cost more, people and companies borrow and spend less, and price rises slow down.
- **Economy too slow?** Lower the rate. Loans become cheaper, and spending picks up.

It is a slow tool. A change can take a year or more to have its full effect.

```visual
{"type":"flow","title":"From the RBI to you","steps":[{"title":"Repo rate rises","text":"Banks pay more for short-term money."},{"title":"Floating loans rise","text":"Usually within three months."},{"title":"New deposits pay more","text":"Often later, and by less."},{"title":"Spending slows","text":"Price rises ease over time."}]}
```

## Other words you will hear

- **Standing deposit facility (SDF):** what banks earn when they leave spare money with the RBI. It is the floor, usually a little below the repo rate.
- **Marginal standing facility (MSF):** what banks pay to borrow overnight in a hurry. It is the ceiling, a little above it.
- **Cash reserve ratio (CRR):** the share of deposits that banks must keep with the RBI. If it is 3%, then ₹3 of every ₹100 cannot be lent and earns nothing.
- **Statutory liquidity ratio (SLR):** the share that banks must hold in safe assets such as government bonds.
- **Basis point:** one hundredth of a percent. 50 basis points are 0.50%.

A lower CRR gives banks more to lend. A higher one takes money out of the system.

## What it does to your home loan

Since October 2019, new floating-rate home loans must follow an outside benchmark. Most banks use the repo rate.

$$\text{Your rate} = \text{Repo rate} + \text{Bank's margin}$$

If the repo rate rises by 0.5%, your rate rises by 0.5% at the next reset, which comes at least once every three months. If it falls, you should benefit just as fully.

Older loans may still be linked to the bank's internal rate (MCLR or base rate). Those react more slowly. If yours is one of them, ask what it costs to switch.

## Worked example: Arjun's choice

Arjun owes ₹50 lakh with 20 years left at 8.5%. His instalment is ₹43,391. Then the rate goes up to 9%. The bank can handle this in two ways.

| | Same instalment | Higher instalment |
|---|---|---|
| Monthly payment | ₹43,391 | ₹44,986 |
| Time left | About 22 years 3 months | 20 years |
| Total interest | About ₹66.0 lakh | About ₹58.0 lakh |

```visual
{"type":"bar","title":"Total interest after the rate rises to 9%","unit":"inr","x":["Before the rise","Same instalment, longer","Higher instalment"],"series":[{"name":"Interest still to pay","values":[5413879,6595746,5796711]}],"caption":"₹50 lakh with 20 years left. Assumes the new rate stays the same until the end."}
```

By paying ₹1,595 more each month, Arjun saves about **₹8 lakh**. Many banks choose the longer tenure by default, because the instalment does not change and nobody complains. You have the right to be told and to choose. Borrowers must be offered the options of a higher instalment, a longer term, a mix of both, or a part-payment. Banks also need to offer a switch to a fixed rate under their policy.

So when rates rise, write to your bank and say which one you want.

## What it does to your deposits

A fixed deposit you already hold does **not** change. The rate is locked until it matures. Only new deposits get the new rate.

That suggests some simple habits:

- **When rates are rising:** avoid locking everything in for five years. Shorter deposits or a ladder let you benefit as rates improve.
- **When rates look high and may fall:** a longer deposit keeps today's rate for longer.
- **When you do not know, which is most of the time:** ladder. Some money matures every year, whatever happens.

Please do not try to guess the RBI's next step. Professionals are often wrong about it.

Savings account rates hardly move at all. Small savings schemes such as PPF are set by the government every quarter, not by the RBI.

## What about bonds and shares?

When rates rise, existing bonds lose some market value, because new ones pay more. That affects debt funds. The effect on shares is mixed: costs go up for companies with debt, but prices depend on much more than rates. A policy day is a poor reason to change a long-term plan.

## Read the news like this

When you hear about a policy decision, ask four questions:

1. Did the repo rate go up, down or stay the same?
2. Is my loan floating, and is it linked to the repo rate?
3. When is my next reset date?
4. Do I have deposits that mature soon?

If all answers are "no" or "not soon", you can switch off the television.

## Questions people ask

**The rate was cut. Why has my instalment not fallen?** Perhaps your reset date has not come yet, the loan is linked to an older benchmark, or the bank has shortened the term instead. Ask for the new schedule.

**Can my bank change its margin?** For an existing loan, it generally cannot raise the credit risk part unless your credit record becomes much worse. For new customers, the margin may be lower than yours. If so, ask for a better one, or compare other banks.

**Is a fixed-rate loan better?** It gives certainty, usually at a higher starting rate. Read whether it is fixed for the full term or only for the first few years.

**Can I prepay without a penalty?** For floating-rate home loans to individuals, banks may not charge you for paying early.

## Common mistakes

- **Letting the tenure grow quietly.** Some borrowers find they will be paying past the age of 70.
- **Breaking an FD the day rates rise.** The penalty may be larger than the gain.
- **Expecting deposit rates to rise as quickly as loan rates.** They rarely do.
- **Reading a rate rise as bad news for everyone.** Savers and retired people may benefit.

## Try this today

If you have a floating loan, find three facts in your app or statement: today's rate, what it is linked to, and the number of months left. Compare that number with the original one.

## Key takeaways

- The repo rate is the wholesale price of money, used mainly to control inflation.
- Loans linked to it change within about three months.
- When rates rise, a slightly higher instalment is far cheaper than a longer loan.
- Existing FDs keep their rate. Only new ones change.
- Ladder your deposits instead of guessing the next move.
$md$
WHERE slug = 'rbi-monetary-policy-repo-rate-and-crr';

UPDATE lessons SET
  title = 'Big Payments and Money Across Borders: RTGS, Cheques, LRS and NRI Accounts',
  description = 'How to pay a large sum safely, what sending money abroad costs, and which account to use if you or a relative live in another country.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
Most of us learn about large payments on the most stressful day possible: when a flat is being registered, a university wants its fees by midnight, or a brother in Dubai wants to send money home. A little knowledge in advance saves both money and nerves.

This lesson starts where the basic lesson on UPI, IMPS, NEFT and RTGS ends.

## Paying a large sum within India

For ₹2 lakh and more, **RTGS** is the natural choice. It moves each payment on its own and in real time. Once it arrives, it is final, which is good for the seller and risky for you if the account number is wrong.

```visual
{"type":"flow","title":"A calm large payment","steps":[{"title":"Two days before","text":"Get account details in writing. Confirm them by a call to a known number."},{"title":"The day before","text":"Add the payee. Check your bank's daily limit and ask for a higher one if needed."},{"title":"Send ₹1","text":"The receiver confirms that it arrived."},{"title":"Send the rest","text":"Save the UTR number and the receipt."}]}
```

The second step surprises people. Banks often allow only a small amount to a **new payee** for the first 24 hours or so. Many also have a daily limit in the app, so a very large payment may need a branch visit.

**Beware of changed bank details.** Fraudsters read emails between buyers and sellers, and then send a message: "Please use our new account." Always confirm a change by calling a number you already had.

## Cheques are not dead

Cheques are still used for deposits, loans and some property deals. Since October 2025, banks clear them during the day instead of in one batch, so money can move within hours. **Have the balance ready when you hand over the cheque**, not two days later.

- Write "A/c payee only" between two lines in the corner.
- For ₹50,000 and above, use **Positive Pay**: tell your bank the number, date, payee and amount through the app. The bank compares them before paying. Many banks insist on it for larger cheques.
- A cheque is valid for three months from its date.
- If your cheque bounces because of a lack of funds, it can become a criminal case. If you receive a legal notice about one, pay or get legal advice at once.

## Sending money abroad

Residents of India can send up to **US$2,50,000 per person in a financial year** under the Liberalised Remittance Scheme (LRS). It covers study, travel, medical care, gifts, support for relatives and investments. The limit is shared by all purposes and all banks.

Three costs matter:

1. **The exchange rate margin.** The bank's rate is worse than the one you see on a search engine. On a large sum this is often the biggest cost.
2. **Fees** of the sending bank, and sometimes of banks along the way.
3. **TCS**, a tax collected in advance.

### TCS in 2026-27

TCS is not an extra tax. It counts towards your income tax, and you get back what is too much after you file a return. But the money leaves your account now.

| Purpose | Rate |
|---|---|
| Education paid with a loan from a bank or approved lender | Nil |
| Education or medical care from your own money | 2% on the part above ₹10 lakh |
| Overseas tour package | 2% on the full amount |
| Other purposes, including gifts and investments | 20% on the part above ₹10 lakh |

The ₹10 lakh limit is for each person in each financial year, across all banks.

**Example.** You send ₹12 lakh.

- For your own-funded university fees: 2% of ₹2 lakh = **₹4,000**.
- For buying foreign shares: 20% of ₹2 lakh = **₹40,000**.

The amounts sent are the same, but the cash you need on the day is very different. Always state the correct purpose. A false one breaks foreign exchange rules.

## Worked example: Deepak pays a university

Deepak's daughter starts a course abroad. The fee equals ₹14,00,000 at the market rate.

He compares two offers on the same afternoon. Bank A adds a margin of 2% and a fee of ₹1,000. Service B adds 0.6% and a fee of ₹2,000.

- Bank A: ₹28,000 + ₹1,000 = ₹29,000
- Service B: ₹8,400 + ₹2,000 = **₹10,400**

```visual
{"type":"bar","title":"Cost of sending ₹14 lakh abroad","unit":"inr","x":["Bank A","Service B"],"series":[{"name":"Exchange margin","values":[28000,8400]},{"name":"Fee","values":[1000,2000]}],"caption":"An example. Ask each provider for the total rupees needed for the same foreign amount."}
```

"Zero fee" adverts often hide a wide margin. The only fair question is: *how many rupees do I need so that exactly this amount arrives?*

TCS adds 2% of ₹4 lakh, which is ₹8,000. Deepak will claim it in his tax return. Splitting the payment between both parents, each using their own money and their own limit, could have avoided it, because each has a separate ₹10 lakh.

Before you use any service, check that it works with an authorised bank. Never send money through an informal agent (*hawala*). It is illegal, and you have no protection.

## Accounts for people living abroad

When you move abroad for work, you usually become a **non-resident** under foreign exchange law. You may not simply keep your ordinary savings account. Tell the bank, and choose from these:

| | NRE account | NRO account | FCNR deposit |
|---|---|---|---|
| **For** | Money earned abroad | Money earned in India, such as rent | Foreign currency deposits |
| **Held in** | Rupees | Rupees | Dollars, pounds, euros and others |
| **Interest taxed in India?** | No, while you are a non-resident | Yes, with TDS | No, while you are a non-resident |
| **Taking money out of India** | Freely | Up to US$1 million a year, with tax papers | Freely |
| **Exchange rate risk** | Yes | Yes | No |

Use NRE for savings sent home, and NRO for rent, dividends or a pension from India. Interest that is tax-free in India may still be taxed in the country where you live.

When you return for good, tell the bank again. These accounts must be changed to resident ones, and the tax benefits end.

## Receiving money from abroad

If a relative sends you money, the bank credits it in rupees. A gift from a close relative is not taxed. Payment for work is income. Keep the bank's certificate of the transfer, because you may be asked where the money came from.

## Common mistakes

- **Trying a large payment for the first time on the final day.**
- **Comparing fees and ignoring the exchange rate.**
- **Keeping a resident account for years after moving abroad.** It breaks the rules and causes problems when you want to take money out.
- **Forgetting to claim TCS** in your tax return.
- **Believing an email about new bank details.**

## Try this today

Look up your daily limit for RTGS and NEFT in your banking app. Then find out how to raise it. If you ever need to send a large sum, you will already know the answer.

## Key takeaways

- Prepare large payments a day ahead, and test with ₹1.
- Confirm bank details by phone, on a number you already have.
- Compare total rupees needed when you send money abroad.
- TCS depends on the purpose, and can be claimed back.
- After moving abroad, use NRE for foreign income and NRO for Indian income.
$md$
WHERE slug = 'neft-rtgs-imps-and-cross-border-banking';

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
    s := 'understanding-bank-accounts-interest-rates';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which account suits a lump sum you will not need for two years?',
        'An FD pays more because you promise to leave the money there for a set time.',
        2, ARRAY['A current account', 'A fixed deposit', 'A savings account', 'A basic savings account']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You have ₹4 lakh in an FD and ₹3 lakh in savings at the same bank. How much is insured?',
        'All your deposits in one bank are added together, and the limit is ₹5 lakh per person per bank.',
        1, ARRAY['₹5 lakh', '₹7 lakh', '₹4 lakh', '₹10 lakh']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'A bank offers 6% a year on a six-month deposit. About how much interest does ₹1,00,000 earn?',
        'Rates are per year. Half a year earns about half of ₹6,000.',
        4, ARRAY['₹6,000', '₹600', '₹12,000', '₹3,000']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'The bank did not deduct TDS on your FD interest. What does this mean?',
        'TDS starts only above a limit. The interest is taxable from the first rupee, depending on your total income.',
        3, ARRAY['The interest is tax-free', 'The bank will pay the tax for you', 'You may still owe tax and must report the interest', 'You must close the deposit']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'What happens to a salary account when you leave the job?',
        'Benefits such as no minimum balance may end, so check the rules or move your money.',
        2, ARRAY['It is closed the same day', 'It usually becomes a regular savings account with its own rules', 'The balance returns to the employer', 'It turns into a fixed deposit']);

    s := 'bank-charges-and-minimum-balance';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You hold ₹20,000 for 15 days and ₹4,000 for the other 15 days of a month. What is your average balance?',
        '(15 × ₹20,000 + 15 × ₹4,000) ÷ 30 = ₹3,60,000 ÷ 30 = ₹12,000.',
        4, ARRAY['₹4,000', '₹20,000', '₹24,000', '₹12,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A card fee is ₹300 plus 18% GST. What do you pay?',
        '18% of ₹300 is ₹54, so the total is ₹354.',
        3, ARRAY['₹318', '₹300', '₹354', '₹546']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which account must every bank offer without a minimum balance?',
        'The BSBD account has no minimum balance and includes a set of free services.',
        2, ARRAY['A premium savings account', 'A basic savings bank deposit account', 'A current account', 'A foreign currency account']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'What is the simplest way to cut ATM charges?',
        'Free transactions are limited each month, and balance checks often count as well.',
        1, ARRAY['Make fewer, larger withdrawals at your own bank', 'Check the balance at a machine every day', 'Use a different bank''s machine each time', 'Withdraw ₹500 at a time']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You are charged for low balance for the first time and had no warning. What should you do?',
        'A polite written request often works, and gives you a record if you need to complain further. Never share account details in public.',
        4, ARRAY['Close your phone banking', 'Pay it and never look again', 'Post your account number on social media', 'Ask in writing for the charge to be reversed']);

    s := 'upi-neft-rtgs-imps-which-to-use';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You must pay ₹8 lakh for a property today, and it is urgent. Which method fits?',
        'RTGS is made for urgent payments of ₹2 lakh and above. UPI and IMPS have lower limits.',
        2, ARRAY['UPI', 'RTGS', 'IMPS', 'UPI Lite']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'When do you need to enter your UPI PIN?',
        'Receiving never needs a PIN. A request for one while "receiving" is a fraud.',
        1, ARRAY['Only when you send money or check your balance', 'When you receive a refund', 'When someone wants to pay you', 'When you scan a code to receive a prize']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A UPI payment is "pending" and the money has left your account. What should you do first?',
        'Most failed payments return by themselves. Paying again could mean paying twice.',
        4, ARRAY['Pay again immediately', 'Delete the app', 'Share your PIN with customer care', 'Check the status and wait before paying again']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which check best prevents sending money to the wrong account?',
        'The name appears before you confirm. Once money reaches the wrong person, getting it back is hard.',
        3, ARRAY['Sending the payment late at night', 'Using a round amount', 'Comparing the account holder''s name shown before you confirm', 'Taking a screenshot afterwards']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A caller says they sent you ₹5,000 by mistake and asks you to return it. What is safest?',
        'The payment may never have happened. A bank reversal protects you if the claim is true.',
        2, ARRAY['Send ₹5,000 back at once', 'Check your real balance and let your bank handle the reversal', 'Share an OTP so that they can reverse it', 'Click the link they send you']);

    s := 'stay-safe-from-payment-fraud';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'A caller says you are under "digital arrest" and must stay on video. What should you do?',
        'Indian law has no digital arrest. Police do not question or arrest people over a video call for money.',
        4, ARRAY['Stay on the call until they are satisfied', 'Move your savings to the account they name', 'Send them your Aadhaar and OTP', 'Hang up and tell someone you trust']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'You have just lost money to a scam. Which number should you call at once?',
        '1930 is the national cybercrime helpline. Quick reporting can help freeze the money.',
        3, ARRAY['1800', '139', '1930', '1091']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which of these is safe to share with someone who wants to pay you?',
        'A UPI ID only lets others send you money. PINs, OTPs and CVVs let them take it.',
        2, ARRAY['Your UPI PIN', 'Your UPI ID', 'An OTP', 'The CVV on your card']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'An unknown company pays you ₹300 for small online tasks, then asks for a ₹10,000 "deposit" to unlock more. What is happening?',
        'Early payments are bait. Real employers do not ask you to pay in order to earn.',
        1, ARRAY['Small payouts were used to win your trust', 'It is a normal job with a refundable deposit', 'It is a government scheme', 'The deposit is a tax payment']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Someone offers a commission to receive money in your account and pass it on. What is the risk?',
        'Such accounts are used to hide fraud. Your account can be frozen and you can be prosecuted.',
        4, ARRAY['You may earn too much interest', 'Your bank may raise your limit', 'There is none, if you keep records', 'You may be helping to move stolen money, which is a crime']);

    s := 'credit-cards-rewards-without-debt';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Your bill shows a total due of ₹18,000 and a minimum due of ₹900. How much must you pay to avoid interest?',
        'Only the full amount keeps the card interest-free. The minimum just avoids a late fee.',
        2, ARRAY['₹900', '₹18,000', '₹9,000', '₹17,100']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You did not pay last month''s bill in full. What happens to a purchase you make today?',
        'The free period applies only when the previous bill was paid completely.',
        1, ARRAY['It may cost interest from today', 'It is free until the next due date', 'The shop charges you extra', 'It cannot be made']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Interest is 3.5% a month. What is the approximate yearly rate with compounding?',
        '1.035 multiplied by itself 12 times is about 1.51, so the cost is about 51% a year.',
        4, ARRAY['3.5%', '35%', '42%', '51%']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which use of a credit card is the most expensive?',
        'Cash has a fee and interest from the first day, with no free period.',
        3, ARRAY['Buying groceries and paying in full', 'Booking a hotel and paying in full', 'Withdrawing cash from an ATM', 'Paying a phone bill and paying in full']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A card gives 1% cashback. You spend ₹4,000 extra just to earn it. What is the result?',
        '1% of ₹4,000 is ₹40. Rewards help only on money you would have spent anyway.',
        2, ARRAY['You gain ₹4,000', 'You gain ₹40 and spend ₹4,000 you did not need to', 'You gain ₹400', 'You break even']);

    s := 'nominees-kyc-and-bank-complaints';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You complained to your bank in writing 35 days ago and have had no reply. What can you do now?',
        'After 30 days without an answer you can use the ombudsman online, at no cost.',
        4, ARRAY['Nothing, because you must wait a year', 'Hire an agent, since individuals cannot file', 'Start again at the branch with a phone call', 'File a free complaint with the RBI ombudsman']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'After how long without a transaction by you does an account become inoperative?',
        'After two years it is marked inoperative. After ten, the money moves to a fund at the RBI but can still be claimed.',
        3, ARRAY['6 months', '5 years', '2 years', '10 years']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'A message says: "KYC expired. Update within one hour by this link." What is the safest response?',
        'Real KYC requests can be handled in the app or at a branch, and never need a rushed link.',
        2, ARRAY['Click quickly before the hour is over', 'Ignore the link and check in the bank''s own app', 'Reply with your Aadhaar number', 'Call the number in the message']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Which detail makes a complaint stronger?',
        'Facts let someone check and act. Never include a PIN or password.',
        1, ARRAY['The date, amount and complaint number', 'Strong language', 'Your card PIN', 'A comparison with other banks']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A bank employee says you must buy insurance to get a locker. What is true?',
        'You can refuse. Making insurance a condition for a service is not allowed.',
        4, ARRAY['It is a legal requirement', 'It applies only to new customers', 'It is required above ₹1 lakh', 'The bank may not force you to buy it']);

    s := 'small-finance-banks-higher-interest-same-safety';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You want a two-year deposit at 7.5% to stay fully insured. Which amount works?',
        'Interest counts towards the ₹5 lakh limit. ₹4,30,000 grows to a little under ₹5 lakh in two years.',
        2, ARRAY['₹5,00,000', '₹4,30,000', '₹4,90,000', '₹6,00,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Why do small finance banks often pay higher rates?',
        'A higher rate is partly payment for extra risk, which deposit insurance covers up to a limit.',
        1, ARRAY['They need to attract deposits and lend to riskier borrowers', 'The government pays part of the interest', 'Their deposits are not regulated', 'They do not have to pay tax']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'Which of these deposits has no DICGC insurance?',
        'The insurance covers banks. Finance companies are not banks, even if they accept deposits.',
        4, ARRAY['An FD in a small finance bank', 'A savings account in a large bank', 'An RD in a private bank', 'A deposit with a finance company (NBFC)']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Bank A pays 1% more than your bank. How much more will ₹40,000 earn in a year, before tax?',
        '1% of ₹40,000 is ₹400. Decide whether that is worth managing another account.',
        3, ARRAY['₹4,000', '₹40', '₹400', '₹1,400']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Why should you not keep your whole emergency fund in one small bank?',
        'The money is protected up to the limit, but an emergency will not wait three months.',
        2, ARRAY['Small banks do not allow withdrawals', 'If withdrawals are stopped, insured money can take about 90 days to arrive', 'Emergency funds are not insured', 'The interest is too high']);

    s := 'rbi-monetary-policy-repo-rate-and-crr';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the repo rate?',
        'It influences what banks charge and pay, so it reaches loans and deposits.',
        4, ARRAY['The rate banks pay on savings accounts', 'The tax rate on interest', 'The rate on PPF accounts', 'The rate at which the RBI lends to banks for short periods']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Inflation is well above the target. What is the RBI most likely to do?',
        'Costlier loans slow down spending, which eases the pressure on prices.',
        3, ARRAY['Lower the repo rate', 'Close banks for a week', 'Raise the repo rate', 'Stop printing notes']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Your floating home loan rate rises. Which choice keeps total interest lowest?',
        'A longer term adds years of interest. In the example, ₹1,595 more a month saved about ₹8 lakh.',
        2, ARRAY['Keeping the instalment and extending the term', 'Paying a higher instalment and keeping the same end date', 'Skipping one instalment', 'Taking a new personal loan']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You have an FD at 6.5% for three years. Next month the bank offers 7% to new customers. What happens to yours?',
        'The rate on an FD is locked in when you open it. New rates apply to new deposits.',
        1, ARRAY['It stays at 6.5% until it matures', 'It rises to 7% automatically', 'It is closed by the bank', 'It becomes a savings account']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'How much is 25 basis points?',
        'One basis point is one hundredth of a percent, so 25 of them make 0.25%.',
        4, ARRAY['25%', '2.5%', '0.025%', '0.25%']);

    s := 'neft-rtgs-imps-and-cross-border-banking';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Why should you add a new payee the day before a large payment?',
        'A waiting period protects you from fraud, but it can block an urgent payment.',
        2, ARRAY['RTGS works only in the morning', 'Banks often limit payments to a new payee at first', 'The payee has to approve it in court', 'It lowers the GST']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'You send ₹13 lakh from your own savings for university fees in 2026-27. How much TCS is collected?',
        'The first ₹10 lakh is free. 2% of the remaining ₹3 lakh is ₹6,000, which you can claim in your return.',
        1, ARRAY['₹6,000', '₹26,000', '₹60,000', '₹2,60,000']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'Which offer is cheaper for sending ₹10 lakh?',
        '0.5% is ₹5,000, plus ₹2,500 makes ₹7,500. The others cost ₹20,000, ₹15,500 and ₹11,000.',
        4, ARRAY['A margin of 2% and no fee', 'A margin of 1.5% and a fee of ₹500', 'A margin of 1% and a fee of ₹1,000', 'A margin of 0.5% and a fee of ₹2,500']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Farah works in Qatar and receives rent from her flat in Pune. Where should the rent go?',
        'NRO accounts are for income earned in India. NRE accounts are for money earned abroad.',
        3, ARRAY['Into an NRE account', 'Into her old resident savings account', 'Into an NRO account', 'Into an FCNR deposit']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'A seller emails you "new bank details" on the day of payment. What should you do?',
        'The mailbox may be hacked, so a reply or a new number could reach the fraudster.',
        2, ARRAY['Reply to the email to confirm', 'Call the seller on a number you already had', 'Pay quickly before the price changes', 'Call the number given in the new email']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
