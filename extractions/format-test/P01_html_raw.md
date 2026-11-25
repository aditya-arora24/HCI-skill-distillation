# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: paper.md (arXiv HTML version converted to Markdown)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: The copy used has no page numbers (HTML converted to Markdown). The Page column cites the section number and heading instead (e.g. "Sec. 5.2 Study Design and Procedure"). Figures and tables are cited by number.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one behavioural experiment) | Sec. 5 Experimental Design |
| Task | Participants classified whether hotel reviews were deceptive (fake) or genuine, first alone and then after AI advice; reviews drawn from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | Sec. 5.1 Task, Model, and Explanations; Sec. 5.2 Study Design and Procedure |
| Participants | Prolific.co crowd workers; 200 took part, 1 excluded, final N = 199 (Control = 100, Feature importance = 99) | Sec. 5.2 (Participant information, Table 2); Sec. 6.3 Structural Equation Model |
| AI behaviour | Support Vector Machine, accuracy 86% (no data set named for this figure); on the 16 sampled task reviews the "down-sampled AI performance is 50 %"; participants were given "a general intuition of the AI but not ... specific performance information"; advice shown as a statement such as "the AI predicts that the review is fake", with or without LIME feature importance word highlighting (direction and three effect sizes) | Sec. 5.1; Sec. 5.2 (Task flow); Sec. 6.2 Appropriateness of Reliance & Appropriate Reliance |
| Design | Between-subjects; 2 conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations) | Sec. 5.2 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy; appropriate reliance (AR) via complementary team performance | Sec. 3.2; Sec. 3.3; Sec. 5.3 Evaluation Measures |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Research aims | (1) Define appropriate reliance (AR) and develop a measurement concept (AoR); (2) analyse how the provision of explanations influences AoR and the achievement of AR states, including trust and self-confidence as possible mediators | Current research is ambiguous on definition, measurement and impact factors of AR; literature on effects of explanations is conflicting ("blind trust" vs support of AR) | Sec. 1 Introduction | Reported |
| P01-1-02 | all | Construct: reliance | Reliance is defined as a behaviour ("user's behavior that follows from the advice of the system"), directly observable, distinct from trust (an attitude) | Follows cited definitions | Sec. 3.1 Reliance and Appropriateness | Reported |
| P01-1-03 | all | Scope: systematic errors | The paper focuses on the setting where a significant proportion of task instances exhibit systematic (identifiable) AI errors, not only random errors | With only random errors, the solution is simple (always rely if AI is better on average, never if worse) | Sec. 3.1 | Reported |
| P01-1-04 | all | Construct: AoR | AoR is the two-dimensional tuple of RSR and RAIR: $Appropriateness\\of\\Reliance\\(AoR)=(RSR;RAIR)$ (Eq. 3); optimal AoR is RSR = RAIR = 1, described as a theoretical goal | Humans cannot discriminate perfectly and random errors reduce AoR | Sec. 3.2 Towards a Measurement Concept | Reported |
| P01-1-05 | all | Construct: AR definition | AR is defined with respect to complementary team performance: $Appropriate\\ Reliance(AR)=\begin{cases}1,&\text{if }P\_{H\\AI}\>max(P\_{H},P\_{AI})\\ 0,&\text{otherwise}\end{cases}$ (Eq. 4), where $P\_{H\\AI}$ is performance after AI advice, $P\_{H}$ human performance, $P\_{AI}$ AI performance | Objective-oriented perspective; focuses on performance following Talone and Wang and Yin; notes an ethical perspective is also possible | Sec. 3.3 Definition of Appropriate Reliance | Reported |
| P01-1-06 | all | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional | Explanations might help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect dominates is unclear | Sec. 4 Theory Development And Hypotheses | Reported |
| P01-1-07 | all | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | When initially wrong, humans lack domain knowledge; explanations can inspire and validate new knowledge; with correct advice the convincing element of explanations has no negative effect | Sec. 4 | Reported |
| P01-1-08 | all | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | Change of confidence after advice reflects the combination of self-assessment and the AI's assessment; explanations should affect post-advice confidence, not initial confidence | Sec. 4 | Reported |
| P01-1-09 | all | H3a, H3b | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Change in self-confidence is hypothesised to correlate positively with discrimination capability | Sec. 4 | Reported |
| P01-1-10 | all | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." Trust defined as belief in integrity, benevolence, trustworthiness and predictability of the specific AI advisor | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust | Sec. 4 | Reported |
| P01-1-11 | all | H5a, H5b | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance (lowering RSR); trust increases reliance (raising RAIR) | Sec. 4 | Reported |
| P01-1-12 | all | Research model | All hypotheses combined into one research model (Figure 4) with explanations as independent variable, change in self-confidence and trust as mediators, RSR and RAIR as dependent variables | None given | Sec. 4 (Fig. 4) | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a review is deceptive or genuine | None given for choosing this task (limitations note it is difficult for humans) | Sec. 5.1 Task, Model, and Explanations | Reported |
| P01-2-02 | S1 | Data set | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive ones created by crowd workers, giving ground truth labels | None given | Sec. 5.1 | Reported |
| P01-2-03 | S1 | AI model and accuracy | Support Vector Machine with accuracy of 86%; the data on which 86% was measured is not stated | 86% is similar to performance in related literature | Sec. 5.1 | Reported |
| P01-2-04 | S1 | Instance selection | From a test set of 32 reviews, stratified sampling selected four reviews from each confusion matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment, giving 16 reviews | To isolate the effects of discriminating AI advice; ensures a high-performing AI that should provide good explanations but also the potential for incorrect AI advice | Sec. 5.2 Study Design and Procedure | Reported |
| P01-2-05 | S1 | AI accuracy on shown instances | "The down-sampled AI performance is 50 % for both conditions." This follows from 8 of 16 instances being FP/FN (Sec. 5.2) | None given | Sec. 6.2 Appropriateness of Reliance & Appropriate Reliance; Sec. 5.2 | Reported |
| P01-2-06 | S1 | Explanation technique | LIME feature importance; words highlighted according to their computed influence; direction of effect shown and values split into three effect sizes, following Lai et al. | LIME is "the most common one for textual data"; highlighting is a common way to display values for text; limitations section says the most modern form of explanation was chosen deliberately to maximise impact | Sec. 5.1; Sec. 7 Discussion (Limitations) | Reported |
| P01-2-07 | S1 | Advice format | Control: simple AI advice statement, e.g. "the AI predicts that the review is fake"; feature importance condition: AI advice plus explanations | None given | Sec. 5.2 (Task flow) | Reported |
| P01-2-08 | S1 | Interface | Online experiment GUI (Figure 5): step 1 plain review for initial decision, step 2 AI advice (with highlighting in feature importance condition); design adapted from Lai et al. | None given | Sec. 5.1 (Fig. 5) | Reported |
| P01-2-09 | S1 | Number of trials | 2 training reviews plus 16 main reviews per participant | None given | Sec. 5.2 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Between-subject online experiment with two conditions | None given | Sec. 5.2 Study Design and Procedure | Reported |
| P01-3-02 | S1 | Baseline / control | Control condition: AI advice without feature importance explanations | None given | Sec. 5.2 | Reported |
| P01-3-03 | S1 | Manipulation | Feature importance condition: AI advice with LIME feature importance explanations | None given | Sec. 5.2; Sec. 5.1 | Reported |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to the condition groups | "To control for internal validity" | Sec. 5.2 (Task flow) | Reported |
| P01-3-05 | S1 | Controlled factors | Both conditions received the same 16 reviews; condition-specific introduction (AI alone or AI with feature importance) and training; same sequential two-step procedure | None given | Sec. 5.2 | Inferred (unsure): the paper says "In each condition, participants are provided with 16 reviews" selected by one sampling procedure and that AI performance is 50% "for both conditions"; it does not state directly that the identical set was used |
| P01-3-06 | S1 | Sequential (judge-advisor) setup | Every trial: initial decision without AI, then AI advice, then possibly revised decision; applies in both conditions | Needed to measure AoR; without the initial decision, it is not traceable how the human would have decided without AI advice; follows the judge-advisor system paradigm | Sec. 3.2; Sec. 5.2 | Reported |
| P01-3-07 | S1 | Covariates | No covariates reported in analysis; demographics (age, gender, education) collected and summarised | None given | Sec. 5.2 (Table 2) | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Prolific.co | Deception detection of digital information is often done in online communities (stated in response to generalisability concern about crowd workers) | Sec. 5.2 (Participant information) | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) reported | — | Sec. 5.2 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants; no justification or power analysis given | None given | Sec. 5.2; Abstract | Reported |
| P01-4-04 | S1 | Exclusions | One participant in the feature importance condition excluded. Sec. 5.2 says "because of a failed manipulation check"; Sec. 6.3 says "one participant failed our attention check" | None given | Sec. 5.2 (Participant information); Sec. 6.3 Structural Equation Model | Reported (inconsistent) |
| P01-4-05 | S1 | Final sample | Control = 100, Feature importance = 99; Sec. 6.3: "final sample size of 199 for both conditions" | None given | Sec. 5.2 (Table 2); Sec. 6.3 | Reported |
| P01-4-06 | S1 | Attention check | At the start, an attention control question asks participants to state the colour of grass | None given | Sec. 5.2 (Task flow) | Reported |
| P01-4-07 | S1 | Manipulation check | A "manipulation check" is named as the exclusion reason, but its content is not described | None given | Sec. 5.2 (Participant information) | Reported |
| P01-4-08 | S1 | Payment and bonus | Base payment 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count | "To incentivize the participants" | Sec. 5.2 (Reward) | Reported |
| P01-4-09 | S1 | Bonus basis detail | Whether the bonus counts correct initial decisions, final decisions, or both is not stated ("for every correct decision") | None given | Sec. 5.2 (Reward) | Reported |
| P01-4-10 | S1 | Demographics | Age mean 27.5, SD 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other | None given | Sec. 5.2 (Table 2) | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question; random assignment; introduction to task and AI (with or without feature importance); two training tasks with feedback; 16 main tasks; then trust and demographic questionnaire | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-02 | S1 | Trial procedure | Per review: (1) plain text shown without AI advice, participant classifies deceptive/genuine and gives confidence rating; (2) AI advice shown (with or without explanation); participant may change the initial decision and gives a new self-confidence rating | Sequential task processing is essential for the AoR measurement concept | Sec. 5.2 (Task flow); Sec. 3.2 | Reported |
| P01-5-03 | S1 | Information about AI | Participants given "a general intuition of the AI but not ... specific performance information" | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-04 | S1 | Training | Two training tasks to familiarise participants with the task, the AI and (depending on condition) its explanations; feedback given on training tasks | To familiarise participants | Sec. 5.2 (Task flow) | Reported |
| P01-5-05 | S1 | Feedback in main task | No performance feedback during the 16 main tasks | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-06 | S1 | Trial order | Order of the 16 reviews within a participant not reported | — | Sec. 5.2 | Reported |
| P01-5-07 | all | Excluded cases from reliance measure | Cases where initial human decision equals AI advice (confirmation cases; four of eight combinations in Fig. 1) are excluded from the reliance measure | (1) If the same decision is made in all three steps, AI- vs self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether it is a reliance outcome (more collaboration, out of scope) | Sec. 3.2 (Fig. 1) | Reported |
| P01-5-08 | all | Reliance outcomes | Four outcomes: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance) | None given | Sec. 3.2 | Reported |
| P01-5-09 | all | RAIR formula | $Relative\\AI\\reliance\\(RAIR)=\frac{\sum\_{i=0}^{N}CAIR\_{i}}{\sum\_{i=0}^{N}CA\_{i}}$ (Eq. 1). $CAIR\_{i}$ = 1 if initial human decision wrong, AI correct, final decision correct; $CA\_{i}$ = 1 if initial human decision wrong and AI advice correct, regardless of final decision | Measures cases where humans rightfully change their mind to follow correct advice | Sec. 3.2 | Reported |
| P01-5-10 | all | RSR formula | $Relative\\self{\text{-}}reliance\\(RSR)=\frac{\sum\_{i=0}^{N}CSR\_{i}}{\sum\_{i=0}^{N}IA\_{i}}$ (Eq. 2). $CSR\_{i}$ = 1 if initial decision correct, AI advice incorrect, final decision correct; $IA\_{i}$ = 1 if initial decision correct and AI advice incorrect | Measures correct self-reliance in presence of incorrect AI advice | Sec. 3.2 | Reported |
| P01-5-11 | all | Index range in formulas | Eq. 1 and 2 sum from i=0 to N while the task is defined as a set of N instances; Eq. 5 sums from i=1 to 16 | None given | Sec. 3.2; Sec. 5.3 | Reported (unsure) |
| P01-5-12 | S1 | Change in self-confidence | $Change\\in\\self{\text{-}}confidence=\sum\_{i=1}^{16}Conf\_{H2},i-Conf\_{H},i$ (Eq. 5), computed for all task instances per participant; $Conf\_{H}$ = confidence when doing the instance alone, $Conf\_{H2}$ = confidence after AI advice; both on a 7-point Likert scale ("How confident do you feel in your decision?") | None given | Sec. 5.3 Evaluation Measures | Reported |
| P01-5-13 | S1 | Trust | Subjective latent construct, 7-point Likert scale, four items based on Crosby et al., Doney and Cannon, Ganesan, Gefen et al.: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89; collected after the classification tasks | "The original scales were validated." | Sec. 5.3; Sec. 5.2 (Task flow) | Reported |
| P01-5-14 | S1 | Task performance | Accuracy (percentage correctly classified). Human accuracy from initial decisions across all 16 instances; AI-assisted accuracy from revised decisions after AI advice. Text says "percentage of correctly classified images" although the task items are hotel reviews | Accuracy used "As both classes are equally distributed" | Sec. 5.3 | Reported (inconsistent) |
| P01-5-15 | all | CTP condition (discussion) | $CTP=\begin{cases}1,&\text{if }RSR\*IA\>(1-RAIR)\*CA\\ 0,&\text{otherwise}\end{cases}$ (Eq. 6), with IA the total number of instances where the human is initially correct and receives incorrect advice and CA the number where the human is initially incorrect and receives correct advice; provided nothing changes in cases where initial decision and AI advice agree | Gain from human involvement must exceed loss from discounting correct AI advice | Sec. 7 Discussion | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests "after controlling for normality" comparing conditions on RAIR, RSR, change in confidence, accuracies, and difference between human and AI-assisted performance | None given | Sec. 6.1 Descriptive analysis | Reported |
| P01-6-02 | S1 | Unit of analysis | Participant: RAIR, RSR and change in self-confidence are aggregated over the 16 instances per participant and compared between conditions | None given | Sec. 5.3; Sec. 6.1 | Inferred: Sec. 5.3 says change in self-confidence is measured "for all task instances per participant"; Table 3 reports per-condition means with SD, implying participant-level scores |
| P01-6-03 | S1 | Handling of repeated trials | Repeated trials summed or turned into ratios per participant (RAIR, RSR, Eq. 5); no trial-level model reported | None given | Sec. 3.2; Sec. 5.3 | Inferred: follows from the formulas and per-participant measures |
| P01-6-04 | S1 | AR / CTP evaluation | Compare individual human and AI performance with human-AI team performance to judge whether CTP, and so AR, was reached | Follows the AR definition (Eq. 4) | Sec. 6.2 Appropriateness of Reliance & Appropriate Reliance | Reported |
| P01-6-05 | S1 | SEM pre-checks | Missing data analysis, outlier detection, normality test (Shapiro), estimator selection before SEM | None given | Sec. 6.3 Structural Equation Model | Reported |
| P01-6-06 | S1 | Estimator | MLR estimator (robust standard errors, scaled test statistics) | Shapiro's test showed several variables deviate significantly from normality | Sec. 6.3 | Reported |
| P01-6-07 | S1 | SEM model | Logistic model in the Lavaan package, version 0.6-9, in R; dependent variables RAIR and RSR | Dependent variables lie between 0 and 1 | Sec. 6.3 | Reported |
| P01-6-08 | S1 | Model fit criteria | χ² > 0.05; RMSEA < 0.05; CFI > 0.96; TLI > 0.95; SRMR < 0.08. Values: 0.083, 0, 1, 1.02, 0.02; described as "excellent overall fit" | Cut-offs cited from Bentler and Hu and Bentler | Sec. 6.3 (Table 4) | Reported |
| P01-6-09 | S1 | Mediation | Partial mediation of explanations on RAIR via change in confidence concluded because the absolute strength of the direct relationship decreased when change in confidence was included | None given | Sec. 6.3 | Reported |
| P01-6-10 | S1 | Significance thresholds | SEM: *** p < .01, ** p < .05, * p < .1; hypotheses with * (p < .1) counted as supported (H1b, H2, H3b). t-test on RAIR reported as significant at p = 0.05 | None given | Sec. 6.3 (Fig. 7, Table 5); Sec. 6.1 | Reported |
| P01-6-11 | S1 | Multiple comparisons | No correction for multiple comparisons reported | — | Sec. 6 Results | Reported |
| P01-6-12 | S1 | Normality handling across analyses | Sec. 6.1 uses t-tests "after controlling for normality"; Sec. 6.3 reports that several variables deviate significantly from normality | None given | Sec. 6.1; Sec. 6.3 | Reported (unsure) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Effect on RAIR | RAIR 29.59% (control) vs 38.87% (feature importance), t = -1.95, p = 0.05; SEM H1b z = 1.73, standardized coefficient 0.08 (p < .1) | Authors suggest explanations may increase people's knowledge of the task | Sec. 6.1 (Table 3); Sec. 6.2; Sec. 6.3 (Table 5); Sec. 7 | Reported |
| P01-7-02 | S1 | Null effect on RSR | RSR 71.87% (control) vs 69.45% (feature importance), t = 0.61, p = 0.54; SEM H1a not supported (z = 0.04, coefficient -0.03) | Authors say new techniques must be developed to distinguish incorrect AI advice; an earlier pretest by the team found initial signs of reduced RSR not confirmed in this larger sample | Sec. 6.2; Sec. 6.3 (Table 5); Sec. 7 | Reported |
| P01-7-03 | S1 | Under-reliance in control | RAIR of 29.59% indicates a "severe share of under-reliance"; low RAIR possibly due to anchoring from the sequential setup | Anchoring effect of sequential setup (limitations) | Sec. 6.2; Sec. 7 (Limitations) | Reported |
| P01-7-04 | S1 | Performance | Human vs AI-assisted accuracy not significantly different between conditions; difference between human and AI-assisted performance differs between conditions (feature importance +2.45 pp, control -1.56 pp; t = 2.29, p = 0.02); authors say explanations improve overall performance. Sec. 6.2: human-AI team performance not significantly different from human accuracy, so CTP and AR were not reached | None given | Sec. 6.1; Sec. 6.2 | Reported (inconsistent) (unsure): Sec. 6.1 says explanations "improve ... the overall performance" while Sec. 6.2 says team performance is not significantly different from human accuracy |
| P01-7-05 | S1 | Change in self-confidence | Text: difference significant (t = -2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 supported (z = 2.30, coefficient 0.13). Table 3 reports change in self-confidence 0.19 (SD 0.42) for control and 0.06 (SD 0.35) for feature importance, i.e. lower in the explanation condition | None given | Sec. 6.1 (Table 3); Sec. 6.3 (Table 5) | Reported (inconsistent) |
| P01-7-06 | S1 | Confidence and RAIR / RSR | Change in confidence positively related to RAIR (H3b, z = 1.84, coefficient 0.11, p < .1); no relation to RSR (H3a, z = 0.02, coefficient 0.00) | None given | Sec. 6.3 (Table 5) | Reported |
| P01-7-07 | S1 | No effect on trust | Explanations had no effect on trust (H4, z = -0.21, coefficient -0.04); trust 4.45 (control) vs 4.4 (feature importance) | Prior research shows this depends on many confounding factors | Sec. 6.1 (Table 3); Sec. 6.3; Sec. 7 | Reported |
| P01-7-08 | S1 | Trust and reliance | Trust decreases RSR (H5a, z = -3.08, coefficient -0.05, p < .01) and increases RAIR (H5b, z = 3.19, coefficient 0.06, p < .01) | None given | Sec. 6.3 (Table 5) | Reported |
| P01-7-09 | S1 | AI accuracy on task set | AI accuracy on the 16 sampled reviews was 50%, versus 86% stated for the model; human accuracy 55.50% (control) and 53.85% (feature importance) initially | None given | Sec. 6.2; Sec. 6.1 (Table 3); Sec. 5.1 | Reported |
| P01-7-10 | S1 | Standard errors | AoR results shown with standard errors of about ±3 pp for each RAIR and RSR value | None given | Sec. 6.2 (Fig. 6) | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult for humans; humans perform only slightly better than chance on this hotel review task, making AR difficult since discrimination requires domain knowledge | Cited prior work (Lai et al.) | Sec. 7 Discussion (Limitations) | Reported |
| P01-8-02 | S1 | Choice of explanations | Generalisability limited by the choice of explanation (feature importance only) | Chosen deliberately as the most modern form of explanation to maximise impact | Sec. 7 (Limitations) | Reported |
| P01-8-03 | all | Classification only | The concept is limited to classification tasks; extension to regression planned (Petropoulos et al. as first approach) | None given | Sec. 7 (Limitations); Sec. 3.2 | Reported |
| P01-8-04 | all | Sequential setup changes the task | Doing the task alone first may mentally prepare the human, may reduce over-reliance, and may induce anchoring, possibly causing the low RAIR; sequential tasks may not be possible or desired in real settings; measurement should be seen as an approximation of real behaviour | Cites Buçinca et al. on cognitive forcing | Sec. 7 (Limitations) | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Simulating a human model from a data set of human-only decisions, or a latent reliance construct (Tejeda et al.); both are approximations; future work should compare | None given | Sec. 7 (Limitations) | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalisability; future work could study professional deception detection screening services | Deception detection of digital information is often done in online communities | Sec. 5.2 (Participant information) | Reported |
| P01-8-07 | all | Confirmation and collaboration cases out of scope | Cases where final decision differs from both initial decision and advice (collaboration) are relevant to CTP but outside the scope | Not a reliance outcome | Sec. 3.2 | Reported |
| P01-8-08 | all | Limited scope overall | Authors say the study was "conducted in a limited scope" | None given | Sec. 7 Discussion | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or reason given | Sec. 5.2; Sec. 6.3 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific.co) stated | Sec. 5.2 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded; reason given as failed manipulation check (Sec. 5.2) and failed attention check (Sec. 6.3) | Sec. 5.2; Sec. 6.3 | Reported (inconsistent) |
| P01-9-04 | Attention or manipulation checks | Attention control question (colour of grass); a manipulation check is mentioned but not described | Sec. 5.2 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training excluded | Sec. 5.2 (Reward) | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups | Sec. 5.2 (Task flow) | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated | Sec. 5.2 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling of 16 from a 32-review test set: four per confusion matrix class, two positive and two negative sentiment | Sec. 5.2 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data not named); 50% on the 16 down-sampled task reviews | Sec. 5.1; Sec. 6.2 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants given a general intuition of the AI but no specific performance information | Sec. 5.2 (Task flow) | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during the 16 main tasks | Sec. 5.2 (Task flow) | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated directly; measures are aggregated per participant (Sec. 5.3) | Sec. 5.3; Sec. 6 | Not reported (inferred as participant; see P01-6-02) |
| P01-9-13 | Handling of repeated measures within participants | Not stated directly; trials aggregated into per-participant ratios and sums | Sec. 3.2; Sec. 5.3; Sec. 6 | Not reported (inferred; see P01-6-03) |
| P01-9-14 | Correction for multiple comparisons | None mentioned | Sec. 6 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | Whole paper | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | Whole paper | Not reported |
| P01-9-17 | Ethics approval | None mentioned | Whole paper | Not reported |
