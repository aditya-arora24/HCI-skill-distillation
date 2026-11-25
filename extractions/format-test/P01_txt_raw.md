# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: Not named to the extractor; supplied as a text conversion of the PDF (paper.txt)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: Printed page numbers (1–21); in this copy they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code agent, from text conversion of the PDF)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one study reported) | 11–12 |
| Task | Participants decided whether a hotel review is deceptive or genuine; reviews from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; 16 main reviews per participant | 10–12 |
| Participants | Prolific.co; experiment conducted with 200 participants, one excluded, final N = 199 (Control = 100, Feature importance = 99) | 12–13, 15 |
| AI behaviour | Support Vector Machine with accuracy of 86%; on the 16 sampled reviews the "down-sampled AI performance is 50 % for both conditions"; participants given "a general intuition of the AI but not with specific performance information"; advice shown as a statement (e.g. "the AI predicts that the review is fake"), with LIME feature importance word highlighting in the explanation condition | 11, 12, 15 |
| Design | Between-subject; two conditions (control: AI advice without explanations; feature importance: AI advice with LIME feature importance explanations) | 11 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy; Appropriate Reliance (AR) via complementary team performance | 13, 15 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | Define appropriate reliance (AR), develop a measurement concept (AoR), and analyse how providing explanations for AI advice influences AoR | Current research lacks a common definition and an operational measurement concept, and literature is ambiguous about the effects of explanations | 1–3, 5 | Reported |
| P01-1-02 | all | Constructs | Independent variable: explanations of AI (feature importance vs none). Mediators: change in self-confidence, trust. Dependent variables: RAIR and RSR (the two dimensions of AoR) | Explanations hypothesised to influence not only information available but also trust and self-confidence; RAIR and RSR treated separately because of inherent differences between them | 2, 8–10, 11 (Fig. 4) | Reported |
| P01-1-03 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified | Explanations might enable detection of incorrect advice, but may also be taken as a sign of competence and increase over-reliance; which effect exceeds the other is unclear | 9 | Reported |
| P01-1-04 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | Increasing RAIR requires humans to extend and validate their knowledge, for which explanations are needed; with correct advice, a convincing effect of explanations would not be negative | 9 | Reported |
| P01-1-05 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | Change in confidence after seeing AI advice reflects the combination of self-assessment and the AI's assessment; explanations should affect confidence after seeing advice, not initial confidence | 10 | Reported |
| P01-1-06 | S1 | H3a, H3b | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Authors hypothesise change in self-confidence positively correlates with discrimination capability | 10 | Reported |
| P01-1-07 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust | 10 | Reported |
| P01-1-08 | S1 | H5a, H5b | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance, which should decrease RSR; trust increases reliance so should increase RAIR | 10 | Reported |
| P01-1-09 | S1 | Research model | Hypotheses combined into one integrated research model (Fig. 4) with H1b(+), H2(+), H3a(+), H3b(+), H4(+), H5a(-), H5b(+), H1a (no sign) | None given | 10–11 | Reported |
| P01-1-10 | all | Scope of errors | Paper focuses on the setting where a significant proportion of task instances exhibit systematic (detectable) errors rather than only random errors | Solution with only random errors is relatively simple (always rely on AI if it performs better on average, never if worse) | 5 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine | None given | 10 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive ones created by crowd-workers, giving ground truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selecting four reviews of each confusion-matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment; 16 reviews per participant | Isolate effects of discriminating AI advice; ensure a high-performing AI that should provide good explanations but also potential for incorrect AI advice | 12 | Reported |
| P01-2-04 | S1 | Same instances across conditions | Each condition received 16 reviews; whether all participants saw the same 16 reviews is implied by the fixed sampling (4 per confusion-matrix class) and the statement that down-sampled AI performance is 50% for both conditions, but not stated directly | None given | 12, 15 | Inferred (unsure) |
| P01-2-05 | S1 | AI model and accuracy | Support Vector Machine with an accuracy of 86% (data on which 86% was computed is not stated) | Performance similar to that in related literature [42] | 11 | Reported |
| P01-2-06 | S1 | AI accuracy on study instances | "The down-sampled AI performance is 50 % for both conditions." Consistent with 8 of 16 sampled reviews being correct (TP, TN) and 8 incorrect (FP, FN) | None given | 12, 15 | Reported |
| P01-2-07 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to computed influence on the AI's decision; direction of effect shown; values differentiated into three effect sizes following Lai et al. [42] | LIME is "the most common one for textual data"; highlighting is a common technique for textual data | 11 | Reported |
| P01-2-08 | S1 | Interface | Online interface (Fig. 5): step 1 review shown without AI advice; step 2 AI advice (with explanations in the feature importance condition). Interface design adapted from Lai et al. [42] | None given | 11–12 | Reported |
| P01-2-09 | S1 | Control advice format | Control group receives a simple AI advice statement, e.g. "the AI predicts that the review is fake" | None given | 12 | Reported |
| P01-2-10 | S1 | Label balance | Both classes equally distributed | Given as reason accuracy was used as performance measure | 13 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with between-subject design | None given | 11 | Reported |
| P01-3-02 | S1 | Conditions | Two conditions: control (AI advice without feature importance explanations) and feature importance condition | None given | 11 | Reported |
| P01-3-03 | S1 | Manipulation | Presence vs absence of LIME feature importance explanations with the AI advice | None given | 11–12 | Reported |
| P01-3-04 | S1 | Condition assignment | Participants randomly assigned to the condition groups | "To control for internal validity" | 12 | Reported |
| P01-3-05 | S1 | Controlled factors | Same task, same sampling strategy (16 reviews), same sequential procedure, same training (two tasks with feedback), same payment in both conditions; introduction differed (AI alone vs AI including feature importance) | None given | 12 | Reported |
| P01-3-06 | S1 | Group sizes | Control = 100, Feature importance = 99 | None given | 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited using "Prolific.co" (crowd workers) | Deception detection of digital information is often done in online communities | 12 | Reported |
| P01-4-02 | S1 | Sample size | Experiment conducted with 200 participants | None given | 2, 12 | Reported |
| P01-4-03 | S1 | Exclusion | One participant in the feature importance condition excluded. Page 12: "because of a failed manipulation check". Page 15: "one participant failed our attention check leaving us with a final sample size of 199 for both conditions" | None given beyond the failed check | 12, 15 | Reported (inconsistent) |
| P01-4-04 | S1 | Attention check | Experiment begins with an attention control question asking participants to state the color of grass | None given | 12 | Reported |
| P01-4-05 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count | "To incentivize the participants" | 12 | Reported |
| P01-4-06 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other | None given | 13 | Reported |
| P01-4-07 | S1 | Missing data and outliers | No missing data and no outliers observed | None given | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention control question; random assignment; introduction to task and AI (with or without feature importance); two training tasks with feedback; 16 main tasks; then trust and demographic questions | None given | 12 | Reported |
| P01-5-02 | S1 | Training and feedback | Two training tasks with feedback, to familiarise participants with the task, the AI and (depending on condition) its explanations; no feedback on performance during the main tasks | Familiarise participants | 12 | Reported |
| P01-5-03 | S1 | Information about AI | Participants given a general intuition of the AI but not specific performance information | None given | 12 | Reported |
| P01-5-04 | S1 | Sequential trial procedure | Per review: participant first sees plain text without AI advice, classifies it as deceptive or genuine and gives a confidence rating; then receives AI advice (with or without explanations); then may change the initial decision and gives a new self-confidence assessment | Sequential two-step decision-making is essential for the AoR measurement concept; follows the judge-advisor system paradigm, so that the human's discrimination ability without AI is traceable | 6, 12 | Reported |
| P01-5-05 | all | Confirmation cases excluded from reliance measure | Cases where the initial human decision and AI advice are the same are excluded from the reliance measure | (1) If the same decision is made in all three steps, it is impossible to objectively measure whether AI or self-reliance was present; (2) if the final decision differs from both advice and initial decision, it is questionable whether one can speak of a reliance outcome | 6 | Reported |
| P01-5-06 | all | Reliance outcomes | Four outcomes: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance) | None given | 6–7 | Reported |
| P01-5-07 | all | RAIR formula | Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the decision after receiving the AI recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of final decision, zero otherwise. (Text-converted formula; summation index shown as i=0 to N while the task is defined as N instances) | None given | 6–7 | Reported |
| P01-5-08 | all | RSR formula | Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after receiving AI advice is correct. IA_i is one if the initial human decision was correct and the AI advice was incorrect | None given | 7 | Reported |
| P01-5-09 | all | AoR formula | Appropriateness of Reliance (AoR) = (RSR; RAIR) (Eq. 3); ranges 0–1 along both dimensions; RSR and RAIR of "1" called optimal AoR | None given | 7 | Reported |
| P01-5-10 | all | AR definition | Appropriate Reliance (AR) = 1 if P_{H&AI} > max(P_H, P_AI), 0 otherwise (Eq. 4); P_{H&AI} performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance | Objective-oriented perspective; focus on AR with respect to performance following Talone [69] and Wang and Yin [74] | 8 | Reported |
| P01-5-11 | S1 | Change in self-confidence | Change in self-confidence = Σ_{i=1}^{16} Conf_{H2,i} − Conf_{H,i} (Eq. 5), measured for all task instances per participant; Conf_H is self-confidence doing the task alone, Conf_H2 after receiving AI advice; both on a 7-point Likert scale ("How confident do you feel in your decision?") | None given | 13 | Reported |
| P01-5-12 | S1 | Trust | Trust in the AI advisor measured as a subjective latent construct with four 7-point Likert items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89; original scales validated; collected after the classification tasks | None given | 12, 13 | Reported |
| P01-5-13 | S1 | Accuracy | Task performance measured as accuracy, described as "the percentage of correctly classified images" (the task uses text reviews). Human accuracy from initial decisions across all 16 instances; AI-assisted accuracy from revised decisions after AI advice | Both classes equally distributed | 13 | Reported |
| P01-5-14 | S1 | Demographics collection | Demographic variables collected after classifying the hotel reviews | None given | 12 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests comparing conditions, "after controlling for normality" | None given | 13 | Reported |
| P01-6-02 | S1 | Unit of analysis | Measures aggregated per participant (change in self-confidence summed over 16 instances per participant; "participants' RAIR"); comparisons between condition groups. Per-participant computation of RAIR and RSR is not stated directly | None given | 13 | Inferred (unsure) |
| P01-6-03 | S1 | Repeated trials | The 16 trials per participant are summarised into per-participant scores (Eq. 5 sum; RAIR/RSR ratios); no trial-level model reported | None given | 13 | Inferred |
| P01-6-04 | S1 | Human vs AI-assisted performance | Difference between human and AI-assisted performance compared between conditions (feature importance = 2.45 pp; control = -1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-6-05 | S1 | AR / CTP check | Individual human and AI performance compared with human-AI team performance to evaluate whether CTP (and hence AR) is reached | Follows the AR definition (Eq. 4) | 15 | Reported |
| P01-6-06 | S1 | SEM | Structural Equation Modelling to test the full research model including mediations | Test the hypothesised research model beyond direct effects | 13, 15 | Reported |
| P01-6-07 | S1 | Pre-SEM checks | Missing data analysis, outlier detection, test for normality, selection of an estimator; Shapiro's test showed several variables deviate significantly from normal | None given | 15 | Reported |
| P01-6-08 | S1 | Estimator | MLR estimator, allowing robust standard errors and scaled test statistics | Several variables deviated significantly from normal distributions | 15 | Reported |
| P01-6-09 | S1 | SEM model and software | Logistic model in the Lavaan package, version 0.6-9, in R | Dependent variables (RAIR, RSR) are between 0 and 1 | 15 | Reported |
| P01-6-10 | S1 | Model fit | χ2 = 0.083 (criterion > 0.05), RMSEA = 0 (< 0.05), CFI = 1 (> 0.96), TLI = 1.02 (> 0.95), SRMR = 0.02 (< 0.08); described as excellent overall fit | Criteria from [7] and [30] | 15 | Reported |
| P01-6-11 | S1 | Significance thresholds | SEM: ★★★ p < .01, ★★ p < .05, ★ p < .1; paths marked ★ (p < .1) reported as "supported". t-test with p = 0.05 described as significant | None given | 13, 15–16 | Reported |
| P01-6-12 | S1 | Mediation | Partial mediation concluded because the absolute strength of explanations→RAIR decreased when change in confidence was included | None given | 16 | Reported |
| P01-6-13 | S1 | Multiple comparisons | No correction for multiple comparisons mentioned | None given | 13–16 | Inferred (not mentioned in paper) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | RAIR increased by explanations | RAIR 29.59% (control) vs 38.87% (feature importance), t = −1.95, p = 0.05; SEM H1b standardized coefficient 0.08 ★, z = 1.73 | Authors suggest explanations may increase people's knowledge of the task | 13–14, 16 | Reported |
| P01-7-02 | S1 | RSR null effect | RSR 71.87% (control) vs 69.45% (feature importance), t = 0.61, p = 0.54; SEM H1a coefficient −0.03, z = 0.04, not supported | Authors state the claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks" | 14, 16 | Reported |
| P01-7-03 | S1 | Under-reliance | Low RAIR in control (29.59%) described as a severe share of under-reliance; sequential setup may have caused anchoring and the overall low RAIR | Anchoring from sequential setup [9] | 14, 17 | Reported |
| P01-7-04 | S1 | Accuracy | Neither AI-assisted nor human accuracy significantly different between conditions (control AI-assisted 53.94%, human 55.50%; feature importance AI-assisted 56.30%, human 53.85%); difference between human and AI-assisted performance significant between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-7-05 | S1 | CTP / AR not reached | Down-sampled AI performance 50%; human-AI team performance not significantly different from human accuracy, so CTP not reached and AR not displayed | None given | 15 | Reported |
| P01-7-06 | S1 | Change in self-confidence | Text: change in confidence significant (t = −2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 coefficient 0.13 ★, z = 2.30. Table 3 lists change in self-confidence as 0.19 (SD 0.42) for control and 0.06 (SD 0.35) for feature importance, i.e. higher in control | None given | 13–14, 16 | Reported (inconsistent) |
| P01-7-07 | S1 | Trust | No effect of explanations on trust (H4: z = −0.21, coefficient −0.04); trust means 4.45 (control) vs 4.4 (feature importance). Trust decreases RSR (H5a: z = −3.08, −0.05 ★★★) and increases RAIR (H5b: z = 3.19, 0.06 ★★★) | Prior research has shown the effect depends on many confounding factors | 14, 16–17 | Reported |
| P01-7-08 | S1 | Change in confidence and reliance | Change in confidence → RAIR positive (H3b: z = 1.84, 0.11 ★); no relationship with RSR (H3a: z = 0.02, 0.00) | None given | 16 | Reported |
| P01-7-09 | S1 | Earlier pretest not replicated | An earlier study by the same team [63] found initial signs of reduced RSR in a pretest; this larger study finds the effect not significant | Larger sample | 16 | Reported |
| P01-7-10 | all | CTP condition | CTP = 1 if RSR ∗ IA > (1 − RAIR) ∗ CA, 0 otherwise (Eq. 6); IA total number of instances where the human is initially correct and receives incorrect advice; CA number where the human is initially incorrect and receives correct advice; provided nothing changes where initial decision and advice agree | Gain through human involvement must exceed loss through discounting correct AI advice | 17 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could analyse professional deception detection screening services | Deception detection of digital information is often done in online communities | 12 | Reported |
| P01-8-02 | S1 | Task difficulty | Deception detection is difficult for humans; humans perform only slightly better than chance on this hotel review task, making AR difficult | Discrimination requires human domain knowledge | 17 | Reported |
| P01-8-03 | S1 | Choice of explanations | Generalizability limited by choice of explanations; other designs (e.g. counterfactuals, global explanations) left to future work | Deliberately chose the most modern form of explanation to maximise impact | 17–18 | Reported |
| P01-8-04 | all | Classification only | Measurement concept limited to classification tasks; to be extended (e.g. regression, see Petropoulos et al.) | None given | 6, 17 | Reported |
| P01-8-05 | all | Sequential setup | Sequential setup changes the task: human is mentally prepared, may reduce over-reliance, may induce anchoring (possibly causing low RAIR); may not be possible or desired in real-world settings; measurement should be seen as an approximation of real behaviour | Prior research [9] | 17 | Reported |
| P01-8-06 | all | Alternatives to sequential setup | Simulating a human model from human-only data, or a latent construct [70], as alternatives; both approximations; future work should compare approaches | None given | 17–18 | Reported |
| P01-8-07 | all | Optimal AoR unreachable | Optimal AoR (RSR and RAIR of 1) will most likely be a theoretical goal; random errors reduce AoR | Humans cannot always discriminate perfectly; random errors cannot be discriminated | 7 | Reported |
| P01-8-08 | all | Collaboration cases out of scope | Cases where final decision differs from both initial decision and advice (collaboration) relevant to CTP but beyond scope | None given | 6 | Reported |
| P01-8-09 | S1 | Limited scope | Study described as "conducted in a limited scope" | None given | 16 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or other justification | 2, 12, 15 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific.co) given | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded; reason given as failed manipulation check (p. 12) and failed attention check (p. 15) | 12, 15 | Reported (12, 15; inconsistent wording) |
| P01-9-04 | Attention or manipulation checks | Attention control question (color of grass) at start; "manipulation check" also mentioned without description | 12, 15 | Reported (12) |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training not counted | 12 | Reported (12) |
| P01-9-06 | How condition assignment was done | Random assignment | 12 | Reported (12) |
| P01-9-07 | Order of trials within a participant | Not stated whether the 16 reviews were randomised, fixed or counterbalanced | 12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from 32-review test set: four per confusion-matrix class, two positive and two negative sentiment | 12 | Reported (12) |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data not specified); 50% on the down-sampled study instances | 11, 15 | Reported (11, 15) |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants given general intuition of the AI but not specific performance information | 12 | Reported (12) |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during main tasks | 12 | Reported (12) |
| P01-9-12 | Unit of analysis (trial, participant) | Participant level implied (per-participant change in confidence; "participants' RAIR"), not stated explicitly | 13 | Not reported |
| P01-9-13 | Handling of repeated measures within participants | Trials aggregated into per-participant measures (Eq. 5); no explicit statement on handling of repeated measures | 13 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned | 1–18 | Not reported |
