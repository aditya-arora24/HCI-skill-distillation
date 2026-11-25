# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: papers/extraction/<file>.pdf (repository file name not given to the extractor; the copy was supplied as paper.pdf)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: printed page numbers of this copy (1–21, centred at the foot of each page); they match the PDF page numbers
Extracted by: Claude Opus 5.5, Claude Code (agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (the paper reports one experiment) | 10–13 |
| Task | Participants classified hotel reviews as deceptive ("fake") or genuine, first alone and then after receiving AI advice; reviews drawn from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | 10–12 |
| Participants | Recruited on Prolific ("Prolific.co"); 200 participants ran the experiment, one excluded, final N = 199 (Control = 100, Feature importance = 99) | 12–13, 15 |
| AI behaviour | Support Vector Machine with an accuracy of 86%; the 16 shown reviews were sampled four per confusion-matrix class, and the "down-sampled AI performance is 50 % for both conditions"; participants were not given specific performance information; advice was a statement such as "the AI predicts that the review is fake", with or without LIME feature-importance word highlighting | 11–12, 15 |
| Design | Between-subject online experiment, two conditions (control: AI advice without explanations; feature importance: AI advice with LIME feature-importance explanations); within each participant, a sequential two-step decision per review | 11–12 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); appropriate reliance (AR) via complementary team performance; change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy; demographics | 7–8, 12–13 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | (1) Define appropriate reliance (AR) and develop a measurement concept (AoR); (2) analyse how the provision of explanations influences AoR and the achievement of AR states, including mediating constructs (trust, self-confidence) | Current research uses AR inconsistently (binary target state vs metric) and findings on explanations are ambiguous (some support AR, others cause "blind trust") | 2–3, 5 | Reported |
| P01-1-02 | all | Scope of error type | The paper focuses on the setting where a significant proportion of task instances exhibit systematic (identifiable) AI errors, not only random errors | With only random errors the solution is "relatively simple" (always rely if AI better on average, never if worse) | 5 | Reported |
| P01-1-03 | S1 | Dependent variables | RAIR and RSR, the two dimensions of AoR, treated as separate dependent variables with separate hypotheses | "there are inherent differences between the RAIR and the RSR" | 8–9 | Reported |
| P01-1-04 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified | Explanations might help detect incorrect advice ([6]) but may also be read as a sign of competence and increase over-reliance ([9]); "Which effect exceeds the other is unclear" | 9 | Reported |
| P01-1-05 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." Predicted positive | To increase RAIR, people who were initially wrong need to extend and validate their knowledge; explanations inspire and validate new knowledge; with correct advice the convincing element of explanations would not have a negative effect (illustrated with Fig. 3, dog/rat example) | 9 | Reported |
| P01-1-06 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." Predicted positive | Change in confidence after seeing advice reflects the combination of self-assessment and the AI advisor's assessment; explanations should not influence initial confidence but confidence after seeing advice | 10 | Reported |
| P01-1-07 | S1 | H3a | "An increased change in human self-confidence increases the relative self-reliance (RSR)." Predicted positive | The change in self-confidence is hypothesised to correlate positively with discrimination capability | 10 | Reported |
| P01-1-08 | S1 | H3b | "An increased change in human self-confidence increases the relative AI reliance (RAIR)." Predicted positive | Same as H3a | 10 | Reported |
| P01-1-09 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." Predicted positive | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust | 10 | Reported |
| P01-1-10 | S1 | H5a | "Trust decreases the relative self-reliance (RSR)." Predicted negative | Over-trust can result in over-reliance on automation, so it should decrease RSR | 10 | Reported |
| P01-1-11 | S1 | H5b | "Trust increases the relative AI reliance (RAIR)." Predicted positive | Trust increases reliance, so it should also increase RAIR | 10 | Reported |
| P01-1-12 | S1 | Trust construct | Trust defined as a belief in the integrity, benevolence, trustworthiness, and predictability of the AI advisor; the study focuses on trust in the specific developed AI advisor (not AI in general or instance-level trust) | None given beyond citing [15, 17, 21, 49] | 10 | Reported |
| P01-1-13 | S1 | Confidence construct | Confidence defined as a person's degree of belief that their own decision is correct; the study uses change in self-confidence rather than absolute level | Authors hypothesise the absolute level "plays a minor role" compared with the change after seeing AI advice | 10 | Reported |
| P01-1-14 | S1 | Research model | All hypotheses combined into one integrated research model (Fig. 4): Explanations → change in self-confidence and trust → RAIR and RSR, plus direct paths Explanations → RAIR (H1b) and → RSR (H1a) | None given | 10–11 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine | None given for the choice of task; on crowd workers, the authors note deception detection of digital information is often done in online communities | 10, 12 | Reported |
| P01-2-02 | S1 | Data set | Ott et al. [52, 53] data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews were created by crowd-workers, which gives the ground truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | Instance selection | A test set of 32 reviews; stratified sampling selects four reviews of each confusion-matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant | "to isolate the effects of discriminating AI advice"; "allows us to ensure a high-performing AI that should provide good explanations but also the potential for incorrect AI advice" | 12 | Reported |
| P01-2-04 | S1 | Same instances across participants | The paper does not say whether every participant saw the same 16 reviews or a fresh sample; it says "In each condition, participants are provided with 16 reviews" | None given | 12 | Reported (unsure) |
| P01-2-05 | S1 | AI model and accuracy | Support Vector Machine with an accuracy of 86%; the paper does not state on which data the 86% was computed | 86% is "similar to the performance in related literature [42]" | 11 | Reported |
| P01-2-06 | S1 | Accuracy experienced by participants | "The down-sampled AI performance is 50 % for both conditions" (follows from 8 of 16 shown reviews being TP/TN and 8 being FP/FN) | None given | 12, 15 | Reported |
| P01-2-07 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to their computed influence on the AI's decision, with direction of effect, and values split into three effect sizes following Lai et al. [42] | LIME chosen "as it is the most common one for textual data"; described as "state-of-the-art"; in Limitations, chosen "deliberately ... the most modern form of explanation to maximize the impact of our results" | 11, 17 | Reported |
| P01-2-08 | S1 | Interface | Two-step interface (Fig. 5): Step 1 shows the plain review ("Please determine if the review below is genuine or fake."); Step 2 shows "Now again but with the help of an AI.", the AI prediction ("The AI predicts that the below review is fake.") and, in the feature importance condition, a colour scale from Fake to Genuine ("The darkness shows the degree of the association with the two categories.") with highlighted words. Interface design adapted from Lai et al. [42] | None given | 11 | Reported |
| P01-2-09 | S1 | Advice in control condition | A simple AI advice statement, e.g. "the AI predicts that the review is fake", without explanations | None given | 12 | Reported |
| P01-2-10 | S1 | Class balance | Both classes are equally distributed | Given as the reason accuracy is used as the performance measure | 13 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with a between-subject design, two conditions | None given | 11 | Reported |
| P01-3-02 | S1 | Control (baseline) | Human receives AI advice without feature importance explanations | None given | 11 | Reported |
| P01-3-03 | S1 | Treatment | Feature importance condition: AI advice plus LIME feature-importance explanations | None given | 11–12 | Reported |
| P01-3-04 | S1 | No no-AI condition | There is no condition without AI advice; human-alone performance is taken from the initial (pre-advice) decision in both conditions | Sequential design records how the human would have decided without AI advice | 6, 11, 13 | Inferred: only two conditions are named (p.11) and human accuracy is computed from the initial decision (p.13) |
| P01-3-05 | S1 | Within-participant sequence | Each review is decided twice: first alone, then after AI advice (with or without explanation), with the option to change the decision | Following the judge-advisor system paradigm, to measure appropriateness "in a more narrow sense" and keep track of how the human would have decided without advice; "For the AoR measurement concept, sequential task processing is essential" | 6, 12 | Reported |
| P01-3-06 | S1 | Assignment | Participants randomly assigned to the condition groups | "To control for internal validity" | 12 | Reported |
| P01-3-07 | S1 | Controlled factors in materials | Same sampling of confusion-matrix classes and sentiment in both conditions; down-sampled AI performance 50% in both conditions | Sampling: see P01-2-03 | 12, 15 | Reported |
| P01-3-08 | S1 | Covariates | No covariates are reported in the analysis; demographic variables are collected but not used in reported models | None given | 12–13, 15 | Inferred: the SEM (Fig. 7, Table 5) contains only explanations, change in self-confidence, trust, RAIR and RSR |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited via the platform "Prolific.co" | Authors note crowd workers might limit generalizability, "However, deception detection of digital information is often done in online communities" | 12 | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) are reported | None given | 12–13 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants; no power analysis or other justification given. Footnote 6 refers to an earlier pretest by the same team and says "this study with more participants shows that the effect is not significant in a larger sample" | None given | 12, 16 | Reported |
| P01-4-04 | S1 | Exclusions | One participant excluded, in the feature importance condition. Reason stated as "a failed manipulation check" (p.12) and as "one participant failed our attention check" (p.15) | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Final sample | 199 (Control = 100, Feature importance = 99); p.15 states "a final sample size of 199 for both conditions" | None given | 13, 15 | Reported |
| P01-4-06 | S1 | Attention check | Experiment starts with an attention control question asking participants to state the color of grass | None given | 12 | Reported |
| P01-4-07 | S1 | Manipulation check | A "failed manipulation check" is named as the exclusion reason, but no manipulation check is described | None given | 12 | Reported (unsure) |
| P01-4-08 | S1 | Payment and bonus | Base payment of 5.83 Euro plus an additional 12 Cents for every correct decision; the two training classifications do not count for the final evaluation. The paper does not say whether the bonus is for the initial decision, the final decision, or both | "To incentivize the participants" | 12 | Reported |
| P01-4-09 | S1 | Demographics | Age μ = 27.5, σ = 8.5; gender 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other (Table 2) | None given | 12–13 | Reported |
| P01-4-10 | S1 | Missing data and outliers | No missing data and no outliers observed (checked before SEM) | None given | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question → random assignment → introduction to the task and to either AI alone or AI with feature importance → two training tasks with feedback → 16 main tasks (sequential two-step) → trust questionnaire and demographic variables | None given | 12 | Reported |
| P01-5-02 | S1 | Information about the AI | Participants given "a general intuition of the AI but not with specific performance information" | None given | 12 | Reported |
| P01-5-03 | S1 | Training | Two training tasks to familiarise participants with the task, the AI and, depending on condition, its explanations; feedback given on the training tasks; training classifications do not count for the final evaluation | To familiarise participants with the task and the AI | 12 | Reported |
| P01-5-04 | S1 | Feedback in main tasks | No feedback on performance during the main tasks | None given | 12 | Reported |
| P01-5-05 | S1 | Trial procedure | For each review: read plain text without AI advice and classify deceptive or genuine, give a confidence rating; then receive AI advice (with or without explanation); then may change the initial decision and give a new self-confidence assessment | "This sequential two-step decision-making allows us to measure AoR" | 12 | Reported |
| P01-5-06 | S1 | Order of trials | The order of the 16 reviews (fixed, randomised or counterbalanced) is not reported | None given | 12 | Reported |
| P01-5-07 | all | Reliance outcomes | Four reliance outcomes from Fig. 1: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance). Cases where the initial human decision and AI advice agree are excluded from the reliance measure | Exclusion of agreement cases: (1) if the same decision is made in all three steps it is impossible to objectively measure whether AI or self-reliance was present; (2) if the final decision differs from both advice and initial decision, it is questionable whether it is a reliance outcome (more human-AI collaboration, out of scope) | 6–7 | Reported |
| P01-5-08 | all | RAIR formula | "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the human decision after receiving the AI recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision, zero otherwise | None given beyond the construct definition | 7 | Reported |
| P01-5-09 | all | RSR formula | "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the human decision after receiving AI advice is correct. IA_i is one if the initial human decision for task instance i was correct and the AI advice was incorrect | None given beyond the construct definition | 7 | Reported |
| P01-5-10 | all | AoR | "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3); ranges between 0 and 1 on both dimensions; RSR = RAIR = 1 is called "optimal AoR" | None given | 7 | Reported |
| P01-5-11 | all | AR definition | "Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} the performance after receiving AI advice, P_H the individual human performance and P_AI the individual AI performance | Objective-oriented perspective focusing on performance, following Talone [69] and Wang and Yin [74] | 8 | Reported |
| P01-5-12 | all | CTP condition | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), where IA is the total number of task instances in a test set where the human is initially correct and receives incorrect advice and CA the number where the human is initially incorrect and receives correct advice; footnote 7: "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." | To reach CTP the gain through human involvement must exceed the loss through discounting correct AI advice | 17 | Reported |
| P01-5-13 | S1 | Change in self-confidence | "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2}, i − Conf_{H}, i" (Eq. 5), measured for all task instances per participant; Conf_H is self-confidence when doing the task alone, Conf_H2 after receiving AI advice | None given | 13 | Reported |
| P01-5-14 | S1 | Confidence instrument | 7-point Likert scale, "How confident do you feel in your decision?", collected at both steps of every main task | None given | 12–13 | Reported |
| P01-5-15 | S1 | Trust instrument | Subjective latent construct, 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89 (high); "The original scales were validated." Collected after the main tasks | None given | 12–13 | Reported |
| P01-5-16 | S1 | Accuracy measures | Task performance measured as accuracy, described as "the percentage of correctly classified images" (the task uses text reviews). Human accuracy from the initial decision across all 16 task instances; AI-assisted accuracy from the revised decision after AI advice | Accuracy used "As both classes are equally distributed" | 13 | Reported (inconsistent): "images" (p.13) vs hotel reviews as stimuli (pp.10–12) |
| P01-5-17 | S1 | Demographics | Demographic variables collected after the hotel review classification | None given | 12 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition comparisons | t-tests "after controlling for normality" comparing conditions on descriptive outcomes (RAIR, RSR, change in confidence, accuracies) | None given | 13–14 | Reported |
| P01-6-02 | S1 | Within-condition performance comparison | Difference between human and AI-assisted performance compared between conditions (feature importance = 2.45 pp; control = −1.56 pp; t = 2.29, p = 0.02); also AI-assisted (team) accuracy compared with human accuracy and down-sampled AI performance to judge CTP/AR | AR defined via CTP (Eq. 4) | 13–15 | Reported |
| P01-6-03 | S1 | Unit of analysis | Participant level: per-participant RAIR, RSR, change in confidence and trust are compared across conditions and entered into the SEM (N = 199) | None given | 13, 15 | Inferred: change in confidence is computed "per participant" (p.13) and the SEM sample size is 199 participants (p.15); RAIR/RSR per participant is not stated directly |
| P01-6-04 | S1 | Handling of repeated trials | The 16 trials per participant are aggregated into per-participant ratios (RAIR, RSR) and a sum (change in confidence); no trial-level or mixed model reported | None given | 7, 13 | Inferred: follows from Eqs. 1, 2 and 5 and the participant-level analyses |
| P01-6-05 | S1 | SEM | Structural Equation Modelling to test the full research model including mediations | To test the hypothesised research model beyond the direct effects | 13, 15 | Reported |
| P01-6-06 | S1 | Pre-SEM checks | Missing data analysis, outlier detection, test for normality, selection of an estimator; Shapiro's test shows several variables deviate significantly from normal | None given | 15 | Reported |
| P01-6-07 | S1 | Estimator | MLR estimator (robust standard errors and scaled test statistics) | Because several variables deviate from normality | 15 | Reported |
| P01-6-08 | S1 | Model and software | Logistic model in the Lavaan package, version 0.6-9, in R | "Since these dependent variables are between 0 and 1" | 15 | Reported |
| P01-6-09 | S1 | Model fit | Table 4: χ2 0.083 (criterion > 0.05), RMSEA 0 (< 0.05), CFI 1 (> 0.96), TLI 1.02 (> 0.95), SRMR 0.02 (< 0.08); described as "an excellent overall fit" | Criteria cited from [7] and [30] | 15 | Reported |
| P01-6-10 | S1 | Significance thresholds | t-test with p = 0.05 reported as significant; SEM significance levels ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1, and paths at ★ (p < 0.1) are reported as "supported" | None given | 13–16 | Reported |
| P01-6-11 | S1 | Mediation | Partial mediation of the explanations → RAIR effect by change in confidence concluded because "the absolute strength of the relationship also decreased with including the change in confidence"; no formal indirect-effect test reported | None given | 16 | Reported |
| P01-6-12 | S1 | Multiple comparisons | No correction for multiple comparisons reported | None given | 13–16 | Reported |
| P01-6-13 | S1 | Reported statistics | Table 5 reports z-values and standardized regression coefficients per hypothesis | None given | 16 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Descriptives | Table 3. Control: RAIR 29.59%, RSR 71.87%, trust 4.45 (1.17), change in self-confidence 0.19 (0.42), AI-assisted accuracy 53.94%, human accuracy 55.50%. Feature importance: RAIR 38.87%, RSR 69.45%, trust 4.4 (1.18), change in self-confidence 0.06 (0.35), AI-assisted accuracy 56.30%, human accuracy 53.85% | None given | 14 | Reported |
| P01-7-02 | S1 | Explanations increase RAIR | RAIR significantly higher with explanations (29.59% ±3pp to 38.87% ±3pp; t = −1.95, p = 0.05); SEM H1b z = 1.73, β = 0.08, ★ (p < 0.1), "supported" | Authors suggest explanations increase people's knowledge of the task | 13–16 | Reported |
| P01-7-03 | S1 | Null effect on RSR | RSR not significantly different (71.87% vs 69.45%, t = 0.61, p = 0.54); SEM H1a z = 0.04, β = −0.03, not supported. Authors: RAIR "is not increased simply by relying more often on AI advice, as this would have also reduced the RSR significantly" | None given | 14–16 | Reported |
| P01-7-04 | S1 | Under-reliance | Control RAIR of 29.59% interpreted as "a severe share of under-reliance on AI"; authors suggest the sequential setup's anchoring effect "could have led to the overall low RAIR" | Anchoring from the sequential setup [9] | 14, 17 | Reported |
| P01-7-05 | S1 | Change in confidence direction | Text: change in confidence significantly different (t = −2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 z = 2.30, β = 0.13 ★, supported. Table 3 lists change in self-confidence as 0.19 (control) and 0.06 (feature importance), i.e. lower in the explanation condition | None given | 13–14, 16 | Reported (inconsistent) |
| P01-7-06 | S1 | Accuracy | Neither AI-assisted nor human accuracy differs significantly between conditions; the human-to-AI-assisted difference differs between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02), which the authors read as explanations improving overall performance | None given | 13–14 | Reported |
| P01-7-07 | S1 | CTP / AR not reached | Down-sampled AI performance 50% in both conditions; human-AI team performance "not significantly different from the human accuracy", so CTP not reached and AR not displayed; "Further means would be necessary to reach AR." (p.15). p.13–14 reports the human vs AI-assisted difference as significant when compared between conditions | None given | 13–15 | Reported |
| P01-7-08 | S1 | No effect on trust | Explanations had no effect on trust (H4 z = −0.21, β = −0.04, not supported) | Authors note prior research shows this depends on many confounding factors | 16–17 | Reported |
| P01-7-09 | S1 | Trust effects | Trust decreases RSR (H5a z = −3.08, β = −0.05 ★★★) and increases RAIR (H5b z = 3.19, β = 0.06 ★★★) | None given | 16 | Reported |
| P01-7-10 | S1 | Confidence effects | Change in confidence → RAIR supported (H3b z = 1.84, β = 0.11 ★); change in confidence → RSR not supported (H3a z = 0.02, β = 0.00); partial mediation of explanations → RAIR by change in confidence | None given | 16 | Reported |
| P01-7-11 | S1 | Effect sizes | Effects reported as standardized regression coefficients (0.00 to 0.13 in absolute value) and percentage-point differences; no other effect sizes (e.g. Cohen's d) reported | None given | 13–16 | Reported |
| P01-7-12 | S1 | Pretest not replicated | Footnote 6: an earlier study by the team [63] found initial signs of reduced RSR in a pretest, but this larger study finds the effect not significant | None given | 16 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is a difficult task; humans perform only slightly better than chance on this hotel review task, which makes AR difficult since discrimination requires human domain knowledge | Cited [42, 43] | 17 | Reported |
| P01-8-02 | S1 | Choice of explanation | Generalizability limited due to the choice of explanations (only LIME feature importance) | Deliberately chose the most modern form of explanation to maximise impact | 17 | Reported |
| P01-8-03 | all | Classification only | The concept is limited to classification tasks; extension to regression is left to future work (pointer to Petropoulos et al. [56]) | None given | 6, 17 | Reported |
| P01-8-04 | all | Sequential setup changes the task | Deciding alone first may mentally prepare people, may reduce over-reliance, and may induce anchoring that prevents people from taking the AI into account; sequential tasks may not be possible or desired in real settings; the measurement "should be seen as an approximation of real human behavior" | Cited [9] | 17 | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Simulating a human model from a data set of humans solving tasks without AI, or a latent construct [70], are named as alternatives; both are also approximations; future work should compare them | None given | 17–18 | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could study professional deception detection screening services | None given | 12 | Reported |
| P01-8-07 | all | Excluded cases | Cases where initial human decision and AI advice agree, and cases where the final decision differs from both, are outside the reliance measure; human-AI collaboration cases relevant to CTP are "beyond the scope of our work" | See P01-5-07 | 6 | Reported |
| P01-8-08 | all | Optimal AoR unreachable | Optimal AoR (RSR = RAIR = 1) "will most likely be a theoretical goal" because humans cannot perfectly discriminate and random errors reduce AoR | None given | 7 | Reported |
| P01-8-09 | all | Performance-only AR | AR defined with respect to performance only; footnote 4 notes appropriateness could also be discussed from an ethical perspective | Humans have an oversight responsibility in high-stake decisions | 8 | Reported |
| P01-8-10 | S1 | Limited scope | Experiment "conducted in a limited scope" | None given | 16 | Reported |
| P01-8-11 | all | Future work | Add newly learned knowledge as a mediator (measured via performance before/after collaborating with AI); evaluate other explanation types (e.g. counterfactuals, global explanations) | Improvement in RAIR depends on the human's knowledge gain | 18 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants; no power analysis or other justification | 2, 12–13, 15–16 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific) stated; no criteria | 12–13 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded (feature importance condition); reason given as failed manipulation check (p.12) and failed attention check (p.15); no pre-set exclusion criteria stated | 12, 15 | Reported (pp. 12, 15; reason stated inconsistently) |
| P01-9-04 | Attention or manipulation checks | Attention control question (colour of grass) at the start; a "manipulation check" is named but not described | 12, 15 | Reported (p. 12) |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training classifications excluded | 12 | Reported (p. 12) |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups | 12 | Reported (p. 12) |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated | 11–13 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from a 32-review test set: four per confusion-matrix class, two positive and two negative sentiment | 12 | Reported (p. 12) |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data not specified); down-sampled AI performance on the shown reviews 50% | 11, 15 | Reported (pp. 11, 15; data for the 86% not stated) |
| P01-9-10 | Whether participants were told the AI's accuracy | Given a general intuition of the AI but no specific performance information | 12 | Reported (p. 12) |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during main tasks | 12 | Reported (p. 12) |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated directly; participant level implied by per-participant change in confidence and SEM N = 199 | 13, 15 | Not reported (inferred as participant level) |
| P01-9-13 | Handling of repeated measures within participants | Not stated directly; trials aggregated into per-participant ratios and sums by the formulas | 7, 13–15 | Not reported (inferred as aggregation) |
| P01-9-14 | Correction for multiple comparisons | None mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned | 1–18 | Not reported |
