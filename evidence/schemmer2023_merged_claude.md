# Evidence record: Schemmer et al. (2023), Claude merge (superseded)

SUPERSEDED by `schemmer2023_checked.docx` / `.md` (Aditya's record, v3). Kept unchanged as an intermediate AI output, except for this notice.
Known error: row 5.4 says cases where the final decision differs from both the initial decision and the advice cannot occur in a binary task. That is wrong: if human and AI are both initially wrong, a final switch to the correct answer differs from both (the paper's own example, p. 6).


Paper: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI '23.
Version used: arXiv v3 (13 April 2023), https://arxiv.org/abs/2302.02187v3. All page numbers are arXiv v3 pages.

How this record was made (11 November 2026):
- Inputs: Aditya's first-pass table (`schemmer2023_aditya_table.md`), Aditya's reading notes, and the AI starter draft (`schemmer2023_draft.md`, which uses ACM page numbers).
- Claude Opus 5.5 merged them and checked every row against the arXiv v3 text. See `runs/2026-11-11_02_evidence-merge/`.
- Aditya confirms the rows marked "To confirm" against the PDF, then fills in the sign-off at the bottom.

Status labels: reported (the paper says it), inferred (follows from the paper but isn't stated), not reported (the paper doesn't say).
"Aditya ID" links each row to his first-pass table.

## 1. Question and construct

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 1.1 | Prior research mostly aimed to maximise reliance, trust or acceptance of AI advice. The authors argue this is not enough, for three reasons: AI advice is imperfect, advisors are increasingly designed to share the decision-maker's goals, and complementary team performance is possible | §1, pp. 1–2 | reported | E1 |
| 1.2 | Aim: define AR, propose a measurement concept (AoR), and analyse how explanations affect AoR. There is no numbered research question | §1, pp. 2–3 | reported | E2 |
| 1.3 | Current research uses "AR" both as a binary target state and as a degree of appropriateness, and has no unified measurement concept | §1, p. 2; §2, p. 4 | reported | E2 |
| 1.4 | Reliance is a behaviour (directly observable action). Trust is an attitude. Reliance can happen without trust and vice versa | §3.1, p. 5 | reported | E3 |
| 1.5 | Random AI errors cannot be distinguished by humans; systematic errors can. The paper focuses on settings where a significant share of instances have systematic errors | §3.1, p. 5 | reported | E3 |
| 1.6 | AoR = (RSR; RAIR), each between 0 and 1. (1; 1) is "optimal AoR", described as a theoretical goal | §3.2, Eq. 3, p. 7 | reported | E5 |
| 1.7 | AR is binary: AR = 1 if P(H&AI) > max(P(H), P(AI)), otherwise 0. That is, AR is defined through CTP. The authors say AR should be defined per task, and that they choose a performance perspective | §3.3, Eq. 4, p. 8 | reported | E6 |
| 1.8 | Hypotheses. H1a: explanations influence RSR (no direction). H1b: explanations increase RAIR. H2: explanations increase change in self-confidence. H3a/H3b: change in self-confidence increases RSR/RAIR. H4: explanations increase trust. H5a: trust decreases RSR. H5b: trust increases RAIR | §4, pp. 9–10; Fig. 4, p. 11 | reported | E7 |

## 2. Task, materials and participants

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 2.1 | Task: binary classification of hotel reviews as deceptive or genuine | §5.1, p. 10 | reported | E8 |
| 2.2 | Data: Ott et al., 400 deceptive and 400 genuine reviews. The deceptive ones were written by crowd workers, which provides the ground-truth labels | §5.1, pp. 10–11 | reported | E8 |
| 2.3 | AI: Support Vector Machine, 86% accuracy | §5.1, p. 11 | reported | E8 |
| 2.4 | Instances: from a 32-review test set, stratified sampling of 4 reviews per confusion-matrix cell (TP, FP, TN, FN), 2 positive and 2 negative sentiment, giving 16 main tasks | §5.2, p. 12 | reported | E10 |
| 2.5 | Stated reason for the sampling: keep a high-performing AI that gives good explanations, while ensuring incorrect advice occurs | §5.2, p. 12 | reported | E10 |
| 2.6 | AI accuracy on the 16 study instances ("down-sampled AI performance") is 50% in both conditions | §6.2, p. 15 | reported | — |
| 2.7 | Each participant got 8 correct and 8 incorrect pieces of advice | §5.2, p. 12 (follows from 4 per cell) | inferred | — |
| 2.8 | The same 16 reviews were used for every participant | §5.2, p. 12 | inferred (likely, not stated) | — |
| 2.9 | Order of the 16 tasks (fixed or randomised) | — | not reported | — |
| 2.10 | Participants: Prolific; 200 took part; 1 excluded from the feature-importance condition, leaving control 100 and feature importance 99. Age mean 27.5 (SD 8.5); 46% male, 54% female; education reported | §5.2, p. 12; Table 2, p. 13 | reported | E9 |
| 2.11 | Eligibility criteria (country, language, approval rate, prior experience) | — | not reported | — |
| 2.12 | Payment: base €5.83 plus €0.12 per correct decision. The two training tasks don't count | §5.2, p. 12 | reported | — |
| 2.13 | Whether the €0.12 bonus counted initial decisions, final decisions or both | — | not reported | — |
| 2.14 | The authors note crowd workers may limit generalisability | §5.2, p. 12 | reported | — |

## 3. Conditions

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 3.1 | Between-subjects design, two conditions, random assignment | §5.2, pp. 11–12 | reported | E9 |
| 3.2 | Control: AI advice statement only (for example "the AI predicts that the review is fake") | §5.2, p. 12 | reported | E9 |
| 3.3 | Feature importance: AI advice plus LIME word highlighting, showing direction and three effect-size levels, adapted from Lai et al. | §5.1, p. 11; Fig. 5, p. 11 | reported | E8 |
| 3.4 | Participants got a general intuition of the AI but no specific performance information | §5.2, p. 12 | reported | — |
| 3.5 | Demographics were collected but not used as covariates in the reported analyses | Table 2, p. 13; §6 | inferred | — |

## 4. Procedure

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 4.1 | Order: attention question ("colour of grass"); random assignment; introduction to the task and the AI; 2 training tasks with feedback; 16 main tasks; trust and demographics questionnaire | §5.2, p. 12 | reported | — |
| 4.2 | Each main task is sequential: review shown alone; initial classification and confidence rating; AI advice (with or without explanation); option to change the decision; new confidence rating | §5.2, p. 12 | reported | E4, E10 |
| 4.3 | No feedback on performance during the main tasks | §5.2, p. 12 | reported | — |
| 4.4 | The authors call sequential processing "essential" for measuring AoR | §5.2, p. 12 | reported | E4 |
| 4.5 | Response times recorded | — | not reported | — |

## 5. Measurement and required data

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 5.1 | An initial human decision is included (following the judge–advisor paradigm). Without it, you can't tell how the person would have decided without advice | §3.2, p. 6 | reported | E4 |
| 5.2 | Observations needed per trial: ground truth, initial decision, AI advice, final decision | §3.2, pp. 6–7 | inferred (follows directly from the definitions) | — |
| 5.3 | Confirmation cases (initial decision equals AI advice) are excluded from the reliance measures, because AI reliance and self-reliance can't be told apart | §3.2, p. 6 | reported | — |
| 5.4 | Cases where the final decision differs from both the initial decision and the advice are also excluded, as "collaboration" rather than reliance. In a binary task these can't occur | §3.2, p. 6 | reported (the binary point is inferred) | — |
| 5.5 | Four outcomes: correct AI reliance (CAIR), under-reliance, correct self-reliance (CSR), over-reliance | §3.2, p. 6; Fig. 1, p. 7 | reported | E4 |
| 5.6 | CA_i = 1 if the initial decision was wrong and the AI advice was correct (whatever the final decision). CAIR_i = 1 if, in addition, the final decision is correct | Eq. 1, p. 7 | reported | E5 |
| 5.7 | IA_i = 1 if the initial decision was correct and the AI advice was incorrect. CSR_i = 1 if, in addition, the final decision is correct | Eq. 2, p. 7 | reported | E5 |
| 5.8 | RAIR = ΣCAIR / ΣCA; RSR = ΣCSR / ΣIA | Eq. 1–2, p. 7 | reported | E5 |
| 5.9 | RAIR and RSR were computed per participant (they are analysed with t-tests and SEM across participants) | §6.1–6.3, pp. 13–15 | inferred | — |
| 5.10 | How participants with ΣCA = 0 or ΣIA = 0 (an undefined ratio) were handled | — | not reported | — |
| 5.11 | Change in self-confidence = Σ over the 16 tasks of (confidence after advice − confidence before), per participant. Both on a 7-point scale ("How confident do you feel in your decision?") | §5.3, Eq. 5, p. 13 | reported | E11 |
| 5.12 | Trust: 4 items on a 7-point scale, adapted from validated scales; Cronbach's α = 0.89 | §5.3, p. 13 | reported | E11 |
| 5.13 | Human accuracy from initial decisions; AI-assisted accuracy from final decisions, over all 16 tasks | §5.3, p. 13 | reported | E11 |
| 5.14 | The measure applies to classification; the authors say it can be extended to regression (pointing to Petropoulos et al.) | §3.2, p. 6; §7, p. 17 | reported | E17 |

## 6. Analysis and results

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 6.1 | Condition comparisons: t-tests "after controlling for normality" | §6.1, p. 13 | reported | — |
| 6.2 | RAIR: control 29.59%, feature importance 38.87%; t = −1.95, p = 0.05 (described as significant). RSR: 71.87% vs 69.45%; t = 0.61, p = 0.54 (not significant). Standard errors about ±3 pp | §6.1–6.2, pp. 13–14; Table 3, p. 14; Fig. 6 | reported | E12 |
| 6.3 | Change in self-confidence: the text says it is significantly higher with explanations (t = −2.33, p = 0.02). Table 3 shows control 0.19 and feature importance 0.06 | §6.1, p. 13; Table 3, p. 14 | reported (text and table disagree; see issue 2) | E14 |
| 6.4 | Human accuracy (control 55.50%, FI 53.85%) and AI-assisted accuracy (53.94%, 56.30%) do not differ significantly between conditions. The human-to-AI-assisted change differs between conditions (FI +2.45 pp, control −1.56 pp; t = 2.29, p = 0.02) | §6.1, pp. 13–14; Table 3 | reported | — |
| 6.5 | CTP not reached: human–AI performance is not significantly different from human accuracy, and AI accuracy on the study items is 50%. So AR is not displayed | §6.2, p. 15 | reported | E13 |
| 6.6 | SEM: missing-data, outlier and normality checks; several variables non-normal, so the MLR estimator (robust SEs); logistic model for RAIR and RSR; lavaan 0.6-9 in R; good fit (Table 4) | §6.3, p. 15; Table 4 | reported | — |
| 6.7 | Supported: H1b, H2, H3b (each at p < 0.1 only), H5a, H5b (p < 0.01). Not supported: H1a, H3a, H4 | Table 5, p. 16; Fig. 7, p. 15 | reported | E14 |
| 6.8 | The effect of explanations on RAIR is "partially mediated" by change in confidence. The stated basis: the path from explanations to RAIR got weaker once change in confidence was included. No indirect-effect test is reported | §6.3, p. 16 | reported (claim); basis is thin | E15 |
| 6.9 | Explanations did not increase trust | §6.3, p. 16; Table 5 | reported | E15 |
| 6.10 | Exclusion reason: "failed manipulation check" on p. 12, but "failed our attention check" on p. 15. Final sample 199 | §5.2, p. 12; §6.3, p. 15 | reported (inconsistent; see issue 1) | E9 |
| 6.11 | Rationale for 16 tasks and 200 participants (no power analysis) | — | not reported | — |
| 6.12 | Pre-registration | — | not reported | — |

## 7. Boundaries and limitations relevant to reuse

| # | What the paper says | Locator | Status | Aditya ID |
| --- | --- | --- | --- | --- |
| 7.1 | CTP condition: CTP if RSR × IA > (1 − RAIR) × CA, where IA and CA are counts of instances in the test set. Assumes nothing changes in confirmation cases (footnote 7) | §7, p. 17 | reported | E16 |
| 7.2 | CTP needs complementarity potential: instances where the AI is better than the human and vice versa | §7, p. 17 | reported | — |
| 7.3 | Deception detection is hard: humans are only slightly above chance on this task, which makes AR difficult | §7, p. 17 | reported | E17 |
| 7.4 | Only one explanation type (feature importance) was tested | §7, p. 17 | reported | E17 |
| 7.5 | The sequential setup changes the task: doing the task alone first may reduce over-reliance and cause anchoring, which may explain the low RAIR. It is not always possible in real settings, so the measure is "an approximation" | §7, p. 17 | reported | E17 |
| 7.6 | Alternatives to a sequential setup: simulate the initial decision with a model trained on unaided human decisions, or use a latent-construct measure of reliance (Tejeda et al.) | §7, pp. 17–18 | reported | — |
| 7.7 | Future work: add learned knowledge as a mediator; test other explanation types (counterfactuals, global explanations) | §7, p. 18 | reported | E17 |
| 7.8 | Conclusion: AR is the next milestone after research on AI adoption and acceptance | §8, p. 18 | reported | E18 |

## Issues to settle against the PDF

These are places where the paper is unclear, inconsistent or silent. Check each one in the PDF, then write what you found in the "Aditya's finding" line.

1. **Exclusion reason.** "Manipulation check" (p. 12) vs "attention check" (p. 15). Is it the same participant described two ways?
   Aditya's finding:
2. **Change in self-confidence.** The text (p. 13) says explanations made people more confident, but Table 3 (p. 14) shows control 0.19 > feature importance 0.06. Eq. 5 is a sum over 16 tasks, while the table values look like per-task means. Which is right?
   Aditya's finding:
3. **"Significant" RAIR.** p = 0.05 in the t-test; only p < 0.1 in the SEM (Table 5). Note how strong the main result really is.
   Aditya's finding:
4. **Performance claim vs CTP.** p. 14 says explanations improve "overall performance", while p. 15 says CTP is not reached. Confirm these are two different comparisons: the change from initial to final accuracy, between conditions, vs the team compared with the best individual.
   Aditya's finding:
5. **Mediation.** Is there any formal mediation test, or only the weaker coefficient? (p. 16)
   Aditya's finding:
6. **Zero denominators.** Confirm nothing in the paper says how participants with no CA or no IA trials were handled.
   Aditya's finding:
7. **Same 16 reviews and order.** Confirm whether all participants saw the same reviews, and whether order was randomised.
   Aditya's finding:
8. **"Images".** p. 13 says accuracy is the share of correctly classified "images", although the task uses reviews. Likely a wording slip.
   Aditya's finding:

## What this means for the skill (our inference, not the paper's)

- The skill must require an independent initial judgment, and per-trial recording of initial decision, AI advice, final decision and reference answer (5.1–5.3, 5.8).
- Denominators are the weak point. With 8 incorrect-advice trials, a participant's IA count can be small or zero. The skill should ask how instances will be selected and how zero denominators will be handled (2.4, 2.7, 5.10).
- AI accuracy on the selected instances can differ a lot from overall accuracy (86% vs 50%). This changes what CTP means (2.3, 2.6, 6.5).
- Multi-class tasks create cases the paper excludes. The skill has to flag them (5.4).
- The sequential setup is itself a design choice with costs (7.5–7.6).
- Nothing about sample size, trial count or statistical tests should be copied by default (6.11).

## Sign-off

Checked against the PDF by:
Date:
Rows changed after checking (list the numbers):
