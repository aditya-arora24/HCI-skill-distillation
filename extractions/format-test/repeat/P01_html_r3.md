# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: Not given in the materials supplied to the extractor (working copy: paper.md, the arXiv HTML version converted to Markdown)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: This copy has no page numbers (arXiv HTML converted to Markdown). The Page column cites section numbers and headings (and table/figure/equation numbers) instead of printed or PDF page numbers.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one behavioural experiment) | Sec. 5 Experimental Design; Sec. 6 Results |
| Task | Participants classified whether a hotel review was deceptive ("fake") or genuine; reviews from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | Sec. 5.1 Task, Model, and Explanations |
| Participants | Recruited on Prolific.co; 200 took part; 1 excluded; final N = 199 (Control = 100, Feature importance = 99) | Sec. 5.2 Study Design and Procedure (Participant information, Table 2); Sec. 6.3 Structural Equation Model |
| AI behaviour | Support Vector Machine with an accuracy of 86%; on the 16 selected reviews the "down-sampled AI performance" was 50%. Advice shown as a statement such as "the AI predicts that the review is fake", either alone (control) or with LIME feature-importance word highlighting showing direction and three effect sizes. Participants were given "a general intuition of the AI but not ... specific performance information" | Sec. 5.1; Sec. 5.2 (Task flow); Sec. 6.2 Appropriateness of Reliance & Appropriate Reliance |
| Design | Between-subject; 2 conditions (control: AI advice without explanations; feature importance: AI advice with feature-importance explanations) | Sec. 5.2 Study Design and Procedure |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); appropriate reliance (AR) via complementary team performance; change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy | Sec. 3.2; Sec. 3.3; Sec. 5.3 Evaluation Measures |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | (1) Define appropriate reliance (AR) and develop a measurement concept (AoR); (2) analyse how providing explanations influences AoR and the achievement of AR states. | Current research uses AR inconsistently, both as a binary target state and as a metric; literature on effects of explanations is ambiguous (some studies show support for AR, others "blind trust"). | Sec. 1 Introduction | Reported |
| P01-1-02 | all | Construct: reliance | Reliance defined as a behaviour (not a feeling or attitude), directly observable; following Scharowski et al.: "user's behavior that follows from the advice of the system". | Defining reliance as behaviour clarifies the role of trust (an attitude). | Sec. 3.1 Reliance and Appropriateness | Reported |
| P01-1-03 | all | Scope: systematic vs random AI errors | The paper focuses on the setting in which a significant proportion of task instances exhibit systematic errors (which humans can identify), not only random errors. | With only random errors the solution is "relatively simple" (always rely if AI better on average, never if worse). | Sec. 3.1 Reliance and Appropriateness | Reported |
| P01-1-04 | all | Construct: AR definition | AR defined with respect to performance and complementary team performance (CTP): $Appropriate\\ Reliance(AR)=\begin{cases}1,&\text{if }P\_{H\\AI}\>max(P\_{H},P\_{AI})\\ 0,&\text{otherwise}\end{cases}$ (Eq. 4), with $P\_{H\\AI}$ performance after receiving AI advice, $P\_{H}$ individual human performance, $P\_{AI}$ individual AI performance. Any tuple of RAIR and RSR that leads to CTP is considered AR. | Objective-oriented perspective; AR should be defined in the context of the task; follows Talone and Wang and Yin. | Sec. 3.3 Definition of Appropriate Reliance | Reported |
| P01-1-05 | all | Dependent variables | The two AoR dimensions, RAIR and RSR, are treated as separate dependent variables with separate hypotheses. | Inherent differences: RAIR concerns initially incorrect humans receiving correct advice; RSR concerns initially correct humans receiving incorrect advice. | Sec. 4 Theory Development And Hypotheses | Reported |
| P01-1-06 | all | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional. | Explanations may help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect dominates is unclear. | Sec. 4 | Reported |
| P01-1-07 | all | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." Positive direction. | Humans who are initially wrong lack domain knowledge; explanations help derive and validate new knowledge; with correct advice, greater overall reliance would simply increase RAIR (illustrated with the dog/rat example in Fig. 3). | Sec. 4; Fig. 3 | Reported |
| P01-1-08 | all | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." | The change in confidence after seeing AI advice reflects the combination of self-assessment and the AI's assessment; explanations should affect confidence after advice, not initial confidence. | Sec. 4 | Reported |
| P01-1-09 | all | H3a, H3b | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Authors hypothesise the change in self-confidence positively correlates with discrimination capability. | Sec. 4 | Reported |
| P01-1-10 | all | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." Trust defined as belief in integrity, benevolence, trustworthiness and predictability of the specific AI advisor. | Understanding is crucial in building trust; psychological research shows explanations by humans generally increase trust. | Sec. 4 | Reported |
| P01-1-11 | all | H5a, H5b | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance (lowering RSR); trust increases reliance (raising RAIR). | Sec. 4 | Reported |
| P01-1-12 | all | Research model | All hypotheses combined into one integrated research model (Fig. 4) with change in self-confidence and trust as mediators between explanations and RAIR/RSR. | None given beyond the hypotheses above. | Sec. 4; Fig. 4 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine. | None given for choosing this task (Sec. 5.2 notes deception detection of digital information is often done in online communities, in the context of using crowd workers). | Sec. 5.1 Task, Model, and Explanations | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews created by crowd-workers, giving ground-truth labels. | None given. | Sec. 5.1 | Reported |
| P01-2-03 | S1 | AI model and accuracy | Support Vector Machine with an accuracy of 86%. The paper does not say on which data the 86% was measured or how the model was trained. | 86% is similar to performance in related literature. | Sec. 5.1 | Reported |
| P01-2-04 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selecting four reviews from each confusion-matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant. How the 32-review test set was drawn from the 800 reviews is not stated. | "Advanced sampling strategy to isolate the effects of discriminating AI advice"; ensures a high-performing AI that should provide good explanations but also potential for incorrect AI advice. | Sec. 5.2 Study Design and Procedure | Reported |
| P01-2-05 | S1 | AI accuracy on presented instances | "The down-sampled AI performance is 50 % for both conditions." This follows from the selection: 8 of the 16 reviews are TP/TN (AI correct) and 8 are FP/FN (AI incorrect). | None given. | Sec. 6.2; Sec. 5.2 | Reported (the 8/8 derivation is Inferred from the sampling description) |
| P01-2-06 | S1 | Explanation technique | LIME feature-importance explanations; words highlighted according to computed influence on the AI's decision, with direction of effect and values grouped into three effect sizes, following Lai et al. | LIME is the most common technique for textual data; highlighting words is a common display technique for text. Limitations section: "deliberately chosen the most modern form of explanation to maximize the impact of our results". | Sec. 5.1; Sec. 7 Discussion (Limitations) | Reported |
| P01-2-07 | S1 | Interface | Online experiment GUI (Fig. 5): step 1 shows plain review text for initial classification; step 2 shows AI advice (with highlighting in feature-importance condition). Interface design adapted from Lai et al. | None given. | Sec. 5.1; Fig. 5 | Reported |
| P01-2-08 | S1 | Advice format (control) | Control participants receive a simple advice statement, e.g. "the AI predicts that the review is fake". | None given. | Sec. 5.2 (Task flow) | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Between-subject online experiment. | None given. | Sec. 5.2 Study Design and Procedure | Reported |
| P01-3-02 | S1 | Conditions | Two conditions: control (AI advice without feature-importance explanations) and feature importance (AI advice with feature-importance explanations). | None given. | Sec. 5.2 | Reported |
| P01-3-03 | S1 | Baseline | Control condition is AI advice without explanations; there is no no-AI condition. Human-alone performance is taken from the initial decision within each trial. | None given (the initial decision is part of the AoR measurement concept, see P01-5-02). | Sec. 5.2; Sec. 5.3 | Inferred (no no-AI condition is described; human accuracy is computed from initial decisions) |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to the condition groups. | "To control for internal validity". | Sec. 5.2 (Task flow) | Reported |
| P01-3-05 | S1 | Controlled factors | Same 16 reviews (balanced across confusion-matrix classes and sentiment) in each condition; both conditions get introduction, two training tasks with feedback, and no performance information about the AI. | Sampling strategy reason as in P01-2-04. | Sec. 5.2 | Reported |
| P01-3-06 | S1 | Group sizes | Control = 100; Feature importance = 99. | None given. | Sec. 5.2, Table 2 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Prolific.co. | Authors note crowd workers might limit generalizability, but deception detection of digital information is often done in online communities. | Sec. 5.2 (Participant information) | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) are reported. | None given. | Sec. 5.2 | Reported (absence) |
| P01-4-03 | S1 | Sample size | 200 participants; no justification or power analysis given. | None given. | Sec. 5.2; Sec. 1 Introduction | Reported |
| P01-4-04 | S1 | Exclusions | One participant in the feature-importance condition excluded; final N = 199. The reason is stated as "a failed manipulation check" (Sec. 5.2) and as "failed our attention check" (Sec. 6.3). | None given. | Sec. 5.2 (Participant information); Sec. 6.3 Structural Equation Model | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | The experiment starts with an attention control question asking participants to state the color of grass. | None given. | Sec. 5.2 (Task flow) | Reported |
| P01-4-06 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count. Whether "decision" means the initial, the revised, or both decisions is not stated. | "To incentivize the participants". | Sec. 5.2 (Reward) | Reported |
| P01-4-07 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% Bachelor, 14% Master, 16% other. Collected after the classification tasks. | None given. | Sec. 5.2, Table 2; Sec. 5.2 (Task flow) | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question (color of grass) → random assignment → introduction to task and to AI (with or without feature importance) → two training tasks with feedback → 16 main tasks (sequential two-step) → trust questionnaire and demographics. | None given for the overall order. | Sec. 5.2 (Task flow) | Reported |
| P01-5-02 | S1 | Trial procedure (sequential) | Each main task: participant sees plain review text, classifies it as deceptive or genuine and gives a confidence rating; then receives AI advice (statement only, or with explanations); then may change the initial decision and gives a new self-confidence rating. | Sequential task processing is essential for the AoR measurement concept; follows the judge-advisor system paradigm so it is traceable how the human would have decided without the advice. | Sec. 5.2 (Task flow); Sec. 3.2 Towards a Measurement Concept | Reported |
| P01-5-03 | S1 | Trial order | The order of the 16 reviews within a participant is not reported. | None given. | Sec. 5.2 | Reported (absence) |
| P01-5-04 | S1 | Training | Two training tasks to familiarize participants with the task and the AI and, depending on condition, its explanations; training classifications do not count toward the bonus. | To familiarize participants with the task, the AI and the explanations. | Sec. 5.2 (Task flow, Reward) | Reported |
| P01-5-05 | S1 | Feedback | Feedback given on the two training tasks; no feedback on performance during the 16 main tasks. | None given. | Sec. 5.2 (Task flow) | Reported |
| P01-5-06 | S1 | Information about AI | Participants given "a general intuition of the AI but not ... specific performance information". | None given. | Sec. 5.2 (Task flow) | Reported |
| P01-5-07 | S1 | Exclusion of confirmation cases | Instances where the initial human decision equals the AI advice (4 of the 8 combinations in Fig. 1) are excluded from the reliance measure. | (1) If the same decision is made in all three steps, AI- vs self-reliance cannot be objectively measured; (2) if the final decision differs from both the advice and the initial decision, it is questionable whether it is a reliance outcome (it is collaboration, beyond scope). | Sec. 3.2; Fig. 1 | Reported |
| P01-5-08 | S1 | RAIR formula | $Relative\\AI\\reliance\\(RAIR)=\frac{\sum\_{i=0}^{N}CAIR\_{i}}{\sum\_{i=0}^{N}CA\_{i}}$ (Eq. 1). $CAIR\_{i}$ is one if the original human decision was wrong, the AI recommendation was correct and the human decision after the recommendation is correct, zero otherwise; $CA\_{i}$ is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision. | None given beyond the measurement concept. | Sec. 3.2, Eq. 1 | Reported |
| P01-5-09 | S1 | RSR formula | $Relative\\self{\text{-}}reliance\\(RSR)=\frac{\sum\_{i=0}^{N}CSR\_{i}}{\sum\_{i=0}^{N}IA\_{i}}$ (Eq. 2). $CSR\_{i}$ is one if the initial human decision was correct, the AI advice was incorrect and the decision after advice is correct; $IA\_{i}$ is one if the initial human decision was correct and the AI advice was incorrect. | None given beyond the measurement concept. | Sec. 3.2, Eq. 2 | Reported |
| P01-5-10 | S1 | AoR | $Appropriateness\\of\\Reliance\\(AoR)=(RSR;RAIR)$ (Eq. 3). Ranges 0 to 1 on both dimensions; RSR = RAIR = 1 is "optimal AoR", described as a theoretical goal. Fig. 2 plots RAIR on the x-axis and RSR on the y-axis. | Optimal AoR unlikely in practice because humans cannot always discriminate perfectly and random errors reduce AoR. | Sec. 3.2, Eq. 3; Fig. 2 | Reported |
| P01-5-11 | S1 | Change in self-confidence | $Change\\in\\self{\text{-}}confidence=\sum\_{i=1}^{16}Conf\_{H2},i-Conf\_{H},i$ (Eq. 5), measured for all task instances per participant. $Conf\_{H}$ = self-confidence when doing the task alone; $Conf\_{H2}$ = self-confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?"), collected within each trial. | None given. | Sec. 5.3 Evaluation Measures, Eq. 5 | Reported |
| P01-5-12 | S1 | Trust | Trust in the AI advisor measured as a latent construct with four 7-point Likert items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy." Cronbach's Alpha 0.89. Collected after the classification tasks. The paper states "The original scales were validated." | None given. | Sec. 5.3; Sec. 5.2 (Task flow) | Reported |
| P01-5-13 | S1 | Accuracy | Task performance measured as accuracy, described as "the percentage of correctly classified images" (the task uses text reviews, not images). Human accuracy from the initial decision across all 16 instances; AI-assisted accuracy from the revised decision after advice. | Accuracy used "as both classes are equally distributed". | Sec. 5.3 | Reported |
| P01-5-14 | all | CTP condition (Discussion) | $CTP=\begin{cases}1,&\text{if }RSR\*IA\>(1-RAIR)\*CA\\ 0,&\text{otherwise}\end{cases}$ (Eq. 6), where $IA$ is the total number of instances where the human is initially correct and receives incorrect advice, and $CA$ the number where the human is initially incorrect and receives correct advice. Provided that nothing changes in cases where the initial decision and the AI advice are the same (footnote 7). | Gain through human involvement must exceed the loss through discounting correct AI advice. | Sec. 7 Discussion, Eq. 6 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Descriptive comparisons | Condition means for RAIR, RSR, trust, change in self-confidence, AI-assisted accuracy and human accuracy (Table 3); compared with t-tests "after controlling for normality". Type of t-test not specified. | None given. | Sec. 6.1 Descriptive analysis; Table 3 | Reported |
| P01-6-02 | S1 | Unit of analysis | RAIR, RSR, change in self-confidence and trust appear to be computed per participant and then compared between conditions (e.g. "The participants' RAIR"; change in confidence summed "for all task instances per participant"; Fig. 6 shows standard errors). Unit is not stated explicitly for RAIR/RSR. | None given. | Sec. 5.3; Sec. 6.1; Sec. 6.2, Fig. 6 | Inferred (per-participant aggregation inferred from wording and Eq. 5) |
| P01-6-03 | S1 | Handling of repeated trials | The 16 trials per participant are aggregated into per-participant ratios (RAIR, RSR) and a summed confidence change; no trial-level or mixed model is reported. | None given. | Sec. 3.2; Sec. 5.3; Sec. 6 | Inferred (from the aggregate metric definitions) |
| P01-6-04 | S1 | AR / CTP evaluation | Compared individual human and AI performance with human-AI team performance; AI performance on the 16 instances is 50%; team performance tested against human accuracy. | Following the AR definition, CTP must be reached to display AR. | Sec. 6.2 | Reported |
| P01-6-05 | S1 | SEM preparation | Missing data analysis, outlier detection, normality test (Shapiro's test) and estimator selection conducted before fitting. No missing data or outliers. Several variables deviated significantly from normal. | Choice of estimator follows from non-normality. | Sec. 6.3 Structural Equation Model | Reported |
| P01-6-06 | S1 | SEM estimator and model | MLR estimator (robust standard errors, scaled test statistics); logistic model in the lavaan package, version 0.6-9, in R. | MLR because variables deviate from normality; logistic model because RAIR and RSR lie between 0 and 1. | Sec. 6.3 | Reported |
| P01-6-07 | S1 | SEM fit criteria | χ² > 0.05 (value 0.083), RMSEA < 0.05 (0), CFI > 0.96 (1), TLI > 0.95 (1.02), SRMR < 0.08 (0.02); described as "excellent overall fit". | Criteria cited from Bentler [7] and Hu and Bentler [30]. | Sec. 6.3, Table 4 | Reported |
| P01-6-08 | S1 | Mediation | Partial mediation of explanations → RAIR by change in confidence concluded from the decrease in the absolute strength of the explanations → RAIR relationship when change in confidence is included. No formal indirect-effect test is reported. | None given. | Sec. 6.3 | Reported |
| P01-6-09 | S1 | Significance thresholds | Stars: *** p < 0.01, ** p < 0.05, * p < 0.1 (Fig. 7, Table 5). Effects at p < 0.1 (H1b, H2, H3b) labelled "supported"; t-test with p = 0.05 described as "significantly higher". | None given. | Sec. 6.3, Fig. 7, Table 5; Sec. 6.1 | Reported |
| P01-6-10 | S1 | Multiple comparisons | No correction for multiple comparisons is reported. | None given. | Sec. 6 | Reported (absence) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | RAIR increase with explanations | RAIR 29.59% (control) vs 38.87% (feature importance), t = -1.95, p = 0.05; SEM H1b z = 1.73, standardized coefficient 0.08 (p < .1), supported. | Authors suggest explanations may increase people's knowledge of the task. | Sec. 6.1, Table 3; Sec. 6.2; Sec. 6.3, Table 5; Sec. 7 | Reported |
| P01-7-02 | S1 | Null effect on RSR | RSR 71.87% vs 69.45%, t = 0.61, p = 0.54; SEM H1a z = 0.04, coefficient -0.03, not supported. Authors say RAIR was not raised simply by relying more on AI, since that would also have reduced RSR. | Claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks"; new techniques needed to distinguish incorrect AI advice. | Sec. 6.2; Table 5; Sec. 7 | Reported |
| P01-7-03 | S1 | Low RAIR / under-reliance | Control RAIR of 29.59% described as a "severe share of under-reliance"; high RSR indicates participants could differentiate wrong advice. Authors suggest the sequential setup (anchoring) could have led to the overall low RAIR. | Anchoring from doing the task alone first. | Sec. 6.2; Sec. 7 (Limitations) | Reported |
| P01-7-04 | S1 | Accuracy | Neither AI-assisted accuracy (53.94% vs 56.30%) nor human accuracy (55.50% vs 53.85%) differs significantly between conditions. The human-to-AI-assisted difference differs between conditions (feature importance +2.45 pp; control -1.56 pp; t = 2.29, p = 0.02). | None given. | Sec. 6.1, Table 3 | Reported |
| P01-7-05 | S1 | No CTP / AR not achieved | AI performance on presented instances 50%; human-AI team performance not significantly different from human accuracy, so CTP and AR were not reached. "Further means would be necessary to reach AR." | None given. | Sec. 6.2 | Reported |
| P01-7-06 | S1 | Change in self-confidence: direction | Text: change in confidence significant (t = -2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 coefficient 0.13 (p < .1). Table 3: change in self-confidence 0.19 (SD 0.42) in control vs 0.06 (SD 0.35) in feature importance, i.e. lower in the explanation condition. | None given. | Sec. 6.1, Table 3; Sec. 6.3, Table 5 | Reported (inconsistent) |
| P01-7-07 | S1 | Confidence and RAIR/RSR | Change in confidence → RAIR: z = 1.84, coefficient 0.11 (p < .1), supported; partial mediation of explanations → RAIR. Change in confidence → RSR: z = 0.02, coefficient 0.00, not supported. | None given. | Sec. 6.3, Table 5 | Reported |
| P01-7-08 | S1 | No effect of explanations on trust | Trust 4.45 (control) vs 4.4 (feature importance); H4 z = -0.21, coefficient -0.04, not supported. | Prior research has shown this depends on many confounding factors. | Sec. 6.1, Table 3; Sec. 6.3, Table 5; Sec. 7 | Reported |
| P01-7-09 | S1 | Trust effects on reliance | Trust → RSR: z = -3.08, coefficient -0.05 (p < .01); Trust → RAIR: z = 3.19, coefficient 0.06 (p < .01); higher trust increases RAIR but decreases RSR. | None given. | Sec. 6.3, Table 5 | Reported |
| P01-7-10 | all | Earlier pretest | An earlier study by the same team found initial signs of reduced RSR in a pretest; this larger study did not find a significant effect. | Larger sample. | Sec. 7 Discussion, footnote 6 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult for humans; humans perform on average only slightly better than chance on this hotel review task, which makes AR difficult since discrimination requires domain knowledge. | As stated. | Sec. 7 Discussion (Limitations) | Reported |
| P01-8-02 | S1 | Choice of explanation | Generalizability limited by the choice of explanations (feature importance only); future work should test others, e.g. counterfactuals, global explanations. | Most modern form chosen deliberately to maximize impact. | Sec. 7 (Limitations, Future Work) | Reported |
| P01-8-03 | all | Classification only | The concept is limited to classification tasks; extension to regression is pointed to (Petropoulos et al.). | None given. | Sec. 7 (Limitations); Sec. 3.2 | Reported |
| P01-8-04 | all | Sequential setup changes the task | Doing the task alone first may prepare participants mentally, may reduce over-reliance and may induce anchoring; sequential tasks may not be possible or desired in real settings, so the measurement is an approximation of real behaviour. Alternatives mentioned: simulating the initial human decision from a data set of human-only decisions, or a latent reliance construct; future work should compare approaches. | As stated. | Sec. 7 (Limitations) | Reported |
| P01-8-05 | S1 | Crowd workers | Crowd workers might limit generalizability; future work could study professional deception detection screening services. | Deception detection of digital information is often done in online communities. | Sec. 5.2 (Participant information) | Reported |
| P01-8-06 | all | Scope of reliance measure | Confirmation cases and cases where the final decision differs from both initial decision and advice are excluded; human-AI collaboration cases relevant to CTP are beyond scope. Focus is on systematic-error settings. | See P01-5-07 and P01-1-03. | Sec. 3.1; Sec. 3.2 | Reported |
| P01-8-07 | all | Limited scope | Authors say the study was "conducted in a limited scope". | None given. | Sec. 7 Discussion | Reported |
| P01-8-08 | all | Knowledge gain not measured | Improvement in RAIR depends on human knowledge gain; future work could add learned knowledge as a mediator, measured by pre/post human-only task instances. | As stated. | Sec. 7 (Future Work) | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants; no power analysis or other justification. | Sec. 1; Sec. 5.2; Sec. 6.3 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only the platform (Prolific.co) is named; no eligibility criteria. | Sec. 5.2 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | 1 excluded (feature-importance condition); reason given as failed manipulation check (Sec. 5.2) and as failed attention check (Sec. 6.3). No outliers or missing data. | Sec. 5.2 (Participant information); Sec. 6.3 | Reported (inconsistent) |
| P01-9-04 | Attention or manipulation checks | Attention question asking the color of grass at the start. No content of a separate manipulation check is described. | Sec. 5.2 (Task flow); Sec. 6.3 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training classifications excluded. | Sec. 5.2 (Reward) | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups. | Sec. 5.2 (Task flow) | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated. | Sec. 5.2 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from a 32-review test set: four per confusion-matrix class, two positive and two negative sentiment (16 reviews). | Sec. 5.2 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data not specified); 50% on the 16 down-sampled instances. | Sec. 5.1; Sec. 6.2 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Not given specific performance information; only "a general intuition of the AI". | Sec. 5.2 (Task flow) | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during the 16 main tasks. | Sec. 5.2 (Task flow) | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; per-participant aggregation inferred from Eq. 5 and wording (see P01-6-02). | Sec. 5.3; Sec. 6.1; Sec. 6.2 | Not reported |
| P01-9-13 | Handling of repeated measures within participants | Not stated explicitly; trials aggregated into per-participant ratios and sums (see P01-6-03). | Sec. 3.2; Sec. 5.3; Sec. 6 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned. | Sec. 6 | Not reported |
| P01-9-15 | Pre-registration | None mentioned. | Whole paper | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned. | Whole paper | Not reported |
| P01-9-17 | Ethics approval | None mentioned. | Whole paper | Not reported |
