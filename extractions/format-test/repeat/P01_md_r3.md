# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: Not named in the instructions (copy supplied as paper.md, text converted from the PDF)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: Printed page numbers of this copy (1–21); they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code extraction subagent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (the paper reports one behavioural experiment) | 10–13 |
| Task | Participants classified hotel reviews as deceptive (fake) or genuine, first alone and then after AI advice; reviews from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | 10–12 |
| Participants | Prolific ("Prolific.co"); 200 participants run, 1 excluded, final N = 199 (Control = 100, Feature importance = 99) | 12–13, 15 |
| AI behaviour | Support Vector Machine, accuracy 86%; down-sampled AI performance on the 16 shown reviews 50% in both conditions; participants given "a general intuition of the AI but not ... specific performance information"; advice shown as a statement (e.g. "the AI predicts that the review is fake"), with or without LIME word-highlighting explanations | 11, 12, 15 |
| Design | Between-subject; 2 conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations) | 11 |
| Main measures | Relative AI reliance (RAIR), relative self-reliance (RSR), change in self-confidence, trust in the AI advisor, human accuracy, AI-assisted accuracy | 13 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | (1) Define appropriate reliance (AR) and develop a measurement concept (AoR); (2) analyse how explanations influence AoR and the achievement of AR states, including mediation via trust and self-confidence | Current research uses AR inconsistently (binary target state vs metric) and lacks a measurement concept; literature on explanations is ambiguous (some studies support AR, others report "blind trust") | 2, 5 | Reported |
| P01-1-02 | S1 | Independent variable | Provision of explanations of the AI advisor (feature importance vs none) | None given beyond the hypothesis rationales below | 8–11 | Reported |
| P01-1-03 | S1 | Dependent variables | The two AoR dimensions RAIR and RSR, treated separately | "both dimensions need to be treated differently as there are inherent differences between the RAIR and the RSR" | 8–9 | Reported |
| P01-1-04 | S1 | Mediators | Change in self-confidence and trust in the AI advisor | Lee and Moray discussed self-confidence and trust as predominant attitudes for reliance decisions | 9–10 | Reported |
| P01-1-05 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified | Explanations might help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; "Which effect exceeds the other is unclear" | 9 | Reported |
| P01-1-06 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | Explanations help the human derive and validate new knowledge; with correct advice, the convincing element of explanations would not have a negative effect | 9 | Reported |
| P01-1-07 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | The change in confidence after advice reflects a combination of self-assessment and the advisor's assessment; explanations should affect confidence after advice, not initial confidence | 10 | Reported |
| P01-1-08 | S1 | H3a | "An increased change in human self-confidence increases the relative self-reliance (RSR)." | Change in self-confidence hypothesised to correlate positively with discrimination capability | 10 | Reported |
| P01-1-09 | S1 | H3b | "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Same as H3a | 10 | Reported |
| P01-1-10 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial to building trust; psychological research shows explanations of humans increase trust | 10 | Reported |
| P01-1-11 | S1 | H5a | "Trust decreases the relative self-reliance (RSR)." | Over-trust can result in over-reliance on automation | 10 | Reported |
| P01-1-12 | S1 | H5b | "Trust increases the relative AI reliance (RAIR)." | "Since trust increases reliance it should also increase the RAIR" | 10 | Reported |
| P01-1-13 | S1 | Research model | All hypotheses combined in one research model (Fig. 4): H1b(+), H2(+), H3a(+), H3b(+), H4(+), H5a(-), H5b(+), H1a without sign | None given | 10–11 | Reported |
| P01-1-14 | all | Construct: reliance | Reliance defined as a behaviour (directly observable), distinct from trust as an attitude | Following [18, 45]; clarifies the role of trust | 5 | Reported |
| P01-1-15 | all | Construct: trust | Trust defined as a belief in the integrity, benevolence, trustworthiness and predictability of the AI advisor; focus on specific trust in the developed AI advisor | Following [15, 17, 21, 49] | 10 | Reported |
| P01-1-16 | all | Construct: confidence | Confidence defined as a person's degree of belief that their own decision is correct | Following [55, 77] | 10 | Reported |
| P01-1-17 | all | Scope: error types | Focus on the setting where a significant proportion of task instances exhibit systematic (not random) errors | With only random errors the solution is relatively simple (always or never rely depending on average performance) | 5 | Reported |
| P01-1-18 | all | Definition of AR (Eq. 4) | "Appropriate Reliance (AR) = 1, if P_H&AI > max(P_H, P_AI); 0, otherwise", with P_H&AI the performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance; "any tuple of RAIR and RSR that leads to CTP is considered AR" | Objective-oriented perspective; AR defined with respect to performance following Talone and Wang and Yin | 8 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine | None given for choosing this task; later it is noted that deception detection of digital information is often done in online communities (in the context of crowd workers) | 10, 12 | Reported |
| P01-2-02 | S1 | Data set | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews created by crowd-workers, giving ground-truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | Instance selection | From a test set of 32 reviews, stratified sampling selects four reviews from each confusion-matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment, giving 16 reviews per participant | "to isolate the effects of discriminating AI advice"; "allows us to ensure a high-performing AI that should provide good explanations but also the potential for incorrect AI advice" | 12 | Reported |
| P01-2-04 | S1 | Same instances across conditions | In each condition participants are provided with 16 reviews; the paper does not state whether all participants saw the same 16 reviews | None given | 12 | Inferred (unsure): the sampling description implies one fixed set of 16 drawn from the 32-review test set, but this is not stated |
| P01-2-05 | S1 | AI model and accuracy | Support Vector Machine with accuracy of 86%; the data on which 86% was measured is not stated | Performance similar to related literature [42] | 11 | Reported |
| P01-2-06 | S1 | AI accuracy on shown instances | "The down-sampled AI performance is 50 % for both conditions" | None given | 15 | Reported |
| P01-2-07 | S1 | Relation between 86% and 50% | The 50% follows from selecting four instances from each confusion-matrix class (8 correct, 8 incorrect of 16) | Not stated as such by the paper | 12, 15 | Inferred: two TP/TN classes x 4 = 8 correct out of 16 |
| P01-2-08 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to their computed influence on the AI's decision, with direction of effect and three effect sizes, following Lai et al. [42] | LIME is "the most common one for textual data"; highlighting is a common technique for textual data; described as "state-of-the-art" | 11 | Reported |
| P01-2-09 | S1 | Interface | Two-step interface (Fig. 5): step 1 review text alone; step 2 review with AI advice (and highlights in the feature importance condition); design adapted from Lai et al. [42] | None given | 11 | Reported |
| P01-2-10 | S1 | Advice format (control) | Simple AI advice statement, e.g. "the AI predicts that the review is fake" | None given | 12 | Reported |
| P01-2-11 | S1 | Class balance | Both classes equally distributed | Given as the reason for using accuracy as performance measure | 13 | Reported |
| P01-2-12 | S1 | Human baseline difficulty | Humans on average perform only slightly better than chance on this hotel review task (citing [42]); observed human accuracy 55.50% (control) and 53.85% (feature importance) | None given | 14, 17 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment, between-subject design | None given | 11 | Reported |
| P01-3-02 | S1 | Control condition | Human receives AI advice without feature importance explanations | None given | 11 | Reported |
| P01-3-03 | S1 | Treatment condition | Feature importance condition: AI advice plus LIME word-highlighting explanations | None given | 11 | Reported |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to the condition groups; method of randomisation not described | "To control for internal validity" | 12 | Reported |
| P01-3-05 | S1 | Condition-specific introduction | Both groups receive an introduction to the task and either to the AI alone or to the AI including feature importance | None given | 12 | Reported |
| P01-3-06 | S1 | Controlled factors | Same task, number of reviews (16), training (2 tasks), payment scheme and sequential procedure in both conditions | None given | 12 | Inferred: the procedure is described once for "both condition groups" |
| P01-3-07 | S1 | Covariates | Demographics (age, gender, education) collected; not reported as covariates in any analysis | None given | 12–13 | Reported |
| P01-3-08 | S1 | Group sizes | Control = 100, Feature importance = 99 | None given | 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited on "Prolific.co" | None given; authors note crowd workers might limit generalizability, but deception detection of digital information is often done in online communities | 12 | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria reported | None given | 12 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants; no justification given | None given | 12 | Reported |
| P01-4-04 | S1 | Exclusions | One participant excluded in the feature importance condition. Page 12: "because of a failed manipulation check". Page 15: "one participant failed our attention check" | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Final sample | 199 (Control = 100, Feature importance = 99) | None given | 13, 15 | Reported |
| P01-4-06 | S1 | Attention check | Experiment starts with an attention control question asking participants to state the colour of grass | None given | 12 | Reported |
| P01-4-07 | S1 | Manipulation check | A "failed manipulation check" is named as the exclusion reason; the content of any manipulation check is not described | None given | 12 | Reported |
| P01-4-08 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count | "To incentivize the participants" | 12 | Reported |
| P01-4-09 | S1 | Bonus basis | Bonus per correct decision; the paper does not say whether the initial, the revised decision, or both count | None given | 12 | Reported |
| P01-4-10 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other | None given | 13 | Reported |
| P01-4-11 | S1 | Data quality checks | No missing data and no outliers observed | None given | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question; random assignment; introduction to task and AI (with or without feature importance); 2 training tasks with feedback; 16 main tasks; then trust and demographic questions | None given | 12 | Reported |
| P01-5-02 | S1 | Sequential (JAS) decision | For each main task: classify review alone (step 1) with confidence rating; then receive AI advice (with or without explanations) (step 2); then may change the initial decision and give a new self-confidence rating | Following the judge-advisor system paradigm; without the initial decision it is not traceable how the human would have decided without AI advice; "For the AoR measurement concept, sequential task processing is essential" | 6, 12 | Reported |
| P01-5-03 | S1 | Description of step 1 | The text says the human "classifies whether the review is deceptive or genuine" and then "Then the participant is asked to classify the review and provide a confidence rating" | None given | 12 | Inferred (unsure): read as a single initial classification plus confidence, but the wording describes classification twice |
| P01-5-04 | S1 | Training | Two training tasks to familiarise participants with the task, the AI and (depending on condition) its explanations | To familiarise participants with the task and the AI | 12 | Reported |
| P01-5-05 | S1 | Feedback | Feedback on the two training tasks; no feedback on performance during the 16 main tasks | None given | 12 | Reported |
| P01-5-06 | S1 | AI performance information | Participants given a general intuition of the AI but not specific performance information | None given | 12 | Reported |
| P01-5-07 | S1 | Trial order | Order of the 16 reviews within a participant not reported | None given | 12 | Reported |
| P01-5-08 | all | Reliance outcome categories | Four reliance outcomes on cases where initial human decision and AI advice differ: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance) | Clusters of AI reliance vs self-reliance, split by correct/incorrect final decision | 6–7 | Reported |
| P01-5-09 | all | Exclusion of confirmation cases | Cases where the initial human decision and the AI advice are the same (four of eight combinations) are excluded from the reliance measure | (1) If the same decision is made in all three steps, AI vs self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether it is a reliance outcome (more human-AI collaboration, beyond scope) | 6 | Reported |
| P01-5-10 | all | RAIR formula (Eq. 1) | "Relative AI reliance (RAIR) = ∑_{i=0}^{N} CAIR_i / ∑_{i=0}^{N} CA_i". CAIR_i is one if the original human decision was wrong, the AI recommendation correct and the human decision after advice correct, zero otherwise; CA_i is one if the original human decision was wrong and the AI advice correct, regardless of the final decision, zero otherwise | To measure cases in which humans rightfully change their mind to follow correct advice | 6–7 | Reported |
| P01-5-11 | all | RSR formula (Eq. 2) | "Relative self-reliance (RSR) = ∑_{i=0}^{N} CSR_i / ∑_{i=0}^{N} IA_i". CSR_i is one if the initial human decision was correct, the AI advice incorrect and the decision after advice correct; IA_i is one if the initial human decision was correct and the AI advice incorrect | To measure relative correct self-reliance in the presence of incorrect AI advice | 7 | Reported |
| P01-5-12 | all | AoR (Eq. 3) | "Appropriateness of Reliance (AoR) = (RSR; RAIR)"; ranges 0 to 1 on both dimensions; RSR and RAIR of 1 is "optimal AoR". The text calls it "the tuple of RAIR and RSR" while Eq. 3 lists RSR first | Optimal AoR described as a theoretical goal | 7 | Reported |
| P01-5-13 | all | Index range in formulas | Task T defined as N instances, but sums in Eq. 1 and Eq. 2 run from i=0 to N | None given | 6–7 | Inferred (unsure): copied as written; the index range may be a typographical issue in the paper |
| P01-5-14 | S1 | Change in self-confidence (Eq. 5) | "Change in self-confidence = ∑_{i=1}^{16} Conf_{H2,i} − Conf_{H,i}", measured for all task instances per participant. Conf_H is self-confidence doing the task alone; Conf_H2 is self-confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?") | Hypothesised that the change in confidence matters more than the absolute level | 10, 13 | Reported |
| P01-5-15 | S1 | Change in self-confidence: sum vs mean | Eq. 5 defines a sum over 16 instances; Table 3 reports values of 0.19 (SD 0.42) and 0.06 (SD 0.35) | None given | 13–14 | Inferred (unsure): the reported magnitudes suggest an average per instance rather than a sum, but the paper does not say |
| P01-5-16 | S1 | Trust instrument | Trust in the AI advisor measured as a latent construct on a 7-point Likert scale with four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89; collected after the classification tasks | "The original scales were validated." | 12, 13 | Reported |
| P01-5-17 | S1 | Accuracy measures | Task performance as accuracy ("percentage of correctly classified images"); human accuracy from the initial decision across all 16 instances; AI-assisted accuracy from the revised decision after AI advice | Accuracy used "As both classes are equally distributed" | 13 | Reported |
| P01-5-18 | S1 | Wording of accuracy unit | Accuracy described as the percentage of correctly classified "images" although the task items are hotel reviews | None given | 13 | Reported (inconsistent) |
| P01-5-19 | S1 | Demographics | Collected after the hotel review classifications | None given | 12 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition comparisons | t-tests "after controlling for normality" comparing conditions on RAIR, RSR, change in confidence, AI-assisted and human accuracy, and on the difference between human and AI-assisted accuracy | None given | 13–14 | Reported |
| P01-6-02 | S1 | Unit of analysis | Participant level: RAIR, RSR, change in self-confidence and accuracy computed per participant and compared across conditions; SEM on N = 199 | None given | 13–15 | Inferred: change in self-confidence is stated as "per participant"; the SEM sample of 199 implies participant-level RAIR and RSR, but this is not stated for RAIR/RSR |
| P01-6-03 | S1 | Handling repeated trials | The 16 trials per participant are aggregated into participant-level ratios (RAIR, RSR), sums (change in self-confidence) and accuracy; no trial-level model reported | None given | 6–7, 13 | Inferred: follows from the measure definitions |
| P01-6-04 | S1 | Normality checks | Shapiro's test indicates several variables of interest deviate significantly from normal distributions | Given as the reason for the robust estimator | 15 | Reported |
| P01-6-05 | S1 | Normality: t-test vs SEM | t-tests reported "after controlling for normality" (p. 13), while Shapiro's test shows several variables deviate from normality (p. 15); the paper does not say how this was handled for the t-tests | None given | 13, 15 | Reported (inconsistent) (unsure) |
| P01-6-06 | S1 | AR / CTP evaluation | AR assessed by checking whether CTP is reached: compare individual human accuracy and AI performance (50%) with human-AI team performance | Follows the AR definition (Eq. 4) | 15 | Reported |
| P01-6-07 | S1 | SEM pre-checks | Before fitting SEM: missing data analysis, outlier detection, normality test, choice of estimator | None given | 15 | Reported |
| P01-6-08 | S1 | SEM estimator | MLR estimator (robust standard errors and scaled test statistics) | Several variables deviate from normality | 15 | Reported |
| P01-6-09 | S1 | SEM model | Logistic model in the Lavaan package, version 0.6-9, in R; dependent variables RAIR and RSR | "Since these dependent variables are between 0 and 1" | 15 | Reported |
| P01-6-10 | S1 | Model fit criteria | χ² > 0.05 [7]; RMSEA < 0.05; CFI > 0.96; TLI > 0.95; SRMR < 0.08 [30] | Citations to [7] and [30] | 15 | Reported |
| P01-6-11 | S1 | Model fit values | χ² 0.083, RMSEA 0, CFI 1, TLI 1.02, SRMR 0.02; described as "excellent overall fit" | None given | 15 | Reported |
| P01-6-12 | S1 | Mediation | Partial mediation of explanations -> RAIR by change in confidence concluded because "the absolute strength of the relationship also decreased with including the change in confidence"; no formal indirect-effect test reported | None given | 16 | Reported |
| P01-6-13 | S1 | Significance thresholds | SEM: ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1; hypotheses with ★ (p < 0.1) marked "supported". t-test result t = −1.95, p = 0.05 described as significant | None given | 13–16 | Reported |
| P01-6-14 | S1 | Multiple comparisons | No correction for multiple comparisons reported | None given | 13–16 | Reported |
| P01-6-15 | S1 | Reported statistics in SEM | z-values and standardized regression coefficients per path (Table 5) | None given | 16 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Explanations increase RAIR | RAIR 29.59% (control) vs 38.87% (feature importance), t = −1.95, p = 0.05; SEM H1b z = 1.73, β = 0.08★ (supported) | Authors suggest explanations may increase people's knowledge of the task | 13–14, 16 | Reported |
| P01-7-02 | S1 | Null effect on RSR | RSR 71.87% (control) vs 69.45% (feature importance), t = 0.61, p = 0.54; SEM H1a z = 0.04, β = −0.03 (not supported) | Authors: the claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks"; new techniques needed to distinguish incorrect advice | 14, 16–17 | Reported |
| P01-7-03 | S1 | RAIR not from more reliance overall | Authors state RAIR did not increase simply through relying more often on AI advice, as this would also have reduced RSR significantly | As stated | 14 | Reported |
| P01-7-04 | S1 | Under-reliance | RAIR of 29.59% in control described as "a severe share of under-reliance on AI"; authors suggest the sequential setup's anchoring may have caused the overall low RAIR | Possible anchoring effect from the sequential setup | 14, 17 | Reported |
| P01-7-05 | S1 | No CTP, no AR | Down-sampled AI performance 50%; human-AI team performance not significantly different from human accuracy; CTP not reached, so AR not displayed | None given | 15 | Reported |
| P01-7-06 | S1 | Accuracy differences | Neither AI-assisted nor human accuracy differs significantly between conditions; the difference between human and AI-assisted accuracy is significant (feature importance = 2.45 pp; control = −1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-7-07 | S1 | Accuracy levels near chance | AI-assisted accuracy 53.94% (control), 56.30% (feature importance); human accuracy 55.50% (control), 53.85% (feature importance) | Deception detection is difficult for humans | 14, 17 | Reported |
| P01-7-08 | S1 | Change in self-confidence: direction | Text: change in confidence significant (t = −2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 z = 2.30, β = 0.13★ (supported). Table 3: change in self-confidence 0.19 (SD 0.42) in control vs 0.06 (SD 0.35) in feature importance, i.e. lower with explanations | None given | 13–14, 16 | Reported (inconsistent) |
| P01-7-09 | S1 | Change in confidence and RAIR / RSR | H3b supported (z = 1.84, β = 0.11★); H3a not supported (z = 0.02, β = 0.00); effect of explanations on RAIR partially mediated by change in confidence | None given | 16 | Reported |
| P01-7-10 | S1 | No effect of explanations on trust | H4 not supported (z = −0.21, β = −0.04); trust 4.45 (SD 1.17) control vs 4.4 (SD 1.18) feature importance | Prior research shows it depends on many confounding factors | 14, 16–17 | Reported |
| P01-7-11 | S1 | Trust affects both dimensions | H5a supported (Trust -> RSR z = −3.08, β = −0.05★★★); H5b supported (Trust -> RAIR z = 3.19, β = 0.06★★★) | None given | 16 | Reported |
| P01-7-12 | S1 | Earlier pretest | Footnote: an earlier study by the team [63] found initial signs of a reduced RSR in a pretest; this larger study shows the effect is not significant | None given | 16 | Reported |
| P01-7-13 | all | CTP condition (Eq. 6) | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise", with IA the number of instances where the human is initially correct and receives incorrect advice, CA the number where the human is initially incorrect and receives correct advice; footnote: provided nothing changes in cases where initial decision and AI advice are the same | The gain through human involvement must exceed the loss from discounting correct AI advice | 17 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could study professional deception detection screening services | As stated | 12 | Reported |
| P01-8-02 | S1 | Task difficulty | Deception detection is difficult for humans; humans perform only slightly better than chance on this task, which makes AR difficult since discrimination requires domain knowledge | As stated | 17 | Reported |
| P01-8-03 | S1 | Choice of explanations | Generalizability limited by the choice of explanation (feature importance); other types (counterfactuals, global explanations) should be evaluated | Authors deliberately chose "the most modern form of explanation to maximize the impact of our results" | 17–18 | Reported |
| P01-8-04 | all | Classification only | The concept is limited to classification tasks; extension to regression mentioned (Petropoulos et al.) | As stated | 6, 17 | Reported |
| P01-8-05 | all | Sequential setup changes the task | Doing the task alone first may prepare the human mentally and change reactions; may reduce over-reliance; may induce anchoring that limits taking the AI into account, possibly causing the low RAIR | Citing [9] | 17 | Reported |
| P01-8-06 | all | Real-world feasibility | Sequential tasks with AI advice may not always be possible or desired in real-world settings; the measurement is an approximation of real human behaviour | As stated | 17 | Reported |
| P01-8-07 | all | Alternatives to sequential setup | Simulating a human model from human-only data to approximate the initial decision (also an approximation); a latent construct for reliance [70]; future work should compare approaches | As stated | 17–18 | Reported |
| P01-8-08 | all | Confirmation and collaboration cases out of scope | Cases where final decision differs from both initial decision and advice are relevant to CTP but beyond the scope | As stated | 6 | Reported |
| P01-8-09 | all | Optimal AoR unreachable | Optimal AoR is most likely a theoretical goal; random errors reduce AoR as they cannot be discriminated | As stated | 7 | Reported |
| P01-8-10 | S1 | Learned knowledge not measured | Future work could add newly learned knowledge as a mediator, measured by human-alone task instances before and after collaborating with AI | Improvement in RAIR depends on the human's knowledge gain | 18 | Reported |
| P01-8-11 | S1 | Limited scope | Experiment described as "conducted in a limited scope" | As stated | 16 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or reason given | 12–13 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only the platform (Prolific) is named | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded; reason given as failed manipulation check (p. 12) and as failed attention check (p. 15); no general exclusion criteria stated | 12, 15 | Reported |
| P01-9-04 | Attention or manipulation checks | Attention question on the colour of grass at the start; a manipulation check is mentioned but not described | 12, 15 | Reported |
| P01-9-05 | Payment and the basis of any bonus | Base 5.83 Euro plus 12 Cents per correct decision; training classifications excluded | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups; randomisation mechanism not described | 12 | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated | 11–12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from a 32-review test set: four per confusion-matrix class, two positive and two negative sentiment | 12 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data set split not stated); down-sampled performance on the shown instances 50% | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants given a general intuition of the AI but not specific performance information | 12 | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no performance feedback during the 16 main tasks | 12 | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Change in self-confidence stated as per participant; for other measures participant level is implied (SEM N = 199) but not stated | 13, 15 | Reported |
| P01-9-13 | Handling of repeated measures within participants | Aggregation into participant-level ratios and sums follows from the measure definitions; no explicit statement on handling repeated trials | 6–7, 13–15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | No correction mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | Not mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | Not mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | Not mentioned | 1–18 | Not reported |
