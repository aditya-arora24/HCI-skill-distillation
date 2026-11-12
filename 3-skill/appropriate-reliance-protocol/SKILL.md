---
name: appropriate-reliance-protocol
description: Helps plan how to measure appropriate reliance on AI advice in a user study, using RAIR and RSR from Schemmer et al. (IUI 2023). Use when someone is designing a study where people make decisions on items that have correct answers, get AI advice, and the goal is to see whether they follow the AI when it is right and reject it when it is wrong. Also use to check whether an existing study plan can actually calculate these measures.
metadata:
  version: "0.3"
  status: draft based on Aditya's notes and evidence record, with review edits
  source: Schemmer et al. 2023, IUI, doi 10.1145/3581641.3584066
  source-version: arXiv v3 (2023-04-13); page numbers are its printed pages 1-21
  evidence-record: v4
---

# Appropriate reliance: measurement protocol

The goal in these studies is not maximum trust or maximum reliance on AI. It is appropriate reliance: following the AI when it is right and rejecting it when it is wrong. This skill helps set up a study that can actually measure that.

It covers the trial order, what to record on every trial, how to calculate RAIR and RSR, how to pick items so those numbers can be calculated, and what the researcher still has to decide. It does not pick sample sizes or statistical tests.

## Labels

These are the same labels as the evidence record (`references/evidence.md`). Keep them in the output, so the researcher can see what comes from the paper and what doesn't.

- **Reported (p. N)**: the paper says it, on printed page N of arXiv v3. These are not the ACM pages 410–422.
- **Inferred**: follows from the paper, but the paper doesn't say it directly.
- **Not reported**: the paper doesn't give this.
- **General practice**: normal research-method advice, not from this paper.
- **Added**: an addition in this skill that goes beyond the paper.

## Key ideas from the paper

- Reliance is behaviour, meaning what the person actually decides. Trust is an attitude. They are related but not the same. Reported (p. 5)
- When the person's first answer and the AI disagree, there are four outcomes: Reported (p. 6–7)
  - first answer wrong, AI right, switches to the AI: correct AI reliance (CAIR)
  - first answer wrong, AI right, keeps their own answer: under-reliance
  - first answer right, AI wrong, keeps their own answer: correct self-reliance (CSR)
  - first answer right, AI wrong, switches to the AI: over-reliance
- **RAIR = CAIR / CA.** Of the trials where the person was wrong and the AI was right, how often they switched. Reported (p. 7)
- **RSR = CSR / IA.** Of the trials where the person was right and the AI was wrong, how often they kept their answer. Reported (p. 7)
- **AoR = (RSR; RAIR).** It has two numbers because one score would hide the difference between correctly following the AI and correctly rejecting it. Reported (p. 7)
- **Appropriate reliance (AR) is a performance claim.** Team accuracy has to beat both human-only and AI-only accuracy, so a better RAIR on its own is not enough. Reported (p. 8, 15)

## When to use it and when not to

Use it when:

1. every item has a correct (reference) answer. Reported (p. 6–7)
2. answers are choices from a fixed set (classification). Reported (p. 6, 17)
3. people can answer on their own before seeing the AI. Reported (p. 6, 12)
4. the AI is sometimes wrong, and some of its errors are the kind a person could spot (systematic, not random). Reported (p. 5)
5. if there are more than two answer options, a rule is set for final answers that match neither the first answer nor the AI (see step 4). The measures still work; only that case needs a decision. Reported (p. 6) + Added

Stop and tell the researcher if:

- **there are no reference answers.** RAIR and RSR can't be calculated. Inferred
- **the AI advice has to come first,** so no first answer is possible. The paper suggests two alternatives: simulate the first answer with a model trained on people's answers without AI, or measure reliance as a latent construct. Both are approximations. Reported (p. 17–18)
- **answers are numbers (regression).** Not covered; the paper points to Petropoulos et al. Reported (p. 6, 17)
- **people can't really judge the items,** for example near chance, like the hotel-review task in the paper. AR is hard here, so read the results carefully. Reported (p. 17)

## What to ask the researcher first

Ask whatever isn't already known:

1. What is the research question? Is the outcome reliance (behaviour), trust, or both?
2. What do participants decide, and how many answer options are there?
3. Where do the reference answers come from, and how sure are we they're right?
4. How good is the AI, overall and on the items you'll use? Do its mistakes have a pattern?
5. How many items do you have, and how will you choose them?
6. How many trials per person? Will everyone see the same items, and in what order?
7. Is it OK for your question that people answer first and then see the AI?
8. Which conditions are you comparing, for example with vs without explanations?
9. Are you also measuring confidence or trust?
10. How are people paid? Is the bonus for the first answer, the final answer, or both?
11. Who are the participants, and how much do they know about the task?

## Steps

### 1. Check it fits

Go through "When to use it and when not to". If something fails, say what and why, give the alternatives, and don't carry on as if it fits.

### 2. Trial order

Run each main trial in this order: Reported (p. 12)

1. Show the item only.
2. Record the first answer, plus confidence if it's being measured.
3. Show the AI advice, plus an explanation if the condition includes one.
4. Record the final answer, which can stay the same or change, plus confidence again.

The paper used 2 practice trials with feedback, and no feedback in the main trials. Reported (p. 12) Feedback during the main trials would teach people how good the AI is, which changes what you're measuring. General practice

Save the first answer separately; don't overwrite it with the final one. Inferred

### 3. What to record on every trial

| Field | What it is | Label |
| --- | --- | --- |
| participant_id, condition | who, and which condition | General practice; conditions Reported (p. 11–12) |
| item_id, trial_position | which item, and where it came in the order | General practice; order is Not reported in the paper |
| is_practice | practice trials don't count | Inferred from p. 12 |
| reference_answer | correct answer | Reported (p. 6–7) |
| ai_advice | what the AI said | Reported (p. 6–7) |
| first_answer | answer before the AI | Reported (p. 6, 12) |
| final_answer | answer after the AI | Reported (p. 6, 12) |
| first_confidence, final_confidence | 1–7, if measured | Reported (p. 13) |
| first_time, final_time | timestamps | General practice |
| ai_correct, first_correct, final_correct | calculated | Reported (p. 7) |
| case_type | confirmation / CA / IA / other, calculated | Reported (p. 6–7) |
| outcome | CAIR / under-reliance / CSR / over-reliance / left out, calculated | Reported (p. 6–7) |

### 4. Which trials count, and how to calculate

- If the first answer equals the AI advice, it's a confirmation case. Leave it out of RAIR and RSR, because you can't tell whether the person relied on the AI or on themselves. Reported (p. 6)
- A CA trial: first answer wrong, AI right. An IA trial: first answer right, AI wrong. Reported (p. 7)
- RAIR = CAIR / CA and RSR = CSR / IA. Report both as (RSR; RAIR). Reported (p. 7)
- Calculate them per participant if you're comparing groups. The paper compares participant-level numbers but doesn't say so in words. Inferred
- Also report how many CA, IA and confirmation trials each number is based on. Added
- **More than two answer options.** On a CA trial, someone can end on an answer that is neither their first answer nor the AI's. The formula as written counts it in CA but not in CAIR. The paper only says it's "questionable" whether such cases count as reliance at all (p. 6). Ask the researcher to choose one before collecting data, and to report how many such trials there were: Reported (p. 6–7) + Added
  - keep them in CA, as the formula is written, so they count as not following correct advice; or
  - drop them from RAIR and report them separately.

### 5. Pick items so the numbers can be calculated

- **Both the AI and the person affect the counts.** CA needs the person to be wrong first; IA needs them to be right first. Inferred
- **Rough check before deciding how many trials to use:** Added
  - IA ≈ (items with wrong AI advice) × (how often people get those right on their own)
  - CA ≈ (items with right AI advice) × (how often people get those wrong on their own)
  - In the paper: 16 trials, 8 with wrong advice (4 each from TP, FP, TN and FN; Reported p. 12), and people right about 55% of the time on their own (Reported p. 14). That gives only about 4 IA and 4 CA trials per person, so each person's RAIR and RSR move in steps of about 0.25. This is only a rough illustration: it assumes people are about equally accurate on items where the AI is right and items where it is wrong, and the paper doesn't report that split.
- **Choose the mix of right and wrong advice on purpose,** like the paper's TP/FP/TN/FN sampling. That's what makes both RAIR and RSR measurable. Reported (p. 12)
- **Report AI accuracy on the items people actually saw.** In the paper, the SVM was reported at 86% but was 50% on the study items. Reported (p. 11, 15)
- **Mind what a lot of AI mistakes does.** It makes the AI look worse than it is, which could change how people trust and use it. Check this is OK for the question. General practice
- **Decide in advance what to do if someone has 0 CA or 0 IA trials,** for example leave them out of that measure and report how many. The paper doesn't say what it did. Not reported (p. 7) + Added

### 6. Payment

Say whether the bonus counts first answers, final answers or both. The paper paid €0.12 "for every correct decision" but doesn't say which. Reported (p. 12); the basis is Not reported. If only final answers pay, people may not try hard on the first answer, which would distort CA and IA. General practice

### 7. Before anyone says "appropriate reliance"

- Human accuracy comes from first answers. AI accuracy is the AI on the same items. Team accuracy comes from final answers. Reported (p. 13, 15)
- AR holds only if team accuracy beats both. Reported (p. 8)
- The CTP condition is RSR × IA > (1 − RAIR) × CA. What you gain by rejecting bad advice has to be more than what you lose by ignoring good advice. It assumes nothing changes in confirmation cases. Reported (p. 17)
- A better RAIR doesn't automatically mean better performance. In the paper, RAIR went up, but team accuracy was not significantly different from human accuracy, so there was no AR. Reported (p. 14–15)

### 8. Tell the researcher what the sequential setup costs

Answering first changes the task. It might reduce over-reliance and cause anchoring, which could be why RAIR was low in the paper. The authors call the measure an approximation of real behaviour. Reported (p. 17)

## What to give back

1. Does it fit: yes, yes with conditions, or no, and why.
2. The trial order.
3. The per-trial data table for this study.
4. Which trials count, the formulas, and the rules for tricky cases.
5. An item plan with expected CA and IA per person, and the rule for zero trials.
6. A list of what the researcher still has to decide.

Put labels on everything.

## Checks

Check that:

- all four things are recorded on every trial: reference answer, AI advice, first answer and final answer;
- the first answer is collected before the advice and saved separately;
- the researcher has set a minimum expected number of CA and IA trials per person, and the planned trial count meets it;
- the zero-trials rule, and if needed the more-than-two-options rule, are set before data collection;
- AI accuracy on the study items will be reported;
- the bonus basis is stated.

The researcher has to decide:

- whether the anchoring cost is OK for their question;
- whether the reference answers can be trusted;
- whether people can actually tell good from bad advice on these items;
- the sample size and analysis.

Don't:

- **Copy the paper's numbers or tests.** That means 200 participants, 16 trials, and t-tests or SEM. The paper gives no reason or power analysis for them. Not reported
- **Leave the new study's sample size and tests unjustified.** Justify them for this study, for example with a power analysis. General practice
- **Call something "appropriate reliance" without step 7.**
- **Use trust ratings as if they measure reliance.** Group trust averages and individual trust–reliance links are different things. In the paper, trust means barely differ (4.45 vs 4.40), while the SEM links trust to both RAIR and RSR. Reported (p. 5, 14, 16)
- **Reuse the paper's analyses without checking them.** The text and Table 3 disagree on confidence change (p. 13–14). The RAIR difference is p = 0.05 (p. 13–14), and several hypotheses are supported only at p < .1 (p. 16). Reported

## Sources

- Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI '23. https://doi.org/10.1145/3581641.3584066. Page numbers are arXiv v3 printed pages.
- `references/evidence.md`: the evidence record (v4), and which instruction comes from which row.
- Draft v0.3. Not yet tested on a new brief.
