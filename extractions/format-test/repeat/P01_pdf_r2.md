# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: attached PDF (paper.pdf); repository file name under papers/extraction/ not given in the prompt
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: printed page numbers of this copy (1–21, printed at the foot of each page; they match the PDF page numbers)
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by: not yet verified   Date: -
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

The paper reports one behavioural experiment.

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | |
| Task | Participants classified hotel reviews as deceptive (fake) or genuine; reviews from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews (deceptive ones written by crowd-workers) | 10, 11 |
| Participants | Recruited on Prolific ("Prolific.co"); 200 participants, one excluded, final N = 199 (Control = 100, Feature importance = 99) | 12, 13, 15 |
| AI behaviour | Support Vector Machine with an accuracy of 86%; on the 16 selected main tasks the "down-sampled AI performance is 50 %"; advice shown as a statement (e.g. "the AI predicts that the review is fake"), with or without LIME feature-importance word highlighting; participants were given "a general intuition of the AI but not with specific performance information" | 11, 12, 15 |
| Design | Between-subject online experiment; 2 conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations); sequential two-step decision per task | 11, 12 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy; Appropriate Reliance (AR) via complementary team performance | 7, 8, 13 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | The paper proposes a definition of appropriate reliance (AR) and a two-dimensional measurement concept, Appropriateness of Reliance (AoR), and analyses how explanations of AI advice influence AoR. | Current research uses AR inconsistently, both as a binary target state and as a metric of degree, and lacks a unified measurement concept; literature on the effect of explanations is ambiguous (explanations support AR in some experiments, cause "blind trust" in others). | 1, 2, 3 | Reported |
| P01-1-02 | S1 | Mediating constructs | The authors consider additional constructs that may mediate the effect of explanations: trust toward the AI and self-confidence (operationalised as change in self-confidence). | To "better understand and reconcile conflicting results"; they hypothesise that explanations affect not only information available to the decision-maker but also trust and self-confidence. | 2, 9, 10 | Reported |
| P01-1-03 | S1 | Dependent variables treated separately | RAIR and RSR are used as two separate dependent variables with separate hypotheses. | "there are inherent differences between the RAIR and the RSR": RAIR covers cases where the human is initially incorrect and gets correct advice; RSR covers cases where the human is initially correct and gets incorrect advice. | 8, 9 | Reported |
| P01-1-04 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional. | Explanations might help detect incorrect advice, but might also be interpreted as a general sign of competence and increase over-reliance; "Which effect exceeds the other is unclear." | 9 | Reported |
| P01-1-05 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." Positive direction. | To increase RAIR, decision-makers must extend and validate their knowledge; explanations may inspire and validate new knowledge; with correct advice, the convincing element of explanations would not have a negative effect. Illustrated with a dog/rat example (Figure 3). | 9 | Reported |
| P01-1-06 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | The change in confidence after seeing AI advice reflects the combination of self-assessment and the AI advisor's assessment; explanations should not influence initial self-confidence but the confidence after seeing the advice. | 10 | Reported |
| P01-1-07 | S1 | H3a, H3b | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | They hypothesise that the change in self-confidence positively correlates with discrimination capability. | 10 | Reported |
| P01-1-08 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial in building trust; psychological research shows that explanations of humans in general increase trust. | 10 | Reported |
| P01-1-09 | S1 | H5a, H5b | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance on automation and should therefore decrease RSR; since trust increases reliance it should also increase RAIR. | 10 | Reported |
| P01-1-10 | S1 | Research model | All hypotheses combined in one integrated research model (Figure 4): Explanations of AI -> change in self-confidence (H2 +) and trust (H4 +); these -> RAIR and RSR (H3a +, H3b +, H5a -, H5b +); direct paths H1a and H1b (+). | None given | 10, 11 | Reported |
| P01-1-11 | all | Definition of reliance | Reliance is defined as a behaviour, not a feeling or attitude; trust is "the attitude that an agent will help achieve an individual's goals in a situation characterized by uncertainty and vulnerability". | Defining reliance as behaviour makes it directly observable and clarifies the role of trust. | 5 | Reported |
| P01-1-12 | all | Scope: systematic errors | The paper focuses on the setting where a significant proportion of task instances exhibit systematic errors. | With only random errors the solution is simple (always rely when AI is better on average, never when worse); with systematic errors humans should evaluate each case individually. | 5 | Reported |
| P01-1-13 | all | Definition of AR (formula 4) | AR defined with regard to complementary team performance: Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise. P_{H&AI} is performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance. "any tuple of RAIR and RSR that leads to CTP is considered AR." | Objective-oriented perspective; focus on AR with respect to performance following Talone and Wang and Yin; different levels of RAIR and RSR might be appropriate depending on the task. | 8 | Reported |
| P01-1-14 | all | Trust construct | Study focuses on trust in the specific AI advisor developed; trust defined as a belief in the integrity, benevolence, trustworthiness, and predictability of the AI advisor. | None given | 10 | Reported |
| P01-1-15 | all | Confidence construct | Confidence defined as "a person's degree of belief that their own decision is correct". | Confidence in one's own decision is a key mechanism underlying advice acceptance. | 10 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: participants decide whether a given hotel review is deceptive or genuine. | None given | 10 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews created by crowd-workers, giving ground truth labels. | None given | 10, 11 | Reported |
| P01-2-03 | S1 | AI model and accuracy | AI advisor based on a Support Vector Machine with an accuracy of 86%. The paper does not state on which data split the 86% was measured. | "a performance that is similar to the performance in related literature [42]" | 11 | Reported |
| P01-2-04 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to computed influence on the AI's decision, with direction of the effect and values differentiated into three effect sizes following Lai et al. (step 2 in Figure 5). | LIME "is the most common one for textual data"; highlighting words is a common technique for textual data; the authors "deliberately chosen the most modern form of explanation to maximize the impact of our results". | 11, 17 | Reported |
| P01-2-05 | S1 | Instance selection | Each participant received 16 reviews. From a test set of 32 reviews, stratified sampling selected four reviews of each confusion-matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment. | "to isolate the effects of discriminating AI advice"; "ensure a high-performing AI that should provide good explanations but also the potential for incorrect AI advice". | 12 | Reported |
| P01-2-06 | S1 | AI accuracy on the tasks shown | "The down-sampled AI performance is 50 % for both conditions." (Follows from four reviews per confusion-matrix class: 8 of 16 correct.) | None given | 15, 12 | Reported |
| P01-2-07 | S1 | Same instances across conditions | The paper says "In each condition, participants are provided with 16 reviews" and reports AI performance of 50% for both conditions; it does not say directly whether all participants saw the same 16 reviews. | None given | 12, 15 | Inferred (unsure): the fixed stratified selection from 32 reviews suggests one fixed set, but this is not stated |
| P01-2-08 | S1 | Interface | Two-step interface (Figure 5): Step 1 shows the review in plain text with "Please determine if the review below is genuine or fake."; Step 2 "Now again but with the help of an AI." shows the AI prediction, and in the feature importance condition a colour legend (Fake to Genuine) and highlighted words. Interface design adapted from Lai et al. | None given | 11 | Reported |
| P01-2-09 | S1 | Task difficulty | Deception detection is a difficult task for humans; humans on average perform only slightly better than chance on this hotel review task. | Stated as a limitation (see section 8). | 17 | Reported |
| P01-2-10 | S1 | Performance measure wording | Task performance "was measured by the percentage of correctly classified images, i.e., accuracy" (p. 13), while the task items are textual hotel reviews (pp. 10–12). | None given | 13; 10–12 | Reported (inconsistent) |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with a between-subject design. | None given | 11 | Reported |
| P01-3-02 | S1 | Control condition | Human receives AI advice without feature importance explanations (simple AI advice statement, e.g. "the AI predicts that the review is fake"). | None given | 11, 12 | Reported |
| P01-3-03 | S1 | Treatment condition | Feature importance condition: AI advice plus LIME feature importance explanations. | None given | 11, 12 | Reported |
| P01-3-04 | S1 | No human-only or AI-only condition | Both conditions receive AI advice; the human-alone baseline is the initial decision in step 1 within the same trial (no separate no-AI condition). | Sequential (JAS) setup lets the initial human decision be recorded. | 6, 12 | Inferred: only two conditions are described, both with AI advice; human accuracy is computed from the initial decision |
| P01-3-05 | S1 | Assignment | Participants randomly assigned to the condition groups. | "To control for internal validity" | 12 | Reported |
| P01-3-06 | S1 | Controlled factors | Same task set structure (16 reviews, stratified by confusion-matrix class and sentiment) and AI performance of 50% in both conditions; no specific performance information given in either condition. | None given | 12, 15 | Reported |
| P01-3-07 | S1 | Covariates | No covariates are reported as included in the analyses. Demographics (age, gender, education) collected and described. | None given | 12, 13 | Inferred: no covariate mentioned in analysis sections |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited on the platform "Prolific.co". | None given | 12 | Reported |
| P01-4-02 | S1 | Sample size | Experiment conducted with 200 participants. No justification of sample size given. | None given | 2, 12 | Reported |
| P01-4-03 | S1 | Exclusion | One participant in the feature importance condition excluded. Page 12 says "because of a failed manipulation check"; page 15 says "one participant failed our attention check". Final sample 199. | None given | 12, 15 | Reported (inconsistent) |
| P01-4-04 | S1 | Final N per condition | Control = 100; Feature importance = 99 (Table 2). | None given | 13 | Reported |
| P01-4-05 | S1 | Attention check | Experiment starts with an attention control question asking participants to state the color of grass. | None given | 12 | Reported |
| P01-4-06 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46 % male, 54 % female; education 32 % high school, 38 % Bachelor, 14 % Master, 16 % other (pooled over conditions, Table 2). | None given | 13 | Reported |
| P01-4-07 | S1 | Payment and bonus | Base payment of 5.83 Euro plus an additional 12 Cents for every correct decision; the two training classifications do not count. Whether "every correct decision" refers to initial, final or both decisions is not stated. | "To incentivize the participants" | 12 | Reported |
| P01-4-08 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) reported. | None given | 12 | Reported (absence) |
| P01-4-09 | S1 | Missing data / outliers | Missing data analysis and outlier detection conducted before SEM; no missing data and no outliers observed. | None given | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | (1) attention control question; (2) random assignment; (3) introduction to the task and either AI alone or AI with feature importance; (4) two training tasks; (5) 16 main tasks; (6) questionnaire on trust and demographic variables. | None given | 12 | Reported |
| P01-5-02 | S1 | Information about the AI | Participants given a general intuition of the AI but not specific performance information. | None given | 12 | Reported |
| P01-5-03 | S1 | Training | Two training tasks to familiarise participants with the task and the AI (and, depending on condition, its explanations); participants receive feedback on the training tasks. | To familiarise participants with the task and the AI. | 12 | Reported |
| P01-5-04 | S1 | Trial procedure | Sequential two-step decision per review: participant first sees the review without AI advice, classifies it and gives a confidence rating; then receives AI advice (with or without explanations), may change the initial decision and gives a new self-confidence assessment. | "For the AoR measurement concept, sequential task processing is essential"; following the judge-advisor system paradigm, the initial decision makes it traceable how the human would have decided without AI advice. | 6, 12 | Reported |
| P01-5-05 | S1 | Feedback during main tasks | No feedback on performance during the main tasks. | None given | 12 | Reported |
| P01-5-06 | S1 | Trial order | Order of the 16 reviews within a participant not reported. | None given | 12 | Reported (absence) |
| P01-5-07 | all | Reliance outcomes | Confirmation cases (initial human decision equals AI advice) are excluded from the reliance measure. Remaining four outcomes: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance). | Excluded because when the same decision is made in all three steps it is impossible to measure objectively whether AI or self-reliance was present, and if the final decision differs from both advice and initial decision it is questionable whether this is a reliance outcome; these cases are relevant to CTP but beyond scope. | 6, 7 | Reported |
| P01-5-08 | all | RAIR formula (1) | Relative AI reliance (RAIR) = ∑_{i=0}^{N} CAIR_i / ∑_{i=0}^{N} CA_i. CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the human decision after receiving the AI recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final human decision, zero otherwise. Task defined as T = {X_i, y_i}_i^N, N instances x_i ∈ X with ground truth y_i ∈ Y. | None given | 6, 7 | Reported |
| P01-5-09 | all | RSR formula (2) | Relative self-reliance (RSR) = ∑_{i=0}^{N} CSR_i / ∑_{i=0}^{N} IA_i. CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the human decision after receiving the AI advice is correct. IA_i is one if the initial human decision for task instance i was correct and the AI advice was incorrect. | None given | 7 | Reported |
| P01-5-10 | all | AoR formula (3) | Appropriateness of Reliance (AoR) = (RSR; RAIR). Ranges between 0 and 1 on both dimensions; RSR and RAIR of 1 called "optimal AoR", most likely a theoretical goal. | Humans will not always discriminate perfectly, and random errors reduce AoR as they cannot be discriminated against. | 7 | Reported |
| P01-5-11 | S1 | Change in self-confidence formula (5) | Change in self-confidence = ∑_{i=1}^{16} Conf_{H2}, i − Conf_{H}, i. Conf_H is self-confidence doing the task instance alone; Conf_{H2} is self-confidence after receiving AI advice. Measured "for all task instances per participant". | None given | 13 | Reported |
| P01-5-12 | S1 | Confidence instrument | Both confidence ratings on a 7-point Likert scale ("How confident do you feel in your decision?"); collected per task, before and after AI advice. | None given | 12, 13 | Reported |
| P01-5-13 | S1 | Trust instrument | Trust in the AI advisor measured as a subjective latent construct with a 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy.". Cronbach's Alpha 0.89. "The original scales were validated." Collected after the main tasks. | None given | 12, 13 | Reported |
| P01-5-14 | S1 | Human accuracy | Computed for both conditions from the initial human decision across all 16 task instances. | None given | 13 | Reported |
| P01-5-15 | S1 | AI-assisted accuracy | Computed from the revised human decision after receiving AI advice. | None given | 13 | Reported |
| P01-5-16 | S1 | Accuracy as performance measure | Task performance measured by accuracy. | "As both classes are equally distributed" | 13 | Reported |
| P01-5-17 | all | CTP formula (6) (discussion) | CTP = 1, if RSR * IA > (1 − RAIR) * CA; 0, otherwise. IA is the total number of task instances where the human is initially correct and receives incorrect advice; CA the number where the human is initially incorrect and receives correct advice. Footnote: "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." | Gain through human involvement must exceed the loss through discounting correct AI advice. | 17 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Descriptive comparison tests | Condition differences evaluated with t-tests "after controlling for normality". | None given | 13 | Reported |
| P01-6-02 | S1 | Unit of analysis | Measures (RAIR, RSR, change in self-confidence, trust, accuracies) are aggregated per participant and compared between conditions ("The participants' RAIR is significantly higher in the explanation group"; change in self-confidence "for all task instances per participant"). | None given | 13 | Inferred (unsure): participant-level unit is implied by per-participant measures and between-condition t-tests; not stated explicitly for RAIR/RSR |
| P01-6-03 | S1 | Repeated trials | The 16 trials per participant are summed or aggregated into ratios (RAIR, RSR, summed change in confidence); no trial-level model reported. | None given | 7, 13 | Inferred: from formulas (1), (2), (5) |
| P01-6-04 | S1 | AR / CTP evaluation | Human-AI team performance compared with individual human and AI performance to check whether CTP (and thus AR) was reached. | Follows their AR definition. | 15 | Reported |
| P01-6-05 | S1 | SEM pre-checks | Before SEM: missing data analysis, outlier detection, normality test (Shapiro's test) and selection of an estimator. Several variables deviate significantly from normality. | None given | 15 | Reported |
| P01-6-06 | S1 | SEM estimator | MLR estimator, allowing robust standard errors and scaled test statistics. | Because several variables deviate from normal distributions. | 15 | Reported |
| P01-6-07 | S1 | SEM model and software | Logistic model in the Lavaan package, version 0.6-9, in R. | "Since these dependent variables are between 0 and 1" | 15 | Reported |
| P01-6-08 | S1 | Model fit criteria | Fit assessed with χ² (> 0.05), RMSEA (< 0.05), CFI (> 0.96), TLI (> 0.95), SRMR (< 0.08) (Table 4, criteria cited to [7], [30]). | None given | 15 | Reported |
| P01-6-09 | S1 | Mediation | Mediation judged from the decrease in the absolute strength of the explanations -> RAIR relationship when change in confidence is included ("partially mediated"). No formal mediation test reported. | None given | 15, 16 | Reported |
| P01-6-10 | S1 | Significance thresholds | Stars: ★★★ p < .01, ★★ p < .05, ★ p < .1 (Figure 7, Table 5). Paths at p < .1 are labelled "supported"; the t-test with p = 0.05 is called "significant". | None given | 13, 15, 16 | Reported |
| P01-6-11 | S1 | Multiple comparison correction | No correction for multiple comparisons reported. | None given | 13–16 | Reported (absence) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Descriptives (Table 3) | Control: RAIR 29.59 %, RSR 71.87%, trust 4.45 (1.17), change in self-confidence 0.19 (0.42), AI-assisted accuracy 53.94 %, human accuracy 55.50 %. Feature importance: RAIR 38.87%, RSR 69.45 %, trust 4.4 (1.18), change in self-confidence 0.06 (0.35), AI-assisted accuracy 56.30 %, human accuracy 53.85 %. | - | 14 | Reported |
| P01-7-02 | S1 | Explanations increase RAIR | RAIR significantly higher with explanations (t = −1.95, p = 0.05), 29.59% (±3pp) to 38.87% (±3pp). SEM: H1b supported, z = 1.73, standardized coefficient 0.08 ★. | Authors suggest explanations may increase people's knowledge of the task. | 13, 14, 16 | Reported |
| P01-7-03 | S1 | Null effect on RSR | RSR not significantly different (71.87% ± 3pp control vs 69.45% ± 3pp feature importance; t = 0.61, p = 0.54). SEM H1a not supported (z = 0.04, coefficient −0.03). Authors state the claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks". Footnote: an earlier study by the team found initial signs of reduced RSR in a pretest, not significant in this larger sample. | - | 14, 15, 16 | Reported |
| P01-7-04 | S1 | Under-reliance in control | Control shows high RSR (71.87%) and low RAIR (29.59%), described as "a severe share of under-reliance on AI". | - | 14 | Reported |
| P01-7-05 | S1 | Change in self-confidence: direction | Text: change in confidence statistically significant (t = −2.33, p = 0.02) "which means that on average people feel more confident after receiving AI advice including explanations"; SEM H2 supported (z = 2.30, coefficient 0.13 ★). Table 3 reports a larger mean change in the control condition (0.19) than in the feature importance condition (0.06). | - | 13, 14, 16 | Reported (inconsistent) |
| P01-7-06 | S1 | Accuracy | Neither AI-assisted nor human accuracy significantly different between conditions. Difference between human and AI-assisted performance is significant (feature importance condition = 2.45 pp; control condition = -1.56 pp; t = 2.29, p = 0.02). | - | 13, 14 | Reported |
| P01-7-07 | S1 | No CTP / no AR | Down-sampled AI performance 50% in both conditions; human-AI team performance not significantly different from human accuracy, so CTP not reached and AR not displayed. "Further means would be necessary to reach AR." | - | 15 | Reported |
| P01-7-08 | S1 | Explanations do not change trust | H4 not supported (z = −0.21, coefficient −0.04). | Prior research shows the effect depends on many confounding factors. | 16, 17 | Reported |
| P01-7-09 | S1 | Trust effects | H5a supported (Trust -> RSR, z = −3.08, coefficient −0.05 ★★★); H5b supported (Trust -> RAIR, z = 3.19, coefficient 0.06 ★★★). | - | 16 | Reported |
| P01-7-10 | S1 | Change in confidence effects | H3b supported (z = 1.84, coefficient 0.11 ★); H3a not supported (z = 0.02, coefficient 0.00). Effect of explanations on RAIR described as partially mediated by change in confidence. | - | 16 | Reported |
| P01-7-11 | S1 | Model fit | χ² 0.083, RMSEA 0, CFI 1, TLI 1.02, SRMR 0.02; described as excellent overall fit. | - | 15 | Reported |
| P01-7-12 | S1 | RAIR increase not from blanket reliance | Authors state RAIR did not increase simply by relying more often on AI advice, as that would have also reduced RSR significantly. | - | 14 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult; humans perform only slightly better than chance on this hotel review task, making AR difficult as discrimination requires human domain knowledge. | - | 17 | Reported |
| P01-8-02 | S1 | Choice of explanation | Generalisability limited by the choice of explanations; the most modern form was chosen deliberately to maximise impact. Future research should evaluate other design features (e.g. counterfactuals, global explanations). | - | 17, 18 | Reported |
| P01-8-03 | all | Classification only | The concept is limited to classification tasks; extension to regression is pointed to (Petropoulos et al.). | - | 6, 17 | Reported |
| P01-8-04 | S1 | Sequential setup | The sequential setup changes the task: the human is mentally prepared, letting humans do the task alone first might reduce over-reliance, and it could induce an anchoring effect, which could have led to the overall low RAIR. Sequential tasks may not be possible or desired in real settings; measurement is an approximation of real human behaviour. Alternatives: simulate a human model from humans without AI advice, or a latent construct (also approximations); future work should compare. | - | 17, 18 | Reported |
| P01-8-05 | S1 | Crowd workers | Crowd workers might limit generalisability; deception detection is often done in online communities; future work could study professional deception detection screening services. | - | 12 | Reported |
| P01-8-06 | all | Limited scope | "Though conducted in a limited scope, our findings should help to guide future work on AR." | - | 16 | Reported |
| P01-8-07 | all | Confirmation cases and collaboration out of scope | Cases where initial decision and AI advice agree, and cases where the final decision differs from both, are excluded; CTP formula assumes nothing changes in agreement cases. | - | 6, 17 | Reported |
| P01-8-08 | all | Knowledge gain not measured | RAIR improvement depends on human knowledge gain; future work could add newly learned knowledge as a mediator. | - | 18 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or reason given. | 2, 12, 13, 15 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific) named; no eligibility criteria. | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded (failed manipulation check p. 12 / attention check p. 15); final N 199. Criterion named inconsistently. | 12, 15 | Reported |
| P01-9-04 | Attention or manipulation checks | Attention control question (color of grass) at the start. | 12, 15 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training excluded. | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups. | 12 | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated. | 11, 12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling of 16 from a test set of 32: four per confusion-matrix class, two positive and two negative sentiment. | 12 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data split not stated); 50% on the down-sampled 16 main tasks. | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants given a general intuition of the AI but not specific performance information. | 12 | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during main tasks. | 12 | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; participant-level aggregation implied (see P01-6-02). | 13, 15 | Not reported |
| P01-9-13 | Handling of repeated measures within participants | Trials aggregated into ratios/sums per participant by formulas (1), (2), (5); no explicit statement on handling repeated measures. | 7, 13, 15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned. | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned. | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned. | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned. | 1–18 | Not reported |
