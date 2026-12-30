-- ============================================================
-- FinVerse — V43: Longer taxation lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Income Tax Basics: How Your Tax Is Worked Out',
  description = 'Slabs, deductions, rebate and TDS explained in the order in which they really happen, with one complete example.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
"I got a pay rise and now I'm in a higher tax slab. I'll take home less than before!" Many people believe this. It is almost never true. The confusion comes from one small misunderstanding about slabs, and this lesson clears it up.

You do not need to become an expert. You only need to know the five steps between your income and your tax.

## The five steps

```visual
{"type":"flow","title":"From income to tax","steps":[{"title":"Add up income","text":"Salary, rent, interest, business, gains"},{"title":"Subtract deductions","text":"The result is taxable income"},{"title":"Apply the slabs","text":"Each part at its own rate"},{"title":"Rebate and cess","text":"Subtract the rebate, add 4%"},{"title":"Compare with TDS","text":"Pay the rest or get a refund"}]}
```

## Step 1: Five kinds of income

1. **Salary** and pension
2. **House property:** rent
3. **Business or profession**, including freelancing
4. **Capital gains:** profit from selling shares, funds, gold or property
5. **Other sources:** interest, dividends, some gifts, prizes

## Step 2: Deductions

Deductions reduce the income that is taxed. India has two systems. The **new regime** has lower rates and few deductions. The **old regime** has higher rates and many. The new one applies automatically, unless you choose the other. The next lesson compares them.

In the new regime, employees and pensioners still get a **standard deduction of ₹75,000**. You do not have to prove anything.

## Step 3: Slabs are like buckets

These are the new regime's slabs for the tax year 2026-27:

| Part of your taxable income | Rate |
|---|---|
| First ₹4 lakh | 0% |
| ₹4 lakh to ₹8 lakh | 5% |
| ₹8 lakh to ₹12 lakh | 10% |
| ₹12 lakh to ₹16 lakh | 15% |
| ₹16 lakh to ₹20 lakh | 20% |
| ₹20 lakh to ₹24 lakh | 25% |
| Above ₹24 lakh | 30% |

Think of buckets in a row. Your income fills the first bucket, then the second, and so on. **Each bucket has its own rate.** When you enter a higher slab, only the money *in that bucket* is taxed more. The money in the earlier buckets is not touched.

So a pay rise never makes your tax jump on everything. (There is one special edge at ₹12 lakh, and the law softens it. More on that below.)

## Step 4: Rebate and cess

**Rebate.** In the new regime, if your taxable income is up to **₹12 lakh**, the tax is reduced to zero. For employees this means a salary of up to about **₹12.75 lakh** can be free of tax.

If you earn just a little more than ₹12 lakh, **marginal relief** protects you: your tax cannot be more than the amount by which you exceed ₹12 lakh.

The rebate does not remove tax on income with special rates, such as gains from shares.

**Cess.** 4% is added to the tax, for health and education. High incomes above ₹50 lakh also pay a surcharge.

## Step 5: TDS

Your employer and your bank deduct tax during the year and pay it for you. This is **tax deducted at source** (TDS). It is an advance payment and not an extra tax. At the end you compare: if more was deducted than you owe, you get a refund. If less, you pay the rest.

## Worked example: Imran's year

Imran has a salary of ₹15,00,000 and no other income. He uses the new regime.

**Taxable income:** ₹15,00,000 − ₹75,000 = **₹14,25,000**

| Bucket | Amount in it | Rate | Tax |
|---|---|---|---|
| 0 to 4 lakh | ₹4,00,000 | 0% | ₹0 |
| 4 to 8 lakh | ₹4,00,000 | 5% | ₹20,000 |
| 8 to 12 lakh | ₹4,00,000 | 10% | ₹40,000 |
| 12 to 16 lakh | ₹2,25,000 | 15% | ₹33,750 |
| **Total** | | | **₹93,750** |
| Cess of 4% | | | ₹3,750 |
| **To pay** | | | **₹97,500** |

He is "in the 15% slab". But his tax is only **6.5%** of his salary.

```visual
{"type":"bar","title":"Tax in the new regime by salary","unit":"inr","x":["₹10 lakh","₹12.75 lakh","₹15 lakh","₹20 lakh","₹25 lakh"],"xLabel":"Yearly salary","series":[{"name":"Tax with cess","values":[0,0,97500,192400,319800]}],"caption":"Tax year 2026-27, with only the standard deduction of ₹75,000."}
```

Two numbers are worth knowing:

- **Average rate:** total tax ÷ income. For Imran, 6.5%. It tells you what you really pay.
- **Marginal rate:** the rate on your *next* rupee. For Imran, 15% plus cess. Use it for decisions, such as what remains of a bonus.

If Imran gets a bonus of ₹50,000, the extra tax is about ₹7,800. He keeps ₹42,200.

## New names from April 2026

A new law, the **Income-tax Act 2025**, applies from 1 April 2026. For most people the rates did not change, but some words did:

- "Previous year" and "assessment year" are now one **tax year**. The tax year 2026-27 runs from 1 April 2026 to 31 March 2027.
- Section numbers are new. The well-known section 80C is now section 123.
- Some forms have new numbers. The salary certificate, Form 16, becomes Form 130.

You will hear both old and new names for years. The ideas are the same.

## Questions people ask

**My income is below the limit. Do I have to file a return?** Often not, but there are exceptions, for example after foreign travel or large deposits. Filing can also bring back TDS and gives you proof of income for loans and visas.

**Does each family member pay separately?** Yes. In India, tax is worked out for each person and not for a couple. Each of you has your own slabs, rebate and return.

**My employer deducts tax every month. Is that enough?** Only if the salary is your only income. Interest, rent or gains from shares can add to the bill, because your employer does not know about them.

**Is a gift taxed?** Not from close relatives. From others, gifts above ₹50,000 in a year are added to your income. Wedding gifts are free.

**Is agricultural income taxed?** Not directly by the centre, but it can influence the rate on your other income.

**Do I pay tax on my savings?** No, only on what they earn.

## Common mistakes

- **Refusing extra work** for fear of a higher slab.
- **Forgetting bank interest** because no tax was deducted.
- **Thinking a refund is a gift.** It is your own money coming back.
- **Buying products just "to save tax"** without checking whether your regime allows the deduction.

## Try this today

Take your yearly salary, subtract ₹75,000 and fill the buckets on paper. Compare the result with the TDS on your payslip.

## Key takeaways

- Tax is worked out in five steps, from income to TDS.
- Slabs work like buckets. A higher slab affects only the money in it.
- In the new regime, taxable income up to ₹12 lakh normally carries no tax.
- TDS is an advance payment and not an extra tax.
- Use the average rate to see your burden and the marginal rate to decide.
$md$
WHERE slug = 'income-tax-basics-understand-before-you-file';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'taxation'),
  'Old or New Tax Regime: Find Your Break-Even Point',
  'old-or-new-tax-regime',
  'Skip the endless debate. Add up your real deductions, compare them with one number, and know which system suits you.',
  $md$
Every January, offices hum with the same question: "Old or new?" Somebody has a spreadsheet. Somebody else has an uncle. Yet for most people, the answer takes ten minutes.

The trick is one number: your **break-even point**. That is the amount of deductions you would need before the old regime becomes cheaper.

## The two systems

| | New regime | Old regime |
|---|---|---|
| Rates | Lower, seven steps | Higher, 5%, 20%, 30% |
| Highest rate starts at | ₹24 lakh | ₹10 lakh |
| No tax up to a taxable income of | ₹12 lakh | ₹5 lakh |
| Standard deduction for employees | ₹75,000 | ₹50,000 |
| Rent allowance (HRA) | Taxed | Partly free |
| PPF, ELSS, life insurance, up to ₹1.5 lakh | No | Yes |
| Health insurance premiums | No | Yes |
| Interest on the loan for your own home | No | Up to ₹2 lakh |
| Employer's NPS contribution | Yes, up to 14% of basic pay | Yes, up to 10% for most |

The new regime is the **default**. If you do nothing, it applies.

## Your break-even point

The table shows how much you need in deductions *on top of the ₹50,000 standard deduction* before the old regime wins.

| Salary | Tax in the new regime | Deductions needed for the old regime to win |
|---|---|---|
| Up to ₹12.75 lakh | ₹0 | The old regime cannot be cheaper |
| ₹13 lakh | ₹26,000 | more than about ₹6.9 lakh |
| ₹15 lakh | ₹97,500 | more than about ₹5.4 lakh |
| ₹20 lakh | ₹1,92,400 | more than about ₹7.1 lakh |
| ₹25 lakh | ₹3,19,800 | more than about ₹8.0 lakh |

```visual
{"type":"bar","title":"Deductions you need before the old regime wins","unit":"inr","x":["₹15 lakh","₹18 lakh","₹20 lakh","₹25 lakh"],"xLabel":"Yearly salary","series":[{"name":"Break-even deductions","values":[544000,642000,709000,800000]}],"caption":"Tax year 2026-27, person under 60, salary income only. Not counting the ₹50,000 standard deduction."}
```

Those are large sums. With ₹1.5 lakh of investments and ₹25,000 of health insurance, you have just ₹1.75 lakh. That is far below every line. So for most people, the new regime is cheaper.

## Who can still gain from the old regime?

Usually people who have **several large items at once**:

- high rent in a big city, with HRA in their salary
- *and* the full ₹1.5 lakh of investments
- *and* interest on a home loan, or large health premiums for parents
- *and* their own NPS contributions

For instance, a person with a salary of ₹15 lakh and HRA relief of ₹2.4 lakh, investments of ₹1.5 lakh, health premiums of ₹75,000 for the family and older parents, and ₹50,000 in NPS has ₹5.15 lakh. That is close, and still slightly under the break-even of ₹5.44 lakh.

## Count only what is real

People often overestimate. Three rules help:

1. **Count only what you spend anyway.** EPF counts within the ₹1.5 lakh. So do school tuition fees and the principal of a home loan.
2. **Respect the limits.** ₹1.5 lakh is the maximum for the whole group and not for each item.
3. **Do not invent.** False rent receipts are easy to find today, because systems compare data. The penalty can be far higher than the tax saved.

## Spending ₹100 to save ₹30

"I have to invest ₹50,000 more to save tax!" Look at this carefully. Suppose the old regime would then save you ₹10,000. If the ₹50,000 goes into something good that you wanted anyway, fine. If it goes into a poor policy with a low return for 20 years, you have bought a problem at a discount.

Also remember that in the new regime you are free. You can still invest in PPF or ELSS. You simply get no deduction. **Saving for your future is a good idea in both systems.**

## Worked example: two colleagues with ₹18 lakh

Tax in the new regime: **₹1,50,800** for both. Break-even: ₹6.42 lakh.

**Pooja** lives in her own flat without a loan.
- EPF and PPF: ₹1,50,000
- Health insurance: ₹25,000
- Total: **₹1,75,000**. Old regime: ₹2,96,400.
- The new regime saves her **₹1,45,600**.

**Vikas** pays rent in Mumbai and has a loan on a flat for his parents in another city.
- HRA: ₹3,00,000
- EPF and loan principal: ₹1,50,000
- Interest on the loan: ₹2,00,000
- Health insurance, own and for older parents: ₹75,000
- NPS: ₹50,000
- Total: **₹7,75,000**. Taxable: ₹9,75,000. Old regime: **₹1,11,800**.
- The old regime saves him **₹39,000**.

Same company, same salary, opposite answers. That is why copying a colleague does not work.

```visual
{"type":"bar","title":"Tax on ₹18 lakh","unit":"inr","x":["Pooja","Vikas"],"series":[{"name":"New regime","values":[150800,150800]},{"name":"Old regime","values":[296400,111800]}]}
```

## How and when you choose

- **Employees** tell the employer at the start of the year which regime to use for TDS. This is not final. You can choose the other one when you file, if you file **on time**.
- **People with business or professional income** cannot switch back and forth each year. After leaving the new regime, they can normally return only once. Take advice before you decide.
- If you file **late**, you lose the choice and the new regime applies.

## A ten-minute check

```visual
{"type":"flow","title":"Decide in four steps","steps":[{"title":"Salary up to ₹12.75 lakh?","text":"New regime. Done."},{"title":"Add up real deductions","text":"Within each limit"},{"title":"Compare","text":"With the break-even for your salary"},{"title":"Close to it?","text":"Use the tax department's free calculator"}]}
```

The official calculator on the income tax portal compares both for you. Use it again in February, because rent, bonus or a loan can change during the year.

## Questions people ask

**Will the old regime be abolished?** It is still available for the tax year 2026-27. Governments clearly favour the new one. Do not make a 20-year commitment that only makes sense with the old rules.

**I am over 60. Does that change anything?** In the old regime, seniors start paying tax at ₹3 lakh, and at ₹5 lakh from age 80, and they have an extra deduction for interest. In the new regime, age makes no difference. Do your own comparison.

**Can husband and wife choose differently?** Yes. Each person decides separately.

**What can still save tax in the new regime?** The employer's NPS contribution, which you can ask HR about, and some gains from shares up to ₹1.25 lakh a year.

## Common mistakes

- **Choosing the old regime out of habit.**
- **Counting ₹1.5 lakh several times.**
- **Buying a policy in March** although the new regime applies.
- **Filing late** and losing the choice.

## Try this today

List your real deductions for this year. Add them up and compare them with the row for your salary. Write the answer on a sticky note for January.

## Key takeaways

- The new regime is the default and cheaper for most people.
- Up to a salary of about ₹12.75 lakh, the tax is already zero.
- The old regime wins only with large deductions, often HRA and a home loan together.
- Count only real expenses within the limits.
- Employees can still change when they file on time.
$md$,
  'BEGINNER', 6, 2, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'taxation'),
  'How to Read Your Form 16 (Now Form 130)',
  'read-your-form-16',
  'Go through the salary tax certificate section by section, compare it with your records, and catch the mistake that hits people who change jobs.',
  $md$
In June an email arrives: "Please find attached your Form 16." Most people forward it to somebody who "does the tax". They never open it. That is a pity, because these few pages show whether your employer has calculated correctly and whether the tax taken from you has really reached the government.

## What it is

It is a **certificate from your employer**. It says how much salary you received in the tax year, how much of it was taxable, and how much tax was deducted.

- For salary up to 31 March 2026 it is called **Form 16**.
- For salary from 1 April 2026 it becomes **Form 130**, under the new income tax law. You will see the first one in the middle of 2027.
- For other income, such as interest or fees, the similar certificate was Form 16A and is now Form 131.

The contents are much the same. Your employer must give it to you by about the **middle of June** after the year ends, if tax was deducted.

## Two parts

```visual
{"type":"flow","title":"What each part answers","steps":[{"title":"Part A","text":"How much tax was deducted, and when was it paid to the government?"},{"title":"Part B","text":"How was the tax calculated from your salary?"}]}
```

### Part A: the receipt

Check these fields:

- your **name and PAN**. One wrong letter in the PAN means that the tax lands in someone else's account
- the employer's name and TAN
- the **period** for which you worked there
- a table with tax deducted and deposited for each quarter

### Part B: the calculation

It follows the steps you already know:

| Line | What it means | Example |
|---|---|---|
| Gross salary | Everything you were paid | ₹14,40,000 |
| Minus exempt allowances | For example HRA, only in the old regime | ₹0 |
| Minus standard deduction | ₹75,000 in the new regime | ₹75,000 |
| Income from salary | | ₹13,65,000 |
| Other income you reported | For example interest | ₹15,000 |
| Minus deductions | For example the employer's NPS share | ₹60,000 |
| **Taxable income** | | **₹13,20,000** |
| Tax on it | From the slabs | ₹78,000 |
| Cess of 4% | | ₹3,120 |
| **Total tax** | | **₹81,120** |
| Tax deducted | | ₹81,120 |

Check the tax yourself: ₹20,000 + ₹40,000 + 15% of ₹1,20,000 (₹18,000) = ₹78,000. Correct.

## Three comparisons

**1. With your payslips.** Add up the gross pay and the TDS of twelve months. Both must match.

**2. With your tax statement.** Log in to the income tax portal and open **Form 26AS** (from now on Form 168) and the **Annual Information Statement**. The TDS there must be the same. If your employer deducted ₹81,120 but only ₹60,840 appears, one quarter is missing. Tell payroll at once.

**3. With your own choice.** Is the right regime shown? Are the deductions included that you reported?

If something is wrong, ask your employer for a **corrected** certificate. You cannot change it yourself.

## The trap for people who change jobs

This surprises thousands of people every year.

**Worked example.** Kiran works at Company A from April to September and earns ₹6,00,000. From October she is with Company B and earns ₹9,00,000 by March.

- **Company A** sees ₹6,00,000. After the standard deduction, that is far below ₹12 lakh. It deducts nothing.
- **Company B** does not know about A. It sees ₹9,00,000 and deducts nothing either.

But Kiran's income for the year is ₹15,00,000. The standard deduction may be used only **once**, and the rebate does not apply. Her tax is **₹97,500**, and not a rupee has been paid.

```visual
{"type":"bar","title":"Kiran's tax for the year","unit":"inr","x":["Company A deducted","Company B deducted","Really due"],"series":[{"name":"Amount","values":[0,0,97500]}],"caption":"Two jobs in one tax year, new regime."}
```

She has to pay it all in July, with interest because the advance tax was missing.

**The solution takes five minutes:** give your new employer a statement of your income and TDS from the old job. It is an official form (formerly Form 12B), and HR has it. The new employer then deducts the right amount over the remaining months. If it is too late for that, pay advance tax yourself.

You will also get **two** certificates. Both belong in the same return.

## What the certificate does not show

Your return needs more than this one paper. The certificate usually leaves out:

- bank interest you did not report
- dividends
- gains from shares, funds, gold or property
- rent
- freelance income
- income from a second employer

The Annual Information Statement shows many of these. The tax office sees the same list. So use it as a checklist.

## If you do not get one

- **No tax was deducted:** the employer may not have to give you a certificate. Use your payslips.
- **The company refuses or has closed:** use payslips, bank statements and Form 26AS. You can and must still file your return.
- **Tax was deducted but not paid to the government:** keep the payslips as proof and complain. You should not have to pay the same tax twice.

## Questions people ask

**Is this the same as my return?** No. It is a certificate from your employer. The return is your own declaration to the tax office.

**Do I have to attach it?** No. You keep it. Store it for at least eight years. Banks and embassies often ask for the last two or three.

**My company sent it as a PDF with a password. What is the password?** It is often your PAN in capital letters together with your date of birth. The email or your payroll team will tell you the exact pattern.

**Can I file my return before I receive it?** It is better to wait. If you use only your payslips, a small difference can lead to a question from the tax office later.

**May I use it as proof of income?** Yes, it is one of the best.

**The figure is higher than what reached my bank. Why?** Gross salary includes tax, your EPF share and other deductions.

## Common mistakes

- **Not opening the file.**
- **Not telling the new employer** about the old salary.
- **Claiming the standard deduction twice.**
- **Uploading it to an unknown "free filing" website.** It holds your PAN, address and salary.

## Try this today

Find your last certificate. Check three things: your PAN, the number of months, and whether the total TDS matches your tax statement on the portal.

## Key takeaways

- The salary certificate shows income, calculation and tax paid.
- Form 16 becomes Form 130 for salary from April 2026.
- Compare it with your payslips and with your tax statement.
- When you change jobs, tell the new employer about the old salary.
- It does not show interest, gains or rent. You must add them yourself.
$md$,
  'BEGINNER', 6, 3, TRUE
);

UPDATE lessons SET
  title = 'How to File Your Tax Return, Step by Step',
  description = 'Pick the right form, prepare in one evening, file on the official portal for free, and avoid the errors that bring letters.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 4,
  markdown_content = $md$
Filing a tax return has a bad reputation. People imagine piles of paper and an angry officer. For most employees it is a website that has already filled in 80% of the form. You check, add, confirm and submit. It costs nothing and takes about an hour.

## Do you have to file?

Usually yes, if your income before deductions is above the basic limit: ₹4 lakh in the new regime, ₹2.5 lakh in the old one for people under 60. You must also file in some other cases, for example if you own assets abroad, spent more than ₹2 lakh on foreign travel, or paid more than ₹1 lakh for electricity in a year.

Filing can help even if you do not have to:

- you get back TDS that was too high
- banks and embassies ask for returns
- you can carry losses forward to later years

Remember: a rebate that makes your tax **zero** does not free you from filing.

## Know the dates

| What | Usual last date after the tax year ends |
|---|---|
| Simple returns, such as salary and capital gains | **31 July** |
| Business or profession without an audit | **31 August** |
| Late (belated) return | 31 December |
| Correcting a return you filed (revised) | 31 March |

So for income earned from April 2026 to March 2027, a salaried person files by 31 July 2027. The government sometimes extends dates. Do not plan on it.

**Filing late costs you:** a fee of up to ₹5,000 (₹1,000 for income up to ₹5 lakh), 1% interest a month on unpaid tax, the choice of the old regime, and the right to carry most losses forward.

## Which form?

| Form | For |
|---|---|
| **ITR-1** | Salary or pension, simple house property, interest, income up to ₹50 lakh, small long-term gains from shares and funds |
| **ITR-2** | Larger or other capital gains, foreign assets, income above ₹50 lakh |
| **ITR-3** | Business or profession with full accounts, including futures and options |
| **ITR-4** | Small business or profession with a fixed share taken as profit |

The portal helps you choose by asking questions. Forms can change every year, so read the short description before you begin.

## Prepare on one evening

- PAN and Aadhaar, linked with each other
- the salary certificate (Form 16, later Form 130)
- the **Annual Information Statement** (AIS) and Form 26AS from the portal
- interest certificates from banks and the post office
- the capital gains statement from your broker or the fund registrar
- proof of deductions, for the old regime
- your bank account number for the refund

## The eight steps

```visual
{"type":"flow","title":"One hour on the portal","steps":[{"title":"Log in","text":"Only at incometax.gov.in. Type the address yourself."},{"title":"Check the AIS","text":"Compare it with your papers"},{"title":"Start","text":"Choose the year, the form and the regime"},{"title":"Check and add","text":"Income, deductions, tax paid"},{"title":"Pay","text":"If something is still due"},{"title":"Submit and verify","text":"Within 30 days, for example by Aadhaar OTP"}]}
```

A few points for each step:

**Check the AIS carefully.** It lists interest, dividends, share sales and large payments. If an entry is wrong, send feedback on the portal. If it is right, make sure that your return contains it.

**Pre-filled is not the same as correct.** You are responsible for what you send, also if the portal filled it in.

**Pay before you submit.** If ₹3,200 is due, pay it with the "self-assessment tax" option and enter the details.

**Verify.** Without verification, your return counts as *not filed*. This is the most common mistake of all. The Aadhaar code takes one minute.

## Worked example: Neelam's hour

Neelam, a teacher, has a salary of ₹9,60,000, and no tax was deducted. She opens the portal.

- Salary: ₹9,60,000 is filled in. Correct.
- Bank interest: the AIS shows ₹22,400 from two banks. She had forgotten the second one.
- Dividend: ₹1,150.
- A bank deducted ₹2,240 of TDS on the interest.

Her taxable income is ₹9,60,000 − ₹75,000 + ₹22,400 + ₹1,150 = ₹9,08,550. This is below ₹12 lakh, so her tax is zero after the rebate. The TDS of **₹2,240 comes back**.

She submits, verifies with the code on her phone, and saves the receipt. The refund arrives 19 days later. If she had not filed, the ₹2,240 would have stayed with the government.

## After filing

- **An intimation** arrives by email within some weeks. It compares your figures with theirs. If the last line says "no demand, no refund", you are done.
- **A refund** goes to the bank account you *pre-validated* on the portal.
- **A demand** means that they calculated a higher tax. Do not panic. Compare line by line. You can agree and pay, or disagree online with a reason.
- **You found a mistake?** File a *revised* return before the last date. There is no shame in it.

Every real message from the tax office has a **document number** (DIN) that you can check on the portal. Emails with a link to "claim your refund" are fraud. The tax office does not ask for card numbers, PINs or OTPs.

## Do you need a professional?

Try it yourself if you have salary, interest and a few fund sales. Pay an expert if you have a business, foreign income, a property sale or many trades. Ask for the fee first and check the return before it is sent. Never let someone promise you "a guaranteed big refund". That usually means invented deductions, and *you* are the one who has to answer for them.

## Questions people ask

**Must I file if my employer has already deducted the tax?** Yes, if your income is above the limit. TDS is a payment and not a return.

**I missed the date. Is it too late?** You can file a late return until 31 December. After that there is an "updated return" for up to four years, with additional tax.

**What about my father, who is 78 and has only a pension and interest?** People of 75 and older can sometimes be free from filing if one bank handles both and deducts the tax. Ask the bank.

## Common mistakes

- **Forgetting to verify.**
- **Leaving out savings interest** or an old account.
- **Choosing the wrong year.**
- **Not reporting tax-free income**, such as PPF interest, which has its own line.
- **Waiting until 31 July**, when the website is slow.

## Try this today

Log in to the portal once and check that you can still enter, that your phone number is right and that your bank account is validated. Do it now and not in July.

## Key takeaways

- Filing is free on the official portal and often mostly pre-filled.
- 31 July is the usual date for employees.
- Compare your papers with the AIS before you submit.
- A return counts only after you verify it, within 30 days.
- Correct mistakes with a revised return, and check every message on the portal.
$md$
WHERE slug = 'how-to-file-itr-step-by-step-guide';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'taxation'),
  'Tax on Interest, Rent and Side Income',
  'tax-on-interest-rent-and-side-income',
  'How extra money from deposits, a flat, freelancing or gifts is taxed, and which simple records keep you out of trouble.',
  $md$
You teach maths online on Saturdays. You have two fixed deposits. An aunt left you a small flat that you rent out. None of it feels like "real income", because none of it comes with a payslip. The tax office sees it differently, and it also *sees* it: banks, tenants, companies and payment platforms all send reports.

The good news is that several kinds of extra income get generous treatment. You only need to know the rules.

## Interest

| Kind | Taxed? |
|---|---|
| Savings account | Yes. In the old regime, up to ₹10,000 is deductible |
| Fixed and recurring deposits | Yes, every year, at your slab rate |
| PPF | No |
| Senior Citizens' Savings Scheme | Yes |
| Interest from a loan to a friend | Yes |

**Every year** is the point that many miss. A five-year deposit pays out at the end, but its interest is income in *each* year.

Banks deduct 10% TDS when the interest at one bank passes ₹50,000 a year, or ₹1 lakh for people aged 60 and above. TDS is not the final tax. If your slab rate is 20%, you owe more. If your tax is zero, you get it back. If you know in advance that your tax is zero, give the bank a declaration, now **Form 121**.

In the old regime, people aged 60 and above can deduct up to ₹50,000 of interest.

## Rent

Rent has one of the most generous rules in the whole system.

> **Taxable rent = rent received − property tax paid − 30% of the rest − loan interest**

The 30% is for repairs and is a **flat deduction**. You need no bills, and it does not matter whether you spent it.

**Example:** rent of ₹15,000 a month, so ₹1,80,000 a year. Property tax ₹6,000.
- ₹1,80,000 − ₹6,000 = ₹1,74,000
- minus 30% (₹52,200) = **₹1,21,800** taxable

If you have a loan on the flat, the interest is deducted as well. In the new regime, it can bring the rental income down to zero, but a loss cannot be set off against your salary.

If your rent is paid in cash, it is still income. And a tenant who pays more than ₹50,000 a month must deduct tax.

## Freelancing and side work

Teaching, design, driving, baking or writing for money is **business or professional income**. You pay tax on the *profit*: what you receive minus the costs of earning it.

You have two ways:

**1. Real accounts.** You note all income and all costs: laptop, internet, software, travel, part of the rent. You keep the bills.

**2. The simple way (presumptive taxation).** You take a fixed share as profit and need no detailed books.

| Who | Share taken as profit | Up to |
|---|---|---|
| Listed professions, such as doctors, lawyers, engineers, accountants, IT and design consultants | 50% of receipts | ₹50 lakh, or ₹75 lakh if almost everything is paid digitally |
| Other small businesses | 8% of turnover, or 6% for digital payments | ₹2 crore, or ₹3 crore if mostly digital |

If you use the simple way, you can pay all your advance tax once, by 15 March.

## Worked example: Dinesh adds it all up

Dinesh has a salary of ₹10,80,000 and uses the new regime. He also has:

| Income | Received | Taxable |
|---|---|---|
| Salary | ₹10,80,000 | ₹10,05,000 after the standard deduction |
| Deposit interest | ₹64,000 | ₹64,000 |
| Rent for a small flat | ₹1,80,000 | ₹1,21,800 |
| Website design on weekends | ₹2,40,000 | ₹1,20,000 at 50% |
| **Total** | **₹15,64,000** | **₹13,10,800** |

```visual
{"type":"bar","title":"What arrives and what is taxed","unit":"inr","x":["Interest","Rent","Design work"],"series":[{"name":"Received","values":[64000,180000,240000]},{"name":"Taxable","values":[64000,121800,120000]}]}
```

With his salary alone, the tax would be zero. With everything, taxable income is ₹13,10,800:

- ₹20,000 + ₹40,000 + 15% of ₹1,10,800 (₹16,620) = ₹76,620
- with cess: **₹79,685**

That is a surprise if you do not expect it. Dinesh does two things. He moves 25% of each design payment to a separate account on the day it arrives. And he pays advance tax, because he will owe more than ₹10,000. A later lesson shows the dates.

After tax he keeps about ₹4.04 lakh of the ₹4.84 lakh extra. Well worth it.

## Gifts, prizes and other money

- **Gifts from close relatives** (parents, brothers and sisters, spouse, children and some others): free of tax, whatever the amount.
- **Gifts from friends:** free up to ₹50,000 in a year. If the total is higher, *all* of it is taxable.
- **Wedding gifts and inheritances:** free of tax. Income that they earn later is not.
- **Lotteries, online games, TV prizes:** a flat 30% plus cess, without any deduction or rebate.
- **Selling your used sofa or phone:** personal goods normally cause no tax.
- **Cashback on your own spending:** normally a discount. Referral bonuses can be income.

**Clubbing:** if you give money to your spouse or a minor child, the income from it is often still counted as *yours*. Moving a deposit to your wife's or husband's name does not make the tax disappear.

## Records that take five minutes a month

1. A separate bank account for side income.
2. One sheet: date, from whom, amount, tax deducted.
3. A folder with bills, sorted by month.
4. Once a quarter, compare the sheet with the AIS on the tax portal.

When clients deduct TDS from your fee, note it. It is your money, and you get credit for it.

## Do I need GST?

If your service receipts pass ₹20 lakh a year (₹10 lakh in some states), you must register for GST. Certain cases need it earlier. This is a separate law from income tax. Another lesson explains it.

## Questions people ask

**I earned only ₹15,000 on the side. Must I report it?** Yes. The tax may be zero, but it belongs in the return.

**The client paid through a foreign platform. Is that tax-free?** No. If you live in India, your worldwide income counts here. Tax paid abroad can often be credited.

**May I deduct my phone bill?** The part that you use for work, with real accounts. Not in addition to the 50% rule.

**My salary form is ITR-1. Can I still use it?** Not with freelance income. You need ITR-3 or ITR-4.

## Common mistakes

- **Believing that no TDS means no tax.**
- **Reporting interest only when the deposit ends.**
- **Forgetting the 30% deduction** on rent.
- **Spending the whole fee** and having nothing left for tax.

## Try this today

List every source of money you had this year other than your salary. Next to each, write the amount. Compare the list with your AIS.

## Key takeaways

- Interest is taxed every year, also if it is not yet paid out.
- On rent, 30% is deducted without any bills.
- Many professionals can simply take 50% of receipts as profit.
- Put aside a part of each payment for tax.
- Gifts from close relatives are free of tax, and prizes are taxed at 30%.
$md$,
  'INTERMEDIATE', 6, 5, TRUE
);

UPDATE lessons SET
  title = 'HRA, Home Loan and Employer NPS: Three Big Tax Items',
  description = 'Calculate the rent exemption correctly, see what a home loan still saves, and use the one benefit that works in both regimes.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
Three lines on a payslip or loan statement can change your tax by a lakh or more: rent allowance, home loan interest, and your employer's payment into NPS. Two of them work mainly in the **old** regime. The third works in **both**, and hardly anyone asks for it.

Let us calculate all three.

## 1. House rent allowance (HRA)

If HRA is part of your salary and you pay rent, a part of it is free of tax **in the old regime**. In the new regime, HRA is fully taxed.

The free part is the **smallest** of three amounts:

1. the HRA you really receive
2. rent paid minus 10% of your salary
3. 50% of your salary in a listed big city, otherwise 40%

"Salary" here means basic pay plus dearness allowance.

**New from April 2026:** the list for 50% has grown from four cities to eight. **Bengaluru, Hyderabad, Pune and Ahmedabad** have joined Mumbai, Delhi, Kolkata and Chennai.

**Example:** Manoj works in Pune. Per year, his basic pay is ₹4,80,000, his HRA ₹2,40,000 and his rent ₹2,16,000.

| Test | Calculation | Amount |
|---|---|---|
| HRA received | | ₹2,40,000 |
| Rent minus 10% | ₹2,16,000 − ₹48,000 | **₹1,68,000** |
| 50% of basic pay | | ₹2,40,000 |

₹1,68,000 is free, and ₹72,000 is taxed. Usually the second line decides. That means that a low rent brings little relief, whatever your HRA is.

**You need:** a rent agreement, receipts or bank transfers, and the landlord's PAN if the rent is above ₹1,00,000 a year. Under the new rules, you must also state whether you are **related** to the landlord.

You can pay rent to your parents if they really own the home, you really pay, and *they report the rent as income*. An invented agreement is a false claim.

If you pay rent but get no HRA, the old regime offers a smaller deduction, at most ₹5,000 a month.

## 2. A home loan

| | Old regime | New regime |
|---|---|---|
| Interest, home you live in | Up to ₹2 lakh a year | No deduction |
| Interest, home you rent out | Deducted. A loss up to ₹2 lakh can reduce other income | Deducted, but only down to zero rental income |
| Principal | Within the ₹1.5 lakh limit | No deduction |

**What does it save?** Suppose you pay ₹3,30,000 of interest in the first year. Only ₹2,00,000 counts. At the 30% rate with cess, that saves **₹62,400**. You still pay ₹2,67,600 of interest yourself.

So never keep or enlarge a loan "to save tax". You spend a rupee to get back 31 paise.

If husband and wife both own the home, both pay the loan and both use the old regime, **each** can claim up to ₹2 lakh.

If you sell the home within five years, the deductions for the principal are taken back.

Can you claim HRA *and* a home loan? Yes, if both are true: for example, your own flat is in another city, or it is not finished yet.

## 3. Your employer's NPS contribution

This is the quiet star. If your **employer** pays into your NPS account, that amount can be deducted:

- **new regime:** up to **14%** of basic pay plus DA
- old regime: up to 10% for private employees

It is not limited to ₹1.5 lakh. (All employer payments into EPF, NPS and similar funds together may be up to ₹7.5 lakh a year without tax.)

You do not have to earn more. Many companies let you **restructure**: your total cost stays the same, a part of the special allowance becomes an NPS contribution.

**Example:** Ritu's basic pay is ₹75,000 a month, and her top slab is 20%.
- 14% = ₹10,500 a month = **₹1,26,000 a year**
- Tax saved: ₹1,26,000 × 20.8% = **₹26,208 a year**

```visual
{"type":"share","title":"Ritu's ₹1,26,000 a year","unit":"inr","parts":[{"name":"Her own money, in NPS instead of cash","value":99792},{"name":"Tax she no longer pays","value":26208}],"caption":"New regime, 20% slab with cess. The money goes to retirement and not to her bank account."}
```

The catch: the money is mainly locked until retirement, and a part must buy a pension. If you have no emergency fund or have costly debt, take care of those first.

## Which regime with these three?

```visual
{"type":"flow","title":"Think in this order","steps":[{"title":"Employer NPS","text":"Ask HR. It works in both."},{"title":"Add up the rest","text":"HRA, interest, ₹1.5 lakh, health cover"},{"title":"Compare with the break-even","text":"See the lesson on the two regimes"},{"title":"Choose","text":"For most people without both HRA and a loan: new"}]}
```

## Worked example: Ajit and Leena

Ajit earns ₹20 lakh. He pays rent in Bengaluru and has a loan on a flat that is let.

**Old regime:** HRA ₹2,60,000, ₹1.5 lakh of investments, health premiums ₹50,000, NPS ₹50,000, and a loss on the let flat of ₹1,40,000. Together: ₹6,50,000. This is below the break-even of ₹7.1 lakh.

**New regime:** tax of ₹1,92,400. Then he asks HR to move ₹1,12,000 a year into NPS. This saves ₹23,296 more. The new regime wins clearly.

Leena earns ₹16 lakh and lives in her own flat with a loan. Deductions: interest ₹2,00,000, ₹1.5 lakh, health ₹25,000 = ₹3,75,000. That is also far from her break-even. New regime.

Neither expected it. "But we have a loan!" is not an argument. The sum is.

## For the self-employed

You have no HRA and no employer. But if you use the simple 50% method for professionals, or 6% or 8% for small businesses, a large part of your income is already free from tax calculations. In the old regime you can also deduct your own NPS payments. The lesson on side income explains the simple method.

## Questions people ask

**May my husband and I both claim HRA for the same flat?** Only for the rent that each of you really pays.

**The flat is under construction. Can I deduct interest?** Not yet. In the old regime, the interest from that time can be claimed in five equal parts after completion, within the same limit.

**Can I pay into NPS myself and get the 14%?** No. It has to come from the employer. Your own payments count only in the old regime.

## Common mistakes

- **Claiming the whole HRA** without doing the three tests.
- **Buying a flat for the tax benefit.**
- **Paying rent in cash** without proof.
- **Never asking HR about NPS.**

## Try this today

Write one line to HR: "Do we offer the employer's NPS contribution as part of the salary structure, and until when can I change it for this year?"

## Key takeaways

- The free part of HRA is the smallest of three amounts, only in the old regime.
- Eight cities now count for the 50% test.
- Interest on your own home saves tax only in the old regime, up to ₹2 lakh.
- The employer's NPS contribution of up to 14% works in the new regime.
- Never spend money only to save tax.
$md$
WHERE slug = 'hra-home-loan-tax-benefits-and-presumptive-tax';

UPDATE lessons SET
  title = 'Capital Gains Tax: The Rules for Shares, Funds, Gold and Property',
  description = 'One clear table of holding periods and rates, and the three questions that lead you to your tax.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
You bought shares for ₹1,00,000. They are worth ₹1,40,000 today. How much tax do you owe? **Nothing**, as long as you do not sell. Tax on a gain arises only when you sell. And then it depends on two things: *what* you sold and *how long* you owned it.

## What is a capital gain?

> **Gain = selling price − buying price − costs of buying and selling**

You sell shares for ₹1,40,000 that cost ₹1,00,000, and brokerage was ₹200. The gain is ₹39,800. Tax applies only to the gain and never to the whole ₹1,40,000.

If you sell for less than you paid, you have a **capital loss**. It can reduce other gains. Another lesson explains how.

## Short or long?

If you sell soon, the gain is **short-term**. If you wait, it becomes **long-term** and is usually taxed at a lower rate. The line lies at 12 months for listed securities and at 24 months for most other things.

## The table

Rates for the tax year 2026-27, before cess of 4%:

| What you sell | Long-term after | Short-term rate | Long-term rate |
|---|---|---|---|
| Listed shares and equity funds | 12 months | 20% | 12.5% above ₹1.25 lakh a year |
| Gold and silver ETFs | 12 months | Your slab | 12.5% |
| Gold funds, physical gold, jewellery | 24 months | Your slab | 12.5% |
| Property and land | 24 months | Your slab | 12.5% (older purchases: a choice) |
| Debt funds bought since April 2023 | Never | Your slab | Your slab |
| Crypto assets | No difference | 30% | 30% |

```visual
{"type":"bar","title":"Tax on a gain of ₹1,00,000","unit":"inr","x":["Shares, 5 months","Shares, 14 months","Gold, 30 months","Debt fund"],"series":[{"name":"Tax before cess","values":[20000,0,12500,20000]}],"caption":"The debt fund is taxed in the 20% slab. Assumes no other gains in the year, so the ₹1.25 lakh limit covers the long-term share gain."}
```

Three details are worth remembering:

- The limit of **₹1.25 lakh** a year is only for long-term gains on listed shares and equity funds, and it is per person.
- The rebate that makes tax zero up to ₹12 lakh does **not** cover these special rates. A person with a small salary can still owe tax on share gains.
- But if your other income is below the basic limit of ₹4 lakh, the unused part can protect gains too. This helps students and retired people.

## Three questions to your tax

```visual
{"type":"flow","title":"Ask in this order","steps":[{"title":"What did I sell?","text":"Find the row in the table"},{"title":"How long did I own it?","text":"Count from buying to selling"},{"title":"What was the gain?","text":"Price minus cost minus expenses"}]}
```

## First in, first out

If you bought the same fund at different times, the **oldest units are sold first**. This matters for monthly investments, because each instalment has its own date.

Suppose you have invested ₹10,000 a month in an equity fund for 18 months and now sell everything. The instalments of the first six months are more than a year old: long-term. The last twelve are short-term. If you wait or sell only the older units, you pay less.

## Worked example: Shreya's three sales

Shreya has a salary with a top slab of 15%. In one year she sells:

1. **Shares after 8 months.** Bought for ₹80,000, sold for ₹1,00,000. Gain ₹20,000, short-term. Tax 20% = **₹4,000**.
2. **Equity fund after 4 years.** Gain ₹1,60,000, long-term. Minus ₹1,25,000 = ₹35,000. Tax 12.5% = **₹4,375**.
3. **Gold coins after 3 years.** Gain ₹40,000, long-term. Tax 12.5% = **₹5,000**.

Total ₹13,375, plus 4% cess = **₹13,910** on gains of ₹2,20,000. That is about 6.3%.

If she had waited four more months with the shares, the first gain would have been long-term. If she had then moved ₹55,000 of these gains to April, they would have fallen under the ₹1.25 lakh of the *next* tax year. The same profits could have cost about ₹8,700 less, without any trick.

But look at the order of importance. If Shreya thinks the shares are too risky, she should sell now. A 20% tax on a gain is better than no gain at all.

## Special cases

**Dividends** are not capital gains. They are added to your income and taxed at your slab rate.

**Buybacks:** since April 2026, money from a company's buyback is again treated as a capital gain.

**Bonus shares** cost ₹0, so the full selling price is a gain. The holding period starts when they are allotted.

**Inherited assets:** you take over the price *and* the holding period of the person who bought them. If your father bought land in 1998, it is long-term for you on the first day.

**Gifts** to relatives cause no tax when given. When the person sells, the original price counts.

**Shares bought before February 2018** have a special rule that protects gains made up to 31 January 2018. Your broker's statement usually handles this.

**Sovereign gold bonds:** since April 2026, only people who bought them at first issue and hold them to the end are free of tax.

## How to report

- Download the **capital gains statement** from your broker, and from the fund registrars for mutual funds.
- Compare it with the AIS on the tax portal.
- Use ITR-2, or ITR-1 if you only have small long-term equity gains within the limit.
- If you expect to owe more than ₹10,000 in total, pay **advance tax**.

Brokers do not deduct tax for residents. The money that arrives is *before* tax. Put some aside.

## Questions people ask

**Is switching from one fund to another a sale?** Yes. It counts as selling the first and buying the second, even in the same company.

**Does a loss still have to be reported?** Yes, and on time. Only then can you use it later.

**Do I pay if I sell and invest again at once?** Yes, for shares and funds. For property there are special rules in the next lesson.

## Common mistakes

- **Paying tax on the full sale price.**
- **Forgetting that a switch is a sale.**
- **Mixing up 12 and 24 months.**
- **Letting tax decide everything.** First ask whether you still want to own it.

## Try this today

Log in to your broker or fund app and look for "capital gains report". Download the one for this year. Check how much long-term gain you have already used of your ₹1.25 lakh.

## Key takeaways

- Gains are taxed only when you sell, and only the profit counts.
- Listed shares and equity funds: 20% within 12 months, then 12.5% above ₹1.25 lakh a year.
- Gold and property become long-term after 24 months, at 12.5%.
- Newer debt funds are always taxed at your slab rate.
- Your oldest units are sold first, and a switch counts as a sale.
$md$
WHERE slug = 'capital-gains-tax-india-stocks-mutual-funds-property';

UPDATE lessons SET
  title = 'Selling Property: Indexation, Reinvestment and Tax',
  description = 'Work through the largest sale of most people''s lives, compare the two ways to calculate, and reinvest correctly to reduce the tax.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
You buy shares perhaps hundreds of times in your life. You sell a flat once or twice. The sums are large, the rules are special, and a missed deadline can cost several lakhs. So it is worth learning them **before** you sign.

## The basic calculation

> **Gain = net selling price − cost of buying − cost of improvements**

- **Net selling price:** the price minus brokerage and legal costs of the sale.
- **Cost of buying:** the price plus stamp duty and registration. Keep these receipts for decades.
- **Improvements:** an extra room or a lift counts. Paint and small repairs do not.

If you owned it for more than **24 months**, the gain is long-term. Otherwise it is added to your income and taxed at your slab rate.

Be careful with the price in the contract. If it is well below the official value for stamp duty (by more than 10%), the tax office uses the official value.

## Indexation: adjusting for inflation

If a flat rises from ₹30 lakh to ₹90 lakh in 14 years, part of that is only inflation. **Indexation** raises the original cost with an official index, so that you pay tax only on the real gain.

For sales since 23 July 2024, the normal rule is **12.5% without indexation**. But for land and buildings bought **before 23 July 2024**, resident individuals may compare and use the lower tax:

- **Way 1:** 12.5% on the plain gain
- **Way 2:** 20% on the gain after indexation

## Both ways side by side

Savita bought a flat in 2012-13 for ₹30,00,000 and sold it in January 2026 for ₹90,00,000, after costs. The index was 200 in the year of purchase and 376 in the year of sale.

$$\text{Indexed cost} = 30{,}00{,}000 \times \frac{376}{200} = 56{,}40{,}000$$

| | Way 1: 12.5% | Way 2: 20% indexed |
|---|---|---|
| Selling price | ₹90,00,000 | ₹90,00,000 |
| Cost | ₹30,00,000 | ₹56,40,000 |
| Gain | ₹60,00,000 | ₹33,60,000 |
| **Tax before cess** | **₹7,50,000** | **₹6,72,000** |

```visual
{"type":"bar","title":"Savita's tax, two ways","unit":"inr","x":["12.5%, no indexation","20%, with indexation"],"series":[{"name":"Tax before cess","values":[750000,672000]}]}
```

Way 2 saves her ₹78,000. As a rule: if the price has risen only a little faster than inflation, indexation helps. If it has risen a lot, 12.5% is better.

For example, if she had sold for ₹1,50,00,000, Way 1 gives ₹15,00,000 and Way 2 gives ₹18,72,000.

**Property bought on or after 23 July 2024** has only Way 1.

## Reduce the tax by reinvesting

The law helps people who put the gain into a new home or into certain bonds. The section numbers changed with the new law in April 2026. People still use the old names 54, 54EC and 54F.

| Relief | You sell | You invest in | Limits |
|---|---|---|---|
| **Home to home** (old 54) | A home | A home in India | The *gain* must be invested. At most ₹10 crore |
| **Bonds** (old 54EC) | Land or building | Special bonds of certain public companies | At most ₹50 lakh, within 6 months, locked for 5 years |
| **Other asset to home** (old 54F) | Shares, gold, land | A home | The whole *selling amount* must be invested, and you may own only one other home |

### The time limits

```visual
{"type":"timeline","title":"Time for a new home after the sale","unitLabel":"Month","rows":[{"name":"Bonds","start":0,"end":6},{"name":"Buy a finished home","start":0,"end":24,"note":"or up to 1 year before the sale"},{"name":"Build a home","start":0,"end":36}],"caption":"Counted from the day of the sale."}
```

What if you have not bought by the time you have to file your return? Then put the money into a **Capital Gains Account** at a bank before the filing date. This keeps the relief. A normal fixed deposit does **not** count. Many families have lost the relief over this one detail.

If you sell the new home within three years, the relief is taken back.

## Worked example: the Mehtas move

The Mehtas sell their flat and have a long-term gain of ₹40,00,000. Without a plan, the tax would be ₹5,00,000 plus cess: **₹5,20,000**.

They are looking at three options:

1. **Buy a new flat for ₹70 lakh** within two years. The whole gain of ₹40 lakh is covered. Tax: **₹0**.
2. **Bonds for ₹40 lakh** within six months. Tax: ₹0. But the money is locked for five years at an interest rate of about 5% to 5.5%, and the interest is taxed.
3. **Pay the tax** and invest ₹34.8 lakh freely.

They need a home anyway, so they choose the first. But the new flat will only be found in November, and their return is due on 31 July. In July they move ₹40 lakh into a Capital Gains Account. In November they use it for the purchase.

What if they had not needed a home? Then compare 2 and 3. ₹40 lakh at 5.25% for five years, taxed at 30%, becomes about ₹47.9 lakh. ₹34.8 lakh at 7% after tax would become about ₹48.8 lakh. So paying the tax is not always worse. Do the sum and do not just "avoid tax".

## TDS on property

- If the price is **₹50 lakh or more**, the buyer must deduct **1%** and pay it to the tax office for you. Check that it appears in your tax statement.
- If the seller lives **abroad** (NRI), the rules are much stricter and the deduction is far higher. Both sides should take advice.

Never accept a part of the price in cash. Cash of ₹20,000 or more for property is forbidden, and the penalty can be the whole amount.

## Papers to keep

Purchase deed, stamp duty and registration receipts, bills for improvements, loan statements, brokerage bill, sale deed. Photograph them. Paper from 2012 fades.

## Questions people ask

**Two of us own the flat. Who pays?** Each pays on their own share, and each can use the reliefs.

**I inherited the house from my father, who bought it in 1985.** You take over his cost. For property bought before April 2001, you may use the fair value on 1 April 2001. Ask a registered valuer.

**Can I buy two homes with the gain?** Once in a lifetime, if the gain is not more than ₹2 crore.

**Does the loan I repay from the sale reduce the gain?** No. A loan is not part of the cost.

## Common mistakes

- **Forgetting stamp duty** in the cost.
- **Leaving the money in a savings account** past the filing date.
- **Missing the six months** for bonds.
- **Not comparing both ways** for older property.

## Try this today

If your family owns property, find the purchase deed and the stamp duty receipt. Scan both. You will thank yourself one day.

## Key takeaways

- Property is long-term after 24 months.
- For property bought before 23 July 2024, compare 12.5% without and 20% with indexation.
- Reinvesting in a home or in certain bonds can bring the tax to zero.
- Use a Capital Gains Account if you have not bought by the filing date.
- Paying the tax can be better than locking money at a low rate.
$md$
WHERE slug = 'capital-gains-taxation-stcg-ltcg-and-indexation';

UPDATE lessons SET
  title = 'Harvesting Gains and Losses: Legal Ways to Pay Less on Investments',
  description = 'Use the yearly ₹1.25 lakh limit and turn losses into tax savings, without letting tax run your portfolio.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
Two people invest in the same equity fund, on the same days, for the same ten years. One pays ₹68,000 of tax at the end. The other pays nothing. No secret account, no trick. The second person simply pressed two buttons once a year.

This is **harvesting**: choosing *when* a gain or a loss counts.

## Harvesting gains

Every person may make long-term gains of up to **₹1.25 lakh** a year on listed shares and equity funds free of tax. If you do not use the limit, it is lost. You cannot save it for next year.

So once a year you sell units with a long-term gain of up to ₹1.25 lakh and **buy them again**. You still own the same fund. But your purchase price is now higher, so the future gain is smaller.

**Example:** you invested ₹5,00,000. After 13 months it is worth ₹6,20,000.

- You sell everything. Gain ₹1,20,000. Tax: **₹0**.
- You buy again for ₹6,20,000. This is your new cost.
- Two years later it is worth ₹7,40,000. You sell. Gain ₹1,20,000. Tax: **₹0**.

Without the step in between, the gain would be ₹2,40,000 and the tax 12.5% of ₹1,15,000 = ₹14,375 plus cess.

```visual
{"type":"flow","title":"Gain harvesting once a year","steps":[{"title":"Look","text":"Which units are older than 12 months?"},{"title":"Measure","text":"How much of ₹1.25 lakh is unused?"},{"title":"Sell","text":"Units with just that much gain"},{"title":"Buy again","text":"Soon, in the same fund"}]}
```

**Watch out for:**

- **exit loads**, often 1% if units are less than a year old
- days out of the market between the sale and the new purchase
- the **12 months start again** for the new units. If you may need the money within a year, do not do it.

In one year you can save at most ₹15,625 plus cess, so ₹16,250. For small portfolios it is not worth the effort.

## Harvesting losses

A loss is annoying. But it can lower the tax on other gains. The rules:

| | Can be set off against |
|---|---|
| **Short-term loss** | Short-term *and* long-term gains |
| **Long-term loss** | Only long-term gains |

- Capital losses can **never** be set off against salary, interest or rent.
- What is left can be carried forward for **eight years**, but only if you file your return on time.
- Losses from crypto assets cannot be set off against anything.
- Set-off comes *before* the ₹1.25 lakh limit is used.

## Worked example: Gautam's December

Gautam looks at his year:

- short-term gain on shares, already sold: ₹80,000
- long-term gain on a fund, already sold: ₹2,00,000

In his account there are also two losers that he no longer believes in:

- Share X, held for 5 months: loss of ₹50,000
- Fund Y, held for 3 years: loss of ₹40,000

| | Without selling them | After selling X and Y |
|---|---|---|
| Short-term gain | ₹80,000 | ₹30,000 |
| Tax at 20% | ₹16,000 | ₹6,000 |
| Long-term gain | ₹2,00,000 | ₹1,60,000 |
| Above ₹1.25 lakh | ₹75,000 | ₹35,000 |
| Tax at 12.5% | ₹9,375 | ₹4,375 |
| **Total before cess** | **₹25,375** | **₹10,375** |

```visual
{"type":"bar","title":"Gautam's tax","unit":"inr","x":["Keeps the losers","Sells the losers"],"series":[{"name":"Short-term tax","values":[16000,6000]},{"name":"Long-term tax","values":[9375,4375]}]}
```

He saves **₹15,000**. He uses the short-term loss against the short-term gain, because that is taxed at the higher rate.

The most important point: he wanted to sell X and Y *anyway*. The tax only decided the date.

## What if you still like the share?

Some people sell with a loss and buy the same thing back at once. India has no special rule with a fixed waiting time, as some other countries do. But the tax office can ignore deals that have no purpose except to avoid tax, especially if you buy and sell with a partner at agreed prices. A safer way is to buy *something similar but different*, such as another broad index fund, or to wait for some time.

Take care with shares sold and bought on the **same day**. That counts as intraday trading, and the loss you hoped for does not arise in the way you planned.

## When harvesting is a bad idea

- **Costs are higher than the savings.** Brokerage, exit load and spreads add up.
- **You sell a good investment** only because it is down.
- **Your gains are already below ₹1.25 lakh.** A long-term loss would then be used up without any benefit, because set-off comes first.
- **You need the units to stay long-term.**

About the third point: suppose your long-term gain is ₹1,00,000, tax-free. If you now realise a long-term loss of ₹60,000, it is set off against this gain, and you save ₹0. Wait until next year.

## The calendar

| When | What |
|---|---|
| April | Note losses carried forward from last year |
| December | First look at gains and losses |
| **February** | Harvest calmly |
| Last week of March | Too late for comfort. Trades need a day to settle, and fund orders have cut-off times |
| By 31 July | File on time, so that losses are kept |

## For families

The limit is **per person**. If husband and wife invest in their own names from their own incomes, the family has ₹2.5 lakh a year. But if you give money to your spouse and they invest it, the gains are usually counted as yours.

## Questions people ask

**Can I harvest inside an ELSS fund?** Only units that are older than three years, because they are locked before that. When you buy again, a new lock begins.

**Does harvesting work with monthly investments?** Yes. The oldest units are sold first. Your fund's statement shows which are older than a year.

**Must I do this at all?** No. Someone who invests simply for 20 years and pays 12.5% at the end also does very well.

**I have losses of ₹3 lakh from last year. How do I use them?** They are used first against this year's suitable gains. Make sure that they appear in your return.

## Common mistakes

- **Trading more** because you enjoy harvesting.
- **Forgetting to buy again** and staying in cash for months.
- **Filing late** and losing the carry-forward.
- **Mixing up which loss fits which gain.**

## Try this today

Download this year's gains report. Write down two numbers: long-term gain so far, and what is left of ₹1.25 lakh. Then put a date in February in your calendar.

## Key takeaways

- Up to ₹1.25 lakh of long-term equity gains a year is tax-free, and unused limits are lost.
- Selling and buying again raises your cost and lowers future tax.
- Short-term losses can reduce both kinds of gains, long-term losses only long-term ones.
- Losses can be carried forward for eight years if you file on time.
- Decide first whether you want to own something. Then think about tax.
$md$
WHERE slug = 'tax-loss-harvesting-and-gain-harvesting';

UPDATE lessons SET
  title = 'Advance Tax, Your Tax Statement and Letters from the Tax Office',
  description = 'Pay in instalments when you must, compare your records with what the government sees, and answer notices calmly.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 10,
  markdown_content = $md$
"Communication regarding high-value transactions." The subject line alone can ruin a Sunday. But most messages from the tax office have a simple cause: *their* list shows something that *your* return does not.

This lesson helps you with three things: paying on time during the year, checking the list before they do, and answering if a letter comes.

## Who must pay advance tax?

Tax is due **as you earn**, not at the end. Employees notice nothing, because TDS does it for them. You have to pay yourself if your tax for the year, **after TDS**, is **₹10,000 or more**. Typical cases:

- interest on large deposits
- rent
- gains from shares or property
- freelance or business income
- a job change where too little was deducted

People aged 60 and above **without** business income do not have to pay advance tax. They pay when they file.

## The four dates

| By | Total paid so far |
|---|---|
| 15 June | 15% |
| 15 September | 45% |
| 15 December | 75% |
| 15 March | 100% |

People who use the simple presumptive method for a business or profession can pay everything by 15 March.

```visual
{"type":"bar","title":"Advance tax on ₹60,000","unit":"inr","x":["15 June","15 Sept","15 Dec","15 March"],"series":[{"name":"Payment on this date","values":[9000,18000,18000,15000]}],"caption":"Together 15%, 45%, 75% and 100% of the year's tax after TDS."}
```

## What happens if you do not pay?

Interest of about **1% a month**, in two ways:

1. **For a late instalment:** if you paid too little by one of the dates.
2. **For too little in total:** if you have paid less than 90% by 31 March, from April until you pay.

Suppose you owe ₹60,000, pay nothing during the year and settle in July. The interest is about ₹3,030 for the missed instalments and ₹2,400 for April to July: **about ₹5,430**, or 9% of the tax. That is not a disaster, but it is money for nothing.

**Gains you could not foresee** are treated kindly: if you sell shares in January, you pay the tax on that gain with the next instalment, without interest for the earlier dates.

## How to estimate

You do not need to be exact.

1. Add up your expected income for the year.
2. Work out the tax with the calculator on the portal.
3. Subtract the TDS you expect.
4. Pay the share for the date.
5. Correct the estimate at the next date.

Pay at incometax.gov.in under "e-Pay Tax" and choose "advance tax" and the right year. Save the receipt.

## What the government sees

Two lists on the portal matter:

- **Form 26AS** (from the tax year 2026-27: **Form 168**): tax deducted, tax you paid, refunds.
- **Annual Information Statement (AIS):** much more. Interest, dividends, share and fund transactions, rent, property, foreign payments, large cash deposits and credit card payments. A short version with totals is called the **TIS**.

Look at both **at least twice**: in February, while there is still time to pay, and before you file.

## Comparing: four typical differences

| You see | Possible reason | What to do |
|---|---|---|
| Interest you forgot | Old account, a deposit that renews itself | Add it to the return |
| Something counted twice | Reported by two companies | Send feedback in the AIS |
| Income that is not yours | Wrong PAN | Feedback "not mine", and tell the company |
| TDS missing | The deductor did not pay or file | Write to the employer, bank or client |

For joint accounts, all the interest often appears under the first holder. Report the share that belongs to you and keep a short note about who contributed what.

A large number under "sale of securities" is **not** your gain. It is the total sale value. Report the gain from your broker's statement and keep it as proof.

## Worked example: Farida in February

Farida, 45, has a salary of ₹14 lakh, and her employer deducts the right tax. In February she opens the AIS.

- **Deposit interest: ₹1,10,000.** Her bank deducted 10%: ₹11,000. At her slab of 15% plus cess, she owes ₹17,160. **₹6,160 is missing.**
- **Equity fund sold in January:** long-term gain ₹1,95,000. Tax: 12.5% of ₹70,000 = ₹8,750, with cess **₹9,100**.
- **Dividend ₹14,000** that she did not know about: **₹2,184**.

Together ₹17,444, more than ₹10,000. She pays it as advance tax on 12 March. In July, her return needs only a check. Her neighbour with the same figures finds out in July and pays interest on top, and has to answer a letter about the missing dividend.

## When a message comes

```visual
{"type":"flow","title":"Read, check, answer","steps":[{"title":"Is it real?","text":"Look for the document number (DIN) and check it on the portal"},{"title":"What kind?","text":"Information, demand, question or audit"},{"title":"Compare","text":"Their figure with your papers"},{"title":"Answer in time","text":"Online, briefly, with proof"}]}
```

| Message | Meaning | Usual reaction |
|---|---|---|
| Reminder about an AIS entry | "You may have forgotten something" | Correct the return or give feedback |
| Intimation after processing | Your figures compared with theirs | Often nothing |
| Defective return | Something is missing or the form is wrong | Correct it, usually within 15 days |
| Demand | They calculate more tax | Agree and pay, or disagree with reasons |
| Scrutiny | A deeper check | Ask a professional |

Three rules: **never ignore it, never answer from fear, never send an OTP.** If you made an honest mistake, a revised return usually solves it. If the time for that has passed, there is an "updated return" for up to four years, at a price of 25% to 70% in additional tax.

## Questions people ask

**What if I paid too much advance tax?** You get it back after you file, with a little interest in many cases.

**I missed 15 March. Is it still worth paying?** Yes. Payments until 31 March count as advance tax and stop part of the interest.

**Can the bank stop deducting TDS?** If your tax for the year is zero, give Form 121 early in the year.

**How long should I keep records?** At least eight years. Keep property papers forever.

## Common mistakes

- **Looking at the AIS only after filing.**
- **Believing 10% TDS is the final tax** on interest.
- **Choosing the wrong year** when paying.
- **Hiding a mistake** instead of correcting it.

## Try this today

Log in and open your AIS for this year. Read every heading once. Mark anything you cannot explain.

## Key takeaways

- If you owe ₹10,000 or more after TDS, pay advance tax in instalments.
- The dates are 15 June, 15 September, 15 December and 15 March.
- The tax office sees interest, dividends, sales and large payments in the AIS.
- Compare the lists in February and before filing.
- Check the DIN, stay calm and answer every notice in time.
$md$
WHERE slug = 'advance-tax-tds-reconciliation-and-ais-tis';

UPDATE lessons SET
  title = 'GST Explained: The Tax Inside Every Bill',
  description = 'What you pay on food, phones, cars and services, how to check a bill, and when a small business must register.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 11,
  markdown_content = $md$
Nobody sends you a letter about GST. You pay it with your shampoo, your phone recharge and your restaurant bill. For many families it is the largest tax they pay, and the only one they never see as a total.

## What it is

**Goods and Services Tax** is a tax on *spending*. It replaced a jungle of older taxes in 2017. The shop collects it from you and passes it on to the government.

Since **22 September 2025** there are fewer rates:

| Rate | Examples |
|---|---|
| **0%** | Fresh vegetables, milk, unpacked grain, books, school fees, individual life and health insurance |
| **5%** | Packaged food, soap, shampoo, toothpaste, many medicines, cheaper clothes, restaurants |
| **18%** | Phones, televisions, air conditioners, small cars, two-wheelers up to 350cc, most services |
| **40%** | Large cars, tobacco products, sugary fizzy drinks, some luxuries |

Gold has a special rate of 3%, plus a tax on making charges. Petrol, diesel and alcohol for drinking are *not* under GST. States and the centre tax them separately.

Rates can change at any meeting of the GST Council. Use the table for orientation.

## Who gets the money?

On a sale inside one state, the tax is split: half to the centre (**CGST**) and half to the state (**SGST**). An 18% bill shows 9% + 9%. On a sale from one state to another there is one line, **IGST**.

You pay the same total in either case.

## The tax inside a price

Shop prices usually include GST. To find it, do *not* take 18% of the final price.

> **Tax = price × rate ÷ (100 + rate)**

A phone costs ₹23,600 with 18% GST:
- tax = 23,600 × 18 ÷ 118 = **₹3,600**
- price before tax = ₹20,000

18% of ₹23,600 would be ₹4,248, and that is wrong.

## Why businesses do not pay it twice

A business that buys goods pays GST to its supplier. When it sells, it collects GST. It gives the government only the **difference**. This is called **input tax credit**.

```visual
{"type":"flow","title":"A shirt at 5% GST","steps":[{"title":"Weaver","text":"Sells cloth for ₹400. Collects and pays ₹20."},{"title":"Tailor","text":"Sells the shirt for ₹800. Collects ₹40, subtracts ₹20, pays ₹20."},{"title":"Shop","text":"Sells it for ₹1,200. Collects ₹60, subtracts ₹40, pays ₹20."},{"title":"You","text":"Pay ₹1,260. The ₹60 of tax is yours alone."}]}
```

Each one pays tax on the value they add. In the end, the customer carries all of it.

## Reading a bill

A proper tax invoice shows:

- the name, address and **GSTIN** of the seller, a number with 15 characters
- invoice number and date
- the items and the taxable value
- the rate and amount of CGST and SGST, or IGST

You can check a GSTIN free of charge on the GST portal. If a shop charges GST without a number, it is putting the money into its own pocket.

**In restaurants:** most charge 5%. A **service charge** is something different. It is not a tax and it is voluntary. You may ask to have it removed.

**On the MRP:** the maximum retail price already includes GST. Nobody may add GST on top of it.

## Where it touches your finances

| What | GST |
|---|---|
| Bank and card fees, loan processing | 18% on the fee, not on the loan |
| Brokerage and fund management | 18% on the fee, usually already included in fund costs |
| Individual life and health insurance | 0% |
| Motor insurance | 18% |
| A flat under construction | 5%, or 1% for affordable homes |
| A finished flat with a completion certificate | 0% |
| Rent for living | 0% |
| Rent for a shop | 18%, if the owner is registered |

The property line is worth lakhs. On a flat of ₹60 lakh, 5% is **₹3,00,000**. When you compare an unfinished flat with a finished one, add the tax first.

## Do I have to register?

If you sell something or offer a service, you must register once your turnover in a year passes:

- **₹40 lakh** for goods in most states
- **₹20 lakh** for services in most states
- lower limits in some special category states

Some people must register earlier, for example many who sell goods to other states. There are easier rules for small freelancers who provide services.

**Voluntary registration** can make sense if your customers are companies that want input credit. But then you must file regularly, also in months without sales. Late returns cost money every day.

Small businesses can choose the **composition scheme**: a low fixed rate on turnover and fewer forms, but no input credit, and no GST shown on the bill.

## Worked example: Meera's bakery

Meera bakes at home. She sells cakes for ₹14 lakh a year in her own city. She does not need to register, because she is under ₹40 lakh. She may **not** write GST on her bills.

A hotel wants to order for ₹30 lakh a year. Now she would pass the limit. She calculates:

- Her ingredients and packaging cost ₹11 lakh plus about ₹70,000 of GST. As a registered business, she could take this back as credit.
- She would have to charge GST on top of her price. The hotel does not mind, because it wants a proper invoice.
- Private customers would pay more or she would earn less.
- An accountant would cost about ₹18,000 a year.

She decides to register and raises her prices for private customers by ₹20 a cake. The hotel's order brings far more than the effort costs.

## Is GST fair?

Someone who earns ₹15,000 and someone who earns ₹5 lakh pay the same tax on the same soap. As a share of income, it weighs more on the poor. That is why basic food is at 0% and daily goods are at 5%. Income tax works the other way: those who earn more pay a higher share. A country usually needs both.

You can influence your own GST bill in just one way: by buying less of what you do not need. A purchase you skip is taxed at 0%.

## Questions people ask

**The shopkeeper says, "Without a bill it's cheaper." Should I agree?** You lose your warranty, your right to complain and your proof, and the shop is evading tax. A bill protects you.

**Did prices really fall after the cut in 2025?** Many did. Sellers must pass on lower rates. You can report cases on the consumer helpline **1915**.

**Is GST the same as income tax?** No. You pay income tax on what you earn, and GST on what you spend.

## Common mistakes

- **Calculating 18% of the final price.**
- **Paying GST on top of the MRP.**
- **Confusing the service charge with a tax.**
- **Forgetting 5% on an unfinished flat.**

## Try this today

Take three bills from this week. Find the GST on each and add it up. Multiply by 52. That is roughly what you pay in a year on such purchases.

## Key takeaways

- GST is a tax on spending and is already inside most prices.
- The main rates are 0%, 5%, 18% and 40%.
- To find the tax in a price, divide by 100 plus the rate.
- Businesses pay only on the value they add, and customers carry the total.
- Registration starts at a turnover of ₹40 lakh for goods and ₹20 lakh for services in most states.
$md$
WHERE slug = 'gst-explained-how-it-affects-you';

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
    s := 'income-tax-basics-understand-before-you-file';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'You move into the 10% slab. What is taxed at 10%?',
        'Each slab has its own rate. The parts below keep their lower rates.',
        2, ARRAY['Your whole income', 'Only the income inside that slab', 'Only your savings', 'Your income from last year']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Taxable income is ₹14,00,000 in the new regime. What is the tax before cess?',
        '₹20,000 + ₹40,000 + 15% of ₹2,00,000 (₹30,000) = ₹90,000.',
        1, ARRAY['₹90,000', '₹2,10,000', '₹1,40,000', '₹30,000']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What is TDS?',
        'Your employer or bank pays it for you. It is set off against your final tax.',
        4, ARRAY['An extra tax on salaries', 'A fee for filing a return', 'A fine', 'Tax that is collected in advance during the year']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A salary of ₹12,00,000 is the only income, and the new regime applies. How much tax is due?',
        'After the standard deduction, ₹11,25,000 is taxable. The rebate reduces the tax to zero.',
        3, ARRAY['₹60,000', '₹1,80,000', 'Nothing', '₹75,000']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Total tax is ₹1,00,000 on an income of ₹16,00,000. What is the average rate?',
        '₹1,00,000 ÷ ₹16,00,000 = 6.25%. The average rate is much lower than the highest slab rate.',
        2, ARRAY['16%', '6.25%', '15%', '20%']);

    s := 'old-or-new-tax-regime';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which regime applies if you do not choose?',
        'The new regime is the default. You have to choose the old one actively.',
        4, ARRAY['The old regime', 'Neither, so no tax is due', 'The regime of your employer', 'The new regime']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your salary is ₹15 lakh and your real deductions, apart from the standard deduction, are ₹2 lakh. Which regime is cheaper?',
        'You would need more than about ₹5.4 lakh for the old regime to win.',
        3, ARRAY['The old regime', 'Both are exactly the same', 'The new regime', 'It depends on your city']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Sara puts ₹1,50,000 into PPF and ₹1,20,000 into EPF. How much counts towards the ₹1.5 lakh limit in the old regime?',
        'The limit is for all these items together.',
        2, ARRAY['₹2,70,000', '₹1,50,000', '₹1,20,000', '₹3,00,000']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'An agent says, "Buy this policy, it saves tax." You use the new regime. What is true?',
        'Judge the policy by its cover and cost. The tax argument does not apply to you.',
        1, ARRAY['The premium brings no deduction in the new regime', 'The premium saves 30% in every case', 'The policy becomes free', 'The policy is required by law']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You told your employer "new regime" in April. In July you find that the old one is cheaper. What can you do as an employee?',
        'The choice for TDS is not final. But if you file late, the option is lost.',
        4, ARRAY['Nothing at all', 'Ask your bank to change it', 'Change your PAN', 'Choose the old regime when you file your return on time']);

    s := 'read-your-form-16';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who gives you Form 16 (Form 130)?',
        'It certifies your salary and the tax the employer deducted.',
        2, ARRAY['Your bank', 'Your employer', 'The post office', 'The credit bureau']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your certificate shows TDS of ₹40,000, but the tax statement on the portal shows ₹30,000. What should you do?',
        'The tax may not have been deposited, or it was filed under a wrong PAN. The employer must fix it.',
        1, ARRAY['Ask your employer to check and correct it', 'Ignore the difference', 'Pay ₹10,000 more to your employer', 'Change your PAN']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why can a job change in the middle of the year lead to a tax bill?',
        'Together the two salaries may be well above the limit. Tell the new employer about the old income.',
        4, ARRAY['Two jobs double the tax rates', 'Changing jobs is fined', 'The PAN changes with the job', 'Each employer calculates only its own salary, so too little is deducted']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Two employers each subtracted a standard deduction of ₹75,000. How much may you use in your return?',
        'The standard deduction applies once per person and year.',
        3, ARRAY['₹1,50,000', 'Nothing', '₹75,000', '₹37,500']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which income is usually missing from the certificate?',
        'The employer knows only what it paid you, plus what you told it.',
        2, ARRAY['Basic salary', 'Gains from selling shares', 'Bonus from the same employer', 'Allowances from the same employer']);

    s := 'how-to-file-itr-step-by-step-guide';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'When is your tax return complete?',
        'An unverified return counts as not filed. You have 30 days.',
        4, ARRAY['When you open the portal', 'When your employer deducts tax', 'When you download the AIS', 'After you have verified it']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A salaried person has income for the tax year 2026-27. What is the usual last date for filing?',
        'The tax year ends on 31 March 2027. Simple returns are due four months later.',
        3, ARRAY['31 March 2027', '31 July 2026', '31 July 2027', '31 December 2028']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'The AIS shows interest of ₹18,000 that you had forgotten. What should you do?',
        'Interest is taxable even without TDS. The tax office sees the same list.',
        2, ARRAY['Leave it out because the bank deducted no tax', 'Include it in the return', 'Ask the bank to delete it', 'File it next year']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Your tax is zero because of the rebate, but your income is ₹9 lakh. Do you have to file?',
        'The duty to file depends on income before the rebate.',
        1, ARRAY['Yes, because your income is above the basic limit', 'No, because no tax is due', 'Only if you want to', 'Only every third year']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'An email says, "Click here for your refund of ₹15,490." What is the safest reaction?',
        'The tax office pays refunds to your validated bank account and never asks for card data.',
        4, ARRAY['Enter your card details', 'Send your OTP', 'Forward it to friends', 'Do not click, and check the status on the official portal']);

    s := 'tax-on-interest-rent-and-side-income';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Yearly rent is ₹2,00,000 and property tax is ₹10,000. There is no loan. How much is taxable?',
        '₹1,90,000 minus 30% (₹57,000) = ₹1,33,000.',
        2, ARRAY['₹1,90,000', '₹1,33,000', '₹2,00,000', '₹57,000']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A five-year fixed deposit pays all interest at the end. When is the interest taxed?',
        'Interest counts as income as it builds up, and banks report it every year.',
        1, ARRAY['A part of it in each year', 'Only in the fifth year', 'Never', 'In the year after it ends']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'A freelance architect receives ₹20 lakh, almost all digitally, and uses the 50% rule. How much is taken as profit?',
        'With the simple method, half of the receipts count as profit. No detailed accounts are needed.',
        4, ARRAY['₹20 lakh', '₹1.2 lakh', '₹6 lakh', '₹10 lakh']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A friend gives you ₹60,000 for your birthday, your only gift this year. How much is taxable?',
        'Above ₹50,000 from people who are not close relatives, the whole amount is taxable.',
        3, ARRAY['₹10,000', 'Nothing', '₹60,000', '₹50,000']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'A bank deducted no TDS on your interest of ₹30,000. What follows?',
        'TDS starts only above a limit. The duty to report does not depend on it.',
        2, ARRAY['The interest is tax-free', 'You still have to report the interest', 'The bank made a mistake', 'You must close the deposit']);

    s := 'hra-home-loan-tax-benefits-and-presumptive-tax';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Yearly figures: HRA received ₹1,80,000, rent ₹1,92,000, basic pay ₹4,20,000 in Mumbai. How much HRA is free in the old regime?',
        'Rent minus 10% of basic is ₹1,92,000 − ₹42,000 = ₹1,50,000. It is the smallest of the three.',
        4, ARRAY['₹1,80,000', '₹2,10,000', '₹1,92,000', '₹1,50,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Which benefit can reduce tax in the new regime?',
        'Up to 14% of basic pay is deductible. The others count only in the old regime.',
        3, ARRAY['HRA for rent', 'PPF deposits', 'The employer''s contribution to NPS', 'Interest on the loan for your own home']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'You pay ₹2,00,000 of deductible interest at a tax rate of 31.2%. What does the loan interest really cost you?',
        'You save ₹62,400 and still pay the rest. A loan is never free because of tax.',
        2, ARRAY['Nothing', '₹1,37,600', '₹62,400', '₹2,00,000 plus tax']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which city moved into the 50% group from April 2026?',
        'Bengaluru, Hyderabad, Pune and Ahmedabad joined the four older cities.',
        1, ARRAY['Pune', 'Mumbai', 'Jaipur', 'Chennai']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Basic pay is ₹50,000 a month. What is the largest employer NPS contribution that is deductible in the new regime per year?',
        '14% of ₹50,000 is ₹7,000 a month, or ₹84,000 a year.',
        4, ARRAY['₹60,000', '₹7,000', '₹1,50,000', '₹84,000']);

    s := 'capital-gains-tax-india-stocks-mutual-funds-property';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Your shares rose by ₹50,000, and you have not sold them. How much capital gains tax is due?',
        'Tax arises only when you sell.',
        2, ARRAY['₹10,000', 'None', '₹6,250', '₹50,000']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You sell equity fund units after three years with a gain of ₹2,05,000, your only gain this year. What is the tax before cess?',
        '₹2,05,000 − ₹1,25,000 = ₹80,000. 12.5% of this is ₹10,000.',
        1, ARRAY['₹10,000', '₹25,625', '₹41,000', 'Nothing']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'After how long is jewellery a long-term asset?',
        'Listed securities need 12 months. Physical gold, like property, needs 24.',
        4, ARRAY['More than 12 months', 'More than 5 years', 'Never', 'More than 24 months']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'You switch from one equity fund to another after 7 months with a gain. What happens?',
        'A switch is a sale plus a new purchase. Seven months is short-term.',
        3, ARRAY['Nothing, because no money reached your bank', 'It is taxed at 12.5%', 'The gain is short-term and taxed at 20%', 'It counts as a gift']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'You inherit shares that your mother bought ten years ago. How is your holding period counted?',
        'You take over both her purchase price and her holding period.',
        2, ARRAY['From the day you inherited them', 'From the day your mother bought them', 'From the day you sell them', 'It is always short-term']);

    s := 'capital-gains-taxation-stcg-ltcg-and-indexation';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'What does indexation do?',
        'Only the gain above inflation is then taxed, at the rate of 20%.',
        4, ARRAY['It lowers the selling price', 'It doubles the tax', 'It removes stamp duty', 'It raises the original cost to reflect inflation']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'A flat bought in 2010 is sold. Way 1 gives a gain of ₹50 lakh, Way 2 an indexed gain of ₹35 lakh. Which tax is lower?',
        '12.5% of ₹50 lakh is ₹6.25 lakh. 20% of ₹35 lakh is ₹7 lakh.',
        3, ARRAY['Way 2: ₹7 lakh', 'Both give the same tax', 'Way 1: ₹6.25 lakh', 'Way 2: ₹4.375 lakh']);
    PERFORM pg_temp.set_question(s, 3, 'ADVANCED',
        'You sold a home and want to buy another one, but have found nothing by the filing date. Where must the money go to keep the relief?',
        'A normal account or deposit does not count for this purpose.',
        2, ARRAY['Into any savings account', 'Into a Capital Gains Account at a bank', 'Into shares', 'Into a friend''s account']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'How long do you have to buy the special bonds after the sale?',
        'Up to ₹50 lakh can be invested within six months. The money is then locked for five years.',
        1, ARRAY['6 months', '6 days', '3 years', '5 years']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which cost can be added to the purchase price of a flat?',
        'Costs of buying count, and so do real improvements. Normal upkeep does not.',
        4, ARRAY['Monthly maintenance', 'Painting the walls', 'The electricity bill', 'Stamp duty and registration']);

    s := 'tax-loss-harvesting-and-gain-harvesting';
    PERFORM pg_temp.set_question(s, 1, 'ADVANCED',
        'What can a long-term capital loss be set off against?',
        'A short-term loss is more flexible and can reduce both kinds of gains.',
        2, ARRAY['Salary', 'Only long-term capital gains', 'Any income', 'Only short-term gains']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'You have a short-term gain of ₹60,000 and a short-term loss of ₹25,000 on listed shares. What is the tax before cess at 20%?',
        '₹60,000 − ₹25,000 = ₹35,000. 20% of this is ₹7,000.',
        1, ARRAY['₹7,000', '₹12,000', '₹5,000', '₹17,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why sell and buy back units with a long-term gain of ₹1.2 lakh?',
        'Later the gain is counted from the higher price. The 12 months do start again, however.',
        4, ARRAY['The fund pays a bonus', 'The units become insured', 'The holding period becomes longer', 'The gain is tax-free this year, and your purchase price rises']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Your long-term equity gain is ₹90,000 this year. Should you realise a long-term loss of ₹50,000 only for tax reasons?',
        'The set-off would use up the loss without any saving. Keep it for a year with larger gains.',
        3, ARRAY['Yes, it saves ₹6,250', 'Yes, it saves ₹10,000', 'No, because the gain is already tax-free', 'Yes, because losses expire in one month']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What do you need to do to carry a loss forward?',
        'Losses can be used for eight years, but only if you reported them in a return filed by the due date.',
        2, ARRAY['Keep the shares', 'File the return on time', 'Pay a fee of 1%', 'Tell your broker']);

    s := 'advance-tax-tds-reconciliation-and-ais-tis';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Your tax for the year is ₹90,000 and TDS will be ₹84,000. Do you have to pay advance tax?',
        'Advance tax is due only if ₹10,000 or more remains after TDS.',
        4, ARRAY['Yes, ₹90,000', 'Yes, ₹84,000', 'Yes, 15% of ₹84,000', 'No, because only ₹6,000 remains']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your tax after TDS is ₹80,000. How much must you have paid in total by 15 September?',
        '45% of ₹80,000 is ₹36,000, including what you paid in June.',
        3, ARRAY['₹12,000', '₹60,000', '₹36,000', '₹80,000']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'The AIS shows "sale of securities ₹8,00,000". You bought them for ₹7,50,000. What is taxable?',
        'The list shows the sale value. You report the gain, with your broker''s statement as proof.',
        2, ARRAY['₹8,00,000', 'The gain of ₹50,000', '₹7,50,000', 'Nothing']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A bank deducted 10% on your interest, and your slab rate is 20%. What follows?',
        'TDS is only an advance. The final tax depends on your slab.',
        1, ARRAY['You owe the difference', 'The tax on interest is settled', 'The bank must return the 10%', 'You must close the deposit']);
    PERFORM pg_temp.set_question(s, 5, 'ADVANCED',
        'You receive an email that claims to be from the tax office. What should you check first?',
        'Real communications carry a number that can be verified on the portal.',
        4, ARRAY['Whether the logo looks nice', 'Whether it was sent on a weekday', 'Whether friends got one as well', 'The document number (DIN) on the official portal']);

    s := 'gst-explained-how-it-affects-you';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'A mixer costs ₹5,900 including 18% GST. How much tax is inside?',
        '₹5,900 × 18 ÷ 118 = ₹900. The price before tax is ₹5,000.',
        2, ARRAY['₹1,062', '₹900', '₹1,800', '₹590']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'A shop adds GST on top of the MRP printed on a packet. What is true?',
        'The MRP is the maximum price with taxes. You can complain on 1915.',
        1, ARRAY['This is not allowed, because the MRP includes all taxes', 'This is normal', 'It is allowed on Sundays', 'It is allowed for food']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What is input tax credit?',
        'That way tax is paid only on the added value at each step.',
        4, ARRAY['A refund for every customer', 'A loan from the government', 'A discount on income tax', 'A business subtracts the GST it paid from the GST it collected']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'How much GST is due on a finished flat with a completion certificate?',
        'GST applies to flats under construction. Stamp duty is due in both cases.',
        3, ARRAY['5%', '18%', 'None', '40%']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Which charge on a restaurant bill is voluntary?',
        'A service charge is not a tax. You can ask to have it taken off.',
        2, ARRAY['CGST', 'The service charge', 'SGST', 'The price of the food']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
