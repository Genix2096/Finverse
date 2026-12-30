-- ============================================================
-- FinVerse — V42: Longer insurance lessons, with visuals
--
-- Same approach as V35: rewrites the existing lessons without changing their
-- slugs, adds 3 new ones, sets the teaching order and gives every lesson 5 quiz
-- questions. Existing questions are changed in place so past results are kept.
--
-- Rates and tax rules were checked in December 2026.
-- ============================================================

UPDATE lessons SET
  title = 'Life Insurance: How Much Cover Do You Really Need?',
  description = 'Find out whether you need life insurance at all, and work out a cover that would really carry your family.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 1,
  markdown_content = $md$
Imagine that your salary stopped forever tomorrow. Not for you, but for the people who live from it. How long could they stay in the same home? Would your daughter finish school? Who would pay the loan?

Life insurance answers these questions with money. It cannot replace a person. It can make sure that grief is not followed by poverty.

## Who needs it?

Ask one thing: **would someone be in financial trouble if I died?**

- **Yes:** you have children, a partner or parents who depend on your income, or a loan that someone else must repay.
- **Probably not:** you are single without debts and your parents have their own income, or you are retired with enough savings.

Children do not need life insurance, because nobody lives from their income. A parent who stays at home may well need some: childcare, cooking and care would have to be paid for.

## Term insurance: the simple kind

A **term plan** is pure protection. You pay a premium each year. If you die during the term, your family receives the full cover. If you live, you receive nothing back.

Many people dislike that last part. But that is exactly why it is cheap. A healthy non-smoker of 30 can often get cover of ₹1 crore for roughly ₹10,000 to ₹15,000 a year. Other life insurance products cost many times as much for the same cover.

You also "lose" the premium on your health and vehicle insurance in a good year. Nobody complains that the car was not stolen.

## How much?

A quick rule is **10 to 15 times your yearly income**. It is a start. A better method looks at what your family would really need.

> **Cover = living costs + loans + big goals − what you already have**

1. **Living costs:** the family's yearly expenses without you, times the number of years they need support.
2. **Loans:** everything that is still owed.
3. **Goals:** education, for example.
4. **Subtract** savings, investments and existing life cover. Do not subtract the home they live in.

What about inflation? Costs rise, but the money paid out also earns interest until it is used. If it earns about as much after tax as prices rise, the two cancel each other out, and you can simply multiply in today's rupees.

## Worked example: Sandeep, 34

Sandeep earns ₹9,60,000 a year. His wife works part-time, and they have two small children.

| Need | Amount |
|---|---|
| Living costs: ₹4,20,000 a year for 20 years | ₹84,00,000 |
| Home loan | ₹28,00,000 |
| Education for two children | ₹30,00,000 |
| **Total need** | **₹1,42,00,000** |
| Minus savings and EPF | − ₹12,00,000 |
| Minus cover from the employer | not counted |
| **Cover needed** | **₹1,30,00,000** |

```visual
{"type":"share","title":"What Sandeep's cover is for","unit":"inr","parts":[{"name":"Living costs","value":8400000},{"name":"Education","value":3000000},{"name":"Home loan","value":2800000}],"caption":"Total need of ₹1.42 crore, before subtracting savings."}
```

He rounds up to **₹1.5 crore**. The rule of thumb gives ₹96 lakh to ₹1.44 crore, so both methods agree roughly.

He leaves out his employer's cover, because it ends when the job ends.

## For how long?

Choose a term that ends when nobody depends on you any more. That is often when your youngest child earns and the loans are repaid, or at your planned retirement. For Sandeep, that is age 60, so 26 years.

Cover until 85 or 99 sounds safer, but it costs much more. By then, your savings should have taken over.

## What makes the premium higher?

- **Age.** Each year you wait costs more, for the whole term.
- **Smoking.** Often 50% more or higher.
- **Health and family history.**
- **Job and hobbies** with danger.
- **Options** such as "return of premium".

About **return of premium**: the insurer gives all premiums back if you survive. It sounds fair. But the premium is often about twice as high. If you invest the difference yourself for 30 years, you will normally have far more than what is returned.

## Tell the truth on the form

This matters more than the choice of company. State your smoking, illnesses, operations, medicines, family history and other policies. Fill in the form yourself, or read every line before you sign.

If something important is hidden, the claim can be refused, and your family would find out at the worst time. After three years, an insurer can no longer question a life policy. But no family should have to depend on that.

## Set it up so that it works

```visual
{"type":"flow","title":"From policy to protection","steps":[{"title":"Buy","text":"Honest form, medical test if asked"},{"title":"Check","text":"You have 30 days to return it"},{"title":"Nominate","text":"Name and share, updated after marriage or birth"},{"title":"Tell","text":"The family knows the insurer and where the policy is"},{"title":"Autopay","text":"A missed premium can end the cover"}]}
```

A married man can also take the policy under the **Married Women's Property Act**. The money then belongs to his wife and children, and lenders normally cannot claim it. This must be chosen at the time of purchase.

Since September 2025, individual life insurance premiums carry no GST.

## Questions people ask

**I already have two policies with ₹5 lakh of cover each. Am I insured?** You have ₹10 lakh. For most families, that is less than two or three years of costs. Check the *cover* and not the number of policies.

**One policy or two?** One is simpler. Some people split between two insurers, for example ₹75 lakh each. Mention each policy in the other application.

**Should the money be paid at once or monthly?** Many families handle a mix better: a part to clear loans, and the rest as a monthly income. Ask what the insurer offers.

**Can I buy cover for my parents?** Usually only if you depend on their income. If you want to help them, good health insurance is far more useful.

**What if I cannot afford the full cover?** Take what you can now. ₹50 lakh is far better than nothing. Add more when your income grows.

## Common mistakes

- **Buying for tax reasons** and ending with tiny cover.
- **Insuring only the one who earns more.** Both incomes, and unpaid work, have value.
- **Waiting until 40.** It costs more, and an illness may make cover impossible.
- **Keeping the policy a secret.**

## Try this today

Fill in the four lines for your own family: living costs, loans, goals, and what you have. Compare the result with the cover in your present policies.

## Key takeaways

- You need life insurance if others depend on your income.
- Term insurance gives the most cover for the least money.
- Cover = living costs + loans + goals − savings.
- Choose a term that ends when nobody depends on you.
- An honest form and a well-informed family matter as much as the amount.
$md$
WHERE slug = 'life-insurance-how-much-cover-you-need';

UPDATE lessons SET
  title = 'Health Insurance: How to Choose the Right Plan in India',
  description = 'Read a policy like someone who will have to use it, and spot the limits that shrink a claim.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 2,
  markdown_content = $md$
Two families go to the same hospital for the same operation, and both bills are ₹4,00,000. Both have "₹5 lakh cover". One family pays ₹9,000. The other pays ₹1,70,000.

The difference was on page 14 of the policy. This lesson shows you which pages to read.

## How much cover?

A serious stay in a private hospital in a large city can cost ₹5 lakh to ₹15 lakh, and more for cancer or a transplant. Medical prices often rise faster than others.

A reasonable starting point:

| Situation | Base cover to think about |
|---|---|
| Single, smaller city | ₹5 lakh |
| Family in a large city | ₹10 lakh or more |
| Extra protection for rare, very large bills | Super top-up of ₹20 lakh or more |

A **super top-up** starts after a certain amount and is surprisingly cheap. Another lesson explains it.

## The words that decide your claim

**Waiting periods.** Normally nothing is paid in the first 30 days except for accidents. Some planned operations, such as cataracts or hernia, may wait up to two years. For illnesses you already have, the wait can be **up to three years**. Shorter is better. So buy while you are healthy.

**Room rent limit.** This is the one that surprises people most. See below.

**Co-payment.** You pay a fixed share of every bill, for example 20%. It lowers the premium and raises every bill.

**Sub-limits.** Fixed maximum amounts for certain treatments, such as ₹40,000 for a cataract.

**Restoration.** If the cover is used up, it is filled again during the same year. Ask whether this also works for the same illness.

**No-claim bonus.** The cover grows for every year without a claim.

**Before and after.** Many policies pay for tests 30 to 60 days before the stay and medicines 60 to 90 days after it.

## The room rent trap

Suppose your policy has ₹5 lakh of cover and a room limit of 1%, so ₹5,000 a day. You choose a room for ₹8,000, because "the difference is only ₹3,000".

But in hospitals, doctors' fees, theatre charges and nursing often rise with the room. So the insurer pays all these charges **in proportion**: 5,000 ÷ 8,000 = 62.5%.

| | Bill | Insurer pays |
|---|---|---|
| Room, 5 days | ₹40,000 | ₹25,000 |
| Surgeon, theatre, nursing | ₹2,60,000 | ₹1,62,500 |
| Medicines and implants | ₹1,00,000 | ₹1,00,000 |
| **Total** | **₹4,00,000** | **₹2,87,500** |

```visual
{"type":"share","title":"A ₹3,000 better room costs ₹1,12,500","unit":"inr","parts":[{"name":"Insurer pays","value":287500},{"name":"You pay","value":112500}],"caption":"Bill of ₹4,00,000. The limit was ₹5,000 a day and the room cost ₹8,000."}
```

**Look for a policy without a room rent limit**, or with "single private room" written into it. If yours has a limit, ask the hospital desk for a room within it.

## Individual or family floater?

- **Individual:** each person has their own cover.
- **Floater:** the family shares one amount. It is cheaper, and it is unlikely that everyone falls ill in the same year.

A floater suits a young family. Parents above 60 should usually have their **own** policy. In a floater, the premium follows the oldest person, and one long illness could use up everyone's cover.

## Compare in this order

```visual
{"type":"flow","title":"Six checks before you look at the price","steps":[{"title":"Room limit","text":"None, or a single private room"},{"title":"Co-payment","text":"0% if possible"},{"title":"Waiting time","text":"For your existing illnesses"},{"title":"Sub-limits","text":"Few or none"},{"title":"Hospitals near you","text":"In the cashless network"},{"title":"Claims record","text":"Share paid, speed, complaints"}]}
```

Only then compare the premium. A policy that costs ₹2,000 less and has a 20% co-payment is not cheap. On a bill of ₹4 lakh, it costs you ₹80,000.

Every policy comes with a short **Customer Information Sheet** in simple language. Read it before you buy. It fits on a few pages.

## Your rights

- **30 days to change your mind** after you receive a new policy.
- **No age limit** that shuts older people out completely. Insurers must offer products for all ages.
- **After five years** without a break, the insurer cannot question old answers in the form, except in a case of fraud.
- **Portability:** at renewal you can move to another insurer and keep credit for the waiting time you have already completed. Apply at least 45 days before the renewal date.
- **No refusal of renewal** just because you made claims.
- **No GST** on individual health premiums since September 2025.

## Worked example: Asha compares

Asha, 32, wants cover for herself, her husband and a son.

| | Plan P | Plan Q |
|---|---|---|
| Cover | ₹10 lakh | ₹10 lakh |
| Premium | ₹15,200 | ₹18,600 |
| Room | 1% a day | Single private room |
| Co-payment | 10% | None |
| Wait for existing illness | 3 years | 2 years |
| Nearest hospital in the network | 14 km | 2 km |

Plan Q costs ₹3,400 more a year. She tests both with a bill of ₹4,00,000. With P, the co-payment alone is ₹40,000. That is twelve years of the difference in price. She chooses Q, and tells the insurer about her thyroid tablets, although they "are nothing".

## Questions people ask

**I am 25 and healthy. Why now?** Waiting periods run while you are well. Premiums start lower. And an accident does not ask your age.

**Can I raise my cover later?** Yes, at renewal. But the additional amount often starts its own waiting periods, and the insurer may ask new questions about your health. That is another reason to begin with a sensible amount.

**What if I live in a small town?** Bills there are lower, but serious cases are often sent to a big city. Choose cover for the hospital you would really go to in a crisis.

**Are day-care treatments covered?** Usually yes. Many operations need less than 24 hours. Check the list.

**Do policies pay for a doctor's visit?** Normally not, unless you buy an extra for outpatient care. Pay such costs from your monthly budget.

**Is the government's Ayushman card enough?** If your family is eligible, it is a strong help, with up to ₹5 lakh a year. It works in listed hospitals. If you can afford it, a policy of your own gives more choice.

## Common mistakes

- **Choosing by premium alone.**
- **Hiding an illness** to pay less.
- **Letting the policy lapse.** Even a short break can restart the waiting periods.
- **Buying only for the earner** and not for the family.

## Try this today

Open your health policy and find two lines: *room rent* and *co-payment*. If you cannot find them in ten minutes, call the helpline and ask.

## Key takeaways

- Large cover is of little use if the limits are strict.
- A room above the limit can reduce the whole claim.
- Compare rules first and price last.
- Buy while healthy, because waiting periods take time.
- Give parents their own policy, and never let a policy lapse.
$md$
WHERE slug = 'health-insurance-choose-right-plan-india';

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'insurance'),
  'Office Health Cover and Family Policies: Is It Enough?',
  'employer-cover-and-family-floaters',
  'Use your employer''s insurance well, see where it ends, and build the right mix for your partner, children and parents.',
  $md$
"I have insurance from the office." It is one of the most common sentences in Indian families, and often it is true. But ask three more questions: for how much, for whom, and what happens on the day you leave? Then many people become quiet.

## What office cover does well

A **group health policy** is a real benefit:

- it often covers existing illnesses **from the first day**
- it may include maternity care
- it needs no medical test
- the employer pays all or most of the premium

If you or a family member already has an illness, this may be the best cover you can get. Use it.

## Where it ends

1. **It is tied to the job.** If you resign, retire, are laid off or your company changes the policy, it ends or shrinks. Job loss and illness can arrive together.
2. **The amount is often small:** ₹3 lakh to ₹5 lakh for the whole family.
3. **The employer decides.** Room limits, parents and co-payments can change every year without asking you.
4. **You collect no waiting time elsewhere.** If you buy your own policy at 58, waiting periods start, just when you need cover.

Point four is the one that people regret.

## The gap in numbers

Suppose your office cover is ₹4 lakh for the family. Your mother needs heart surgery that costs ₹7 lakh. The office policy pays ₹4 lakh at most. ₹3 lakh is left, and for the rest of the year nobody in the family has any cover.

```visual
{"type":"bar","title":"Who pays a ₹7 lakh bill?","unit":"inr","x":["Office cover only","Office + super top-up"],"series":[{"name":"Insurance pays","values":[400000,700000]},{"name":"Family pays","values":[300000,0]}],"caption":"Office cover of ₹4 lakh, and a super top-up that begins after ₹4 lakh. Items that are not covered are left out."}
```

A **super top-up** of ₹20 lakh that begins after ₹4 lakh may cost only a few thousand rupees a year for a young family. It is the cheapest way to repair weak office cover. But if the job goes, the first ₹4 lakh is open again. That is why a personal base policy is still useful.

## Which mix fits you?

| Your situation | A sensible mix |
|---|---|
| Young, single, healthy | Office cover + own policy of ₹5 lakh |
| Couple with children | Office cover + family floater of ₹10 lakh, or a smaller one with a super top-up |
| Parents above 60 | Office cover, if it includes them + a separate senior policy |
| Partner has office cover too | Put children in the better plan + one family floater |
| Within ten years of retirement | Own policy now, so that waiting periods are over |

You may use two policies for one bill. If one is used up, the other can pay the rest.

## Family floater: how sharing works

In a floater of ₹10 lakh for four people, any one person can use all of it, or several can share. The chance that two people need very large sums in one year is small.

Check these details:

- **Who counts as family?** Partner and children for certain. Parents and parents-in-law only in some plans.
- **Until what age are children included?** Often 25, if they do not earn. After that they need their own policy. With many insurers, they can move without new waiting periods, if you ask in time.
- **What happens when the oldest member dies or leaves?** The others should be able to continue.
- **Is a newborn covered from birth?** Often only after 90 days, unless you have maternity cover or add the baby.

## Maternity needs planning

Personal policies usually have a waiting period of nine months to three or four years for childbirth, and limits of perhaps ₹50,000 to ₹1,00,000. If you plan a child, look at this early. Office policies often have no waiting time. Ask your HR department three things: the limit, whether the baby is covered from day one, and how to add the baby.

## Leaving a job without a gap

```visual
{"type":"flow","title":"Before your last working day","steps":[{"title":"Ask","text":"When exactly does the cover end?"},{"title":"Convert","text":"Can I move to a personal policy with the same insurer?"},{"title":"Apply early","text":"Often within 30 to 45 days before or at the exit"},{"title":"Bridge","text":"Do not cancel anything until the new cover has started"}]}
```

Moving from a group policy to a personal policy with the **same insurer** can give you credit for the time you were covered. The insurer may still look at your health and decide the premium. Ask in writing, and keep the answer.

If you already have a policy of your own, none of this is urgent. That is its greatest value.

## Worked example: the D'Souzas

Maria and Joel are 36 and 38. They have two children, and Joel's father is 67. Joel's office gives ₹5 lakh for the family, including his father. They pay nothing for it.

They compare what could go wrong:

- **Joel loses his job:** no cover for five people.
- **Father needs a long treatment:** all ₹5 lakh is gone, and the children have none.

Their new plan:

1. **Office cover** stays. Father's claims go there first, because existing illnesses are included.
2. **Family floater of ₹10 lakh** for the four younger ones: about ₹19,000 a year.
3. **Senior policy of ₹5 lakh for father:** ₹24,000 a year, with a 10% co-payment. Joel's sister pays half.

The total is ₹31,000 for Joel and Maria, or about ₹2,600 a month. That hurts a little. They give up one weekend trip. In the second year, Joel changes his job and is without office cover for five weeks. Nobody notices.

## Questions people ask

**Should I tell my own insurer about office cover?** Yes, answer all questions on the form. It does not count against you.

**Which policy should I use first?** You may choose. Using the office policy first protects the no-claim bonus of your own.

**My employer lets me buy extra cover for parents. Good idea?** Often yes, especially for existing illnesses. But it also ends with the job.

**I'm a freelancer. What now?** Your own floater is your only cover, so choose a larger one. Some professional associations offer group policies. Check their terms every year.

## Common mistakes

- **Not knowing the amount** of your office cover.
- **Never adding a new spouse or baby.** There is often a deadline of about 30 days.
- **Buying your own policy only at retirement.**
- **Paying for three small policies** instead of one good one.

## Try this today

Ask HR for the policy document. Write down the amount, who is covered, the room limit and the day on which it ends when you leave.

## Key takeaways

- Office cover is valuable, but it belongs to the job and not to you.
- Take a policy of your own years before you retire.
- A super top-up is a cheap way to fill a small office cover.
- Floaters suit young families, and older parents need separate cover.
- Arrange new cover before your last working day.
$md$,
  'BEGINNER', 6, 3, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'insurance'),
  'How to Make an Insurance Claim, Step by Step',
  'how-insurance-claims-work',
  'What to do in the first hour, which papers to keep, why claims are refused, and how to fight a wrong decision for free.',
  $md$
You buy insurance on a quiet afternoon. You use it on the worst day of the year. Between these two moments lies a process with forms, times and rules. People who know it get their money sooner. People who do not sometimes give up money that is theirs.

## Health claims: two ways

**Cashless:** the insurer pays the hospital directly. This works in hospitals that belong to the network, and more and more in others too, if you ask the insurer early.

**Reimbursement:** you pay, then send the bills, and the insurer pays you back.

### Cashless, step by step

```visual
{"type":"flow","title":"A cashless claim","steps":[{"title":"Inform","text":"48 to 72 hours before a planned stay, or within about 24 hours in an emergency"},{"title":"Desk","text":"Show policy and ID. Sign the request form."},{"title":"First approval","text":"The insurer should decide within 1 hour"},{"title":"Treatment","text":"Ask about anything that is not covered"},{"title":"Discharge","text":"Final approval should come within 3 hours"}]}
```

If the final approval takes longer than three hours and the hospital charges you for the extra time, the insurer should bear that cost.

The first approval is often lower than the full bill. That is normal. The hospital asks for more later.

If a cashless request is **refused**, this does not mean that the claim is refused. It may only mean that the insurer needs more information. You can pay and claim later.

### Reimbursement: what to collect

- discharge summary
- the final bill **with details**, and receipts for all payments
- prescriptions together with the medicine bills
- test reports
- the doctor's first notes, with the date when the problem began
- for accidents, the police report where there is one
- the claim form, your ID and a cancelled cheque

Send copies if allowed, and keep a full set. Send everything within the time in the policy, often 15 to 30 days after discharge.

## Why you may receive less than the bill

Even with good insurance, some items are usually not paid: gloves, masks, administration fees, food for visitors. Other reasons are a room above the limit, a co-payment or a sub-limit.

Ask for a **written list** of every deduction with its reason. Mistakes happen, and some hospitals can still correct a bill.

## Life insurance claims

The nominee informs the insurer and sends the claim form, the death certificate, the policy, ID and bank details. For an early death, insurers may also ask for hospital or police papers.

Families often wait weeks because nobody knows which insurer it was. Look at old bank statements for premiums, and ask the employer about group cover.

Nobody needs an "agent" to release a claim. Anyone who asks for a fee in advance is a fraud.

## Motor claims

1. Look after injured people first. Call **112**.
2. Take photos: both vehicles, number plates, the road and the damage.
3. Do **not** agree on money at the roadside if someone is hurt or the damage is large.
4. Inform the insurer the same day and before repairs begin.
5. Report theft, injuries and damage to others to the police.
6. Wait for the surveyor before the garage starts.

For a small dent, compare first: is the repair more expensive than the no-claim bonus you would lose?

## Why claims are refused

| Reason | How to avoid it |
|---|---|
| Illness or smoking not mentioned | Tell the truth on the form |
| Waiting period not over | Know your dates |
| Policy had lapsed | Autopay and a calendar entry |
| Treatment excluded | Read the exclusions once a year |
| No hospital stay was needed | Ask the doctor to write the medical reason |
| Late or missing papers | One folder, copies of everything |
| Driving without a valid licence | Renew in time |

The first two cause a large share of the trouble, and both can be avoided on the day you buy.

## If the decision is wrong

An insurer must give the reason in writing and name the policy clause. Read the clause. Then climb the ladder. Each step is free.

```visual
{"type":"flow","title":"The complaint ladder","steps":[{"title":"Insurer","text":"Write to the grievance officer. Allow about 15 days."},{"title":"Bima Bharosa","text":"The regulator's portal, or call 155255"},{"title":"Insurance Ombudsman","text":"Free, no lawyer, for disputes up to ₹50 lakh"},{"title":"Consumer court","text":"If nothing else helps"}]}
```

You normally have one year to go to the ombudsman after the insurer's final answer. The ombudsman's decision binds the insurer, but you may still go to court.

A good complaint fits on one page:

> "Claim 88213 was refused on 4 November under clause 6.2, 'illness existing before the policy'. My first diagnosis was on 18 June 2026. The policy started in 2021. The doctor's letter and test reports are attached. Please review the decision and reply in writing."

Facts, dates and papers. No insults.

## Worked example: Rekha does not give up

Rekha's gallbladder operation costs ₹1,65,000. The insurer pays ₹1,12,000 and writes only "as per policy terms".

She asks for the list. It says:

- ₹9,500 for items that are never covered: correct
- ₹28,500 cut because of the room: but her policy has **no** room limit
- ₹15,000 for "tests not related": the surgeon had ordered them for this operation

She sends the page from her policy and a two-line letter from the surgeon. After 11 days the insurer pays ₹43,500 more. In the end she pays ₹9,500 instead of ₹53,000. It took one email and one phone call.

## Prepare today, claim easily tomorrow

- Save the policy number and the helpline in your phone, and in your partner's.
- Keep the e-card in DigiLocker or in your photos.
- Know the two nearest hospitals in the network.
- Open an electronic insurance account if you have several policies.
- Correct your phone number, nominee and bank account with the insurer.

## Questions people ask

**How long may the insurer take?** After it has all papers, a health reimbursement or a life claim without an investigation should be settled in about 15 to 30 days. For delays it may owe interest.

**Can I claim from two insurers for one bill?** Yes, but not more than the bill in total. The second pays what the first did not.

**Will my health premium rise after a claim?** Your own claim alone should not raise it at renewal. Premiums rise with age and for whole groups.

**Should I accept a smaller offer to finish quickly?** If you accept "in full and final settlement", it is hard to ask for more. Ask questions first.

## Common mistakes

- **Leaving the hospital without the detailed bill.**
- **Signing an empty form** at the desk.
- **Repairing the car before the survey.**
- **Accepting the first "no".**

## Try this today

Imagine an emergency tonight. Can you find the policy number and the helpline in 30 seconds? If not, take a photo of the card now.

## Key takeaways

- Tell the insurer early, and ask for cashless treatment first.
- Keep every paper, and ask for a list of deductions.
- Most refusals come from hidden facts, waiting periods and lapsed policies.
- A refusal must give a reason and a clause.
- Complaints to the insurer, the regulator and the ombudsman are free.
$md$,
  'BEGINNER', 6, 4, TRUE
);

INSERT INTO lessons (category_id, title, slug, description, markdown_content, difficulty, estimated_reading_time, display_order, published)
VALUES (
  (SELECT id FROM categories WHERE slug = 'insurance'),
  'Term, Endowment or Money-Back? What You Are Really Buying',
  'term-or-endowment-insurance',
  'Take apart the policies that promise both insurance and savings, calculate their real return, and decide what to do with one you already own.',
  $md$
"Sir, with term insurance you get nothing back. With this plan you pay ₹1 lakh a year for 20 years and get ₹34 lakh *guaranteed*, plus life cover!" ₹20 lakh becomes ₹34 lakh. It sounds like a gift.

Let us open the box and see what is inside.

## Two products in one packet

**Endowment** and **money-back** policies combine two things: a little life insurance and a savings plan.

| | Term | Endowment | Money-back |
|---|---|---|---|
| Pays if you die | Yes, a large sum | Yes, a small sum | Yes, a small sum |
| Pays if you live | No | Yes, at the end | Yes, in parts |
| Premium for ₹1 crore of cover | Low | Extremely high | Extremely high |
| Easy to leave | Yes | Costly | Costly |

A packet is not bad in itself. But you should know the price of each part.

## Part 1: the insurance is small

In our example you pay ₹1,00,000 a year. The life cover is typically about ten times that: **₹10 lakh**. With a term plan, a healthy 30-year-old might pay ₹12,000 for **₹1 crore**.

If you die in the fifth year, your family receives a little more than ₹10 lakh from one, and ₹1 crore from the other. This is the real reason why the choice matters. Families have buried a parent who had paid ₹1 lakh a year, and then lived on that for two years.

```visual
{"type":"bar","title":"What the family receives in year five","unit":"inr","x":["Endowment, ₹1,00,000 a year","Term plan, ₹12,000 a year"],"series":[{"name":"Payment on death","values":[1000000,10000000]}],"caption":"Typical figures for a healthy person of 30. Some bonus may be added to the first."}
```

## Part 2: the savings grow slowly

₹20 lakh in and ₹34 lakh out looks like 70% profit. But the money was there for up to 20 years. The yearly return is about **4.8%**. That is less than many bank deposits, and about as much as prices rise.

You can check any such offer. Spreadsheets have a function called `IRR`, or `RATE`:

`=RATE(20, -100000, 0, 3400000, 1)` gives about 4.8%.

Watch out for the word **bonus**. "₹50 per thousand" means 5% of the *sum assured* and not 5% of what you have paid, and it is not compounded. "Guaranteed additions" work in a similar way.

## The alternative: keep them separate

Take the same ₹1,00,000 a year:

- ₹12,000 for a term plan of ₹1 crore
- ₹88,000 into something safe, such as PPF, at an assumed 7%

After 20 years, the savings are worth about **₹38.6 lakh**, and all that time the family was protected with ₹1 crore instead of ₹10 lakh.

```visual
{"type":"bar","title":"After 20 years, if you live","unit":"inr","x":["Endowment","Term + savings at 7%"],"series":[{"name":"What you have","values":[3400000,3860000]}],"caption":"₹1,00,000 a year in both cases. PPF rates can change."}
```

More protection *and* more money. The only thing it needs is discipline, and an automatic transfer can supply that.

## Why are these policies sold so much?

Because sellers often earn far more on them. In the first year, a large part of the premium can go to commission. For a term plan it is a share of a much smaller amount. Your uncle, who sells insurance, is not a bad person. But he is paid for one answer.

Common arguments, and honest replies:

- **"It forces you to save."** So does an automatic monthly transfer, and you can stop that without a loss.
- **"It is guaranteed."** Partly. Bonuses are usually not. And a guaranteed 4.8% is not much.
- **"It saves tax."** Only in the old tax system, and other options do so too. For newer policies with high yearly premiums (over ₹5 lakh in total), the money at the end can be taxed.
- **"Term insurance is a waste."** Then so is a helmet on every day without an accident.

## When could it make sense?

For a few people: someone who cannot get term cover, or a very careful saver who would really never save in another way and wants a fixed amount on a fixed date. Even then, compare the return with PPF and deposits first.

## I already have one. What now?

Do not cancel in anger. The first years are the most expensive, and the later years are often better than the average. You have three options:

```visual
{"type":"flow","title":"What to do with an old policy","steps":[{"title":"First, get term cover","text":"Never give up the old one before the new one is active"},{"title":"Still in the first 30 days?","text":"Return it"},{"title":"Early years","text":"Compare: stop paying, or surrender"},{"title":"Last few years","text":"Usually continue to the end"}]}
```

- **Surrender:** you get a part of your money back. After one full year, rules now give you some value, but it is less than you paid in the first years.
- **Paid-up:** you stop paying. The cover shrinks, and you receive a smaller sum at the end.
- **Continue.**

Ask the insurer for three numbers in writing: the surrender value today, the paid-up value at maturity, and the expected maturity value if you continue. Then compare what your *future* money would earn. What you paid in the past is gone in either case.

## Worked example: Mohan's two policies

Mohan, 41, has:

- **Policy A:** ₹60,000 a year, 3 of 20 years paid. Surrender value ₹72,000 of ₹1,80,000.
- **Policy B:** ₹25,000 a year, 17 of 20 years paid. ₹8,40,000 is due in three years. Surrender value today ₹6,10,000.

**Policy B:** if he continues, he pays ₹75,000 more and receives ₹8,40,000. His ₹6,10,000 and the new payments would grow by about 7.3% a year. That is good. He keeps it.

**Policy A:** his remaining 17 payments of ₹60,000 plus the ₹72,000 would bring about ₹20 lakh, a return of roughly 6% on the future money. At 7% elsewhere he would have about ₹22 lakh. The difference is not huge, but he also needs ₹1 crore of cover and has no room in the budget. He takes a term plan first and then surrenders A.

One policy stays and one goes. The numbers decided, and not the mood.

## Questions people ask

**Can I trust the maturity figure in the brochure?** Insurers must show examples at fixed assumed rates, such as 4% and 8%. These are *not* promises. Look at the lower one.

**Is a whole life policy better?** It pays whenever you die, so it costs more. Most people need cover only while others depend on them.

**Is my child plan the same thing?** Usually yes: a savings policy with a child's picture on it. Term cover for the parent and separate savings do the job better.

## Common mistakes

- **Buying in March** in a hurry to save tax.
- **Adding up money in and out** without looking at the years.
- **Cancelling before new cover starts.**
- **Holding on because "I have already paid so much".**

## Try this today

Take one savings policy and work out its return with `RATE`: years, premium and amount at the end. Write the percentage on the first page.

## Key takeaways

- Endowment policies mix small insurance with slow savings.
- The real return is often around 4% to 6% a year.
- Term cover plus separate savings usually gives you more of both.
- Always secure new cover before you give up an old policy.
- Judge an old policy by what your future money will earn.
$md$,
  'BEGINNER', 6, 5, TRUE
);

UPDATE lessons SET
  title = 'ULIPs: What They Cost and When They Make Sense',
  description = 'Understand unit-linked insurance plans, follow each charge, and compare them fairly with term cover and a fund.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 6,
  markdown_content = $md$
ULIP adverts show a rising arrow, a happy family and the word "tax-free". Critics say, "Never touch them." The truth has more colours. Newer plans are cheaper than those of twenty years ago. Still, most people can get what a ULIP offers in a simpler and more flexible way. This lesson shows you how to check for yourself.

## What is a ULIP?

A **unit-linked insurance plan** splits your premium. One part pays for life cover. The rest buys units in funds that invest in shares, bonds or both. You choose the funds, and *you* carry the market risk.

Two facts shape everything:

- **Your money is locked for five years.** You can stop paying, but you cannot take it out before then.
- **The plan is built for ten years or more.** Charges weigh most at the beginning.

## The charges, one by one

| Charge | What it is |
|---|---|
| Premium allocation | Taken before your money is invested |
| Policy administration | A monthly fee, taken by selling units |
| Fund management | Up to 1.35% a year of the fund's value |
| Mortality | The price of the life cover, rising with age |
| Discontinuance | If you stop in the first years |

Some online plans have dropped the first two. Others return certain charges later. That is why you should not trust labels like "zero cost". Look for one line in the benefit illustration: the **net yield at an assumed gross return of 8%**. If it says 6.6%, the plan eats 1.4 percentage points a year.

## What 1% a year does

```visual
{"type":"bar","title":"₹1,00,000 a year for 20 years","unit":"inr","x":["10% net","9% net","8% net"],"series":[{"name":"Value at the end","values":[6300000,5576000,4942000]}],"caption":"The same investment before costs, with different yearly costs. Market returns are never this steady."}
```

Each percentage point costs roughly ₹6 to ₹7 lakh over 20 years. It never appears on a bill. It is simply missing at the end.

## A fair comparison

Compare a ULIP not with a fund alone, but with **term insurance plus a fund**, because both options then contain life cover.

Suppose you have ₹1,00,000 a year at age 30.

**Option A: ULIP.** Cover of ₹10 lakh. Net return 8% if the market gives 10%, because of all the charges.

**Option B:** ₹12,000 for term cover of ₹1 crore, and ₹88,000 into a low-cost index fund with a net return of 9.7%.

| After 20 years | ULIP | Term + fund |
|---|---|---|
| Life cover during this time | ₹10 lakh, or the fund value | **₹1 crore, plus the fund** |
| Value before tax | ₹49.4 lakh | **₹53.4 lakh** |
| Tax at the end | Often none | About ₹4.5 lakh |
| **Value after tax** | **₹49.4 lakh** | **₹48.9 lakh** |
| Can you leave early? | Locked for 5 years, weak before 10 | At any time |

Look at the two bold lines. *After tax*, the savings are about equal. So the honest statement is not "ULIPs lose half your money". It is this: with option B you have **ten times the life cover**, full freedom to change, and you can lower the tax by selling in steps over several years.

If the ULIP is more expensive than in this example, option B wins clearly. If it is a very cheap plan, the ULIP could be slightly ahead on savings, but still not on cover.

## The tax rules

- Payouts are usually free of tax if the yearly premium is at most **10% of the cover** and the total of all your ULIP premiums is at most **₹2.5 lakh a year**.
- Above ₹2.5 lakh, gains on newer policies are taxed like gains from equity funds.
- Money paid to the family after a death is free of tax.
- The deduction for premiums exists only in the old tax system.
- Changing between funds inside a ULIP causes no tax. This is a real advantage.

Tax rules can change during a contract of twenty years. Do not buy only because of them.

## When a ULIP can fit

- You already have enough term cover, and
- you will certainly pay for 10 to 15 years, and
- the plan has low charges, which you checked in the illustration, and
- you value switching between shares and bonds without tax.

That is a small group. For everybody else, keeping the two things apart is easier to understand and to change.

## How they are often sold

Watch out for these sentences:

- **"Pay for only five years."** You can stop, but charges continue, and the plan may shrink.
- **"Guaranteed 15%."** Nobody can guarantee market returns.
- **"It is like an SIP with free insurance."** The insurance is paid for by selling your units.
- **"The bank recommends it."** The bank earns a commission.

Ask the seller to write down the charges for each year. Many will suddenly remember another appointment.

## I already have one

```visual
{"type":"flow","title":"A decision for ULIP owners","steps":[{"title":"In the first 30 days","text":"You can return it"},{"title":"Before year 5","text":"Money stays locked. Compare continuing with stopping."},{"title":"After year 5","text":"Compare the present charges with a low-cost fund"},{"title":"Always first","text":"Have separate term cover"}]}
```

If you stop before five years, the money moves to a special fund that earns at least a small minimum rate and is paid out after year five. After year five, you can leave without a discontinuance charge. Old plans often have low charges in later years, so continuing can be reasonable. Look at the remaining costs and not at the past.

## Worked example: Vidya's letter

Vidya, 37, pays ₹50,000 a year for a ULIP that she bought at the bank six years ago. She asks the insurer for the fund value and the present charges.

- Fund value: ₹3,62,000
- Paid so far: ₹3,00,000
- Charges now: 1.35% for the fund, ₹1,200 a year for administration, and ₹1,900 for cover of ₹5 lakh

Together that is about ₹7,990, or **2.2%** of the fund per year. A low-cost index fund would take about ₹900.

She has two children and just ₹5 lakh of cover. She buys term cover of ₹1 crore for ₹15,500. Then she stops the ULIP, moves the ₹3,62,000 in steps into a simple fund, and invests the remaining ₹34,500 a year there too. Her family's protection is now twenty times as large, for the same yearly amount.

## Questions people ask

**Are ULIPs safe?** The insurer is supervised, but the funds can fall like any other. There is no guarantee on the value.

**Is the NAV of a ULIP the same as that of a mutual fund?** The idea is the same. But some ULIP charges are taken by *selling units*, so the NAV looks better than your own result. Look at your total value.

**What about pension or child ULIPs?** The name changes, and the parts remain. Check the charges and the cover.

## Common mistakes

- **Comparing the NAV growth** with a mutual fund's.
- **Leaving after two or three years**, when costs were highest.
- **Believing the cover is enough.**
- **Buying for the tax benefit in March.**

## Try this today

If you own a ULIP, ask the insurer for two numbers: total charges in the last 12 months, and life cover today. Divide the charges by the fund value.

## Key takeaways

- A ULIP is a little insurance plus a fund, with a five-year lock.
- Look at the net yield, because it includes the charges.
- Compare it with term cover plus a low-cost fund, after tax.
- For most people, separate products give far more cover and freedom.
- If you already own one, decide by its future costs.
$md$
WHERE slug = 'why-ulips-are-bad-deal-what-to-buy-instead';

UPDATE lessons SET
  title = 'Super Top-Up, Critical Illness Cover and Riders',
  description = 'Stretch your protection at low cost, and learn which add-ons solve a real problem and which only raise the premium.',
  difficulty = 'INTERMEDIATE',
  estimated_reading_time = 6,
  display_order = 7,
  markdown_content = $md$
A cancer treatment can cost ₹20 lakh over two years. A health policy of ₹20 lakh may cost more than you can pay each year. And even if the hospital is paid, who pays the rent while you cannot work?

These are two different problems, and they need two different tools: **more hospital cover** and **money for you**.

## Super top-up: large cover, small price

A super top-up pays only after your bills in a year pass a certain amount, called the **deductible**. Most people never reach it, so the insurer can offer it cheaply.

Example: a base policy of ₹5 lakh, plus a super top-up of ₹20 lakh with a deductible of ₹5 lakh. Together you have ₹25 lakh.

```visual
{"type":"bar","title":"Two ways to have ₹25 lakh of cover","unit":"inr","x":["One large policy","Base + super top-up"],"series":[{"name":"Premium a year","values":[24000,15500]}],"caption":"One policy of ₹25 lakh, or ₹5 lakh base plus a ₹20 lakh super top-up. Example premiums for a young family. Yours will be different."}
```

### Top-up or *super* top-up?

One word makes a large difference.

- A **top-up** looks at each hospital stay on its own.
- A **super top-up** adds up all bills in the year.

Suppose there are two stays, of ₹4 lakh and ₹3 lakh, and the deductible is ₹5 lakh.

| | Top-up | Super top-up |
|---|---|---|
| Stay 1: ₹4 lakh | below ₹5 lakh, pays 0 | total so far ₹4 lakh, pays 0 |
| Stay 2: ₹3 lakh | below ₹5 lakh, pays 0 | total ₹7 lakh, pays **₹2 lakh** |

With the plain top-up you would pay ₹2 lakh yourself. Choose the **super** version.

Tips:
- Choose a deductible equal to your base cover, or to your office cover.
- The deductible can be paid by *any* policy or by you.
- Buy it from the same insurer if you want simpler claims. It is not a must.
- It has waiting periods and room rules of its own. Read them.

## Critical illness cover: money for life, not for the hospital

Normal health insurance pays **bills**. A critical illness policy pays a **fixed sum** when one of the listed illnesses is diagnosed, whatever the hospital costs. You may use it for anything: rent, a second opinion, travel, or a year without salary.

| | Health insurance | Critical illness |
|---|---|---|
| Pays | Hospital bills | One fixed sum |
| When | For each covered stay | On diagnosis, normally once |
| Used for | Treatment | Anything |

Look closely at three points:

1. **The list and the definitions.** "Cancer" may exclude early stages. "Heart attack" needs certain test results.
2. **The survival period.** You must often live 14 to 30 days after the diagnosis.
3. **The waiting period**, often 90 days from the start.

Who benefits most? People whose income stops when they stop, such as the self-employed, single earners and those with an illness in the family. A useful amount is one to two years of expenses, not a random ₹1 crore.

## Riders: small extras on a life policy

| Rider | What it does | Worth it? |
|---|---|---|
| **Waiver of premium** | Your premiums are paid if you become disabled or seriously ill | Often yes, it is cheap |
| **Accidental disability** | Pays if an accident leaves you disabled | Often yes, or a separate policy |
| **Accidental death** | An extra sum if death is caused by an accident | Rarely. Your family needs the same money whatever the cause |
| **Critical illness** | Pays a sum on diagnosis | Compare it with a separate policy |
| **Return of premium** | Gives premiums back if you survive | Usually too expensive |

The test for each rider: *which problem does this solve, and is it already solved?* If your term cover is large enough, accidental death cover solves nothing new. But disability can be financially harder than death: the income is gone and the costs rise.

## Fixed daily cash and single-disease plans

- **Hospital cash** pays, for example, ₹2,000 for each day in hospital. It is nice for small costs, but your emergency fund does the same.
- **Single-disease plans** (dengue, cancer) are cheap because they are narrow. Good general cover should come first. A cancer plan can help someone who cannot get other insurance.

## Put the layers in order

```visual
{"type":"flow","title":"Build from the bottom","steps":[{"title":"Base health policy","text":"₹5 to 10 lakh, few limits"},{"title":"Super top-up","text":"₹20 lakh or more"},{"title":"Term life cover","text":"If others depend on you"},{"title":"Disability cover","text":"Protects your ability to earn"},{"title":"Critical illness","text":"One to two years of expenses"}]}
```

Never start at the top. A critical illness policy without a base policy leaves most hospital stays uncovered.

## Worked example: Prakash's year

Prakash, 43, runs a small print shop and earns ₹60,000 a month. The family spends ₹45,000. He pays each year:

- base family policy ₹5 lakh: ₹16,000
- super top-up ₹20 lakh after ₹5 lakh: ₹4,200
- critical illness ₹10 lakh: ₹6,500

Total: **₹26,700**, about 3.7% of his income.

In March he is diagnosed with cancer. The hospital bills over the year are ₹11.8 lakh.

- Base policy pays ₹5 lakh.
- Super top-up pays ₹6.3 lakh.
- He pays ₹50,000 for items that are not covered.
- The critical illness policy pays **₹10 lakh**.

He closes the shop for eight months. That costs the family ₹3.6 lakh of living expenses. He hires a helper, travels for a second opinion and still has about ₹4 lakh left when he starts again.

Without the last policy, the treatment would have been paid but the shop would have been lost.

## Questions people ask

**Does critical illness money reduce my hospital claim?** No. It is separate, and you can receive both.

**Rider or separate policy?** A rider is cheaper and simple, but it ends with the main policy. A separate one can be kept and changed freely.

**My employer gives ₹5 lakh. Can I buy just a super top-up?** Yes, with a deductible of ₹5 lakh. But if you lose the job, you must pay the first ₹5 lakh yourself. A small base policy of your own closes this gap.

**Are payouts taxed?** Health claims are not. For critical illness riders and policies, treatment is usually tax-free as well. Ask if the amount is large.

## Common mistakes

- **Buying a top-up and thinking it is a super top-up.**
- **Choosing by the number of illnesses.** 60 illnesses sound better than 20, but a few cause most claims.
- **Collecting riders** until the policy costs twice as much.
- **A deductible that nothing covers.**

## Try this today

Write down your total hospital cover, including the office. Then ask for the price of a super top-up of ₹20 lakh above it. Many people are surprised at how little it costs.

## Key takeaways

- A super top-up adds large cover for a small premium.
- Take the *super* version, because it adds up all bills in a year.
- Critical illness cover pays you and not the hospital.
- Disability and premium waiver riders often help, accidental death rarely.
- Build the layers from the base upwards.
$md$
WHERE slug = 'critical-illness-super-topup-and-riders';

UPDATE lessons SET
  title = 'Motor and Home Insurance: Protection Most People Skip',
  description = 'What the law demands for your vehicle, which extras are worth it, and how little it costs to protect your home.',
  difficulty = 'BEGINNER',
  estimated_reading_time = 6,
  display_order = 8,
  markdown_content = $md$
A scooter costs ₹90,000. That is not the big risk. The big risk is the person you might hit. A court can award ₹40 lakh or more to an injured person or a family. That is why the law does not care whether *your* scooter is insured, but insists that *they* are.

## The parts of a motor policy

Since 15 December 2026, insurers must show the parts of a new policy for private cars and two-wheelers clearly and separately, each with its own price:

| Part | What it covers | Compulsory? |
|---|---|---|
| **Third-party liability** | Injury, death or damage you cause to others | **Yes**, by law |
| **Personal accident** for the owner-driver | You, if you are killed or badly injured | Generally yes, unless you already have suitable cover |
| **Passenger liability** | Claims by certain passengers. Your own parents, partner and children are not included | No |
| **Own damage** | Damage to or theft of your vehicle | No, but lenders ask for it |

A **comprehensive** policy combines third-party and own damage.

Driving without third-party insurance is an offence. Much worse: after an accident you would have to pay the damages yourself, perhaps for the rest of your life.

Because passenger cover leaves out your own family, make sure they have personal accident or health cover of their own.

## IDV: what your car is worth to the insurer

The **insured declared value** (IDV) is the most the insurer pays if the vehicle is stolen or destroyed. It falls as the car gets older.

Some sellers offer a low IDV to make the premium look small. Suppose your car is worth ₹5,00,000. With an IDV of ₹4,00,000, you save perhaps ₹1,500 a year. If the car is stolen, you lose ₹1,00,000. Choose a realistic value.

## Extras that can be worth it

- **Zero depreciation** ("bumper to bumper"): the insurer pays for new parts without deducting for age. Useful for cars up to about five years old.
- **Engine protection:** useful where roads flood. Never start a car that has stood in water. That can cost you the engine and the claim.
- **Return to invoice:** pays the original price in case of theft or total loss. Useful in the first two or three years.
- **Roadside help:** cheap and practical.

You can usually skip cover for keys, tyres and "daily allowance".

## The no-claim bonus

For each year without a claim, the price for the *own damage* part falls: 20% after one year, up to 50% after five. This bonus belongs to **you** and not to the car. When you change your vehicle, take it with you.

So think before a small claim. If a dent costs ₹4,000 and you would lose a bonus worth ₹3,500 next year and more in later years, pay for it yourself.

```visual
{"type":"line","title":"How the no-claim bonus grows","unit":"percent","x":["0","1","2","3","4","5"],"xLabel":"Years without a claim","series":[{"name":"Discount on own damage","values":[0,20,25,35,45,50]}]}
```

## Your home: the forgotten insurance

People insure a car of ₹6 lakh and leave a home of ₹60 lakh unprotected. Yet home insurance is cheap. Covering a structure for ₹30 lakh often costs only a few thousand rupees a year.

There are two parts:

1. **Structure:** walls, roof, fixed fittings. Choose the cost of *rebuilding* and not the market price. Land does not burn. A flat of 1,000 square feet at ₹2,500 per square foot needs ₹25 lakh, even if it would sell for ₹90 lakh.
2. **Contents:** furniture, electronics, clothes. Jewellery often needs a separate line.

A basic policy covers fire, storm, flood, earthquake and riots, among others. Theft is usually an extra. Normal wear, old leaks and war are not covered.

**Tenants** can insure just their contents. **Flat owners** should ask whether the society has insured the building.

## Which cover do you need?

```visual
{"type":"flow","title":"Protect the largest loss first","steps":[{"title":"Third-party cover","text":"Always, for every vehicle"},{"title":"Personal accident","text":"For everyone who rides or drives"},{"title":"Home structure","text":"If you own it"},{"title":"Own damage","text":"If you could not easily replace the vehicle"},{"title":"Contents","text":"If replacing everything would hurt"}]}
```

For an old scooter worth ₹15,000, third-party cover may be enough. For a new car on a loan, comprehensive cover makes sense.

## Worked example: Leela's renewal

Leela's car is four years old and worth ₹4,60,000. Her insurer sends a renewal for ₹17,800. She looks at it line by line:

- the IDV is only ₹3,90,000. She asks for ₹4,50,000: **+ ₹900**
- "tyre and key protection": removed, **− ₹1,450**
- "passenger cover for unnamed persons": she already has accident cover for her family: **− ₹600**
- her no-claim bonus of 35% was missing: **− ₹2,700**
- zero depreciation: she keeps it for one more year

The new price is **₹13,950**, for better cover. The call takes twelve minutes.

With the ₹3,850 she saves, she buys home insurance: ₹25 lakh for the structure and ₹4 lakh for contents.

## At renewal: a short list

1. Compare three offers with the **same IDV and the same extras**.
2. Check that your no-claim bonus is included.
3. Renew **before** the last day. If the policy lapses, the car must be inspected. After 90 days the bonus is lost.
4. Check the registration number and your name.
5. Keep the policy on your phone.

## Questions people ask

**I sold my car. Is there anything to do?** Yes. The registration and the insurance must be transferred. Until then, you may be drawn into a claim. Keep your no-claim bonus certificate.

**Is my car covered if a friend drives?** Usually, if your friend has a valid licence. Not if they had been drinking.

**Is water damage in a flood covered?** With own damage cover, normally yes for the car's body. The engine often needs the extra cover.

**Is home insurance required for a home loan?** The bank may ask for it. You may choose the insurer yourself.

## Common mistakes

- **Only third-party cover on a new car**, chosen by accident because it was cheap.
- **A low IDV** to save a few hundred rupees.
- **Making a claim for every scratch.**
- **Insuring a flat for its market price** and paying too much.

## Try this today

Look at the last day of every motor policy in your home, including the old scooter that is used only for the market. Put a reminder two weeks earlier.

## Key takeaways

- Third-party cover protects you from claims that could ruin you, and the law requires it.
- New policies show each part and its price separately. Choose on purpose.
- Pick a realistic IDV and only a few extras.
- The no-claim bonus is yours. Do not waste it on small claims.
- Home insurance costs little. Insure the rebuilding cost.
$md$
WHERE slug = 'motor-home-insurance-protection-indians-skip';

UPDATE lessons SET
  title = 'Protecting Your Income: Accident and Disability Cover',
  description = 'The risk that sits between good health and death, how to size cover for it, and what motor and accident policies really pay.',
  difficulty = 'ADVANCED',
  estimated_reading_time = 6,
  display_order = 9,
  markdown_content = $md$
Ask a group of people what their most valuable asset is. They will say the house, the car or the gold. For someone of 30 who earns ₹50,000 a month, it is none of these. It is the ability to work. Until age 60, that person will earn **₹1.8 crore**, even without a single pay rise.

We insure phones. We rarely insure this.

## The gap between two policies

- **Health insurance** pays the hospital.
- **Life insurance** pays the family after a death.
- **Who pays you if you live but cannot work?**

A fall from a scooter that injures the spine can cost a person their job, need care at home for years, and bring no life insurance money at all. Financially, a lasting disability can be harder on a family than a death: the income is gone *and* the costs rise.

## What a personal accident policy pays

| Event | Typical payment |
|---|---|
| Death by accident | 100% of the cover |
| Permanent total disability | 100%, in some plans 125% or more |
| Loss of one hand, foot or eye | Often 50% |
| Loss of a finger | A small share, from a table |
| Temporary total disability | A weekly amount for a limited time |

It is cheap, because it covers only **accidents**. Cover of ₹25 lakh often costs a few thousand rupees a year, depending on your job. Someone who works at a desk pays less than an electrician.

It does **not** cover illness, drinking and driving, dangerous sports or injuries you cause on purpose.

## What about illness?

Strokes, back problems, cancer and mental illness also end working lives, and more often than accidents do. Pure "income protection" that pays a monthly amount for any reason is still rare in India. So people combine several tools:

```visual
{"type":"flow","title":"Three nets under your income","steps":[{"title":"Emergency fund","text":"The first 3 to 12 months"},{"title":"Accident and disability cover","text":"A large sum after a serious accident"},{"title":"Critical illness cover","text":"A sum after a listed illness"}]}
```

On your term plan, look for the **waiver of premium** rider for disability. If you cannot work, your life cover continues for free.

## How much cover?

Think of the income that would be missing.

> **Cover = yearly expenses × years until independence − savings**

For most people, that is a large number. A practical minimum is **about ten times your yearly income** for accident and disability cover. It is affordable because the premium is low.

Remember the extra costs: a wheelchair, changes to the bathroom, a carer. ₹15,000 a month for care is ₹1,80,000 a year.

## Look closely at the definition

Two policies can use the same word and mean different things.

- **"Unable to do any work"**: you receive money only if you can do *no* job at all.
- **"Unable to do your own work"**: a surgeon who loses the use of a hand is paid, even if they could still teach.

The second is much better, and rarer.

Also check: how long must the disability last (often 12 months)? Which doctor decides? Are partial disabilities paid from a table? How soon must you inform the insurer?

## What motor insurance adds

Every owner who drives normally needs **personal accident cover** with the motor policy, usually ₹15 lakh. It applies while you drive or ride your own vehicle. It does not help if you fall down the stairs or cross the road on foot.

If you already have a personal accident policy of at least that amount, you may not need to buy it again with the vehicle. Show the insurer the proof. One general policy that works 24 hours a day is usually the better choice.

If someone *else* caused the accident, you or your family can claim from **their** third-party insurance through a motor accident tribunal. This applies to passengers and pedestrians too. In a hit-and-run case, a government fund pays a fixed sum. Few people know this. Keep the police report and all medical papers.

## Worked example: Irfan and Sunil

Both are 35, work as site supervisors and earn ₹45,000. Both have term cover of ₹1 crore and health cover of ₹5 lakh. Sunil also pays **₹4,800 a year** for ₹50 lakh of accident and disability cover, and has a premium waiver on his term plan.

Both fall from a scaffold in separate accidents. Neither will walk again.

| | Irfan | Sunil |
|---|---|---|
| Hospital | Paid by health insurance | Paid by health insurance |
| Term cover pays | Nothing, he is alive | Nothing, he is alive |
| Term premium in future | He must keep paying | Waived |
| Disability payment | ₹0 | ₹50,00,000 |
| Law on injured workers | Compensation is possible | Compensation is possible |

Sunil's family puts the ₹50 lakh into safe deposits and government schemes. At 7%, it brings about **₹29,000 a month** before tax without touching the main sum. He spends ₹3 lakh on changes to the home and training in design software. Two years later he works again from his desk.

Irfan's family sells the flat.

```visual
{"type":"bar","title":"Monthly money after the accident","unit":"inr","x":["Family expenses","Irfan","Sunil"],"series":[{"name":"Each month","values":[32000,0,29000]}],"caption":"Before any compensation from the employer, savings or a partner's income."}
```

The difference was ₹400 a month.

## If it happens

1. Inform every insurer in writing, within the time in the policy.
2. Collect the police report, the hospital papers and photos.
3. Ask the doctor for a clear statement on lasting disability.
4. Apply for the **Unique Disability ID** card (UDID). It opens the way to pensions, travel discounts and tax relief.
5. Ask the employer about compensation, group insurance, ESI and the EPF disability pension.
6. Do not sign a "full and final" settlement before you know the lasting effects.

## People without an employer

Drivers, delivery workers, farmers and shop owners have the greatest risk and often the least protection. Begin with the government's accident scheme through your bank: ₹2 lakh for ₹20 a year. Then add a private policy. Registering on the **e-Shram** portal can give access to further schemes.

## Questions people ask

**Is this the same as the accident rider on my life policy?** A rider can do part of the job. Check whether it pays for *disability* or only for death.

**Does it pay if I also have health insurance?** Yes. It pays a fixed sum and not a bill, so you can receive both.

**I work at a desk. Do I need it?** You travel, climb stairs and cook. Most accidents do not happen at work. For you the premium is especially low.

## Common mistakes

- **Buying cover only for death.**
- **Stating the wrong job** to get a lower premium.
- **Believing the vehicle's cover works everywhere.**
- **Forgetting the partner**, whose work at home would also have to be replaced.

## Try this today

Search your policies for the word "disability". Write down the amount and the definition. If you find nothing, you have found your gap.

## Key takeaways

- Your ability to earn is probably your most valuable asset.
- Health and life insurance both leave a gap if you survive but cannot work.
- Accident and disability cover is cheap. Aim for about ten times your yearly income.
- Read the definition of disability before you look at the price.
- Combine it with an emergency fund and critical illness cover, because illness is a separate risk.
$md$
WHERE slug = 'motor-home-and-disability-insurance';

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
    s := 'life-insurance-how-much-cover-you-need';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who usually needs life insurance the most?',
        'Life cover replaces income that other people depend on.',
        2, ARRAY['A child of five', 'A parent whose family lives on their income', 'A single person without debts or dependants', 'A retired person with large savings']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'A family needs ₹3,00,000 a year for 15 years, has a loan of ₹10,00,000 and savings of ₹5,00,000. How much cover fits?',
        '₹45,00,000 + ₹10,00,000 − ₹5,00,000 = ₹50,00,000.',
        1, ARRAY['₹50,00,000', '₹45,00,000', '₹60,00,000', '₹15,00,000']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'What happens with a plain term plan if you survive the term?',
        'You paid for protection, as with car insurance. That is why it costs so little.',
        4, ARRAY['You receive double the premium', 'You receive the full cover', 'You must repay the insurer', 'The cover ends and nothing is paid back']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why should you not rely on cover from your employer alone?',
        'Group cover is useful, but it is tied to the job. Your family''s needs are not.',
        3, ARRAY['It is against the law', 'It pays only for accidents at work', 'It usually ends when you leave the job', 'It is always larger than you need']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'What can happen if you hide that you smoke?',
        'Honest answers protect the claim. Hiding an important fact puts your family at risk.',
        2, ARRAY['The premium is refunded twice', 'The claim can be refused', 'The cover increases', 'Nothing, because insurers do not ask']);

    s := 'health-insurance-choose-right-plan-india';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'The room limit is ₹4,000 a day, but you take a room for ₹8,000. How are linked charges often paid?',
        '₹4,000 ÷ ₹8,000 = 50%. Doctors'' and theatre charges may be cut by the same share.',
        4, ARRAY['In full', 'Not at all', 'At double', 'At half, in proportion to the limit']);
    PERFORM pg_temp.set_question(s, 2, 'BEGINNER',
        'What is a co-payment of 20%?',
        'On a bill of ₹3,00,000 you would pay ₹60,000.',
        3, ARRAY['The premium falls by 20% every year', 'The insurer pays 20%', 'You pay 20% of each approved bill yourself', 'A discount for families']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why is it wise to buy health insurance while you are healthy?',
        'Existing illnesses can have a wait of up to three years. Starting early lets that time run.',
        2, ARRAY['Healthy people get free cover', 'The waiting periods can pass before you need treatment', 'Claims are paid twice', 'Hospitals prefer healthy patients']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'Why should parents aged 65 usually have a separate policy?',
        'The premium depends on the oldest member, and all members share the amount.',
        1, ARRAY['In a floater they raise the premium and can use up the shared cover', 'They are not allowed to be insured', 'Their bills are always small', 'Floaters do not cover adults']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You want to change insurers without starting the waiting periods again. What helps?',
        'If you port in time, the waiting time you completed is counted.',
        4, ARRAY['Cancelling and buying again a year later', 'Asking for a refund of old claims', 'Moving to another city', 'Portability at renewal']);

    s := 'employer-cover-and-family-floaters';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What is the main weakness of health cover from an employer?',
        'It can be excellent while you work there, but it is not yours to keep.',
        2, ARRAY['It never covers illness', 'It normally ends when you leave the job', 'It is always very expensive for you', 'It cannot be used in hospitals']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Office cover is ₹3 lakh, with a super top-up of ₹15 lakh that begins after ₹3 lakh. The bill is ₹9 lakh. What does the top-up pay?',
        'The office policy pays the first ₹3 lakh, and the super top-up the remaining ₹6 lakh.',
        1, ARRAY['₹6 lakh', '₹3 lakh', '₹9 lakh', 'Nothing']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why should you have your own policy well before retirement?',
        'A policy bought at 60 starts its waiting periods at 60.',
        4, ARRAY['Because insurers do not sell policies to workers', 'Because office cover becomes illegal', 'Because premiums fall with age', 'So that waiting periods are over when the office cover ends']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'How does a family floater of ₹10 lakh work?',
        'One amount is shared. This is cheaper than separate policies for young families.',
        3, ARRAY['Each member has ₹10 lakh of their own', 'Only the oldest member is covered', 'The family shares one amount, and any member can use it', 'It pays only for children']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Your office cover includes your father''s existing diabetes. What is a good way to use it?',
        'Group policies often cover existing illnesses from day one. A new policy may have a wait of up to three years.',
        2, ARRAY['Never use it', 'Claim his treatment there first', 'Cancel it and buy only a new policy', 'Hide the illness from everyone']);

    s := 'how-insurance-claims-work';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'What does a cashless claim mean?',
        'You still pay for items that are not covered, but the main bill goes to the insurer.',
        4, ARRAY['The treatment is free for everyone', 'You pay in cash and get a discount', 'The hospital lends you money', 'The insurer pays the hospital directly']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'The insurer pays ₹80,000 of a ₹1,00,000 bill and gives no details. What should you do first?',
        'Some deductions may be correct and others not. You need the list to know.',
        3, ARRAY['Accept it, because insurers are always right', 'Go to court the same day', 'Ask for a written list of deductions with reasons', 'Cancel the policy']);
    PERFORM pg_temp.set_question(s, 3, 'BEGINNER',
        'You have a car accident with serious damage. What comes before the repair?',
        'The insurer must be able to see the damage. Repairs before that can put the claim at risk.',
        2, ARRAY['Selling the car', 'Informing the insurer and waiting for the survey', 'Paying the garage in full', 'Washing the car']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'The insurer rejects your complaint. Where can you go next for free?',
        'The ombudsman handles disputes up to ₹50 lakh without a fee or a lawyer.',
        1, ARRAY['The Insurance Ombudsman', 'The post office', 'The credit bureau', 'The hospital''s pharmacy']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Which step best prevents a refused claim?',
        'Hidden illnesses or smoking are a common reason for refusal.',
        4, ARRAY['Choosing the highest premium', 'Buying five policies', 'Keeping the claim a secret', 'Honest answers on the form when you buy']);

    s := 'term-or-endowment-insurance';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which policy gives the largest life cover for ₹12,000 a year?',
        'A term plan has no savings part, so the whole premium pays for protection.',
        2, ARRAY['Endowment', 'Term insurance', 'Money-back', 'A child plan']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'You pay ₹50,000 a year for 20 years and receive ₹16 lakh. Why is this not a 60% return?',
        'Always turn the result into a yearly rate. Here it is about 4.3%.',
        1, ARRAY['The money was tied up for many years, so the yearly return is only about 4% to 5%', 'Because insurance is illegal', 'Because ₹16 lakh is less than ₹10 lakh', 'Because bonuses are paid twice']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What should come first if you want to give up an old savings policy?',
        'If you cancel first and then fall ill, you may not get new cover.',
        4, ARRAY['A new endowment policy', 'A holiday', 'Closing your bank account', 'Active term cover, if others depend on you']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A policy matures in two years, and most premiums are paid. What is usually best?',
        'The last years often bring a good return on what you still have to pay.',
        3, ARRAY['Always surrender at once', 'Stop answering the insurer', 'Compare the numbers, and often continue to the end', 'Buy the same policy again']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'An insurance brochure shows results at 4% and 8%. What are these?',
        'They only show what could happen at certain rates. Do not plan with the higher one.',
        2, ARRAY['Guaranteed returns', 'Assumed examples and not promises', 'Tax rates', 'The agent''s commission']);

    s := 'why-ulips-are-bad-deal-what-to-buy-instead';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Who carries the market risk in a ULIP?',
        'The funds can rise or fall. The insurer does not guarantee their value.',
        4, ARRAY['The bank', 'The government', 'The insurance regulator', 'The person who owns the policy']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'For how long is money in a ULIP locked?',
        'You can stop paying earlier, but the money is released only after year five.',
        3, ARRAY['One month', 'One year', 'Five years', 'It is never locked']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'An illustration shows a gross return of 8% and a net yield of 6.3%. What do the charges cost each year?',
        '8% − 6.3% = 1.7 percentage points. This includes the main charges.',
        2, ARRAY['6.3 percentage points', '1.7 percentage points', '14.3 percentage points', 'Nothing']);
    PERFORM pg_temp.set_question(s, 4, 'ADVANCED',
        'Why is "term cover plus a fund" the fair comparison for a ULIP?',
        'A fund alone has no insurance. Only equal parts can be compared.',
        1, ARRAY['Because both sides then contain life cover and an investment', 'Because funds are guaranteed', 'Because term plans pay a return', 'Because ULIPs have no charges']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You own a ULIP that is seven years old. What should decide whether you keep it?',
        'Past charges are gone either way. Only future costs and benefits matter.',
        4, ARRAY['What you paid in the first year', 'The colour of the brochure', 'The agent''s opinion alone', 'Its charges from now on compared with other options']);

    s := 'critical-illness-super-topup-and-riders';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'You have two stays of ₹3 lakh each in one year. The deductible is ₹4 lakh. What does a super top-up pay?',
        'It adds up the year: ₹6 lakh − ₹4 lakh = ₹2 lakh. A plain top-up would pay nothing.',
        2, ARRAY['Nothing', '₹2 lakh', '₹6 lakh', '₹4 lakh']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'What does a critical illness policy pay?',
        'You can use the money freely, for example to replace lost income.',
        1, ARRAY['A fixed sum when a listed illness is diagnosed', 'Only the hospital''s room charges', 'Every doctor''s visit', 'The premium of your car insurance']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Why is an accidental death rider often unnecessary?',
        'If the term cover is large enough, extra money for one cause solves no new problem.',
        4, ARRAY['Accidents are never covered', 'It is illegal with term insurance', 'It lowers the main cover', 'The family needs the same amount, whatever the cause of death']);
    PERFORM pg_temp.set_question(s, 4, 'BEGINNER',
        'Which layer should come first?',
        'It covers most hospital stays. The others only make sense on top of it.',
        3, ARRAY['A dengue plan', 'A hospital cash plan', 'A base health policy', 'A return of premium rider']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'Who gains most from critical illness cover?',
        'Their income stops when they cannot work. Someone without hospital cover should get that first.',
        2, ARRAY['A child with two earning parents', 'A self-employed person who is the only earner', 'A retired person with a pension and savings', 'Someone who has no hospital cover at all']);

    s := 'motor-home-insurance-protection-indians-skip';
    PERFORM pg_temp.set_question(s, 1, 'BEGINNER',
        'Which motor cover is required by law for every vehicle on the road?',
        'It pays for harm you cause to others. Such claims can be far larger than the value of your vehicle.',
        4, ARRAY['Zero depreciation', 'Own damage', 'Roadside help', 'Third-party liability']);
    PERFORM pg_temp.set_question(s, 2, 'INTERMEDIATE',
        'Your car is worth ₹5,00,000, but the IDV is ₹3,80,000. The car is stolen. What is the most you receive?',
        'The IDV is the upper limit for theft or total loss. A low IDV saves little and can cost a lot.',
        3, ARRAY['₹5,00,000', '₹8,80,000', 'About ₹3,80,000', 'Nothing']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'Whom does the no-claim bonus belong to?',
        'When you change vehicles, ask for the certificate so that you do not lose the discount.',
        2, ARRAY['The car', 'The policyholder, who can take it to a new car', 'The garage', 'The previous owner']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A flat could be sold for ₹80 lakh, and rebuilding it would cost ₹24 lakh. How much should the structure be insured for?',
        'The market price includes land and location. Insurance needs to pay only for rebuilding.',
        1, ARRAY['About ₹24 lakh', '₹80 lakh', '₹1.04 crore', '₹8 lakh']);
    PERFORM pg_temp.set_question(s, 5, 'BEGINNER',
        'Your car stood in flood water overnight. What should you not do?',
        'Starting it can destroy the engine, and the insurer may refuse to pay for that damage.',
        4, ARRAY['Call the insurer', 'Take photos', 'Have it towed', 'Start the engine']);

    s := 'motor-home-and-disability-insurance';
    PERFORM pg_temp.set_question(s, 1, 'INTERMEDIATE',
        'Which situation is not covered by health or term insurance?',
        'Health cover pays bills and term cover pays after a death. Lost income during life needs other protection.',
        2, ARRAY['You need a covered operation', 'You survive an accident but can no longer work', 'You die during the term', 'You stay in hospital for five days']);
    PERFORM pg_temp.set_question(s, 2, 'ADVANCED',
        'Which definition of disability is better for a dentist?',
        'A dentist with an injured hand could still do some job. "Own work" would pay, and "any work" might not.',
        1, ARRAY['Unable to do your own work', 'Unable to do any work at all', 'Unable to sign papers', 'Unable to drive']);
    PERFORM pg_temp.set_question(s, 3, 'INTERMEDIATE',
        'What does a personal accident policy normally not cover?',
        'A stroke is an illness. Critical illness cover is meant for that.',
        4, ARRAY['Losing a hand in an accident', 'Death in a road accident', 'Total disability after a fall', 'A disability caused by a stroke']);
    PERFORM pg_temp.set_question(s, 4, 'INTERMEDIATE',
        'A person of 40 earns ₹6,00,000 a year. Which accident and disability cover fits the practical minimum?',
        'Ten times ₹6,00,000 is ₹60,00,000.',
        3, ARRAY['₹2 lakh', '₹6 lakh', 'About ₹60 lakh', '₹15 lakh']);
    PERFORM pg_temp.set_question(s, 5, 'INTERMEDIATE',
        'You are hit by a car while walking. Whose insurance can you claim from?',
        'Third-party liability exists exactly for injuries to other people.',
        2, ARRAY['Only your own life insurance', 'The third-party cover of the car that hit you', 'Nobody''s, because you were walking', 'The car''s own damage cover']);
END;
$quiz$;

DROP FUNCTION pg_temp.set_question(TEXT, INTEGER, TEXT, TEXT, TEXT, INTEGER, TEXT[]);
