# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: Not named in the materials supplied (extraction made from a text conversion of the PDF, paper.txt)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: Printed page numbers of this copy (1–21); they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

Note on formulas: the formulas below are transcribed from a text conversion of the PDF, in which equation layout (fractions, sums, sub- and superscripts) is flattened. Symbols and terms are kept as written; the layout should be checked against the PDF.

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (the paper reports one experiment) | 11–12 |
| Task | Participants classified hotel reviews as deceptive or genuine, first alone and then after receiving AI advice (16 main reviews plus 2 training reviews). Reviews come from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews | 10–12 |
| Participants | Prolific.co crowd workers; 200 took part, 1 excluded; final N = 199 (Control = 100, Feature importance = 99) | 12–13, 15 |
| AI behaviour | Support Vector Machine with an accuracy of 86%; on the 16 down-sampled main tasks the AI performance is 50% in both conditions. Advice given as a statement (e.g. "the AI predicts that the review is fake"), with or without LIME feature importance word highlighting. Participants were not given specific AI performance information | 11, 12, 15 |
| Design | Between-subject online experiment; 2 conditions (control: AI advice without explanations; feature importance: AI advice with LIME explanations) | 11 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); Appropriate Reliance (AR, via complementary team performance); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy | 7–8, 13 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Aims | The paper proposes a definition of appropriate reliance (AR), a two-dimensional measurement concept (Appropriateness of Reliance, AoR), and analyses how providing explanations influences AoR and the achievement of AR | Current research on AR is ambiguous with regard to definition, measurement and impact factors; the term is used both as a binary target state and as a metric | 2–3 | Reported |
| P01-1-02 | S1 | Research model | Integrated research model: explanations of AI affect RAIR and RSR directly, and indirectly through change in self-confidence and trust (Figure 4) | Explanations are hypothesised to affect not only the information available to the decision-maker but also trust toward AI and self-confidence; considering mediators is meant to reconcile conflicting earlier results | 2, 10–11 | Reported |
| P01-1-03 | S1 | Dependent variables | RAIR and RSR are used as dependent variables and get separate hypotheses | There are inherent differences: RAIR covers cases where the human is initially incorrect and gets correct advice; RSR covers cases where the human is initially correct and gets incorrect advice | 8–9 | Reported |
| P01-1-04 | S1 | H1a | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." No direction specified | Explanations might help detect incorrect advice, but may also be read as a sign of competence and increase over-reliance; which effect exceeds the other is unclear | 9 | Reported |
| P01-1-05 | S1 | H1b | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." Direction: positive | Raising RAIR requires decision-makers to extend and validate their knowledge, and explanations help with both; with correct advice, the convincing element of explanations would not have a negative effect (illustrated with Figure 3, dog/rat example) | 9 | Reported |
| P01-1-06 | S1 | H2 | "Providing explanations of the AI advisors increases the change in self-confidence." Direction: positive | The change in confidence after seeing advice reflects a combination of self-assessment and the AI's assessment; explanations should influence confidence after advice, not initial confidence | 10 | Reported |
| P01-1-07 | S1 | H3a, H3b | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." Direction: positive for both | The authors hypothesise that change in self-confidence positively correlates with discrimination capability | 10 | Reported |
| P01-1-08 | S1 | H4 | "Providing explanations of the AI advisor increases trust in the AI advisor." Direction: positive | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust | 10 | Reported |
| P01-1-09 | S1 | H5a, H5b | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can lead to over-reliance, which should decrease RSR; trust increases reliance, so it should increase RAIR | 10 | Reported |
| P01-1-10 | S1 | Trust construct | Trust is defined as a belief in the integrity, benevolence, trustworthiness and predictability of the AI advisor; the focus is specific trust in the authors' AI advisor, not trust in AI in general | None given (definition follows cited sources [15, 17, 21, 49]) | 10 | Reported |
| P01-1-11 | S1 | Confidence construct | Confidence is defined as a person's degree of belief that their own decision is correct | None given (cited definition [55, 77]) | 10 | Reported |
| P01-1-12 | all | Scope of reliance setting | The paper focuses on settings where a significant proportion of task instances show systematic (detectable) AI errors, not only random errors | With only random errors the solution is relatively simple (always or never rely depending on average performance) | 5 | Reported |
| P01-1-13 | all | AR definition (performance-based) | AR is defined with regard to complementary team performance (CTP), Eq. 4: "Appropriate Reliance (AR) = 1, if P_H&AI > max(P_H, P_AI); 0, otherwise", with P_H&AI the performance after receiving AI advice, P_H the individual human performance and P_AI the individual AI performance | The authors take an objective-oriented perspective and focus on performance following Talone and Wang and Yin; different task contexts may call for different levels of RAIR and RSR | 8 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: participants decide whether a given hotel review is deceptive or genuine | None given for the choice of task in Section 5.1; in Section 5.2 the authors note deception detection of digital information is often done in online communities | 10, 12 | Reported |
| P01-2-02 | S1 | Data set | Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews were written by crowd workers, which gives ground truth labels | None given | 10–11 | Reported |
| P01-2-03 | S1 | AI model and accuracy | AI advisor based on a Support Vector Machine with an accuracy of 86%. The data on which the 86% was measured is not stated | The 86% is described as similar to performance in related literature [42] | 11 | Reported |
| P01-2-04 | S1 | Explanation technique | LIME feature importance explanations; words are highlighted according to their computed influence on the AI's decision, with information on the direction of the effect and values grouped into three effect sizes, following Lai et al. [42] | LIME is described as state of the art and the most common technique for textual data; highlighting words is a common display technique for text | 11 | Reported |
| P01-2-05 | S1 | Interface | Two-step interface (Figure 5): step 1 shows the plain review; step 2 shows the AI advice (with highlighting in the feature importance condition). Interface design adapted from Lai et al. [42] | None given | 11 | Reported |
| P01-2-06 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selects four reviews from each confusion matrix class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 main reviews | To isolate the effects of discriminating AI advice; to ensure a high-performing AI that should give good explanations while also giving the potential for incorrect AI advice | 12 | Reported |
| P01-2-07 | S1 | AI accuracy on the shown instances | "The down-sampled AI performance is 50 % for both conditions." This follows from 8 of the 16 selected reviews being AI errors (FP, FN) | None given | 15 (also 12) | Reported |
| P01-2-08 | S1 | Relation of 86% and 50% accuracy | The paper reports 86% model accuracy (p. 11) and 50% AI performance on the 16 down-sampled tasks (p. 15). The two refer to different data; the paper does not say which accuracy participants were told (participants got no specific performance information) | None given | 11, 12, 15 | Reported |
| P01-2-09 | S1 | Class balance | Both classes are equally distributed in the task set | Given as the reason accuracy is an adequate performance measure | 13 | Reported |
| P01-2-10 | S1 | Training items | Two training reviews precede the 16 main tasks | To familiarise participants with the task, the AI and, depending on condition, its explanations | 12 | Reported |
| P01-2-11 | S1 | Source of the 32-review test set | The paper does not say how the 32-review test set was drawn from the 800-review data set | None given | 12 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment with a between-subject design and two conditions | None given | 11 | Reported |
| P01-3-02 | S1 | Control condition | Participants receive AI advice without feature importance explanations, as a simple statement, e.g. "the AI predicts that the review is fake" | None given | 11–12 | Reported |
| P01-3-03 | S1 | Treatment condition | Feature importance condition: AI advice plus LIME feature importance explanations (word highlighting). Also called "XAI condition" and "explanation group" in the results | None given | 11–14 | Reported |
| P01-3-04 | S1 | Condition assignment | Participants are randomly assigned to the condition groups. Method of randomisation not described | To control for internal validity | 12 | Reported |
| P01-3-05 | S1 | Group sizes | Control = 100, Feature importance = 99 | None given | 13 | Reported |
| P01-3-06 | S1 | Controlled factors | Both conditions get the same 16 reviews (stratified by confusion matrix class and sentiment), the same AI advisor, two training tasks with feedback, and no specific AI performance information | None given | 12 | Inferred: the paper describes one set of 16 reviews "in each condition" and the same procedure for "both condition groups"; it does not list controlled factors as such |
| P01-3-07 | S1 | Introduction per condition | Both groups receive an introduction to the task and either to the AI alone or to the AI including feature importance | None given | 12 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited via Prolific.co | None given; the authors note crowd workers might limit generalisability but that deception detection of digital information is often done in online communities | 12 | Reported |
| P01-4-02 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) are reported | — | 12 | Reported |
| P01-4-03 | S1 | Sample size | 200 participants took part; final sample 199 | None given (no power analysis or other justification reported) | 2, 12, 15 | Reported |
| P01-4-04 | S1 | Exclusion | One participant in the feature importance condition was excluded. Page 12 gives the reason as "a failed manipulation check"; page 15 says the participant "failed our attention check" | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | The experiment begins with an attention control question asking participants to state the colour of grass | None given | 12 | Reported |
| P01-4-06 | S1 | Manipulation check | A manipulation check is mentioned as the reason for one exclusion, but its content is not described | None given | 12 | Reported |
| P01-4-07 | S1 | Payment and bonus | Base payment of 5.83 Euro plus 12 Cents for every correct decision; the two training classifications do not count. The paper does not say whether initial, final or both decisions count | To incentivise participants | 12 | Reported |
| P01-4-08 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other (Table 2) | — | 13 | Reported |
| P01-4-09 | S1 | Missing data and outliers | Before the SEM: missing data analysis and outlier detection; no missing data and no outliers observed | Done before fitting the SEM | 15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question → random assignment → introduction to the task and AI (with or without feature importance) → two training tasks with feedback → 16 main tasks → trust and demographic questions | None given | 12 | Reported |
| P01-5-02 | S1 | Trial procedure (sequential decision) | For each main task: participant sees the plain review and classifies it as deceptive or genuine with a confidence rating; then receives AI advice (with or without explanations); then can change the initial decision and gives a new self-confidence rating | The AoR measurement concept requires sequential task processing; following the judge-advisor system paradigm, the initial human decision makes it possible to tell how the human would have decided without AI advice | 6, 12 | Reported |
| P01-5-03 | S1 | Order of trials | The order in which the 16 reviews were shown (fixed, randomised, counterbalanced) is not reported | — | 12 | Reported |
| P01-5-04 | S1 | AI performance information | Participants get a general intuition of the AI but no specific performance information | None given | 12 | Reported |
| P01-5-05 | S1 | Feedback | Feedback is given on the two training tasks; no performance feedback during the main tasks | None given | 12 | Reported |
| P01-5-06 | all | Reliance outcomes | Of eight combinations of initial decision, AI advice and final decision, the four where initial decision and AI advice agree are excluded. Four reliance outcomes remain: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance) (Figure 1) | Excluded because (1) if the same decision is made in all three steps, AI reliance versus self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether it is a reliance outcome (it is collaboration, out of scope) | 6–7 | Reported |
| P01-5-07 | S1 | RAIR formula | Eq. 1: "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i". CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the final decision is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision, zero otherwise | Measures the cases in which humans rightfully change their mind to follow correct advice | 6–7 | Reported |
| P01-5-08 | S1 | RSR formula | Eq. 2: "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i". CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the final decision is correct. IA_i is one if the initial human decision was correct and the AI advice was incorrect | Measures relative correct self-reliance in the presence of incorrect AI advice | 7 | Reported |
| P01-5-09 | S1 | AoR | Eq. 3: "Appropriateness of Reliance (AoR) = (RSR; RAIR)". Both dimensions range from 0 to 1; optimal AoR is RSR and RAIR of 1, described as a theoretical goal. The text calls AoR "the tuple of RAIR and RSR" while Eq. 3 lists RSR first | Random errors and imperfect case-by-case discrimination make optimal AoR unlikely in practice | 7 | Reported |
| P01-5-10 | S1 | AR assessment | AR is assessed by checking for CTP: comparing individual human and AI performance with human-AI team performance (Eq. 4) | Follows from the AR definition | 8, 15 | Reported |
| P01-5-11 | S1 | Change in self-confidence | Eq. 5: "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2,i} − Conf_{H,i}", measured for all task instances per participant. Conf_H is self-confidence doing the task alone; Conf_H2 is self-confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?"). Eq. 5 is a sum over 16 tasks, while Table 3 reports values of 0.19 and 0.06; the paper does not say whether these are sums or means | Change in confidence is hypothesised to matter more than the absolute level | 10, 13, 14 | Reported (unsure) |
| P01-5-12 | S1 | Trust | Trust in the AI advisor measured as a latent construct with four 7-point Likert items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy." Cronbach's Alpha 0.89. Collected after the classification tasks | The original scales were validated | 12, 13 | Reported |
| P01-5-13 | S1 | Accuracy measures | Task performance = accuracy (percentage correctly classified). Human accuracy is based on the initial decision across all 16 tasks; AI-assisted accuracy on the revised decision after AI advice. The paper describes accuracy as "the percentage of correctly classified images" although the task items are reviews | Both classes are equally distributed | 13 | Reported (inconsistent) |
| P01-5-14 | S1 | Demographics | Demographic variables collected after the classification tasks (age, gender, education reported) | None given | 12–13 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests compare conditions on RAIR, RSR, change in confidence, AI-assisted accuracy and human accuracy, "after controlling for normality" | None given | 13–14 | Reported |
| P01-6-02 | S1 | Performance gain test | t-test on the difference between human and AI-assisted performance between conditions (FI = 2.45 pp; control = −1.56 pp; t = 2.29, p = 0.02) | None given | 13–14 | Reported |
| P01-6-03 | S1 | Unit of analysis | RAIR, RSR, change in confidence, trust and accuracy are computed per participant and compared across participants | None given | 13 | Inferred: change in confidence is stated to be computed "per participant"; t-tests across conditions and SEM on N = 199 imply participant-level values for the other measures |
| P01-6-04 | S1 | Handling of repeated trials | The 16 trials per participant are aggregated into per-participant ratios (RAIR, RSR), accuracy percentages and a summed confidence change; no trial-level model is reported | None given | 7, 13 | Inferred: follows from the formulas being sums over task instances and from analyses being on participant-level variables |
| P01-6-05 | S1 | CTP check | Human-AI team performance compared with human accuracy and the down-sampled AI performance (50%); team performance not significantly different from human accuracy, so CTP and AR not reached. The test used for this comparison is not named | Follows from the AR definition | 15 | Reported |
| P01-6-06 | S1 | SEM | Structural equation model of the full research model, including mediation, fitted with the Lavaan package version 0.6-9 in R; a logistic model was used | Dependent variables (RAIR, RSR) lie between 0 and 1 | 13, 15 | Reported |
| P01-6-07 | S1 | Pre-SEM checks | Missing data analysis, outlier detection, normality test (Shapiro's test) and selection of an estimator. Shapiro's test showed several variables deviate significantly from normality | Done before fitting the SEM | 15 | Reported |
| P01-6-08 | S1 | Estimator | MLR estimator (robust standard errors and scaled test statistics) | Non-normality of several variables | 15 | Reported |
| P01-6-09 | S1 | Model fit | Fit indices with criteria (Table 4): χ² 0.083 (criterion > 0.05), RMSEA 0 (< 0.05), CFI 1 (> 0.96), TLI 1.02 (> 0.95), SRMR 0.02 (< 0.08). Described as an excellent overall fit | Criteria taken from [7] and [30] | 15 | Reported |
| P01-6-10 | S1 | Mediation | Partial mediation of explanations → RAIR by change in confidence concluded because the absolute strength of the explanations → RAIR relationship decreased when change in confidence was included. No formal indirect-effect test is reported | None given | 16 | Reported |
| P01-6-11 | S1 | Significance thresholds | SEM results marked ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1; hypotheses with ★ (p < 0.1) are marked "supported". In the t-tests, p = 0.05 is described as significant | None given | 13, 14, 15–16 | Reported |
| P01-6-12 | S1 | Multiple comparisons | No correction for multiple comparisons is reported | — | 13–16 | Reported |
| P01-6-13 | S1 | Final sample for analysis | Final sample size 199 for both conditions after excluding one participant | — | 15 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | RAIR increased by explanations | RAIR rose from 29.59% (control) to 38.87% (feature importance), t = −1.95, p = 0.05. SEM: z = 1.73, standardised coefficient 0.08 (★, p < 0.1), H1b supported | The authors suggest explanations may increase people's knowledge of the task | 13–14, 16 | Reported |
| P01-7-02 | S1 | RSR null effect | RSR not significantly different (71.87% control vs 69.45% feature importance, t = 0.61, p = 0.54). SEM: z = 0.04, coefficient −0.03, H1a not supported. The z-value and coefficient in Table 5 have opposite signs | The authors say the claim that explanations reduce over-reliance does not seem to hold for all tasks; new techniques are needed to distinguish incorrect AI advice | 14, 16–17 | Reported (unsure) |
| P01-7-03 | S1 | RAIR increase not due to more reliance overall | The authors state RAIR did not rise simply by relying more often on AI advice, as that would also have reduced RSR significantly | — | 14 | Reported |
| P01-7-04 | S1 | Low RAIR / under-reliance | In the control condition RAIR of 29.59% shows a severe share of under-reliance; the sequential setup may have induced an anchoring effect contributing to low RAIR | Sequential setup may cause anchoring | 14, 17 | Reported |
| P01-7-05 | S1 | Accuracy differences | Neither AI-assisted nor human accuracy differs significantly between conditions; the human-to-AI-assisted performance gain differs (FI +2.45 pp, control −1.56 pp; t = 2.29, p = 0.02). Table 3: control AI-assisted 53.94%, human 55.50%; FI AI-assisted 56.30%, human 53.85% | — | 13–14 | Reported |
| P01-7-06 | S1 | No CTP / AR not reached | Human-AI team performance was not significantly different from human accuracy; CTP not reached, so AR not displayed. AI performance on the shown tasks was 50% | Further means would be necessary to reach AR | 15 | Reported |
| P01-7-07 | S1 | Change in self-confidence: direction | Text: change in confidence differs significantly (t = −2.33, p = 0.02), "which means that on average people feel more confident after receiving AI advice including explanations"; SEM H2 supported (z = 2.30, coefficient 0.13 ★). Table 3 reports change in self-confidence of 0.19 (SD 0.42) for control and 0.06 (SD 0.35) for feature importance, i.e. lower in the explanation condition | — | 13–16 | Reported (inconsistent) |
| P01-7-08 | S1 | Confidence → reliance | Change in confidence → RAIR: z = 1.84, coefficient 0.11 ★ (H3b supported). Change in confidence → RSR: z = 0.02, coefficient 0.00 (H3a not supported). Effect of explanations on RAIR partially mediated by change in confidence | — | 16 | Reported |
| P01-7-09 | S1 | Explanations do not affect trust | Explanations → trust: z = −0.21, coefficient −0.04 (H4 not supported). Trust means 4.45 (SD 1.17) control, 4.4 (SD 1.18) feature importance | Prior research shows the effect depends on many confounding factors | 14, 16–17 | Reported |
| P01-7-10 | S1 | Trust affects both reliance dimensions | Trust → RSR: z = −3.08, coefficient −0.05 ★★★ (H5a supported); Trust → RAIR: z = 3.19, coefficient 0.06 ★★★ (H5b supported). Increasing trust increases RAIR but decreases RSR | — | 16 | Reported |
| P01-7-11 | S1 | Earlier pretest result not replicated | Footnote: an earlier study by the team [63] found initial signs of a reduced RSR in a pretest, but this larger study shows the effect is not significant | — | 16 | Reported |
| P01-7-12 | all | CTP condition | Eq. 6: "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise", with IA the number of instances where the human is initially correct and receives incorrect advice and CA the number where the human is initially incorrect and receives correct advice (footnote: provided nothing changes where initial decision and AI advice agree) | Gain from human involvement must exceed the loss from discounting correct AI advice | 17 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult for humans; on this hotel review task humans perform only slightly better than chance | This makes AR difficult because discrimination requires human domain knowledge | 17 | Reported |
| P01-8-02 | S1 | Choice of explanations | Generalisability limited by the choice of explanations (feature importance only); other types such as counterfactuals and global explanations should be evaluated | The authors chose what they call the most modern form of explanation to maximise impact | 17–18 | Reported |
| P01-8-03 | all | Classification only | The measurement concept is limited to classification tasks; extension to regression planned (Petropoulos et al. cited) | — | 6, 17 | Reported |
| P01-8-04 | all | Sequential task setup | The sequential setup required by the measurement changes the task: humans are mentally prepared, may react differently, over-reliance may be reduced, and an anchoring effect may prevent them from taking the AI into account; sequential tasks may not be possible or desired in real settings, so the measurement is an approximation of real behaviour | Doing the task alone first changes how advice is received [9] | 17 | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Alternatives mentioned: simulating a human model from human-only data to approximate the initial decision (also an approximation), or a latent reliance construct [70]; future work should compare approaches | — | 17–18 | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalisability; professional deception detection services could be studied in future | Deception detection of digital information is often done in online communities | 12 | Reported |
| P01-8-07 | S1 | Limited scope | The authors state the study was "conducted in a limited scope" | — | 16 | Reported |
| P01-8-08 | all | Exclusion of confirmation and collaboration cases | Cases where initial decision and AI advice agree, and cases where the final decision differs from both, are outside the reliance measure; collaboration cases relevant to CTP are beyond the paper's scope | See P01-5-06 | 6 | Reported |
| P01-8-09 | all | Performance-only AR definition | AR is defined from a performance perspective; footnote notes appropriateness could also be discussed from an ethical perspective | Humans have an oversight responsibility in high-stakes decisions | 8 | Reported |
| P01-8-10 | S1 | Knowledge gain not measured | Improvement in RAIR depends on knowledge gain; future work could add learned knowledge as a mediator, measured by tasks done alone before and after working with AI | — | 18 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants reported; no power analysis or other justification | 2, 12, 15 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only the platform (Prolific.co) is given; no criteria | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | 1 participant excluded (feature importance condition); reason given as failed manipulation check (p. 12) and as failed attention check (p. 15); no missing data or outliers | 12, 15 | Reported (inconsistent wording of reason) |
| P01-9-04 | Attention or manipulation checks | Attention question on the colour of grass at the start; a manipulation check is mentioned but not described | 12, 15 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base; 12 Cents per correct decision; training not counted | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to conditions; randomisation method not described | 12 | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated | 12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from a 32-review test set: four per confusion matrix class, two positive and two negative sentiment (16 total) | 12 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | 86% SVM accuracy (data not specified); 50% AI performance on the 16 down-sampled tasks | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Participants got a general intuition of the AI but no specific performance information | 12 | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during the 16 main tasks | 12 | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Change in confidence computed per participant; other measures implied participant-level (see P01-6-03) | 13 | Reported (participant level stated only for change in self-confidence) |
| P01-9-13 | Handling of repeated measures within participants | No explicit statement; trials aggregated into per-participant measures (see P01-6-04) | 7, 13–15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None mentioned | 13–16 | Not reported |
| P01-9-15 | Pre-registration | None mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | None mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | None mentioned | 1–18 | Not reported |
