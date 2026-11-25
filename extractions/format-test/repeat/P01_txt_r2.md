# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: Not named in the material given to the extractor (extraction done from paper.txt, a text conversion of the PDF)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: Printed page numbers (1–21); in this copy they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one study reported) | 2, 10–12 |
| Task | Deceptive hotel review classification: participants decide whether a given hotel review is deceptive or genuine. Reviews come from the Ott et al. data set (400 deceptive, 400 genuine; deceptive ones written by crowd workers). Each participant classified 16 reviews after 2 training reviews. | 10–12 |
| Participants | Prolific ("Prolific.co") crowd workers; 200 took part, 1 excluded, final N = 199 (Control = 100, Feature importance = 99) | 12, 13, 15 |
| AI behaviour | Support Vector Machine, accuracy 86%. On the 16 sampled reviews (4 from each confusion-matrix class) the "down-sampled AI performance is 50 % for both conditions". Participants were given "a general intuition of the AI but not ... specific performance information". Advice shown as a statement, e.g. "the AI predicts that the review is fake"; in the explanation condition with LIME feature-importance word highlighting (direction plus three effect sizes). | 11, 12, 15 |
| Design | Between-subjects online experiment; 2 conditions (control: AI advice without explanations; feature importance: AI advice with feature importance explanations). Sequential two-step decision per review (initial decision, then decision after AI advice). | 11, 12 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR = tuple of RSR and RAIR); Appropriate Reliance (AR, via complementary team performance); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy | 7, 8, 13 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Research aims | (1) Define AR and develop a measurement concept (AoR); (2) analyse how providing explanations influences AoR and the achievement of AR states, considering trust and self-confidence as mediators. | Current research inconsistently uses AR as both a binary target state and a metric; literature is ambiguous about the effect of explanations (some find support for AR, others "blind trust"). | 2, 3 | Reported |
| P01-1-02 | all | Scope: systematic errors | The paper focuses on the setting where a significant proportion of task instances show systematic (identifiable) AI errors rather than only random errors. | With only random errors the solution is simple (always rely if AI better on average, never if worse); with systematic errors humans must evaluate case by case. | 5 | Reported |
| P01-1-03 | all | Dependent variables | The two AoR dimensions, RAIR and RSR, are used as dependent variables, with separate hypotheses for each. | "there are inherent differences between the RAIR and the RSR": RAIR concerns initially incorrect humans getting correct advice; RSR concerns initially correct humans getting incorrect advice. | 8–9 | Reported |
| P01-1-04 | S1 | H1a | "H1a: Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified. | Explanations might help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; "Which effect exceeds the other is unclear." | 9 | Reported |
| P01-1-05 | S1 | H1b | "H1b: Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | To increase RAIR humans need to extend and validate their knowledge; explanations help derive and validate new knowledge; with correct advice, the convincing effect of explanations would not be negative. | 9 | Reported |
| P01-1-06 | S1 | H2 | "H2 Providing explanations of the AI advisors increases the change in self-confidence." | The change in confidence after seeing advice reflects the combination of self-assessment and the AI's assessment; explanations should affect confidence after advice, not initial confidence. | 10 | Reported |
| P01-1-07 | S1 | H3a, H3b | "H3a An increased change in human self-confidence increases the relative self-reliance (RSR)." "H3b: An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Authors hypothesise that change in self-confidence positively correlates with discrimination capability. | 10 | Reported |
| P01-1-08 | S1 | H4 | "H4 Providing explanations of the AI advisor increases trust in the AI advisor." Trust is the specific trust in the developed AI advisor, defined as a belief in its integrity, benevolence, trustworthiness and predictability. | Understanding is crucial in building trust; psychological research shows explanations of humans generally increase trust. | 10 | Reported |
| P01-1-09 | S1 | H5a, H5b | "H5a: Trust decreases the relative self-reliance (RSR)." "H5b: Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance on automation and so should decrease RSR; since trust increases reliance it should increase RAIR. | 10 | Reported |
| P01-1-10 | S1 | Research model | Integrated model (Fig. 4): Explanations -> RAIR (H1b +), -> RSR (H1a), -> change in self-confidence (H2 +), -> trust (H4 +); change in self-confidence -> RAIR (H3b +), -> RSR (H3a +); trust -> RAIR (H5b +), -> RSR (H5a -). | None given | 10, 11 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a hotel review is deceptive or genuine (binary classification). | None given | 10 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. [52, 53] data set of 400 deceptive and 400 genuine hotel reviews; deceptive ones created by crowd workers, giving ground truth labels. | None given | 10–11 | Reported |
| P01-2-03 | S1 | AI model and accuracy | Support Vector Machine with accuracy of 86%. The data on which 86% was measured is not stated. | Performance is similar to related literature [42]. | 11 | Reported |
| P01-2-04 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to their computed influence on the AI's decision; direction of effect shown; values split into three effect sizes following Lai et al. [42]. | LIME is "the most common one for textual data"; highlighting is a common technique for textual data. Limitations section: "we have deliberately chosen the most modern form of explanation to maximize the impact of our results." | 11, 17 | Reported |
| P01-2-05 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selecting four reviews from each confusion-matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment, giving 16 reviews per participant. | To isolate the effects of discriminating AI advice; "to ensure a high-performing AI that should provide good explanations but also the potential for incorrect AI advice." | 12 | Reported |
| P01-2-06 | S1 | AI accuracy on shown instances | "The down-sampled AI performance is 50 % for both conditions." This follows from 8 of 16 sampled reviews being correct classes (TP, TN) and 8 incorrect (FP, FN). | None given | 12, 15 | Reported (50%); arithmetic link to sampling is Inferred |
| P01-2-07 | S1 | Interface | Two-step interface (Fig. 5): step 1 plain review text for initial classification; step 2 AI advice (with highlighted words in the feature importance condition). Interface design adapted from Lai et al. [42]. | None given | 11 | Reported |
| P01-2-08 | S1 | Advice presentation (control) | Control receives a simple AI advice statement, e.g. "the AI predicts that the review is fake", without explanations. | None given | 12 | Reported |
| P01-2-09 | S1 | Same instances in both conditions | "In each condition, participants are provided with 16 reviews." Whether all participants saw the same 16 reviews is not stated explicitly; the fixed test set of 32 and the single "down-sampled AI performance" of 50% for both conditions suggest a common sampled set. | None given | 12, 15 | Inferred (unsure) |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with a between-subject design. | None given | 11 | Reported |
| P01-3-02 | S1 | Conditions | Two conditions: (1) control, AI advice without feature importance explanations; (2) feature importance condition, AI advice with LIME feature importance explanations. | None given | 11, 12 | Reported |
| P01-3-03 | S1 | Assignment | Participants randomly assigned to the condition groups. Method of randomisation not described. | "To control for internal validity". | 12 | Reported |
| P01-3-04 | S1 | Group sizes | Control = 100, Feature importance = 99 (after exclusion). | None given | 13 | Reported |
| P01-3-05 | S1 | Controlled factors in materials | Equal numbers of each confusion-matrix class and of positive/negative sentiment among the 16 reviews. | See P01-2-05. | 12 | Reported |
| P01-3-06 | S1 | Accuracy information | Same for both conditions: general intuition of the AI given, no specific performance information. | None given | 12 | Reported |
| P01-3-07 | S1 | Covariates | No covariates are reported in the analyses; demographic variables were collected (age, gender, education) and only described. | None given | 12, 13 | Inferred (no covariate use is described) |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited on "Prolific.co". | Authors note crowd workers might limit generalisability, but "deception detection of digital information is often done in online communities." | 12 | Reported |
| P01-4-02 | S1 | Sample size | 200 participants (also stated in abstract and introduction). No justification of sample size given. | None given | 1, 2, 12 | Reported |
| P01-4-03 | S1 | Exclusion | One participant in the feature importance condition excluded. Page 12: "because of a failed manipulation check". Page 15: "one participant failed our attention check leaving us with a final sample size of 199 for both conditions". | None given | 12, 15 | Reported (inconsistent) |
| P01-4-04 | S1 | Attention check | Experiment starts with an attention control question asking participants to state the colour of grass. | None given | 12 | Reported |
| P01-4-05 | S1 | Final sample | 199 (Control 100, Feature importance 99). | None given | 13, 15 | Reported |
| P01-4-06 | S1 | Demographics | Age mu = 27.5, sigma = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other. | None given | 13 | Reported |
| P01-4-07 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count. Whether "correct decision" refers to initial, final or both decisions is not specified. | "To incentivize the participants". | 12 | Reported |
| P01-4-08 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) reported. | None given | 12 | Reported (absence) |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question -> random assignment -> introduction to task and to AI (alone or with feature importance) -> 2 training tasks with feedback -> 16 main tasks (sequential two-step) -> trust and demographic questions. | None given | 12 | Reported |
| P01-5-02 | S1 | Training | Two training tasks to familiarise participants with the task, the AI and (depending on condition) its explanations; feedback given on training tasks. | To familiarise participants with the task, the AI and its explanations. | 12 | Reported |
| P01-5-03 | S1 | Feedback in main tasks | No feedback on performance during the 16 main tasks. | None given | 12 | Reported |
| P01-5-04 | S1 | Sequential two-step decision | Per review: participant first sees plain text, classifies deceptive/genuine and gives a confidence rating; then receives AI advice (with or without explanations); then can change the initial decision and gives a new self-confidence rating. | Follows the judge-advisor system paradigm; "sequential task processing is essential" for AoR; without the initial decision it is not traceable how the human would have decided without AI advice. | 6, 12 | Reported |
| P01-5-05 | S1 | Trial order | Order of the 16 reviews within a participant not reported. | None given | 12 | Reported (absence) |
| P01-5-06 | all | Reliance outcomes | Four reliance outcomes when initial decision and AI advice differ: correct AI reliance (CAIR); incorrect self-reliance (under-reliance); correct self-reliance (CSR); incorrect AI reliance (over-reliance). Cases where initial human decision and AI advice agree (4 of 8 combinations) are excluded. | Exclusion of confirmation cases: (1) if the same decision is made in all three steps, AI or self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether this is a reliance outcome (collaboration, beyond scope). | 6, 7 | Reported |
| P01-5-07 | all | RAIR formula | "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation correct and the final decision correct, zero otherwise; CA_i is one if the original human decision was wrong and the AI advice correct, regardless of final decision, zero otherwise. (Formula layout reconstructed from text conversion.) | See P01-5-04. | 7 | Reported |
| P01-5-08 | all | RSR formula | "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice incorrect and the final decision correct; IA_i is one if the initial human decision was correct and the AI advice incorrect. (Formula layout reconstructed from text conversion.) | None given | 7 | Reported |
| P01-5-09 | all | AoR formula | "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3); ranges 0 to 1 on both dimensions; RSR = RAIR = 1 called optimal AoR, described as most likely only theoretical. | Humans will not always discriminate perfectly; random errors reduce AoR. | 7 | Reported |
| P01-5-10 | all | AR definition | "Appropriate Reliance (AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} performance after AI advice, P_H individual human performance, P_AI individual AI performance; any RAIR/RSR tuple that leads to CTP is AR. | Objective-oriented perspective, AR defined in the context of the task; focus on performance following Talone [69], Wang and Yin [74]. | 8 | Reported |
| P01-5-11 | S1 | Change in self-confidence | "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2,i} − Conf_{H,i}" (Eq. 5), measured for all task instances per participant. Conf_H = confidence doing the task alone; Conf_H2 = confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?"). | Absolute confidence hypothesised to matter less than change after advice (see P01-1-06). | 13 | Reported |
| P01-5-12 | S1 | Trust | Trust in the AI advisor as a latent construct, 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy." Cronbach's alpha 0.89; "The original scales were validated." Collected after the classification tasks. | None given | 12, 13 | Reported |
| P01-5-13 | S1 | Accuracy measures | Task performance measured as accuracy, described as "the percentage of correctly classified images" (the task uses text reviews, p. 10–12). Human accuracy from initial decisions across all 16 instances; AI-assisted accuracy from revised decisions after AI advice. | "As both classes are equally distributed". | 13 | Reported (inconsistent) — "images" vs hotel reviews |
| P01-5-14 | S1 | Timing of measures | Initial decision and confidence before advice; revised decision and confidence after advice (each trial); trust and demographics after all classifications. | None given | 12 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests "after controlling for normality" comparing conditions on descriptive measures (RAIR, RSR, change in confidence, accuracies, difference between human and AI-assisted accuracy). | None given | 13–14 | Reported |
| P01-6-02 | S1 | Unit of analysis | Measures are aggregated per participant (change in confidence "per participant"; SEM run on N = 199 participants). | None given | 13, 15 | Inferred — paper does not state the unit for RAIR/RSR explicitly; SEM sample size of 199 implies participant level |
| P01-6-03 | S1 | Repeated trials | The 16 trials are summarised into per-participant ratios (RAIR, RSR) and a summed confidence change; no trial-level model is reported. | None given | 7, 13 | Inferred |
| P01-6-04 | S1 | Pre-SEM checks | Missing data analysis, outlier detection, normality test, estimator selection. No missing data and no outliers. Shapiro's test showed several variables deviate significantly from normality. | None given | 15 | Reported |
| P01-6-05 | S1 | SEM estimator | MLR estimator, with robust standard errors and scaled test statistics. | Non-normality of several variables. | 15 | Reported |
| P01-6-06 | S1 | SEM model | Logistic model in the Lavaan package, version 0.6-9, in R. | "Since these dependent variables are between 0 and 1". | 15 | Reported |
| P01-6-07 | S1 | Model fit | Chi-square 0.083 (criterion > 0.05), RMSEA 0 (< 0.05), CFI 1 (> 0.96), TLI 1.02 (> 0.95), SRMR 0.02 (< 0.08); described as excellent overall fit. | Criteria cited from [7, 30]. | 15 | Reported |
| P01-6-08 | S1 | Mediation | Partial mediation of explanations -> RAIR by change in confidence concluded because the absolute strength of the explanations -> RAIR relationship decreased when change in confidence was included. No formal indirect-effect test reported. | None given | 16 | Reported |
| P01-6-09 | S1 | Significance thresholds | Stars: *** p < .01, ** p < .05, * p < .1. Hypotheses with p < .1 (H1b, H2, H3b) marked "supported". Descriptive RAIR difference with p = 0.05 described as significant. | None given | 13, 15, 16 | Reported |
| P01-6-10 | S1 | AR / CTP evaluation | AR assessed by comparing individual human and AI performance with human-AI team performance. | Follows AR definition (Eq. 4). | 15 | Reported |
| P01-6-11 | S1 | Multiple comparisons | No correction for multiple comparisons reported. | None given | 13–16 | Reported (absence) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | RAIR increase | RAIR 29.59% (control) vs 38.87% (feature importance), t = −1.95, p = 0.05 (each ±3pp). SEM H1b: z = 1.73, standardized coefficient 0.08 (p < .1), supported. | Possibly explanations increase people's knowledge of the task. | 14, 16 | Reported |
| P01-7-02 | S1 | RSR null effect | RSR 71.87% (control) vs 69.45% (feature importance), t = 0.61, p = 0.54. SEM H1a: z = 0.04, coefficient −0.03, not supported. | Authors say the claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks". | 14, 16 | Reported |
| P01-7-03 | S1 | Low RAIR / under-reliance | Control RAIR of 29.59% interpreted as a "severe share of under-reliance on AI". The sequential setup may have induced anchoring that contributed to low RAIR. | Anchoring from sequential task setup [9]. | 14, 17 | Reported |
| P01-7-04 | S1 | Change in self-confidence | Text: change in confidence significant (t = −2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations". Table 3: change in self-confidence 0.19 (SD 0.42) control vs 0.06 (SD 0.35) feature importance, i.e. higher in control. SEM H2: z = 2.30, coefficient 0.13 (*), supported. | None given | 13, 14, 16 | Reported (inconsistent) (unsure) |
| P01-7-05 | S1 | Accuracy | Human accuracy 55.50% (control), 53.85% (FI); AI-assisted 53.94% (control), 56.30% (FI). Neither differs significantly between conditions. Difference human vs AI-assisted differs between conditions (FI 2.45 pp; control −1.56 pp; t = 2.29, p = 0.02). | None given | 13–14 | Reported |
| P01-7-06 | S1 | No CTP / AR not reached | AI performance on the 16 sampled reviews is 50%; human-AI team performance not significantly different from human accuracy, so CTP not reached and AR not displayed. | None given | 15 | Reported |
| P01-7-07 | S1 | Trust | No effect of explanations on trust (H4: z = −0.21, coefficient −0.04). Trust 4.45 (SD 1.17) control, 4.4 (SD 1.18) FI. | Prior research shows it depends on many confounding factors. | 14, 16, 17 | Reported |
| P01-7-08 | S1 | Trust effects on reliance | Trust -> RSR negative (H5a: z = −3.08, coefficient −0.05, p < .01); trust -> RAIR positive (H5b: z = 3.19, coefficient 0.06, p < .01). | None given | 16 | Reported |
| P01-7-09 | S1 | Confidence effects on reliance | Change in confidence -> RAIR (H3b: z = 1.84, coefficient 0.11, p < .1, supported); -> RSR (H3a: z = 0.02, coefficient 0.00, not supported). | None given | 16 | Reported |
| P01-7-10 | S1 | Near-chance human performance | Human accuracy close to chance (53.85–55.50%); authors note humans on average perform only slightly better than chance on this hotel review task [42]. | Deception detection is difficult for humans. | 14, 17 | Reported |
| P01-7-11 | all | Earlier pretest | Footnote 6: an earlier study by the team [63] found initial signs of reduced RSR in a pretest; this larger study finds the effect not significant. | Larger sample. | 16 | Reported |
| P01-7-12 | all | CTP condition | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), where IA = number of instances where human initially correct and gets incorrect advice; CA = number where human initially incorrect and gets correct advice. Footnote 7: provided nothing changes in cases where initial decision and AI advice are the same. | Gain through human involvement must exceed loss from discounting correct AI advice. | 17 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult; humans perform only slightly better than chance on this task, making AR difficult because discrimination requires domain knowledge. | Cited [42, 43]. | 17 | Reported |
| P01-8-02 | S1 | Choice of explanations | Generalisability limited by choice of explanations (feature importance only); other types (counterfactuals, global explanations) left for future work. | Most modern form chosen deliberately to maximise impact. | 17, 18 | Reported |
| P01-8-03 | all | Classification only | Measurement concept limited to classification tasks; to be extended (e.g. Petropoulos et al. [56]). | None given | 6, 17 | Reported |
| P01-8-04 | all | Sequential setup changes task | Doing the task alone first may mentally prepare humans, may reduce over-reliance [9], may induce anchoring and could explain low RAIR; sequential setups may not be possible or desired in real-world settings; measurement should be seen as an approximation of real behaviour. | Cited [9]. | 17 | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Simulating a human model from data of humans solving tasks without AI, or a latent reliance construct [70]; also approximations; future work should compare. | None given | 17–18 | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalisability; future work could study professional deception detection screening services. | Deception detection is often done in online communities. | 12 | Reported |
| P01-8-07 | all | Excluded collaboration cases | Cases where final decision differs from both initial decision and advice are beyond scope. | Less a matter of reliance than of human-AI collaboration. | 6 | Reported |
| P01-8-08 | all | Optimal AoR theoretical | Optimal AoR (1,1) most likely not reachable in practice. | Imperfect human discrimination and random errors. | 7 | Reported |
| P01-8-09 | S1 | Limited scope | "Though conducted in a limited scope, our findings should help to guide future work on AR." | None given | 16 | Reported |
| P01-8-10 | S1 | Missing mediator | Knowledge gain not measured; future work could add learned knowledge as mediator, measured by solo performance before and after collaboration [68]. | Improvement in RAIR depends on knowledge gain of the human. | 18 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or reason given. | 1, 2, 12, 13, 15 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific.co) stated. | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | One excluded; reason given as failed manipulation check (p. 12) and failed attention check (p. 15). | 12, 15 | Reported (inconsistent) |
| P01-9-04 | Attention or manipulation checks | Attention question (colour of grass) at start; "manipulation check" mentioned for the exclusion but not described. | 12, 15 | Reported (p. 12) |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training not counted. | 12 | Reported (p. 12) |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups; procedure not detailed. | 12 | Reported (p. 12) |
| P01-9-07 | Order of trials within a participant | Not stated. | 11–12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from 32-review test set: 4 per confusion-matrix class, 2 positive and 2 negative sentiment. | 12 | Reported (p. 12) |
| P01-9-09 | AI accuracy: what was reported, and on which data | 86% (data not stated); 50% on the down-sampled 16 reviews. | 11, 15 | Reported (p. 11, 15) |
| P01-9-10 | Whether participants were told the AI's accuracy | General intuition of AI given, no specific performance information. | 12 | Reported (p. 12) |
| P01-9-11 | Training and practice trials; feedback during the task | 2 training tasks with feedback; no feedback during 16 main tasks. | 12 | Reported (p. 12) |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; participant level implied by per-participant confidence measure and SEM N = 199. | 13, 15 | Not reported (inferred participant level) |
| P01-9-13 | Handling of repeated measures within participants | Not stated explicitly; trials aggregated into per-participant ratios/sums. | 7, 13 | Not reported (inferred aggregation) |
| P01-9-14 | Correction for multiple comparisons | None mentioned. | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned. | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned. | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned. | 1–18 | Not reported |
