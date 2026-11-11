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
