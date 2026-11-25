# P01: Schemmer, Kühl, Benz, Bartos, Satzger (2023). Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. IUI 2023.

Paper file: not named in the prompt (text copy supplied as paper.md, converted from the PDF)
Version: arXiv v3 (13 Apr 2023), 21 pages; same copy as check-in 1
Page numbers: printed page numbers (1–21); in this copy they match the PDF page numbers
Extracted by: Claude Opus 5.5 (Claude Code subagent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Check-in 1 paper

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (the paper reports one behavioural experiment) | 2, 11 |
| Task | Participants classified hotel reviews as deceptive (fake) or genuine; 16 main reviews from the Ott et al. data set of 400 deceptive and 400 genuine hotel reviews; sequential decision (initial decision alone, then AI advice, then a possibly revised decision) | 10–12 |
| Participants | Recruited on Prolific.co; 200 took part, 1 excluded, final N = 199 (Control = 100, Feature importance = 99) | 12–13, 15 |
| AI behaviour | Support Vector Machine with 86% accuracy; on the 16 sampled reviews the "down-sampled AI performance is 50 %"; advice given as a statement such as "the AI predicts that the review is fake", with or without LIME feature-importance word highlighting (direction plus three effect sizes); participants given "a general intuition of the AI but not ... specific performance information" | 11, 12, 15 |
| Design | Between-subject online experiment; 2 conditions (control: AI advice without explanations; feature importance: AI advice with feature-importance explanations) | 11 |
| Main measures | Relative AI reliance (RAIR); relative self-reliance (RSR); Appropriateness of Reliance (AoR); change in self-confidence; trust in the AI advisor; human accuracy; AI-assisted accuracy; Appropriate Reliance (AR) via complementary team performance | 7–8, 13, 15 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-1-01 | all | Research aims | The paper aims to define appropriate reliance (AR), develop a measurement concept (AoR), and analyse how providing explanations influences AoR and the achievement of AR. | Current research on AR is "very ambiguous with regard to definition, measurement, and impact factors"; literature on effects of explanations is ambiguous (some support AR, others cause "blind trust"). | 2–3 | Reported |
| P01-1-02 | all | Constructs | Explanations of AI (independent variable); change in self-confidence and trust (hypothesised mediators); RAIR and RSR as the two dimensions of AoR (dependent variables). Research model in Fig. 4. | Explanations hypothesised to influence not only information but also trust and self-confidence, to reconcile conflicting prior results. | 2, 8, 11 | Reported |
| P01-1-03 | S1 | Separate hypotheses for RAIR and RSR | Different hypotheses formulated for RAIR and RSR. | "There are inherent differences" between them: RAIR concerns cases where the human is initially incorrect and gets correct advice; RSR concerns cases where the human is initially correct and gets incorrect advice. | 8–9 | Reported |
| P01-1-04 | S1 | H1a (no direction) | "Providing explanations of the AI advisor influences the relative self-reliance (RSR)." Non-directional. | Explanations might help detect incorrect advice, but might also be read as a general sign of competence and increase over-reliance; "Which effect exceeds the other is unclear." | 9 | Reported |
| P01-1-05 | S1 | H1b (+) | "Providing explanations of the AI advisor increases the relative AI reliance (RAIR)." | To raise RAIR, people who were initially wrong must extend and validate their knowledge, for which explanations are needed; with correct advice the convincing element of explanations has no negative effect. | 9 | Reported |
| P01-1-06 | S1 | H2 (+) | "Providing explanations of the AI advisors increases the change in self-confidence." | Change in confidence after seeing advice reflects the combination of self-assessment and AI assessment; explanations should affect the post-advice confidence, not initial confidence. | 10 | Reported |
| P01-1-07 | S1 | H3a (+), H3b (+) | H3a: "An increased change in human self-confidence increases the relative self-reliance (RSR)." H3b: "An increased change in human self-confidence increases the relative AI reliance (RAIR)." | Authors hypothesise that change in self-confidence positively correlates with discrimination capability. | 10 | Reported |
| P01-1-08 | S1 | H4 (+) | "Providing explanations of the AI advisor increases trust in the AI advisor." | Understanding is crucial in building trust; psychological research shows explanations of humans increase trust. | 10 | Reported |
| P01-1-09 | S1 | H5a (-), H5b (+) | H5a: "Trust decreases the relative self-reliance (RSR)." H5b: "Trust increases the relative AI reliance (RAIR)." | Over-trust can result in over-reliance (should decrease RSR); trust increases reliance so should increase RAIR. | 10 | Reported |
| P01-1-10 | all | Scope: systematic errors | The paper focuses on the setting where a significant proportion of task instances exhibit systematic (identifiable) AI errors, not only random errors. | With only random errors the solution is "relatively simple" (always rely if AI is better on average, never if worse). | 5 | Reported |
| P01-1-11 | all | Trust definition | Trust defined as a belief in the integrity, benevolence, trustworthiness and predictability of the AI advisor; focus on specific trust in the developed AI advisor. | Following [15, 17, 21, 49]. | 10 | Reported |
| P01-1-12 | all | Confidence definition | Confidence defined as a person's degree of belief that their own decision is correct. | Cited [55, 77]. | 10 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-2-01 | S1 | Task | Deceptive hotel review classification: decide whether a given hotel review is deceptive or genuine. | None given | 10 | Reported |
| P01-2-02 | S1 | Dataset | Ott et al. [52, 53] data set of 400 deceptive and 400 genuine hotel reviews; deceptive reviews were created by crowd-workers, giving ground truth labels. | None given | 10–11 | Reported |
| P01-2-03 | S1 | AI model and accuracy | Support Vector Machine with an accuracy of 86%. The data on which 86% was measured is not stated. | Performance "similar to the performance in related literature [42]". | 11 | Reported |
| P01-2-04 | S1 | Instance selection | Test set of 32 reviews; stratified sampling selecting four reviews from each confusion-matrix class (TP, FP, TN, FN), two with positive and two with negative sentiment; 16 reviews per participant. | "Advanced sampling strategy to isolate the effects of discriminating AI advice"; ensures "a high-performing AI that should provide good explanations but also the potential for incorrect AI advice." | 12 | Reported |
| P01-2-05 | S1 | AI accuracy on presented instances | "The down-sampled AI performance is 50 % for both conditions." | None given | 15 | Reported |
| P01-2-06 | S1 | Same instances in both conditions | "In each condition, participants are provided with 16 reviews." Whether every participant saw the same 16 reviews is not stated explicitly; the fixed 50% down-sampled AI performance "for both conditions" suggests the same sampled set. | None given | 12, 15 | Inferred (unsure) |
| P01-2-07 | S1 | Explanation technique | LIME feature importance explanations; words highlighted according to their computed influence on the AI's decision, with direction of effect and three effect sizes, following Lai et al. [42]. | LIME is "the most common one for textual data"; highlighting is "a common technique" for textual data. | 11 | Reported |
| P01-2-08 | S1 | Interface | Two-step interface (Fig. 5): step 1 plain review text; step 2 review with AI advice (and highlighting in the feature importance condition). Interface design adapted from Lai et al. [42]. | None given | 11 | Reported |
| P01-2-09 | S1 | Advice wording (control) | Control receives a simple AI advice statement, e.g. "the AI predicts that the review is fake". | None given | 12 | Reported |
| P01-2-10 | S1 | Class balance | Both classes are equally distributed. | Given as reason for using accuracy as the performance measure. | 13 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-3-01 | S1 | Design | Online experiment, between-subject design. | None given | 11 | Reported |
| P01-3-02 | S1 | Conditions | Two conditions: (1) control, AI advice without feature importance explanations; (2) feature importance, AI advice with feature importance explanations. | None given | 11 | Reported |
| P01-3-03 | S1 | Baseline | Baseline is AI advice without explanations (there is no no-AI condition); human-alone performance is taken from the initial decision within each trial. | None given | 11–13 | Inferred (no separate human-only condition is described; human accuracy is computed from initial decisions) |
| P01-3-04 | S1 | Assignment | Participants randomly assigned to the condition groups. | "To control for internal validity". | 12 | Reported |
| P01-3-05 | S1 | Condition-specific introduction and training | Both groups receive an introduction to the task and either AI alone or AI including feature importance; training familiarises them with the AI and, depending on condition, its explanations. | None given | 12 | Reported |
| P01-3-06 | S1 | Controlled factors | Same task, number of reviews (16), training (2 tasks), incentive and procedure across conditions; only explanation presence differs. | None given | 11–12 | Inferred (from the procedure described for both condition groups) |
| P01-3-07 | S1 | Group sizes | Control = 100, Feature importance = 99. | None given | 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-4-01 | S1 | Platform | Recruited via "Prolific.co". | Authors note crowd workers might limit generalisability, but "deception detection of digital information is often done in online communities." | 12 | Reported |
| P01-4-02 | S1 | Sample size | Experiment conducted with 200 participants; final sample 199. No justification or power analysis given. | None given | 12, 15 | Reported |
| P01-4-03 | S1 | Eligibility | No eligibility criteria (country, language, approval rate, expertise) are reported. | None given | 12 | Reported |
| P01-4-04 | S1 | Exclusion | One participant in the feature importance condition excluded. Page 12: "because of a failed manipulation check". Page 15: "one participant failed our attention check leaving us with a final sample size of 199". | None given | 12, 15 | Reported (inconsistent) |
| P01-4-05 | S1 | Attention check | Experiment starts with an attention control question asking participants to state the colour of grass. | None given | 12 | Reported |
| P01-4-06 | S1 | Missing data and outliers | Missing data analysis and outlier detection conducted before SEM; no missing data and no outliers observed. | None given | 15 | Reported |
| P01-4-07 | S1 | Payment and bonus | Base payment of 5.83 Euro plus an additional 12 Cents for every correct decision; the two training classifications do not count. Whether "correct decision" refers to initial, final or both decisions is not stated. | "To incentivize the participants". | 12 | Reported |
| P01-4-08 | S1 | Demographics | Age μ = 27.5, σ = 8.5; 46% male, 54% female; education 32% high school, 38% bachelor, 14% master, 16% other (Table 2). | None given | 12–13 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-5-01 | S1 | Procedure order | Attention question; random assignment; introduction to task and AI (with or without feature importance); two training tasks with feedback; 16 main tasks; then trust and demographic questionnaire. | None given | 12 | Reported |
| P01-5-02 | S1 | Sequential trial procedure | Per review: participant sees plain text without AI advice, classifies it and gives a confidence rating; then receives AI advice (with or without explanations); then may change the initial decision and gives a new self-confidence assessment. | "For the AoR measurement concept, sequential task processing is essential"; follows the judge-advisor system paradigm; without the initial decision "it is not traceable how the human would have decided without the AI advice." | 6, 12 | Reported |
| P01-5-03 | S1 | Training and feedback | Two training tasks with feedback; no feedback on performance during the 16 main tasks. | Training "to familiarize the participants with the task and the AI and, depending on the condition, with its explanations." | 12 | Reported |
| P01-5-04 | S1 | Information about AI | Participants given "a general intuition of the AI but not ... specific performance information". | None given | 12 | Reported |
| P01-5-05 | S1 | Trial order | The order in which the 16 reviews were presented is not reported. | None given | 12 | Reported |
| P01-5-06 | all | Exclusion of confirmation cases | Cases where the initial human decision and the AI advice agree are excluded from the reliance measure. | (1) If the same decision is made in all three steps, AI or self-reliance cannot be measured objectively; (2) if the final decision differs from both advice and initial decision, it is questionable whether this is a reliance outcome (beyond scope; relevant to CTP). | 6 | Reported |
| P01-5-07 | all | Four reliance outcomes | Correct AI reliance (CAIR): initially incorrect, correct advice, relies on it. Incorrect self-reliance (under-reliance): keeps incorrect initial decision against correct advice. Correct self-reliance (CSR): initially correct, incorrect advice, keeps own decision. Incorrect AI reliance (over-reliance): initially correct, follows incorrect advice. | None given | 6–7 | Reported |
| P01-5-08 | all | RAIR formula | "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i (1)". CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the human decision after receiving the recommendation is correct, zero otherwise. CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision, zero otherwise. | None given | 7 | Reported |
| P01-5-09 | all | RSR formula | "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i (2)". CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after advice is correct. IA_i is one if the initial human decision was correct and the AI advice was incorrect. | None given | 7 | Reported |
| P01-5-10 | all | AoR | "Appropriateness of Reliance (AoR) = (RSR; RAIR) (3)". Ranges between 0 and 1 on both dimensions; RSR and RAIR of "1" is called optimal AoR. | Optimal AoR is "most likely" a theoretical goal; random errors reduce AoR. | 7 | Reported |
| P01-5-11 | all | AR definition | "Appropriate Reliance (AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise (4)", where P_{H&AI} is performance after receiving AI advice, P_H individual human performance, P_AI individual AI performance. Any tuple of RAIR and RSR that leads to CTP is AR. | Objective-oriented perspective; focus on performance following Talone [69] and Wang and Yin [74]. | 8 | Reported |
| P01-5-12 | S1 | Change in self-confidence | "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2,i} − Conf_{H,i} (5)", measured "for all task instances per participant". Conf_H: confidence when doing the task alone; Conf_H2: confidence after AI advice. Both on a 7-point Likert scale ("How confident do you feel in your decision?"). Collected at each trial. | None given | 12–13 | Reported |
| P01-5-13 | S1 | Scale of reported confidence change | Formula (5) is a sum over 16 instances, but Table 3 reports values of 0.19 (SD 0.42) and 0.06 (SD 0.35), which look like per-trial averages rather than sums. The paper does not say whether a sum or mean was used in analysis. | None given | 13–14 | Inferred (unsure) |
| P01-5-14 | S1 | Trust | 7-point Likert scale, four items based on [15, 17, 21, 22]: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind.", "In my opinion, the AI is trustworthy." Cronbach's Alpha 0.89. Measured after the classification tasks. | "The original scales were validated." | 12–13 | Reported |
| P01-5-15 | S1 | Accuracy measures | Task performance measured as accuracy. Human accuracy: based on the initial human decision across all 16 instances. AI-assisted accuracy: based on the revised decision after advice. The paper describes accuracy as "the percentage of correctly classified images", although the task uses text reviews. | Accuracy used "As both classes are equally distributed". | 13 | Reported |
| P01-5-16 | S1 | Demographics | Demographic variables collected after the classification task (age, gender, education reported). | None given | 12–13 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-6-01 | S1 | Between-condition tests | t-tests used to evaluate significance of descriptive differences between conditions "after controlling for normality". | None given | 13 | Reported |
| P01-6-02 | S1 | Unit of analysis | RAIR, RSR, change in confidence, trust and accuracies are computed per participant (aggregated over the 16 trials) and compared between conditions. | None given | 7, 13 | Inferred (measures are defined as ratios/sums over task instances "per participant" and compared across condition groups) |
| P01-6-03 | S1 | Handling of repeated trials | Repeated trials are aggregated into participant-level ratios/sums; no trial-level or mixed model is described. | None given | 7, 13 | Inferred (from the participant-level metric definitions) |
| P01-6-04 | S1 | Human vs AI-assisted performance | Difference between human and AI-assisted performance compared between conditions (feature importance = 2.45 pp; control = -1.56 pp; t = 2.29, p = 0.02). | None given | 13–14 | Reported |
| P01-6-05 | S1 | AR / CTP evaluation | Individual human and AI performance compared with human-AI team performance; down-sampled AI performance 50%; human-AI team performance not significantly different from human accuracy, so CTP and AR not reached. | Follows the AR definition (eq. 4). | 15 | Reported |
| P01-6-06 | S1 | SEM pre-checks | Before SEM: missing data analysis, outlier detection, normality test, estimator selection. Shapiro's test showed several variables deviate significantly from normality. | None given | 15 | Reported |
| P01-6-07 | S1 | Estimator | MLR estimator (robust standard errors and scaled test statistics). | Non-normal variables per Shapiro's test [38]. | 15 | Reported |
| P01-6-08 | S1 | SEM model | Logistic model in the Lavaan package, version 0.6-9, in R; dependent variables RAIR and RSR. Mediation tested in the full research model. | "Since these dependent variables are between 0 and 1". | 13, 15 | Reported |
| P01-6-09 | S1 | Model fit criteria | Table 4 criteria: χ² > 0.05 [7]; RMSEA < 0.05 [30]; CFI > 0.96 [30]; TLI > 0.95 [30]; SRMR < 0.08 [30]. Values: χ² 0.083, RMSEA 0, CFI 1, TLI 1.02, SRMR 0.02. Described as "an excellent overall fit". | None given | 15 | Reported |
| P01-6-10 | S1 | Significance thresholds | Fig. 7: ★★★ p < 0.01, ★★ p < 0.05, ★ p < 0.1. Table 5: ★★★ p < .01, ★★ p < .05, ★ p < .1. Effects at p < 0.1 are labelled "supported". | None given | 15–16 | Reported |
| P01-6-11 | S1 | Multiple comparisons | No correction for multiple comparisons is described. | None given | 13–16 | Reported |
| P01-6-12 | S1 | Mediation reasoning | Partial mediation concluded because "the absolute strength of the relationship also decreased with including the change in confidence". No formal indirect-effect test reported. | None given | 16 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-7-01 | S1 | RAIR increased by explanations | RAIR 29.59% (control) vs 38.87% (feature importance), t = −1.95, p = 0.05; SEM H1b z = 1.73, standardized coefficient 0.08★. | Authors suggest explanations may increase people's knowledge of the task. | 13–16 | Reported |
| P01-7-02 | S1 | Null effect on RSR | RSR 71.87% vs 69.45%, t = 0.61, p = 0.54; SEM H1a z = 0.04, coefficient −0.03, not supported. | Authors state the claim that explanations reduce over-reliance "does not seem to hold for all kinds of tasks". | 14, 16 | Reported |
| P01-7-03 | S1 | RAIR not increased by blanket reliance | Authors state RAIR did not rise simply by relying more on AI, as that would also have reduced RSR significantly. | None given | 14 | Reported |
| P01-7-04 | S1 | Low RAIR / under-reliance | Control RAIR of 29.59% indicates "a severe share of under-reliance on AI". Authors suggest the sequential setup could have caused an anchoring effect leading to the overall low RAIR. | Anchoring from sequential setup [9]. | 14, 17 | Reported |
| P01-7-05 | S1 | Change in confidence: direction | Text: change in confidence significant (t = −2.33, p = 0.02), "on average people feel more confident after receiving AI advice including explanations"; SEM H2 coefficient 0.13★ supported. Table 3: change in self-confidence control 0.19 (0.42), feature importance 0.06 (0.35), i.e. higher in control. | None given | 13–14, 16 | Reported (inconsistent) |
| P01-7-06 | S1 | No effect on trust | Trust 4.45 (1.17) control vs 4.4 (1.18) feature importance; H4 z = −0.21, coefficient −0.04, not supported. | Prior research has shown it "depends on a lot of confounding factors". | 14, 16–17 | Reported |
| P01-7-07 | S1 | Trust effects | H5a trust → RSR z = −3.08, coefficient −0.05★★★; H5b trust → RAIR z = 3.19, coefficient 0.06★★★; both supported. | None given | 16 | Reported |
| P01-7-08 | S1 | Confidence change effects | H3b change in confidence → RAIR z = 1.84, coefficient 0.11★, supported; H3a → RSR z = 0.02, coefficient 0.00, not supported. Effect of explanations on RAIR partially mediated by change in confidence. | None given | 16–17 | Reported |
| P01-7-09 | S1 | Accuracy and no CTP | AI-assisted accuracy 53.94% (control), 56.30% (FI); human accuracy 55.50% (control), 53.85% (FI); neither significantly different between conditions. AI performance on sampled set 50%. CTP not reached, so AR not displayed. | "Further means would be necessary to reach AR." | 13–15 | Reported |
| P01-7-10 | S1 | Near-chance human performance | Authors state humans perform only slightly better than chance on this hotel review task. | Cited [42]. | 17 | Reported |
| P01-7-11 | all | CTP condition | "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise (6)", IA = number of instances where human initially correct and receives incorrect advice; CA = number where human initially incorrect and receives correct advice; provided nothing changes in cases where initial decision and advice agree. | To reach CTP, the gain through human involvement must exceed the loss from discounting correct AI advice. | 17 | Reported |
| P01-7-12 | all | Earlier pretest | An earlier study by the team [63] found initial signs of reduced RSR in a pretest; this larger study finds the effect not significant. | None given | 16 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P01-8-01 | S1 | Task difficulty | Deception detection is difficult for humans; near-chance performance makes AR difficult since discrimination requires human domain knowledge. | Cited [42, 43]. | 17 | Reported |
| P01-8-02 | S1 | Choice of explanation | Generalisability limited by the choice of explanations (feature importance only). | Authors "deliberately chose the most modern form of explanation to maximize the impact". | 17 | Reported |
| P01-8-03 | all | Classification only | Measurement concept limited to classification tasks; can be extended to regression (Petropoulos et al. [56]). | None given | 6, 17 | Reported |
| P01-8-04 | all | Sequential setup changes the task | Doing the task alone first may prepare the human mentally, may reduce over-reliance [9], may induce anchoring, and may not be possible or desired in real settings; measurement is an approximation of real behaviour. | Cited [9]. | 17 | Reported |
| P01-8-05 | all | Alternatives to sequential setup | Alternatives: simulate a human model from data of humans solving instances without AI advice (also an approximation), or a latent reliance construct [70]; future work should compare. | None given | 17–18 | Reported |
| P01-8-06 | S1 | Crowd workers | Crowd workers might limit generalisability; future work could study professional deception detection screening services. | Deception detection is often done in online communities. | 12 | Reported |
| P01-8-07 | all | Confirmation and collaboration cases excluded | Cases where initial decision and advice agree, and cases where the final decision differs from both, are outside the reliance measure and "beyond the scope" of the work. | See P01-5-06. | 6 | Reported |
| P01-8-08 | S1 | Limited scope | Study "conducted in a limited scope". | None given | 16 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P01-9-01 | Sample size justification (power analysis or other reason) | 200 participants stated; no power analysis or reason given | 2, 12, 15 | Not reported |
| P01-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only platform (Prolific.co) named | 12 | Not reported |
| P01-9-03 | Exclusion criteria and number excluded | 1 excluded (feature importance condition); described as failed manipulation check (p. 12) and as failed attention check (p. 15) | 12, 15 | Reported |
| P01-9-04 | Attention or manipulation checks | Attention control question (colour of grass); a "manipulation check" is mentioned but not described | 12, 15 | Reported |
| P01-9-05 | Payment and the basis of any bonus | 5.83 Euro base plus 12 Cents per correct decision; training excluded | 12 | Reported |
| P01-9-06 | How condition assignment was done | Random assignment to condition groups; mechanism not described | 12 | Reported |
| P01-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Not stated | 11–12 | Not reported |
| P01-9-08 | How task instances were selected | Stratified sampling from 32-review test set: 4 per confusion-matrix class, 2 positive and 2 negative sentiment | 12 | Reported |
| P01-9-09 | AI accuracy: what was reported, and on which data | SVM accuracy 86% (data not specified); down-sampled AI performance 50% on the presented set | 11, 15 | Reported |
| P01-9-10 | Whether participants were told the AI's accuracy | Given a general intuition of the AI but not specific performance information | 12 | Reported |
| P01-9-11 | Training and practice trials; feedback during the task | Two training tasks with feedback; no feedback during main tasks | 12 | Reported |
| P01-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; measures defined per participant over task instances (see P01-6-02) | 7, 13 | Not reported |
| P01-9-13 | Handling of repeated measures within participants | Not stated explicitly; trials aggregated into participant-level metrics (see P01-6-03) | 7, 13, 15 | Not reported |
| P01-9-14 | Correction for multiple comparisons | None described | 13–16 | Not reported |
| P01-9-15 | Pre-registration | Not mentioned | 1–18 | Not reported |
| P01-9-16 | Availability of data, materials or code | Not mentioned | 1–18 | Not reported |
| P01-9-17 | Ethics approval | Not mentioned | 1–18 | Not reported |
