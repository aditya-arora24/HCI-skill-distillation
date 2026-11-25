# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: papers/extraction/<file>.pdf (extracted from text copy paper.md)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: printed page numbers (1–21); in this copy they match the PDF page numbers
Extracted by: Claude (Opus 5.5), Claude Code agent   Date: 2026-11-24
Verified by: <person>   Date: <date>
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one study) | 10–12 |
| Task | Deceptive hotel review classification: participants decide whether a hotel review is deceptive ("fake") or genuine; reviews from the Ott et al. data set (400 deceptive, 400 genuine); 16 main reviews per participant, first without and then with AI advice | 10–12 |
| Participants | Prolific.co crowd workers; 200 run, 1 excluded, final N = 199 (Control = 100, Feature importance = 99) | 12, 13, 15 |
| AI behaviour | Support Vector Machine, accuracy 86%; down-sampled AI performance on the 16 task reviews 50%; participants given a general intuition of the AI but no specific performance information; advice shown as a statement (e.g. "the AI predicts that the review is fake"), with or without LIME feature importance word highlighting | 11, 12, 15 |
| Design | Between-subjects; 2 conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations) | 11 |
| Main measures | Relative AI reliance (RAIR), relative self-reliance (RSR), Appropriateness of Reliance (AoR), change in self-confidence, trust in the AI advisor, human accuracy, AI-assisted accuracy, appropriate reliance (AR) via complementary team performance (CTP) | 13, 15 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | Define appropriate reliance (AR), develop a measurement concept (AoR), and analyze how explanations influence AoR and the achievement of AR states, including mediation via trust and self-confidence | Current research on AR is ambiguous in definition, measurement and impact factors; literature on effects of explanations is ambiguous (some support AR, others cause "blind trust") | 2–3 | Reported |
| P01-1-02 | all | Construct: reliance | Reliance defined as a behavior (directly observable), distinct from trust (an attitude) | Follows [18, 45]; clarifies the role of trust | 5 | Reported |
| P01-1-03 | all | Construct: scope of errors | Focus on the setting where a significant proportion of task instances exhibit systematic errors, requiring case-by-case discrimination | With only random errors the solution is relatively simple (always/never rely depending on average performance) | 5 | Reported |
| P01-1-04 | all | Construct: AoR | AoR is the tuple of RAIR and RSR: "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3); ranges 0 to 1 on both dimensions; RAIR = 1 and RSR = 1 called "optimal AoR" (a theoretical goal) | Two dimensions treated differently because of inherent differences between RAIR and RSR | 7, 8 | Reported |
| P01-1-05 | all | Construct: AR definition | AR defined with regard to CTP: "Appropriate Reliance (AR) = 1, if P_H&AI > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_H&AI performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance | Objective-oriented perspective; AR focused on performance following Talone [69] and Wang and Yin [74] | 8 | Reported |
| P01-1-06 | all | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified | Explanations might help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect dominates is unclear | 9 | Reported |
| P01-1-07 | all | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | Explanations help decision-makers who were initially wrong to derive and validate new knowledge; with correct advice, a convincing effect would only raise RAIR | 9 | Reported |
| P01-1-08 | all | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | Change in confidence after seeing advice reflects combined self-assessment and AI assessment; explanations should affect confidence after advice, not initial confidence | 10 | Reported |
| P01-1-09 | all | H3a, H3b | "An increased change in human self-confidence increases the relative self-reliance (RSR)." / "... increases the relative AI reliance (RAIR)." | Change in self-confidence hypothesized to correlate positively with discrimination capability | 10 | Reported |
| P01-1-10 | all | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial in building trust; psychological research shows explanations increase trust | 10 | Reported |
| P01-1-11 | all | H5a, H5b | "Trust decreases the relative self-reliance (RSR)." / "Trust increases the relative AI reliance (RAIR)." | Over-trust can cause over-reliance (lower RSR); trust increases reliance (higher RAIR) | 10 | Reported |
| P01-1-12 | all | Construct: trust | Focus on specific trust in the developed AI advisor; trust defined as belief in integrity, benevolence, trustworthiness and predictability of the AI advisor | Following [15, 17, 21, 49] | 10 | Reported |
| P01-1-13 | all | Research model | All hypotheses combined into one model (Fig. 4): explanations -> change in self-confidence and trust -> RAIR and RSR, plus direct paths H1a/H1b | None given | 10–11 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine | None given for choosing the task (limitations note that deception detection is difficult for humans) | 10, 17 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. [52, 53] data set of 400 deceptive and 400 genuine hotel reviews; deceptive ones created by crowd-workers, giving ground truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | Test set and instance selection | Test set of 32 reviews; stratified sampling selects four reviews from each confusion matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment; 16 reviews per participant | To isolate effects of discriminating AI advice; ensures a high-performing AI that should give good explanations but also potential for incorrect AI advice | 12 | Reported |
| P01-2-04 | S1 | AI model and accuracy | Support Vector Machine with accuracy of 86%; data on which 86% was computed not stated | Performance similar to related literature [42] | 11 | Reported |
| P01-2-05 | S1 | AI accuracy on presented instances | "The down-sampled AI performance is 50 % for both conditions." | None given (follows from the stratified sampling) | 15 | Reported |
| P01-2-06 | S1 | Explanation technique | LIME feature importance explanations; words highlighted by computed influence on the AI decision; direction of effect shown and values split into three effect sizes following Lai et al. [42] | LIME is the most common technique for textual data; highlighting is a common display technique for textual data | 11 | Reported |
| P01-2-07 | S1 | Interface | Two-step interface (Fig. 5): Step 1 review text only; Step 2 review with AI advice (and highlighting in feature importance condition); interface design adapted from Lai et al. [42] | None given | 11 | Reported |
| P01-2-08 | S1 | Advice format (control) | Simple AI advice statement, e.g. "the AI predicts that the review is fake" | None given | 12 | Reported |
| P01-2-09 | S1 | Information about the AI | Participants given a general intuition of the AI but not specific performance information | None given | 12 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment, between-subject design, two conditions | None given | 11 | Reported |
| P01-3-02 | S1 | Control condition | AI advice without feature importance explanations | None given | 11 | Reported |
| P01-3-03 | S1 | Treatment condition | Feature importance condition: AI advice plus LIME feature importance explanations | None given | 11 | Reported |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to condition groups (method of randomisation not described) | To control for internal validity | 12 | Reported |
| P01-3-05 | S1 | Controlled factors | Same 16 reviews (same sampling) in each condition; both groups get an introduction, two training tasks with feedback, and same incentive | None given | 12 | Reported |
| P01-3-06 | S1 | Group sizes | Control = 100, Feature importance = 99 | None given | 13 | Reported |
| P01-3-07 | S1 | Covariates | Demographic variables (age, gender, education) collected and reported; no use as covariates in analysis reported | None given | 12, 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited via "Prolific.co" (crowd workers) | Deception detection of digital information is often done in online communities | 12 | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria reported | None given | 12 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants; no justification or power analysis reported | None given | 2, 12 | Reported |
| P01-4-04 | S1 | Exclusions | One participant excluded in the feature importance condition; p. 12 says "because of a failed manipulation check"; p. 15 says "one participant failed our attention check", final N = 199 | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | Experiment begins with an attention control question asking participants to state the color of grass | None given | 12 | Reported |
| P01-4-06 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count | To incentivize participants | 12 | Reported |
| P01-4-07 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other | None given | 13 | Reported |
| P01-4-08 | S1 | Missing data / outliers | No missing data and no outliers observed | None given | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question -> random assignment -> introduction to task and AI (with or without feature importance) -> two training tasks with feedback -> 16 main tasks -> trust and demographic questions | None given | 12 | Reported |
| P01-5-02 | S1 | Sequential trial procedure | Per review: participant sees plain text, classifies it and gives a confidence rating; then receives AI advice (with or without explanations); then may change the initial decision and gives a new self-confidence rating | Sequential two-step decision-making is essential for AoR measurement; follows the judge-advisor system paradigm so that the initial human decision is recorded | 6, 12 | Reported |
| P01-5-03 | S1 | Training | Two training tasks to familiarize participants with the task, the AI and (depending on condition) its explanations | Familiarization | 12 | Reported |
| P01-5-04 | S1 | Feedback | Feedback given on the two training tasks; no feedback on performance during the 16 main tasks | None given | 12 | Reported |
| P01-5-05 | S1 | Trial order | Order of the 16 reviews within a participant not reported | None given | 12 | Reported |
| P01-5-06 | S1 | Confirmation cases excluded | Cases where initial human decision and AI advice agree are excluded from the reliance measure | (1) If the same decision is made in all three steps, AI vs self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether this is a reliance outcome | 6 | Reported |
| P01-5-07 | S1 | Reliance outcomes | Four outcomes: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance) | None given | 6–7 | Reported |
| P01-5-08 | S1 | RAIR formula | "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1); CAIR_i is one if original human decision wrong, AI correct and final decision correct, zero otherwise; CA_i is one if original human decision wrong and AI advice correct, regardless of final decision | None given | 7 | Reported |
| P01-5-09 | S1 | RSR formula | "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2); CSR_i is one if initial decision correct, AI incorrect and final decision correct; IA_i is one if initial decision correct and AI advice incorrect | None given | 7 | Reported |
| P01-5-10 | S1 | Change in self-confidence | "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2,i} − Conf_{H,i}" (Eq. 5), measured for all task instances per participant; Conf_H = confidence doing the task alone, Conf_H2 = confidence after AI advice; both on a 7-point Likert scale ("How confident do you feel in your decision?") | None given | 13 | Reported |
| P01-5-11 | S1 | Trust | Latent construct, 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89; collected after the main tasks | Original scales were validated | 12, 13 | Reported |
| P01-5-12 | S1 | Accuracy measures | Task performance = accuracy; human accuracy from initial decisions across all 16 instances; AI-assisted accuracy from revised decisions. Text says "percentage of correctly classified images" although the task uses reviews | Both classes are equally distributed | 13 | Reported (inconsistent) (unsure: wording "images" vs review task) |
| P01-5-13 | S1 | CTP condition (discussion) | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6); IA = number of instances where human initially correct and gets incorrect advice; CA = number where human initially incorrect and gets correct advice | Provided that nothing changes in cases where the initial decision and AI advice are the same (footnote 7) | 17 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests "after controlling for normality" comparing conditions on descriptive measures | None given | 13 | Reported |
| P01-6-02 | S1 | Unit of analysis | RAIR, RSR, change in self-confidence and trust computed per participant and compared between conditions | None given | 13 | Inferred (change in confidence is stated "per participant"; RAIR/RSR per-participant level inferred from between-condition t-tests and SEM over 199 participants) |
| P01-6-03 | S1 | Handling of repeated trials | 16 trials per participant aggregated into ratios (RAIR, RSR), a sum (change in self-confidence) and accuracy percentages | None given | 7, 13 | Inferred (from the formulas summing over instances; no trial-level model reported) |
| P01-6-04 | S1 | Human vs AI-assisted performance | Difference between human and AI-assisted performance compared between conditions by t-test (FI = 2.45 pp; control = -1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-6-05 | S1 | AR / CTP evaluation | Individual human and AI performance compared with human-AI team performance to judge whether CTP (and therefore AR) is reached | Follows the AR definition (Eq. 4) | 15 | Reported |
| P01-6-06 | S1 | SEM | Structural equation modelling of the full research model, including mediations | To test the hypothesized research model | 13, 15 | Reported |
| P01-6-07 | S1 | SEM preparation | Missing data analysis, outlier detection, test for normality and estimator selection before fitting | None given | 15 | Reported |
| P01-6-08 | S1 | Normality and estimator | Shapiro's test showed several variables deviate significantly from normality; MLR estimator used (robust standard errors and scaled test statistics) | Non-normality | 15 | Reported |
| P01-6-09 | S1 | Model type and software | Logistic model in the Lavaan package, version 0.6-9, in R | Dependent variables (RAIR, RSR) are between 0 and 1 | 15 | Reported |
| P01-6-10 | S1 | Model fit | χ2 = 0.083 (criterion > 0.05), RMSEA = 0 (< 0.05), CFI = 1 (> 0.96), TLI = 1.02 (> 0.95), SRMR = 0.02 (< 0.08); described as excellent fit | Criteria from [7, 30] | 15 | Reported |
| P01-6-11 | S1 | Significance thresholds | SEM: ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1; hypotheses with ★ (p < 0.1) labelled "supported"; t-test with p = 0.05 described as significant | None given | 13, 15, 16 | Reported |
| P01-6-12 | S1 | Mediation | Partial mediation concluded because the absolute strength of explanations -> RAIR decreased when change in confidence was included | None given | 16 | Reported |
| P01-6-13 | S1 | Multiple comparison correction | No correction reported | None given | 13–16 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Explanations raise RAIR | RAIR 29.59% (control) vs 38.87% (feature importance), t = −1.95, p = 0.05; SEM H1b z = 1.73, standardized coefficient 0.08★ | Authors suggest explanations may increase people's knowledge of the task | 13, 14, 16 | Reported |
| P01-7-02 | S1 | Null effect on RSR | RSR 71.87% vs 69.45%, t = 0.61, p = 0.54; SEM H1a not supported (z = 0.04, coefficient −0.03) | RAIR was not raised simply by relying more on AI, as that would have reduced RSR | 14, 16 | Reported |
| P01-7-03 | S1 | Under-reliance | RAIR of 29.59% in control shows a severe share of under-reliance; high RSR in control | Sequential setup may cause anchoring, possibly leading to low RAIR (limitations) | 14, 17 | Reported |
| P01-7-04 | S1 | Change in self-confidence direction | Text: change in confidence significant (t = −2.33, p = 0.02), "people feel more confident after receiving AI advice including explanations"; SEM H2 supported (coefficient 0.13★). Table 3: control 0.19 (SD 0.42), feature importance 0.06 (SD 0.35) | None given | 13, 14, 16 | Reported (inconsistent) |
| P01-7-05 | S1 | No effect on trust | Trust 4.45 (control) vs 4.4 (FI); H4 not supported (z = −0.21, coefficient −0.04) | Prior research shows it depends on many confounding factors | 14, 16, 17 | Reported |
| P01-7-06 | S1 | Trust effects | Trust increases RAIR (H5b, z = 3.19, 0.06★★★) and decreases RSR (H5a, z = −3.08, −0.05★★★) | None given | 16 | Reported |
| P01-7-07 | S1 | Change in confidence -> reliance | Change in confidence -> RAIR supported (H3b, z = 1.84, 0.11★); -> RSR not supported (H3a, z = 0.02, 0.00) | None given | 16 | Reported |
| P01-7-08 | S1 | Accuracy and CTP | Human accuracy 55.50% / 53.85%, AI-assisted 53.94% / 56.30% (control / FI); neither differs significantly between conditions. p. 13–14: human vs AI-assisted difference is significant between conditions (t = 2.29, p = 0.02) and "explanations ... improve ... the overall performance"; p. 15: human-AI team performance not significantly different from human accuracy, so CTP and AR not reached | None given | 13–15 | Reported (inconsistent) (unsure: the two statements may refer to different comparisons) |
| P01-7-09 | S1 | Pretest discrepancy | Earlier study by the team [63] found initial signs of reduced RSR in a pretest; not significant in this larger sample | None given | 16 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult; humans perform only slightly better than chance on this hotel review task, making AR difficult | Discrimination requires human domain knowledge | 17 | Reported |
| P01-8-02 | S1 | Explanation choice | Generalizability limited by the choice of explanations | Most modern form of explanation chosen deliberately to maximize impact | 17 | Reported |
| P01-8-03 | all | Classification only | Concept limited to classification tasks; to be extended (cf. Petropoulos et al. [56]) | None given | 6, 17 | Reported |
| P01-8-04 | all | Sequential setup | Sequential setup changes the task; humans are mentally prepared, may react differently, may show reduced over-reliance and anchoring; may explain low RAIR; may not be possible or desired in real-world settings; measurement is an approximation of real behaviour | Prior research [9] | 17 | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Simulating a human model from data of humans solving instances without AI, or a latent construct [70]; also approximations; future work should compare | None given | 17–18 | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could study professional deception detection screening services | Deception detection is often done in online communities | 12 | Reported |
| P01-8-07 | S1 | Limited scope | Study described as "conducted in a limited scope" | None given | 16 | Reported |
| P01-8-08 | all | Optimal AoR unattainable | Optimal AoR likely only a theoretical goal; random errors reduce AoR | Humans cannot always discriminate perfectly; random errors cannot be discriminated | 7 | Reported |
| P01-8-09 | all | Collaboration cases out of scope | Cases where final decision differs from both advice and initial decision (collaboration) are beyond scope | Relevant to CTP rather than reliance | 6 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification | No power analysis or reason for N = 200 | 2, 12–13 | Not reported |
| P01-9-02 | Eligibility criteria | Only platform (Prolific.co) given; no country, language, approval rate or expertise criteria | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded (failed manipulation check, p. 12; failed attention check, p. 15); explicit criteria not stated beyond this | 12, 15 | Reported |
| P01-9-04 | Attention or manipulation checks | Attention question (color of grass) at start | 12, 15 | Reported |
| P01-9-05 | Payment and basis of bonus | 5.83 Euro base plus 12 Cents per correct decision; training excluded | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups | 12 | Reported |
| P01-9-07 | Order of trials within a participant | Not stated | 11–12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling of 32-review test set, 4 per confusion matrix class, 2 positive / 2 negative sentiment | 12 | Reported |
| P01-9-09 | AI accuracy: what and on which data | 86% for SVM (data not specified); 50% down-sampled performance on presented reviews | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Given general intuition of the AI, not specific performance information | 12 | Reported |
| P01-9-11 | Training, practice trials, feedback | Two training tasks with feedback; no feedback in main tasks | 12 | Reported |
| P01-9-12 | Unit of analysis | Change in confidence per participant stated; per-participant level for RAIR/RSR not stated explicitly | 13 | Reported (unsure) |
| P01-9-13 | Handling of repeated measures | Aggregation into per-participant ratios implied by formulas; no explicit statement or trial-level model | 7, 13–15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | 1–21 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | 1–21 | Not reported |
| P01-9-17 | Ethics approval | None mentioned | 1–21 | Not reported |
