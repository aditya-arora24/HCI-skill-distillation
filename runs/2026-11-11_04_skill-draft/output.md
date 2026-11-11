# Raw output (do not edit)

Model: Claude Opus 5.5, claude.ai, 11 November 2026. Identical to `skills/drafts/2026-11-11_SKILL_draft_v0.1.md`.

---

---
name: appropriate-reliance-protocol
description: Plans the measurement protocol and per-trial data record for studies of appropriate reliance on AI advice, using relative AI reliance (RAIR) and relative self-reliance (RSR) as defined by Schemmer et al. (IUI 2023). Use when a researcher is designing a human-AI decision-making study in which participants make decisions on items with reference answers, receive AI advice, and the goal is to measure whether they follow correct advice and reject incorrect advice. Also use to check whether an existing study plan can support these measures.
metadata:
  version: "0.1"
  status: draft, awaiting human review
  source: Schemmer et al. 2023, IUI, doi 10.1145/3581641.3584066, arXiv v3 pages
---

# Appropriate-Reliance Measurement Protocol

Helps a researcher turn a study idea into a measurement protocol for appropriate reliance: the trial sequence, the data to record on every trial, the metric definitions with their eligible cases, an item-selection plan that keeps the metrics computable, and the decisions that still need the researcher's judgment.

It does not choose sample sizes or statistical tests. For those, use a statistical-analysis skill or a statistician.

## Source labels

Label every recommendation with its source, so the researcher can tell evidence from advice:

- **[paper p. N]**: reported in Schemmer et al. (2023), arXiv v3 page N
- **[paper-inferred]**: follows from the paper but is not stated in it
- **[general]**: general research-method practice, not from this paper
- **[proposed]**: an adaptation added by this skill, beyond what the paper did

Never present a [general] or [proposed] item as a finding of the paper. Details are in `references/evidence.md`.

## When to use and when to reconsider

The protocol fits when all of these hold:

1. Each task item has a reference answer (ground truth). The metrics compare decisions with it. [paper p. 6–7]
2. Decisions are discrete choices. The measure is defined for classification. [paper p. 6, 17]
3. Participants can give an independent initial decision before seeing the AI advice. [paper p. 6, 12]
4. The AI advice is sometimes wrong, and at least some errors are systematic rather than random, so people could in principle tell correct from incorrect advice. [paper p. 5]
5. The outcome of interest is reliance as behaviour (what people decide), not trust as an attitude. [paper p. 5]

Stop and raise it with the researcher if any of these apply:

- **No reference answers.** RAIR and RSR cannot be computed. [paper-inferred]
- **Advice must come before any human judgment**, for example because the research question is about first-impression reliance or the setting is a live deployment. The authors suggest two approximate alternatives: simulate the initial decision with a model trained on unaided human decisions, or measure reliance as a latent construct. [paper p. 17–18]
- **Continuous answers (regression).** Not covered. The authors point to Petropoulos et al. for an extension. [paper p. 6, 17]
- **More than two answer options.** See step 4. The researcher must decide how to treat final answers that match neither the initial decision nor the advice. [paper p. 6] + [proposed]
- **Participants cannot plausibly judge the items.** In the source study, humans were only slightly better than chance, which the authors say makes appropriate reliance hard. Interpret results with this in mind. [paper p. 17]

## Inputs and questions for the researcher

Before recommending a protocol, ask for whatever is not already known. Explain briefly why each matters.

1. The research question, and whether the outcome is reliance behaviour, trust, or both.
2. The task: what participants decide, and how many answer options there are.
3. Where the reference answers come from and how reliable they are.
4. The AI: how its predictions were produced, its accuracy overall and on the candidate items, and whether its errors look systematic.
5. The item pool: how many items, and how items will be chosen for participants.
6. Trials per participant, whether everyone sees the same items, and in what order.
7. Whether a sequential procedure (answer first, then advice, then final answer) is acceptable for the research question.
8. The conditions being compared, for example advice with and without explanations.
9. Whether confidence or trust will also be measured.
10. How participants are paid, and whether any bonus depends on initial decisions, final decisions or both.
11. Who the participants are and what expertise they have.

## Procedure

### 1. Check applicability

Go through "When to use and when to reconsider". If a required condition fails, say which one, describe the alternatives, and do not continue as if the protocol applied.

### 2. Specify the trial sequence

For each main trial: [paper p. 12]

1. Show the item without AI advice.
2. Record the initial decision (and an initial confidence rating, if confidence is measured).
3. Show the AI advice, with whatever extra information the condition provides.
4. Record the final decision, which may keep or change the initial one (and a final confidence rating, if measured).

The source study also gave two practice trials with feedback before the main trials, and no correctness feedback during the main trials. [paper p. 12] Whether to give feedback is a design choice: feedback during main trials lets participants learn the AI's accuracy, which changes what is being measured. [general]

Keep the initial decision as recorded. Do not overwrite it with the final decision. [paper-inferred]

### 3. Define the per-trial data record

| Field | Type | Recorded or derived | Source |
| --- | --- | --- | --- |
| participant_id | id | recorded | [general] |
| condition | category | recorded | [paper p. 11–12] |
| trial_position | integer | recorded (order shown) | [proposed]; the paper does not report trial order |
| item_id | id | recorded | [general] |
| is_practice | yes/no | recorded | [paper-inferred]; practice trials are not counted [paper p. 12] |
| reference_answer | label | recorded | [paper p. 6–7] |
| ai_advice | label | recorded | [paper p. 6–7] |
| initial_decision | label | recorded | [paper p. 6, 12] |
| final_decision | label | recorded | [paper p. 6, 12] |
| initial_confidence, final_confidence | 1–7 | recorded, optional | [paper p. 13] |
| initial_time, final_time | timestamps | recorded | [general] |
| ai_correct, initial_correct, final_correct | yes/no | derived | [paper p. 7] |
| case_type | confirmation / CA / IA / other | derived (step 4) | [paper p. 6–7] |
| outcome | CAIR / under-reliance / CSR / over-reliance / excluded | derived (step 4) | [paper p. 6–7] |

### 4. Define eligible cases and the metrics

For each non-practice trial: [paper p. 6–7]

- **Confirmation case:** initial decision equals the AI advice. Excluded from RAIR and RSR, because AI reliance and self-reliance cannot be told apart.
- **CA (correct advice):** initial decision wrong, AI advice correct.
  - **CAIR:** a CA trial where the final decision is correct, meaning the person switched to the advice.
  - Otherwise, kept the wrong answer: under-reliance.
- **IA (incorrect advice):** initial decision correct, AI advice wrong.
  - **CSR:** an IA trial where the final decision is correct, meaning the person kept their answer.
  - Otherwise, switched to the wrong advice: over-reliance.

Metrics: [paper p. 7]

- RAIR = number of CAIR trials ÷ number of CA trials
- RSR = number of CSR trials ÷ number of IA trials
- Report AoR as the pair (RSR; RAIR). Both range from 0 to 1, and (1; 1) is the theoretical optimum.

Compute RAIR and RSR per participant when conditions will be compared between participants. The paper compares participant-level values but does not state this explicitly. [paper-inferred]

Report the CA, IA and confirmation counts alongside the ratios, so readers can see how many trials each ratio rests on. [proposed]

**More than two answer options.** A CA trial can end with a final answer that is neither the initial decision nor the correct advice. The paper's formula counts it in the denominator but not the numerator. The paper only discusses such answers among its reasons for excluding confirmation cases, where it says it is questionable whether they are a reliance outcome. [paper p. 6–7] Decide before data collection whether to keep these trials in the denominator (formula as written) or exclude them, and report how many there were. [proposed]

### 5. Plan item selection so the metrics are computable

- **Denominators depend on two things:** the AI's correctness and the participant's initial accuracy. CA needs the person to be wrong first; IA needs them to be right first. [paper-inferred]
- **Estimate the expected counts per participant before choosing the number of trials:** [proposed]
  - expected IA ≈ (items with wrong advice) × (initial accuracy on those items)
  - expected CA ≈ (items with correct advice) × (1 − initial accuracy on those items)
  - Example using the source study's numbers: 16 trials, 8 with wrong advice (4 items per confusion-matrix cell [paper p. 12]), initial accuracy about 55% [paper p. 14]. That gives about 4 IA and about 4 CA trials per participant, so each participant's RAIR and RSR move in steps of about 0.25.
- **Control the advice mix deliberately.** The source study sampled equally from the AI's true positives, false positives, true negatives and false negatives. [paper p. 12]
- **Report AI accuracy on the items participants actually saw**, not only overall accuracy. In the source study the SVM's reported accuracy was 86%, but accuracy on the study items was 50%. [paper p. 11, 15]
- **Weigh the trade-off.** Over-sampling AI errors makes the AI look worse than it is, which may change trust and reliance. Decide whether that fits the research question. [general]
- **Set a rule for zero denominators before collecting data**, for example: exclude the participant from that metric and report how many were excluded. The source paper does not report how this was handled. [paper: not reported] + [proposed]

### 6. Specify incentives

State whether any bonus is paid for initial decisions, final decisions or both. The source study paid a bonus "for every correct decision" without saying which. [paper p. 12; basis not reported] Paying only for final decisions may make initial decisions careless, which would distort CA and IA. [general]

### 7. If the researcher wants to claim appropriate reliance (AR)

AR in the paper's sense is a performance claim, not a level of RAIR or RSR: [paper p. 8]

- Human performance P_H: accuracy of initial decisions. [paper p. 13]
- AI performance P_AI: AI accuracy on the same items. [paper p. 15]
- Team performance P_H&AI: accuracy of final decisions. [paper p. 13]
- AR is shown only if P_H&AI > max(P_H, P_AI).

The authors also give a condition for complementary team performance: RSR × IA > (1 − RAIR) × CA, assuming nothing changes in confirmation cases. [paper p. 17]

### 8. Record the design trade-offs

Tell the researcher that the sequential setup changes the task. Answering first may reduce over-reliance and cause anchoring, which may lower RAIR. The authors call the measure an approximation of real behaviour. [paper p. 17]

## Expected outputs

1. An applicability verdict (fits / fits with conditions / does not fit), with reasons.
2. The trial sequence for practice and main trials.
3. The per-trial data record (step 3), adapted to the study.
4. Metric definitions, eligible cases and exclusion rules, including the multi-option rule if needed.
5. An item-selection plan with expected CA and IA counts per participant, and the zero-denominator rule.
6. A list of open decisions for the researcher.

Every recommendation carries a source label.

## Checks and unresolved issues

The agent can check that:

- all four core fields (reference answer, AI advice, initial decision, final decision) are recorded on every trial;
- the initial decision is collected before the advice is shown and kept separately;
- expected CA and IA counts per participant are large enough to be meaningful;
- a zero-denominator rule and, where relevant, a multi-option rule are set in advance;
- AI accuracy on the study items is planned to be reported;
- the incentive basis is stated.

These need the researcher's judgment:

- whether the anchoring cost of the sequential setup is acceptable for the research question;
- whether the reference answers can be trusted;
- whether participants can plausibly tell correct from incorrect advice on these items;
- sample size and analysis plan.

Do not:

- reuse the source study's sample size (200), trial count (16) or tests (t-tests, SEM). No rationale or power analysis is reported for them. [paper: not reported]
- describe results as "appropriate reliance" without the performance comparison in step 7;
- treat trust ratings as a measure of reliance. [paper p. 5]

Known issues in the source: its text and Table 3 disagree on the direction of the confidence-change result (p. 13–14). Several hypotheses are supported only at p < .1 (p. 16). Do not reuse those analyses without checking.

## Sources and evidence status

- Source paper: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI '23. https://doi.org/10.1145/3581641.3584066 (page numbers: arXiv v3).
- `references/evidence.md` contains the checked evidence record and a map from each instruction to its source.
- This is a draft (v0.1) distilled from one paper. It has not yet been tested on a new study brief.
