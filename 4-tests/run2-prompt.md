# Run 2 prompt: exactly what was pasted (record, do not regenerate)

Skill version: 0.3
Generated: 2026-11-11

Paste everything below the line as ONE message in a clean session.

---

The following is a skill called appropriate-reliance-protocol, with its evidence reference. Use it for the request at the end of this message.

<skill>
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
</skill>

<reference path="references/evidence.md">
# Evidence reference for appropriate-reliance-protocol

Paper: Schemmer et al. (2023), IUI '23, https://doi.org/10.1145/3581641.3584066.
Paper version: arXiv v3 (13 April 2023), https://arxiv.org/abs/2302.02187v3. All page numbers in this file and in SKILL.md are that version's printed pages (1–21).

This file has two parts: (A) a map from each instruction in SKILL.md to its source, and (B) the checked evidence record it was built from.

## A. Instruction-to-source map

Labels match SKILL.md v0.3: Reported, Inferred, Not reported, General practice, Added (beyond the paper).

| SKILL.md section | Instruction | Label | Evidence (record row) | Page |
| --- | --- | --- | --- | --- |
| When to use | Items need reference answers | Reported | RAIR/RSR formulas; Task and dataset | 6–7, 10 |
| When to use | Defined for classification; regression not covered | Reported | Task type (limitations) | 6, 17 |
| When to use | Independent initial decision needed | Reported | Confirmation cases; Main-task procedure | 6, 12 |
| When to use | Some errors systematic, not all random | Reported | (section 3.1 of the paper; not a row in the record) | 5 |
| When to use | Reliance is behaviour, not trust | Reported | Trust means versus SEM paths; paper §3.1 | 5, 16 |
| Reconsider | Alternatives when sequential setup impossible | Reported | Alternatives to a sequential setup | 17–18 |
| Reconsider | Near-chance tasks make AR hard | Reported | Task difficulty | 17 |
| Step 2 | Trial sequence: item alone, initial, advice, final | Reported | Main-task procedure | 12 |
| Step 2 | Practice with feedback; no feedback in main trials | Reported | Introduction and training; Main-task procedure | 12 |
| Step 2 | Feedback changes what is measured | General practice | — | — |
| Step 2 | Keep initial decision separately | Inferred | Confirmation cases | 6 |
| Step 3 | Per-trial fields: reference answer, advice, initial, final | Reported | RAIR/RSR formulas | 6–7 |
| Step 3 | Trial position, timestamps, participant and item ids | General practice / Added | Order of the 16 main trials (not reported) | 12 |
| Step 4 | Confirmation cases excluded | Reported | Confirmation and collaboration cases | 6 |
| Step 4 | CA, IA, CAIR, CSR, RAIR, RSR, AoR definitions | Reported | RAIR formula; RSR formula; AoR definition | 7 |
| Step 4 | Compute per participant | Inferred | Exact RAIR/RSR aggregation (not reported) | 7; 13–14 |
| Step 4 | Report CA, IA and confirmation counts | Added | — | — |
| Step 4 | Rule for multi-option "neither" answers | Reported + Added | Confirmation and collaboration cases | 6 |
| Step 5 | Denominators depend on AI correctness and initial accuracy | Inferred | RAIR/RSR formulas | 7 |
| Step 5 | Expected-count estimate and worked example | Added (uses reported numbers) | Sampling strategy; Task performance; Table 3 | 12–14 |
| Step 5 | Stratified sampling by AI outcome | Reported | Sampling strategy | 12 |
| Step 5 | Report AI accuracy on study items (86% vs 50%) | Reported | AI advisor; In-study AI accuracy; Data behind the 86% | 11, 15 |
| Step 5 | Over-sampling errors may change trust and reliance | General practice | — | — |
| Step 5 | Set zero-denominator rule in advance | Added | Zero-denominator handling (not reported) | 7 |
| Step 6 | State the incentive basis | Reported + General practice | Payment; Basis of the performance bonus (not reported) | 12 |
| Step 7 | AR = P_H&AI > max(P_H, P_AI) | Reported | Appropriate Reliance (AR); CTP / AR result | 8, 15 |
| Step 7 | CTP condition with footnote 7 assumption | Reported | CTP condition | 17 |
| Step 8 | Sequential setup: anchoring, approximation | Reported | Sequential setup | 17 |
| Checks | Do not reuse 200 / 16 / t-tests / SEM | Not reported + General practice | Statistical analysis; Hypothesis results | 13–16 |
| Checks | Known source issues: confidence text vs table; p = 0.05; p < .1 | Reported | Confidence change rows; Hypothesis results | 13–16 |
| Key ideas | Two dimensions because one score would hide following vs rejecting | Reported | AoR definition; Aditya's first-read notes | 7 |
| Checks | Trust means vs trust–reliance links are different | Reported | Trust means versus SEM paths (Aditya's catch) | 14; 16 |
| Step 7 | Better RAIR does not mean better performance | Reported | CTP / AR result; Aditya's first-read notes | 14–15 |

## B. Checked evidence record

Copied from `evidence/schemmer2023_checked.md` (record v4).

*Paper: Max Schemmer et al., “Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations” (IUI 2023)*

Purpose. A source-grounded method and evidence record. Paper version: arXiv v3 (13 April 2023), https://arxiv.org/abs/2302.02187v3. Page numbers below are the printed page numbers of that version (1–21), not the ACM proceedings pagination (410–422) and not the PDF viewer's page counter.

# 1. Conceptualisation and operational definitions

| Measure / concept | Evidence from the paper | Printed page(s) | Status |
| --- | --- | --- | --- |
| RAIR formula | RAIR = (Σᵢ₌₀ᴺ CAIRᵢ) / (Σᵢ₌₀ᴺ CAᵢ). CAIRᵢ = 1 when the initial human decision is wrong, AI advice is correct, and the final human decision is correct; otherwise 0. CAᵢ = 1 when the initial human decision is wrong and AI advice is correct, regardless of the final decision; otherwise 0. | 7 | Reported |
| RSR formula | RSR = (Σᵢ₌₀ᴺ CSRᵢ) / (Σᵢ₌₀ᴺ IAᵢ). CSRᵢ = 1 when the initial human decision is correct, AI advice is incorrect, and the final human decision remains correct; otherwise 0. IAᵢ = 1 when the initial human decision is correct and AI advice is incorrect. | 7 | Reported |
| AoR definition | AoR is the two-dimensional tuple (RSR; RAIR), with both dimensions ranging from 0 to 1. The paper calls (1,1) optimal AoR as a theoretical goal. | 7 | Reported |
| Appropriate Reliance (AR) | AR = 1 if P_H&AI > max(P_H, P_AI); otherwise AR = 0. Here P_H&AI is performance after receiving AI advice, P_H individual human performance and P_AI individual AI performance. In this paper, AR is defined from a performance perspective through complementary team performance (CTP). | 8 | Reported |
| CTP condition | CTP = 1 if RSR × IA > (1 − RAIR) × CA; otherwise CTP = 0. IA is the number of instances where the human is initially correct and receives incorrect AI advice. CA is the number where the human is initially incorrect and receives correct AI advice. The condition assumes nothing changes in cases where the initial human decision and the AI advice agree (footnote 7). | 17 | Reported |
| Confirmation and collaboration cases | The paper explains that recording the initial human decision allows advice effects to be distinguished from confirmation. When the human and AI initially agree, the final decision alone cannot establish whether the human relied on AI. Cases where both are initially wrong but the final answer becomes correct are collaboration rather than one of the defined reliance outcomes. Both kinds of case are excluded from the RAIR and RSR measures. | 6; 16 | Reported |

# 2. Experimental design and procedure

| Method item | Evidence from the paper | Printed page(s) | Status |
| --- | --- | --- | --- |
| Task and dataset | Participants classified hotel reviews as deceptive or genuine. The source dataset contains 400 deceptive and 400 genuine reviews; deceptive reviews were created by crowd-workers and had corresponding ground-truth labels. | 10 | Reported |
| AI advisor | The AI advisor was a Support Vector Machine (SVM), reported to have 86% accuracy. | 11 | Reported |
| Explanation condition | The explanation method was LIME feature importance for text. Influential words were highlighted; direction and three effect sizes were also displayed. | 11 | Reported |
| Study design | Online, between-subjects experiment with two conditions: control (AI advice without feature-importance explanations) and feature-importance condition (AI advice with explanations). Participants were randomly assigned to condition groups. | 11–12 | Reported |
| In-study AI accuracy | The experiment used a 32-review test set. In each condition, participants saw 16 reviews. The paper reports that the down-sampled AI performance was 50% in both conditions. This is distinct from the SVM's reported 86% accuracy. | 12; 15 | Reported |
| Sampling strategy | Stratified sampling selected four reviews from each confusion-matrix category (TP, FP, TN, FN); within each category, two reviews had positive sentiment and two had negative sentiment. This ensured exposure to both correct and incorrect AI advice. | 12 | Reported |
| Attention and assignment | The online experiment began with an attention-control question asking participants to identify the colour of grass. Participants were randomly assigned to condition groups. | 12 | Reported |
| Introduction and training | Participants received an introduction and a general intuition about the AI, but no specific performance information. They completed two training reviews to familiarise themselves with the task and AI (and explanations in the treatment condition); feedback was provided on these training tasks. | 12 | Reported |
| Main-task procedure | Participants completed 16 main reviews without performance feedback. For each review, the participant first classified it without AI and rated confidence; then they received AI advice, with or without an explanation, could revise the decision, and rated confidence again. | 12 | Reported |
| Trust and demographics | After the hotel-review tasks, the researchers collected trust and demographic information. | 12 | Reported |
| Payment | Participants were offered a base payment of €5.83 plus €0.12 for every correct decision. The two training classifications did not count toward the final evaluation. | 12 | Reported |
| Recruitment and sample | Participants were recruited through Prolific. There were 200 participants initially; one participant in the feature-importance condition was excluded after failing a manipulation check. Final condition sizes were control = 100 and feature importance = 99. On p. 15 the same exclusion is described as a failed attention check; the paper uses both terms. | 12–13; 15 | Reported |
| Participant profile | Reported sample characteristics: mean age 27.5 (SD 8.5); 46% male and 54% female; education: 32% high school, 38% bachelor, 14% master, 16% other. | 13 | Reported |

# 3. Measures and analysis

| Measure / analysis | Evidence from the paper | Printed page(s) | Status |
| --- | --- | --- | --- |
| Confidence change | For each participant, confidence change is the sum across 16 tasks: Σᵢ₌₁¹⁶ (ConfH₂,ᵢ − ConfH,ᵢ). ConfH is confidence in the initial unaided decision; ConfH₂ is confidence after receiving AI advice. Both use a 7-point Likert scale. | 13 | Reported |
| Trust | Trust in the AI advisor was modelled as a subjective latent construct using four items on a 7-point Likert scale. Cronbach's alpha = 0.89. The paper lists the four trust statements. | 13 | Reported |
| Task performance | Because the two classes were equally distributed, performance was measured as accuracy. Human accuracy used the initial human decision across 16 tasks; AI-assisted accuracy used the revised human decision after AI advice. | 13 | Reported |
| Statistical analysis for descriptive comparisons | The paper reports t-tests after controlling for normality for descriptive comparisons. RAIR: 29.59% (control) versus 38.87% (feature importance), t = −1.95, p = 0.05. RSR: 71.87% versus 69.45%, t = 0.61, p = 0.54. | 13–14 | Reported |
| CTP / AR result | Down-sampled AI accuracy was 50% in both conditions. Human–AI team performance was not significantly different from human accuracy; the authors conclude CTP was not reached and AR was not displayed. | 15 | Reported |
| SEM estimator and checks | Before SEM, the authors report missing-data analysis, outlier detection, normality testing and estimator selection. They observed no missing data or outliers; because several variables deviated from normality, they used the MLR estimator with robust standard errors and scaled test statistics. | 15 | Reported |
| Hypothesis results | Supported: H1b (explanations → RAIR), H2 (explanations → confidence change) and H3b (confidence change → RAIR), each only at p < .1; H5a (trust → RSR, negative) and H5b (trust → RAIR, positive), each at p < .01. Not supported: H1a (explanations → RSR), H3a (confidence change → RSR), H4 (explanations → trust). Table 5 marks significance as * p < .1, ** p < .05, *** p < .01. | 15–16 | Reported |
| Trust means versus SEM paths | Descriptive mean trust was 4.45 (control) and 4.40 (feature importance). Separately, SEM found trust negatively associated with RSR and positively associated with RAIR. The group mean comparison and the SEM relationships answer different questions; the paper reports no significant effect of explanations on trust. | 14; 16 | Reported |
| Confidence change: text vs table | The text reports that the change in confidence is statistically significant (t = −2.33, p = 0.02), "which means that on average people feel more confident after receiving AI advice including explanations". Table 3 reports change in self-confidence of 0.19 (SD 0.42) for control and 0.06 (SD 0.35) for feature importance, the opposite ordering. Eq. 5 defines change in self-confidence as a sum over the 16 tasks per participant. The paper does not resolve the discrepancy. | 13–14 | Reported (inconsistent) |
| Confidence change: possible scaling difference | The Table 3 values (0.19, 0.06) appear small for a sum of 16 differences on a 7-point scale, so they may be per-task means rather than the Eq. 5 sum. This would not by itself explain the reversed ordering. Neither version should be treated as correct without clarification from the authors. | 13–14 | Inferred |

# 4. Reporting gaps: items not specified in the paper

| Item checked | What the paper does / does not specify | Relevant page(s) checked | Status |
| --- | --- | --- | --- |
| Order of the 16 main trials | The paper describes the sequence within each trial (unaided decision, AI advice, revised decision), but does not state whether the order of the 16 review trials was randomised or counterbalanced. Random assignment to conditions is stated, but no procedure for ordering reviews within a participant is described. | 12 | Not reported |
| Zero-denominator handling | The RAIR and RSR equations define ratios, but the paper does not explain how a participant or dataset with zero eligible denominator cases (ΣCAᵢ = 0 or ΣIAᵢ = 0) would be handled. | 7 | Not reported |
| Basis of the performance bonus | The paper says participants earned €0.12 for every correct decision, but does not state whether this counted initial decisions, final decisions or both. | 12 | Not reported |
| Data behind the 86% accuracy | The paper reports that the SVM has an accuracy of 86%, similar to related literature, but does not state which data this was measured on (for example a held-out test set or the 32-review test set). | 11 | Not reported |
| Detailed Prolific eligibility criteria | The paper identifies Prolific as the recruitment platform and reports sample demographics, but does not specify detailed eligibility filters such as country, language, approval rate or prior-task requirements. | 12–13 | Not reported |
| Exact RAIR/RSR aggregation implementation | The paper gives the ratio equations over task instances and reports participant RAIR/RSR comparisons, but does not clearly spell out in the text whether every inferential test uses participant-level ratios, pooled trial counts, or a particular handling of participants with no eligible cases. | 7; 13–14 | Not reported |

# 5. Limitations and boundaries relevant to reuse

| Limitation / boundary | What the paper says | Printed page(s) | Status |
| --- | --- | --- | --- |
| Sequential setup | The sequential setup is needed for the measure but changes the task. Doing the task alone before seeing AI advice may reduce over-reliance and may create an anchoring effect, which could explain the low RAIR. Sequential tasks are not always possible or desirable in real settings, so the authors describe the measure as an approximation of real behaviour. | 17 | Reported |
| Alternatives to a sequential setup | Instead of collecting an initial decision, a model trained on human decisions made without AI advice could simulate it; alternatively, reliance can be measured as a latent construct (Tejeda et al.). The authors say future work should compare these approaches. | 17–18 | Reported |
| Task difficulty | Deception detection is difficult: humans perform only slightly better than chance on this hotel-review task. This makes appropriate reliance hard, because discriminating good from bad advice needs domain knowledge. | 17 | Reported |
| Task type | The measurement concept is presented for classification tasks. Extension to regression is left to future work, with Petropoulos et al. given as a starting point. | 6; 17 | Reported |
| Explanation type | Only one explanation type (LIME feature importance) was tested, which limits generalisability. Other designs such as counterfactuals or global explanations are suggested for future work. | 17–18 | Reported |
| Complementarity potential | Reaching CTP requires task instances where the AI is better than the human and others where the human is better than the AI. | 17 | Reported |
| Participant pool | The authors note that recruiting crowd workers may limit the generalisability of the results. | 12 | Reported |

# Status convention

Reported = explicitly stated or numerically presented in the paper. Inferred = a conclusion derived from reported information but not stated directly by the authors. Not reported = the paper does not provide the requested detail in the cited/relevant sections. Items are labelled inferred only where the record goes beyond what the paper states directly.

Scope note: Page locators refer to the printed page numbers of the arXiv v3 version (13 April 2023), https://arxiv.org/abs/2302.02187v3. The record distinguishes the model's 86% reported accuracy from the 50% down-sampled AI performance in the experimental test set.
</reference>

I want to investigate whether AI explanations help non-expert adults use AI
advice appropriately when checking factual claims. I have claims with
reference verdicts and AI predictions, and I plan to recruit participants
online. Help me plan the measurement protocol and data collection. Identify
what you need to know before making recommendations.
