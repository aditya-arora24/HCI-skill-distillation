# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: paper.md (arXiv HTML version converted to Markdown); PDF file name not given in the materials supplied
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: The Markdown copy has no page numbers. The Page column cites section number and heading (e.g. "Sec. 5.2 Study Design and Procedure"), tables and figures by their number, and equations by their number.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by: (not yet verified)   Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

The paper reports one experiment.

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | |
| Task | Deceptive hotel review classification: participants decided whether a given hotel review was deceptive or genuine. Reviews come from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; the deceptive ones were created by crowd-workers. Each participant did 16 main reviews (plus 2 training reviews), each in two steps: initial decision alone, then a possibly revised decision after AI advice. | Sec. 5.1 Task, Model, and Explanations; Sec. 5.2 Study Design and Procedure |
| Participants | Prolific.co; experiment conducted with 200 participants; 1 excluded; final N = 199 (Control = 100, Feature importance = 99). | Sec. 5.2 (Participant information; Table 2); Sec. 6.3 Structural Equation Model |
| AI behaviour | Support Vector Machine with accuracy of 86%. Participants saw a "general intuition of the AI but not ... specific performance information". On the 16 selected reviews (four from each confusion-matrix cell) the "down-sampled AI performance is 50 % for both conditions". Advice shown as a statement, e.g. "the AI predicts that the review is fake"; in the explanation condition with LIME feature importance shown as highlighted words, with direction of effect and three effect sizes. | Sec. 5.1; Sec. 5.2 (Task flow); Sec. 6.2 Appropriateness of Reliance & Appropriate Reliance |
| Design | Between-subject; 2 conditions (control: AI advice without explanations; feature importance: AI advice with feature importance explanations). | Sec. 5.2 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); Appropriate Reliance (AR, via complementary team performance); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy. | Sec. 3.2; Sec. 3.3; Sec. 5.3 Evaluation Measures |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Research aims | (1) Define AR and develop a measurement concept (AoR); (2) analyze how the provision of explanations influences AoR and the achievement of AR states, including trust and self-confidence as possible mediators. | Current research on AR is ambiguous in definition, measurement and impact factors; literature on effects of explanations is ambiguous (some studies find explanations support AR, others "blind trust"). | Sec. 1 Introduction | Reported |
| P01-1-02 | all | Focus on systematic errors | The paper focuses on the setting where a significant proportion of task instances exhibit systematic errors (humans can in principle differentiate correct from incorrect advice case by case). | The solution with only random errors is relatively simple (always rely if AI better on average, never if worse). | Sec. 3.1 Reliance and Appropriateness | Reported |
| P01-1-03 | S1 | Dependent variables | The two AoR dimensions, RAIR and RSR, are used as dependent variables, with separate hypotheses for each. | Inherent differences between them: RAIR concerns cases where the human is initially incorrect and gets correct advice; RSR concerns cases where the human is initially correct and gets incorrect advice. | Sec. 4 Theory Development And Hypotheses | Reported |
| P01-1-04 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional. | Explanations may let humans detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect exceeds the other is unclear. | Sec. 4 | Reported |
| P01-1-05 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | Explanations help humans who were initially wrong derive and validate new knowledge; with correct advice, a convincing effect of explanations would only increase RAIR (illustrated with the dog/rat example, Fig. 3). | Sec. 4; Fig. 3 | Reported |
| P01-1-06 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | Change in confidence after seeing advice reflects the combination of self-assessment and the AI's assessment; explanations should affect confidence after advice, not initial self-confidence. | Sec. 4 | Reported |
| P01-1-07 | S1 | H3a | "An increased change in human self-confidence increases the relative self-reliance (RSR)." | Authors hypothesize change in self-confidence positively correlates with discrimination capability. | Sec. 4 | Reported |
| P01-1-08 | S1 | H3b | "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Same as H3a. | Sec. 4 | Reported |
| P01-1-09 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust. | Sec. 4 | Reported |
| P01-1-10 | S1 | H5a | "Trust decreases the relative self-reliance (RSR)." | Over-trust can result in over-reliance on automation, which should decrease RSR. | Sec. 4 | Reported |
| P01-1-11 | S1 | H5b | "Trust increases the relative AI reliance (RAIR)." | Trust increases reliance, so it should also increase RAIR. | Sec. 4 | Reported |
| P01-1-12 | S1 | Trust construct | Trust is the specific trust in the developed AI advisor, defined as a belief in the integrity, benevolence, trustworthiness and predictability of the AI advisor. | Follows cited prior work [15, 17, 21, 49]. | Sec. 4 | Reported |
| P01-1-13 | S1 | Confidence construct | Confidence is a person's degree of belief that their own decision is correct; the hypothesized construct is the change in confidence after seeing AI advice, not static self-confidence. | Authors hypothesize absolute confidence plays a minor role compared to the change. | Sec. 4 | Reported |
| P01-1-14 | S1 | Research model | All hypotheses combined into one research model (Fig. 4): explanations -> RSR, RAIR, change in self-confidence, trust; change in self-confidence -> RSR, RAIR; trust -> RSR, RAIR. | None given | Sec. 4; Fig. 4 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a review is deceptive or genuine. | None given | Sec. 5.1 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews created by crowd-workers, giving ground truth labels. | None given | Sec. 5.1 | Reported |
| P01-2-03 | S1 | AI model and accuracy | Support Vector Machine with an accuracy of 86%. The data on which 86% was computed is not stated. | Performance is similar to that in related literature [42]. | Sec. 5.1 | Reported |
| P01-2-04 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selecting four reviews from each confusion-matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant. | To isolate the effects of discriminating AI advice; ensures a high-performing AI that should provide good explanations but also the potential for incorrect AI advice. | Sec. 5.2 | Reported |
| P01-2-05 | S1 | AI accuracy on shown instances | "The down-sampled AI performance is 50 % for both conditions." Consistent with 8 of 16 selected reviews being FP/FN. | None given | Sec. 6.2; Sec. 5.2 | Reported |
| P01-2-06 | S1 | Whether same reviews used across participants/conditions | "In each condition, participants are provided with 16 reviews"; the paper does not say whether every participant saw the same 16 reviews. | None given | Sec. 5.2 | Inferred (unsure): the single 32-review test set and fixed per-cell sampling suggest a common set, but this is not stated |
| P01-2-07 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to computed influence on the AI decision; direction of effect shown; values differentiated into three effect sizes following Lai et al. [42]. | LIME is the most common technique for textual data; highlighting words is a common way to display values for text. | Sec. 5.1 | Reported |
| P01-2-08 | S1 | Interface | Online experiment GUI (Fig. 5): step 1 plain review with classification; step 2 AI advice (with explanations in the feature importance condition). Interface design adapted from Lai et al. [42]. | None given | Sec. 5.1; Fig. 5 | Reported |
| P01-2-09 | S1 | Advice format (control) | Simple AI advice statement, e.g. "the AI predicts that the review is fake". | None given | Sec. 5.2 (Task flow) | Reported |
| P01-2-10 | S1 | Class balance | Both classes are equally distributed. | Stated as the reason accuracy was used as the performance measure. | Sec. 5.3 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Between-subject online experiment. | None given | Sec. 5.2 | Reported |
| P01-3-02 | S1 | Conditions | Two conditions: (1) control: AI advice without feature importance explanations; (2) feature importance condition: AI advice plus LIME feature importance explanations. | None given | Sec. 5.2 | Reported |
| P01-3-03 | S1 | Baseline | Control condition with AI advice only; human-alone performance is captured within-person through the initial decision in both conditions. | Initial decision follows the JAS paradigm to measure appropriateness more narrowly. | Sec. 3.2; Sec. 5.2; Sec. 5.3 | Reported |
| P01-3-04 | S1 | Condition assignment | Participants randomly assigned to the condition groups. Randomisation method not described. | To control for internal validity. | Sec. 5.2 (Task flow) | Reported |
| P01-3-05 | S1 | Controlled factors | Same task, same instance sampling scheme (16 reviews per condition), same training (two tasks), same reward scheme in both conditions; the introduction differed by condition (AI alone vs AI including feature importance). | None given | Sec. 5.2 | Reported |
| P01-3-06 | S1 | Covariates | Demographic variables (age, gender, education) collected and reported descriptively (Table 2); not reported as used as covariates in analyses. | None given | Sec. 5.2; Table 2 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited on "Prolific.co". | Deception detection of digital information is often done in online communities (given in response to the note that crowd workers may limit generalizability). | Sec. 5.2 (Participant information) | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) reported. | None given | Sec. 5.2 | Reported |
| P01-4-03 | S1 | Sample size | Experiment conducted with 200 participants. No justification (e.g. power analysis) given. | None given | Sec. 1; Sec. 5.2 | Reported |
| P01-4-04 | S1 | Exclusions | One participant in the feature importance condition excluded. Sec. 5.2 says the reason was "a failed manipulation check"; Sec. 6.3 says the participant "failed our attention check". Final N = 199 (Control 100, Feature importance 99). | None given | Sec. 5.2 (Participant information); Sec. 6.3; Table 2 | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | Experiment begins with an attention control question asking participants to state the color of grass. | None given | Sec. 5.2 (Task flow) | Reported |
| P01-4-06 | S1 | Payment and bonus | Base payment of 5.83 Euro plus an additional 12 Cents for every correct decision; the two training classifications do not count. Whether "correct decision" refers to initial, final or both decisions is not stated. | To incentivize the participants. | Sec. 5.2 (Reward) | Reported |
| P01-4-07 | S1 | Demographics | Age mean 27.5, SD 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other. | None given | Table 2 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Overall procedure | Attention question -> random assignment -> task introduction (AI alone or AI with feature importance; general intuition of the AI, no specific performance information) -> two training tasks with feedback -> 16 main tasks -> trust and demographic questionnaire. | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-02 | S1 | Trial procedure (sequential) | Per review: participant sees plain text without AI advice, classifies it and gives a confidence rating; then receives AI advice (with or without explanations); then can change the initial decision and gives a new self-confidence rating. | Sequential task processing is essential for the AoR measurement concept; following JAS paradigm, without the initial decision it is not traceable how the human would have decided without AI advice. | Sec. 3.2; Sec. 5.2 (Task flow) | Reported |
| P01-5-03 | S1 | Trial order | Order of the 16 reviews within a participant not reported. | None given | Sec. 5.2 | Reported |
| P01-5-04 | S1 | Training | Two training tasks to familiarize participants with the task, the AI and (depending on condition) its explanations; training classifications do not count for the final evaluation. | To familiarize participants with the task and the AI. | Sec. 5.2 (Task flow; Reward) | Reported |
| P01-5-05 | S1 | Feedback | Feedback given on the two training tasks; no feedback on performance during the 16 main tasks. | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-06 | S1 | Information on AI accuracy | Participants given a general intuition of the AI but not specific performance information. | None given | Sec. 5.2 (Task flow) | Reported |
| P01-5-07 | S1 | Reliance outcomes (instance level) | Of 8 combinations of initial decision, AI advice and final decision, the 4 where initial decision equals AI advice (confirmation cases) are excluded. Remaining outcomes: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance). | (1) If the same decision is made in all three steps it is impossible to objectively measure whether AI or self-reliance was present; (2) if final decision differs from both advice and initial decision, it is questionable whether this is a reliance outcome (more human-AI collaboration, beyond scope). | Sec. 3.2; Fig. 1 | Reported |
| P01-5-08 | S1 | RAIR formula | $Relative\\AI\\reliance\\(RAIR)=\frac{\sum\_{i=0}^{N}CAIR\_{i}}{\sum\_{i=0}^{N}CA\_{i}}$ (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the human decision after the AI recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision, zero otherwise. | None given | Sec. 3.2, Eq. (1) | Reported |
| P01-5-09 | S1 | RSR formula | $Relative\\self{\text{-}}reliance\\(RSR)=\frac{\sum\_{i=0}^{N}CSR\_{i}}{\sum\_{i=0}^{N}IA\_{i}}$ (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after AI advice is correct. IA_i is one if the initial human decision was correct and the AI advice was incorrect. | None given | Sec. 3.2, Eq. (2) | Reported |
| P01-5-10 | S1 | AoR | $Appropriateness\\of\\Reliance\\(AoR)=(RSR;RAIR)$ (Eq. 3). Ranges 0 to 1 on both dimensions; RSR = RAIR = 1 is "optimal AoR", described as most likely a theoretical goal. Fig. 2 shows RAIR on the x-axis and RSR on the y-axis. | Humans will not always discriminate perfectly, and random errors reduce AoR. | Sec. 3.2, Eq. (3); Fig. 2 | Reported |
| P01-5-11 | S1 | AR definition | $Appropriate\\ Reliance(AR)=\begin{cases}1,&\text{if }P\_{H\\AI}\>max(P\_{H},P\_{AI})\\ 0,&\text{otherwise}\end{cases}$ (Eq. 4). P_H_AI: performance after receiving AI advice; P_H: individual human performance; P_AI: individual AI performance. Any tuple of RAIR and RSR that leads to CTP is AR. | Objective-oriented perspective focused on performance, following Talone [69] and Wang and Yin [74]. | Sec. 3.3 Definition of Appropriate Reliance, Eq. (4) | Reported |
| P01-5-12 | S1 | Change in self-confidence | $Change\\in\\self{\text{-}}confidence=\sum\_{i=1}^{16}Conf\_{H2},i-Conf\_{H},i$ (Eq. 5), measured for all task instances per participant. Conf_H: self-confidence doing the instance alone; Conf_H2: self-confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?"). | None given | Sec. 5.3, Eq. (5) | Reported |
| P01-5-13 | S1 | Trust instrument | Trust in the AI advisor measured as a latent construct with four 7-point Likert items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy." Cronbach's Alpha 0.89. Collected after the classification tasks. | The original scales were validated. | Sec. 5.3; Sec. 5.2 (Task flow) | Reported |
| P01-5-14 | S1 | Accuracy measures | Task performance measured as accuracy, described as "the percentage of correctly classified images" (the task uses hotel reviews). Human accuracy: initial decision across all 16 instances; AI-assisted accuracy: revised decision after AI advice. | Both classes equally distributed. | Sec. 5.3 | Reported (inconsistent): the text says "images" although the stimuli are hotel reviews (Sec. 5.1) |
| P01-5-15 | S1 | Demographics collection | Demographic variables collected after the classification tasks. | None given | Sec. 5.2 (Task flow) | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Descriptive comparison | Descriptive results split by condition (Table 3); significance evaluated with t-tests "after controlling for normality". Type of t-test not stated. | None given | Sec. 6.1 Descriptive analysis | Reported |
| P01-6-02 | S1 | Unit of analysis | RAIR, RSR, change in self-confidence, trust and accuracies are computed per participant (change in self-confidence summed over 16 instances per participant), and conditions compared on these. | None given | Sec. 5.3; Sec. 6.1 | Inferred: per-participant computation is stated for change in self-confidence; for RAIR/RSR it follows from the ratios being summed over a participant's N instances and compared between groups |
| P01-6-03 | S1 | Handling of repeated trials | Repeated trials aggregated into per-participant ratios/sums before analysis; no trial-level or mixed model reported. | None given | Sec. 3.2; Sec. 5.3; Sec. 6 | Inferred: follows from the aggregate formulas and analyses reported |
| P01-6-04 | S1 | CTP / AR test | AR evaluated by comparing individual human and AI performance with human-AI team performance; team performance not significantly different from human accuracy, so CTP not reached and AR not displayed. Test used not named. | Required by the AR definition. | Sec. 6.2 | Reported |
| P01-6-05 | S1 | SEM pre-checks | Before SEM: missing data analysis, outlier detection, normality test, choice of estimator. No missing data, no outliers. Shapiro's test showed several variables deviate significantly from normality. | None given | Sec. 6.3 | Reported |
| P01-6-06 | S1 | Normality: t-tests vs SEM | t-tests are described as run "after controlling for normality" (Sec. 6.1); for the SEM, Shapiro's test indicates several variables deviate from normal distributions (Sec. 6.3). The paper does not say which variables or how this bears on the t-tests. | None given | Sec. 6.1; Sec. 6.3 | Reported |
| P01-6-07 | S1 | Estimator | MLR estimator (robust standard errors, scaled test statistics). | Several variables deviate significantly from normality. | Sec. 6.3 | Reported |
| P01-6-08 | S1 | SEM model and software | Logistic model in the Lavaan package, version 0.6-9, in R; dependent variables RAIR and RSR. | Dependent variables are between 0 and 1. | Sec. 6.3 | Reported |
| P01-6-09 | S1 | Model fit | Fit criteria and values (Table 4): chi-squared > 0.05 [7], value 0.083; RMSEA < 0.05, value 0; CFI > 0.96, value 1; TLI > 0.95, value 1.02; SRMR < 0.08, value 0.02. Described as "excellent overall fit". | Thresholds from cited sources [7, 30]. | Sec. 6.3; Table 4 | Reported |
| P01-6-10 | S1 | Mediation | Partial mediation of explanations -> RAIR by change in confidence concluded from the decrease in the absolute strength of the explanations -> RAIR relationship when change in confidence is included. No formal indirect-effect test reported. | None given | Sec. 6.3 | Reported |
| P01-6-11 | S1 | Significance thresholds | SEM: *** p < 0.01, ** p < 0.05, * p < 0.1 (Fig. 7, Table 5); hypotheses with * (p < 0.1) marked "supported" (H1b, H2, H3b). t-test for RAIR with p = 0.05 described as significant. | None given | Sec. 6.1; Sec. 6.3; Fig. 7; Table 5 | Reported |
| P01-6-12 | S1 | Multiple comparison correction | No correction reported. | None given | Sec. 6 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | Descriptives | Control: RAIR 29.59%, RSR 71.87%, trust 4.45 (1.17), change in self-confidence 0.19 (0.42), AI-assisted accuracy 53.94%, human accuracy 55.50%. Feature importance: RAIR 38.87%, RSR 69.45%, trust 4.4 (1.18), change in self-confidence 0.06 (0.35), AI-assisted accuracy 56.30%, human accuracy 53.85%. | None given | Table 3 | Reported |
| P01-7-02 | S1 | Explanations increase RAIR | RAIR significantly higher with explanations (t = -1.95, p = 0.05); SEM H1b supported (z = 1.73, standardized coefficient 0.08, p < 0.1). | Authors suggest explanations may increase people's knowledge of the task. | Sec. 6.1; Sec. 6.2; Table 5; Sec. 7 | Reported |
| P01-7-03 | S1 | Null effect on RSR | RSR not significantly different (71.87% ± 3pp vs 69.45% ± 3pp; t = 0.61, p = 0.54); SEM H1a not supported (z = 0.04, coefficient -0.03). Authors say RAIR did not rise simply through relying more on AI, as that would also have reduced RSR significantly. | Suggests new techniques must be developed to distinguish incorrect AI advice. | Sec. 6.2; Table 5; Sec. 7 | Reported |
| P01-7-04 | S1 | Change in self-confidence direction | Sec. 6.1 states the change in confidence difference is significant (t = -2.33, p = 0.02) "which means that on average people feel more confident after receiving AI advice including explanations", and SEM H2 is supported (coefficient 0.13). Table 3, however, lists a larger change for Control (0.19) than for Feature Importance (0.06). | None given | Sec. 6.1; Table 3; Table 5 | Reported (inconsistent) |
| P01-7-05 | S1 | Accuracy | Neither AI-assisted nor human accuracy differs significantly between conditions. Difference between human and AI-assisted performance is significant between conditions (feature importance +2.45 pp; control -1.56 pp; t = 2.29, p = 0.02). | None given | Sec. 6.1 | Reported |
| P01-7-06 | S1 | No CTP / AR | AI performance on the shown instances 50% in both conditions; human-AI team performance not significantly different from human accuracy; CTP not reached, AR not displayed. | None given | Sec. 6.2 | Reported |
| P01-7-07 | S1 | Low RAIR / under-reliance | Control RAIR of 29.59% shows a severe share of under-reliance; high RSR indicates humans could differentiate wrong advice and self-rely. The sequential setup may have induced anchoring that contributed to the overall low RAIR. | Anchoring from the sequential task setup [9]. | Sec. 6.2; Sec. 7 (Limitations) | Reported |
| P01-7-08 | S1 | No effect of explanations on trust | H4 not supported (z = -0.21, coefficient -0.04). | Prior research shows this depends on many confounding factors. | Table 5; Sec. 7 | Reported |
| P01-7-09 | S1 | Trust effects | Trust decreases RSR (H5a: z = -3.08, coefficient -0.05, p < 0.01) and increases RAIR (H5b: z = 3.19, coefficient 0.06, p < 0.01). | None given | Sec. 6.3; Table 5 | Reported |
| P01-7-10 | S1 | Confidence effects | Change in confidence -> RAIR supported (H3b: z = 1.84, coefficient 0.11, p < 0.1); change in confidence -> RSR not supported (H3a: z = 0.02, coefficient 0.00). Effect of explanations on RAIR partially mediated by change in confidence. | None given | Sec. 6.3; Table 5 | Reported |
| P01-7-11 | S1 | Pretest discrepancy | An earlier study by the same team [63] found initial signs of reduced RSR in a pretest; this larger study finds the effect not significant. | Larger sample. | Sec. 7, footnote 6 | Reported |
| P01-7-12 | all | CTP condition | $CTP=\begin{cases}1,&\text{if }RSR\*IA\>(1-RAIR)\*CA\\ 0,&\text{otherwise}\end{cases}$ (Eq. 6). IA: total number of instances where the human is initially correct and receives incorrect advice; CA: number where the human is initially incorrect and receives correct advice. Holds provided nothing changes in cases where the initial decision and AI advice agree. | Gain through human involvement must exceed loss through discounting correct AI advice. | Sec. 7, Eq. (6), footnote 7 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult for humans; on this hotel review task humans perform only slightly better than chance [42]. | This makes AR difficult because discrimination requires human domain knowledge. | Sec. 7 (Limitations) | Reported |
| P01-8-02 | S1 | Choice of explanations | Generalizability limited by the choice of explanation. | Authors deliberately chose the most modern form of explanation to maximize impact. | Sec. 7 (Limitations) | Reported |
| P01-8-03 | all | Classification only | The concept is limited to classification tasks; extension to regression is left to future work (cites Petropoulos et al. [56]). | None given | Sec. 7 (Limitations); Sec. 3.2 | Reported |
| P01-8-04 | S1 | Sequential setup changes the task | Doing the task alone first may prepare the human mentally, may reduce over-reliance [9], and may induce anchoring that prevents active use of the AI; may explain the low RAIR. Sequential tasks may not be possible or desired in real settings; the measurement should be seen as an approximation of real behaviour. | Prior research [9]. | Sec. 7 (Limitations) | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Suggested alternatives: simulate a human model from a data set of instances solved without AI advice to approximate the initial decision (also an approximation), or a latent reliance construct [70]; future work should compare approaches. | None given | Sec. 7 (Limitations) | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could study professional deception detection screening services. | Deception detection of digital information is often done in online communities. | Sec. 5.2 (Participant information) | Reported |
| P01-8-07 | all | Confirmation and collaboration cases excluded | Cases where initial decision and AI advice agree, and cases where the final decision differs from both, are outside the reliance measure; collaboration cases relevant to CTP are beyond scope. | See P01-5-07. | Sec. 3.2 | Reported |
| P01-8-08 | all | Random errors | Random errors reduce AoR and cannot be discriminated; optimal AoR is most likely a theoretical goal. | None given | Sec. 3.2 | Reported |
| P01-8-09 | S1 | Limited scope | Study described as "conducted in a limited scope". | None given | Sec. 7 Discussion | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or other justification. | Sec. 1; Sec. 5.2; Sec. 6.3 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only the platform (Prolific.co) is named; no eligibility criteria. | Sec. 5.2 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One participant excluded; reason given as failed manipulation check (Sec. 5.2) and as failed attention check (Sec. 6.3). | Sec. 5.2; Sec. 6.3 | Reported (Sec. 5.2, Sec. 6.3; inconsistent wording) |
| P01-9-04 | Attention or manipulation checks | Attention question asking the colour of grass at the start. No separate manipulation check described, although Sec. 5.2 refers to a "failed manipulation check". | Sec. 5.2 (Task flow; Participant information); Sec. 6.3 | Reported (Sec. 5.2) |
| P01-9-05 | Payment and the basis of any bonus | Base 5.83 Euro plus 12 Cents per correct decision; training classifications excluded. | Sec. 5.2 (Reward) | Reported (Sec. 5.2) |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups; method not detailed. | Sec. 5.2 (Task flow) | Reported (Sec. 5.2) |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated. | Sec. 5.2 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from a 32-review test set: four per confusion-matrix cell, two positive and two negative sentiment. | Sec. 5.2 | Reported (Sec. 5.2) |
| P01-9-09 | AI accuracy: what was reported, and on which data | 86% for the SVM (data not specified); 50% on the down-sampled instances shown. | Sec. 5.1; Sec. 6.2 | Reported (Sec. 5.1, Sec. 6.2) |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants given a general intuition of the AI but not specific performance information. | Sec. 5.2 (Task flow) | Reported (Sec. 5.2) |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during main tasks. | Sec. 5.2 (Task flow; Reward) | Reported (Sec. 5.2) |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; per-participant aggregation implied by Eq. 5 ("per participant") and the ratio measures. | Sec. 5.3; Sec. 6 | Not reported (inferred participant level; see P01-6-02) |
| P01-9-13 | Handling of repeated measures within participants | No explicit statement; trials aggregated into per-participant measures. | Sec. 5.3; Sec. 6 | Not reported (see P01-6-03) |
| P01-9-14 | Correction for multiple comparisons | None mentioned. | Sec. 6 | Not reported |
| P01-9-15 | Pre-registration | None mentioned. | Whole paper | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned. | Whole paper | Not reported |
| P01-9-17 | Ethics approval | None mentioned. | Whole paper | Not reported |
