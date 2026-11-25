# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: paper.pdf (copy provided for this extraction; repository path not given in the prompt)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: printed page numbers of this copy (1–21); they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by: Not yet verified   Date: -
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one behavioural experiment reported) | 2, 11 |
| Task | Participants decided whether a hotel review was deceptive ("fake") or genuine; reviews drawn from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | 10–11 |
| Participants | Recruited on Prolific ("Prolific.co"); 200 participants, one excluded, final N = 199 (Control = 100, Feature importance = 99) | 12, 13, 15 |
| AI behaviour | Support Vector Machine, accuracy 86% (data set not stated); on the 16 selected task reviews the "down-sampled AI performance is 50 %"; participants were given "a general intuition of the AI but not with specific performance information"; advice shown as a statement (e.g. "the AI predicts that the review is fake"), with or without LIME feature-importance word highlighting | 11, 12, 15 |
| Design | Between-subject; two conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations); sequential two-step decision per review | 11, 12 |
| Main measures | RAIR, RSR (together AoR), change in self-confidence, trust in the AI advisor, human accuracy, AI-assisted accuracy, appropriate reliance (AR) via complementary team performance | 7, 8, 13, 15 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | The paper proposes Appropriateness of Reliance (AoR) as a two-dimensional measurement concept, defines appropriate reliance (AR), and develops and tests a research model on how explanations for AI advice influence AoR | Current research on AR lacks a common definition and an operational measurement concept, and the factors influencing reliance behaviour have not been studied in in-depth behavioural experiments | 1, 2, 3 | Reported |
| P01-1-02 | all | Construct: reliance | Reliance is defined as a behaviour (the action conducted), not a feeling or attitude, and is directly observable | Follows definitions in [18, 45]; clarifies the role of trust | 5 | Reported |
| P01-1-03 | all | Scope: systematic errors | The paper focuses on settings where a significant proportion of task instances exhibit systematic AI errors, which require case-by-case discrimination | With only random errors the solution is simple (always or never rely depending on average performance) | 5 | Reported |
| P01-1-04 | all | Construct: four reliance outcomes | From a sequential setting (initial human decision, AI advice, final decision) four outcomes are defined: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance). Cases where initial human decision and AI advice agree are excluded | Confirmation cases excluded because (1) when the same decision is made in all three steps it is impossible to measure whether AI or self-reliance was present, and (2) when the final decision differs from both advice and initial decision it is questionable whether this is a reliance outcome; these cases are beyond scope | 6, 7 | Reported |
| P01-1-05 | all | Construct: AoR | "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3); ranges 0 to 1 on both dimensions; RSR and RAIR of 1 is called "optimal AoR", described as most likely a theoretical goal | Humans will not always discriminate perfectly, and random errors reduce AoR | 7 | Reported |
| P01-1-06 | all | Construct: AR definition | Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise (Eq. 4). P_{H&AI} is performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance; any tuple of RAIR and RSR that leads to CTP is AR | Objective-oriented perspective focused on performance, following Talone [69] and Wang and Yin [74]; footnote notes an ethical perspective is also possible | 8 | Reported |
| P01-1-07 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional | Explanations might let humans detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect exceeds the other is unclear | 9 | Reported |
| P01-1-08 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." Predicted direction positive | To increase RAIR, decision-makers need to extend and validate knowledge; explanations may point to new patterns; with correct advice the convincing element would not have a negative effect (illustrated with Fig. 3) | 9 | Reported |
| P01-1-09 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | Change in confidence after seeing advice reflects combination of self-assessment and AI assessment; explanations should affect confidence after seeing the advice, not initial confidence | 10 | Reported |
| P01-1-10 | S1 | H3a, H3b | "H3a An increased change in human self-confidence increases the relative self-reliance (RSR)." "H3b: An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Authors hypothesise that change in self-confidence positively correlates with discrimination capability | 10 | Reported |
| P01-1-11 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." Trust is trust in the specific AI advisor | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust | 10 | Reported |
| P01-1-12 | S1 | H5a, H5b | "H5a: Trust decreases the relative self-reliance (RSR)." "H5b: Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance on automation and should decrease RSR; trust increases reliance so should increase RAIR | 10 | Reported |
| P01-1-13 | S1 | Research model | All hypotheses combined into one research model (Fig. 4): explanations to RAIR and RSR directly, and via change in self-confidence and trust as mediators | Previous results on explanations are conflicting; mediators considered to reconcile them | 2, 11 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine | None given | 10 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. [52, 53] data set of 400 deceptive and 400 genuine hotel reviews; deceptive ones created by crowd-workers, giving ground truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | Instance selection | From a test set of 32 reviews, stratified sampling selected four reviews of each confusion-matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment; 16 reviews per participant | "to isolate the effects of discriminating AI advice"; "to ensure a high-performing AI that should provide good explanations but also the potential for incorrect AI advice" | 12 | Reported |
| P01-2-04 | S1 | Same instances across conditions | Each condition received the 16 reviews; that both conditions saw the same 16 reviews is not stated in so many words but follows from "In each condition, participants are provided with 16 reviews" selected by one sampling procedure and from the same down-sampled AI performance of 50% "for both conditions" | None given | 12, 15 | Inferred |
| P01-2-05 | S1 | AI model and accuracy | Support Vector Machine with accuracy of 86%; the data on which 86% was measured is not stated | Performance similar to related literature [42] | 11 | Reported |
| P01-2-06 | S1 | AI accuracy on task set | "The down-sampled AI performance is 50 % for both conditions" | None given (follows from the stratified selection of four reviews per confusion-matrix class) | 15 | Reported |
| P01-2-07 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to computed influence on the AI decision; direction of effect also shown; values differentiated into three effect sizes following Lai et al. [42] | LIME is "the most common one for textual data"; highlighting words is a common technique to display values for textual data | 11 | Reported |
| P01-2-08 | S1 | Interface | Two-step screen (Fig. 5): Step 1 shows the review in plain text with "Please determine if the review below is genuine or fake."; Step 2 shows "Now again but with the help of an AI.", the AI prediction ("The AI predicts that the below review is fake.") and, in the feature importance condition, a colour legend (Fake to Genuine) and highlighted words. Interface design adapted from Lai et al. [42] | None given | 11 | Reported |
| P01-2-09 | S1 | Task wording inconsistency | Task performance is described as "the percentage of correctly classified images", although the task uses textual hotel reviews | None given | 13 | Reported (inconsistent) (unsure) |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with between-subject design; two conditions | None given | 11 | Reported |
| P01-3-02 | S1 | Control condition | Human receives AI advice without feature importance explanations (simple AI advice statement) | None given | 11, 12 | Reported |
| P01-3-03 | S1 | Treatment condition | Feature importance condition: AI advice plus LIME feature importance explanations | Authors "deliberately chosen the most modern form of explanation to maximize the impact of our results" | 11, 17 | Reported |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to the condition groups | "To control for internal validity" | 12 | Reported |
| P01-3-05 | S1 | No-AI baseline within participant | Each participant's initial decision (before advice) serves as the human-alone performance; no separate human-only condition | Judge-advisor system paradigm: the initial decision is needed to know how the human would have decided without AI advice | 6, 12, 13 | Reported |
| P01-3-06 | S1 | Controlled factors | Same task, number of reviews (16), training (2 tasks with feedback), payment, and sampling strategy across conditions; balanced sentiment and confusion-matrix classes in the review set | None given beyond P01-2-03 | 12 | Reported |
| P01-3-07 | S1 | Covariates | Age, gender and education reported descriptively (Table 2); no covariates entered into analyses are reported | None given | 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Prolific ("Prolific.co") | None given | 12 | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) reported | - | 12 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants; no justification or power analysis given | None given | 1, 2, 12 | Reported |
| P01-4-04 | S1 | Exclusion | One participant excluded. Page 12: excluded "in the feature importance condition because of a failed manipulation check". Page 15: "one participant failed our attention check leaving us with a final sample size of 199 for both conditions" | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | The experiment starts with an attention control question asking participants to state the colour of grass | None given | 12 | Reported |
| P01-4-06 | S1 | Final N per condition | Control = 100; Feature importance = 99 (Table 2) | - | 13 | Reported |
| P01-4-07 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46 % male, 54 % female; education 32 % high school, 38 % bachelor, 14 % master, 16 % other | - | 13 | Reported |
| P01-4-08 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count for the final evaluation. Whether the bonus applies to initial, final or both decisions is not specified | "To incentivize the participants" | 12 | Reported |
| P01-4-09 | S1 | Population note | Authors note crowd workers might limit generalisability, but that deception detection of digital information is often done in online communities | Stated as justification of crowd sample | 12 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention control question; random assignment; introduction to task and to the AI (alone or with feature importance); two training tasks; 16 main tasks; then trust and demographic questionnaire | None given | 12 | Reported |
| P01-5-02 | S1 | Information about AI | Participants given "a general intuition of the AI but not with specific performance information" | None given | 12 | Reported |
| P01-5-03 | S1 | Training | Two training tasks to familiarise participants with the task and the AI (and its explanations depending on condition); feedback given on the training tasks | Familiarisation | 12 | Reported |
| P01-5-04 | S1 | Trial procedure | Per review: participant reads review without AI advice, classifies it and gives a confidence rating; then receives AI advice (with or without explanations); then can change the initial decision and gives a new self-confidence assessment | "For the AoR measurement concept, sequential task processing is essential"; the two-step decision allows AoR to be measured | 12 | Reported |
| P01-5-05 | S1 | Feedback during main task | No feedback on performance during the main tasks | None given | 12 | Reported |
| P01-5-06 | S1 | Trial order | Order of the 16 reviews (randomised, fixed or counterbalanced) not reported | - | 12 | Reported |
| P01-5-07 | S1 | RAIR formula | "Relative AI reliance (RAIR) = \sum_{i=0}^{N} CAIR_i / \sum_{i=0}^{N} CA_i" (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the decision after the recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of final decision, zero otherwise | Ratio of cases in which humans rightfully change their mind to follow correct advice | 6–7 | Reported |
| P01-5-08 | S1 | RSR formula | "Relative self-reliance (RSR) = \sum_{i=0}^{N} CSR_i / \sum_{i=0}^{N} IA_i" (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after advice is correct. IA_i is one if the initial human decision for instance i was correct and the AI advice was incorrect | Relative amount of correct self-reliance in presence of incorrect AI advice | 7 | Reported |
| P01-5-09 | S1 | Level of RAIR/RSR computation | Formulas are defined over N task instances; reporting "The participants' RAIR" and use of t-tests between groups indicates RAIR and RSR were computed per participant over the 16 tasks; not stated directly | None given | 6–7, 13 | Inferred |
| P01-5-10 | S1 | Change in self-confidence | "Change in self-confidence = \sum_{i=1}^{16} Conf_{H2}, i − Conf_{H}, i" (Eq. 5), measured for all task instances per participant. Conf_H is self-confidence doing the task alone; Conf_H2 is self-confidence after AI advice; both on a 7-point Likert scale ("How confident do you feel in your decision?") | H2 rationale: change, not absolute level, reflects combination of self- and AI assessment | 10, 13 | Reported |
| P01-5-11 | S1 | Trust | Trust in the AI advisor as a subjective latent construct, 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89; "The original scales were validated." Collected after classifying the reviews | None given | 12, 13 | Reported |
| P01-5-12 | S1 | Human accuracy | Percentage correct based on the initial human decision across all 16 task instances | Classes equally distributed, so accuracy used | 13 | Reported |
| P01-5-13 | S1 | AI-assisted accuracy | Percentage correct based on the revised human decision after AI advice | None given | 13 | Reported |
| P01-5-14 | S1 | CTP / AR check | AR assessed by comparing individual human performance and AI performance with human-AI team performance (Eq. 4) | Follows the paper's AR definition | 8, 15 | Reported |
| P01-5-15 | all | CTP condition (discussion) | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6). IA is the number of instances where the human is initially correct and receives incorrect advice; CA the number where the human is initially incorrect and receives correct advice. Footnote: provided that nothing changes in the cases where initial decision and AI advice are the same | Gain through human involvement must be larger than loss through discounting correct AI advice | 17 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Group comparisons | Descriptive results split by condition; significance evaluated "using t-tests after controlling for normality" | None given | 13 | Reported |
| P01-6-02 | S1 | Unit of analysis | Participant (per-participant RAIR, RSR, change in confidence, trust, accuracies compared between conditions); not stated directly | None given | 13 | Inferred |
| P01-6-03 | S1 | Repeated trials | 16 trials per participant aggregated into per-participant ratios (RAIR, RSR), sum of confidence changes and accuracy percentages; no trial-level model reported | None given | 7, 13 | Inferred |
| P01-6-04 | S1 | Human vs AI-assisted performance | Difference between human and AI-assisted performance compared between conditions (feature importance = 2.45 pp; control = −1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-6-05 | S1 | Standard errors | AoR results shown with standard errors (±3pp) in Fig. 6 | None given | 14 | Reported |
| P01-6-06 | S1 | SEM preparation | Before SEM: missing data analysis, outlier detection, normality test, selection of estimator. No missing data, no outliers. Shapiro's test showed several variables deviate significantly from normality | None given | 15 | Reported |
| P01-6-07 | S1 | SEM estimator | MLR estimator, allowing robust standard errors and scaled test statistics | Non-normality of several variables | 15 | Reported |
| P01-6-08 | S1 | SEM model and software | Logistic model in the Lavaan package, version 0.6-9, in R | Dependent variables (RAIR, RSR) lie between 0 and 1 | 15 | Reported |
| P01-6-09 | S1 | Model fit criteria | χ2 > 0.05 [7]; RMSEA < 0.05 [30]; CFI > 0.96 [30]; TLI > 0.95 [30]; SRMR < 0.08 [30] (Table 4) | Cited criteria | 15 | Reported |
| P01-6-10 | S1 | Mediation | Partial mediation of explanations on RAIR by change in confidence concluded because "the absolute strength of the relationship also decreased with including the change in confidence"; no formal indirect-effect test reported | None given | 16 | Reported |
| P01-6-11 | S1 | Significance thresholds | ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1 (Fig. 7, Table 5); hypotheses marked "supported" at ★ (p < 0.1) level | None given | 15, 16 | Reported |
| P01-6-12 | S1 | Multiple comparisons | No correction for multiple comparisons reported | - | 13–16 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Descriptives (Table 3) | Control: RAIR 29.59 %, RSR 71.87%, trust 4.45 (1.17), change in self-confidence 0.19 (0.42), AI-assisted accuracy 53.94 %, human accuracy 55.50 %. Feature importance: RAIR 38.87%, RSR 69.45 %, trust 4.4 (1.18), change in self-confidence 0.06 (0.35), AI-assisted accuracy 56.30 %, human accuracy 53.85 % | - | 14 | Reported |
| P01-7-02 | S1 | Explanations increase RAIR | RAIR significantly higher with explanations (t = −1.95, p = 0.05); SEM H1b z = 1.73, standardized coefficient 0.08 ★ (p < 0.1) | - | 13, 14, 16 | Reported |
| P01-7-03 | S1 | Null effect on RSR | RSR does not change significantly (71.87% ± 3pp vs 69.45% ± 3pp, t = 0.61, p = 0.54); SEM H1a z = 0.04, coefficient −0.03, not supported. Authors: RAIR not increased simply by relying more often on AI, as that would also have reduced RSR | - | 14, 16 | Reported |
| P01-7-04 | S1 | Change in confidence: text vs table | Text: change in confidence significant (t = −2.33, p = 0.02) "which means that on average people feel more confident after receiving AI advice including explanations"; SEM H2 coefficient 0.13 ★ supported. Table 3 shows a lower mean change for feature importance (0.06 (0.35)) than control (0.19 (0.42)) | - | 13, 14, 16 | Reported (inconsistent) |
| P01-7-05 | S1 | Accuracy null effects | Neither AI-assisted nor human accuracy differs significantly between conditions; the human-minus-AI-assisted difference does differ (2.45 pp vs −1.56 pp, t = 2.29, p = 0.02) | - | 13–14 | Reported |
| P01-7-06 | S1 | Near-chance performance | Human accuracy 55.50 % / 53.85 %; AI on the task set 50 %. Authors note humans on average perform only slightly better than chance on this task | - | 14, 15, 17 | Reported |
| P01-7-07 | S1 | AR not reached | Human-AI team performance not significantly different from human accuracy, so CTP and therefore AR not reached; "Further means would be necessary to reach AR" | - | 15 | Reported |
| P01-7-08 | S1 | Under-reliance | RAIR of 29.59% in control indicates "a severe share of under-reliance on AI"; authors suggest the sequential setup (anchoring) could have led to the overall low RAIR | Anchoring effect in sequential setup [9] | 14, 17 | Reported |
| P01-7-09 | S1 | No effect on trust | Explanations had no effect on trust (H4: z = −0.21, coefficient −0.04, not supported) | Prior research shows trust depends on many confounding factors | 16, 17 | Reported |
| P01-7-10 | S1 | Trust effects | Trust decreases RSR (H5a: z = −3.08, −0.05 ★★★) and increases RAIR (H5b: z = 3.19, 0.06 ★★★) | - | 16 | Reported |
| P01-7-11 | S1 | Confidence mediators | Change in confidence related to RAIR (H3b: z = 1.84, 0.11 ★) but not RSR (H3a: z = 0.02, 0.00); effect of explanations on RAIR partially mediated by change in confidence | - | 16 | Reported |
| P01-7-12 | S1 | Model fit | χ2 0.083, RMSEA 0, CFI 1, TLI 1.02, SRMR 0.02; described as excellent overall fit | - | 15 | Reported |
| P01-7-13 | all | Earlier pretest | Footnote: an earlier study by the team [63] found initial signs of reduced RSR in a pretest, but the larger sample shows the effect is not significant | - | 16 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Crowd workers | Crowd workers might limit generalisability; future work could study professional deception detection screening services | Deception detection is often done in online communities (counterpoint given) | 12 | Reported |
| P01-8-02 | S1 | Task difficulty | Deception detection is difficult for humans; they perform only slightly better than chance, which makes AR difficult as discrimination requires domain knowledge | - | 17 | Reported |
| P01-8-03 | S1 | Choice of explanations | Generalisability limited by the choice of explanations (feature importance only) | Most modern form chosen to maximise impact | 17, 18 | Reported |
| P01-8-04 | all | Classification only | The concept is limited to classification tasks; extension to regression is pointed to (Petropoulos et al. [56]) | - | 6, 17 | Reported |
| P01-8-05 | all | Sequential setup | Sequential setup changes the task: humans are mentally prepared, may react differently, may have reduced over-reliance, and could have an anchoring effect; sequential tasks may not be possible or desired in real settings, so the measurement is an approximation of real human behaviour. Alternatives: simulating a human model of the initial decision, or a latent construct [70] | - | 17–18 | Reported |
| P01-8-06 | all | Confirmation cases excluded | Cases where initial human decision and AI advice agree are excluded from the reliance measure; though relevant to CTP they are beyond scope | See P01-1-04 | 6 | Reported |
| P01-8-07 | all | Optimal AoR | Optimal AoR (RSR and RAIR of 1) likely only a theoretical goal; random errors reduce AoR | - | 7 | Reported |
| P01-8-08 | S1 | Limited scope | "Though conducted in a limited scope, our findings should help to guide future work on AR." | - | 16 | Reported |
| P01-8-09 | all | Future work | Add newly learned knowledge as a mediator (measured by solo tasks before and after collaboration); evaluate other design features such as counterfactuals and global explanations | - | 18 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or other justification | 1, 2, 12, 13 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific) named | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One excluded; reason given as failed manipulation check (p. 12) and failed attention check (p. 15) | 12, 15 | Reported |
| P01-9-04 | Attention or manipulation checks | Attention control question (colour of grass); a "manipulation check" is mentioned but not described | 12, 15 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training excluded | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups | 12 | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Order of the 16 reviews not stated | 11–12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from 32-review test set: 4 per confusion-matrix class, 2 positive and 2 negative sentiment | 12 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM 86% (data not stated); down-sampled AI performance 50% on the task set | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Not given specific performance information, only a general intuition | 12 | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during the 16 main tasks | 12 | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; per-participant aggregates implied | 7, 13, 15 | Not reported |
| P01-9-13 | Handling of repeated measures within participants | Not stated explicitly; trials aggregated into per-participant measures implied | 7, 13, 15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned | 1–18 | Not reported |
