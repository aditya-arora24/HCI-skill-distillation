# P07: He, Kuiper, Gadiraju (2023), Knowing About Knowing, CHI 2023

Paper file: P07/paper.pdf (attached PDF)
Version: arXiv copy, arXiv:2301.11333v1 [cs.HC], 25 Jan 2023, 18 pages
Page numbers: The pages carry no printed page numbers. All page references below are PDF page numbers (1-18).
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Measuring competence self-assessment; keep later author clarifications separate from the paper

## 0. Study context

The paper reports one main study (Sections 4-5) and a small pilot study used for task selection (Section 3.4). The pilot is recorded in rows tagged S1 because it only served to build the main study's materials.

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | |
| Task | Logical reasoning, multi-choice question answering: participants read a context paragraph and a question and chose one of four options; tasks taken from the Reclor dataset. Two-stage decision: initial decision alone, then final decision after seeing AI advice (with explanations in XAI conditions). | 1, 5 |
| Participants | Prolific crowd workers; 314 recruited, 65 excluded for failing at least one attention check, final N = 249 (63 / 62 / 62 / 62 per condition) | 1, 8, 9 |
| AI behaviour | LogiFormer model trained on Reclor; but advice was configured: correct on 4 of 6 tasks per batch (accuracy about 66.7%), correct on 2 of 4 tutorial tasks. Advice shown as "AI advice" option box next to "Your choice"; in XAI conditions the top-5 logic units (text spans) highlighted in light blue. | 5, 6, 7, 8 |
| Design | Between-subjects 2 x 2 factorial (Tutorial yes/no x XAI yes/no), 4 conditions; within-subjects comparison of batch 1 (before tutorial) and batch 2 (after tutorial) | 7, 8, 9 |
| Main measures | Accuracy, Accuracy-wid, Agreement Fraction, Switch Fraction, RAIR, RSR, Degree of Miscalibration, Self-assessment, TiA-Trust; covariates ATI and TiA-PtT; perceived helpfulness of explanation | 8, 9 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-1-01 | S1 | RQ1 | "How does the Dunning-Kruger Effect shape reliance on AI systems?" | DKE is a metacognitive bias in which less competent people overestimate their skill; inflated self-assessment and illusory superiority over an AI may lead to over-relying on oneself or under-reliance on AI advice; no prior work addressed this. | 1, 2 | Reported |
| P07-1-02 | S1 | RQ2 | "How can the Dunning-Kruger Effect be mitigated in human-AI decision making tasks?" | Prior work on mitigating cognitive biases and promoting appropriate reliance; Kruger et al. found training reduced overestimation. | 2, 4 | Reported |
| P07-1-03 | S1 | Operationalisation of DKE | DKE is operationalised through overestimated self-assessment (estimated minus actual number correct > 0). The paper also checks the bottom-quartile pattern: participants split into performance quartiles on batch 1; low-accuracy group (bottom 25%) treated as representative of participants with DKE. | Existing DKE research: bottom quartile tends to overestimate; self-assessments have been used as indicators of competence in online tasks [29]; method follows original study and replications [29, 43]. | 2, 11 | Reported |
| P07-1-04 | S1 | H1 | "Users overestimating their own performance will demonstrate relatively less reliance on AI systems than users demonstrating accurate self-assessment." Predicted direction: less reliance for overestimators. | Users affected by DKE may overestimate their own performance and rely on themselves when actually less capable than the AI; accurate self-assessment may indicate good understanding of task difficulty and own skills. | 7 | Reported |
| P07-1-05 | S1 | H2 | "Making users aware of their miscalibrated self-assessment, will help them improve their self-assessment." | Prior work [26, 57]: performance feedback may improve self-assessment; reflection lets users recalibrate. | 7 | Reported |
| P07-1-06 | S1 | H3 | "Making users aware of their miscalibrated self-assessment will result in relatively more appropriate reliance on AI systems." | Better calibrated users are better suited to rely on AI appropriately. | 7 | Reported |
| P07-1-07 | S1 | H4 | "Providing performance feedback and meaningful explanations can facilitate appropriate reliance on the AI system." | Feedback may improve self-assessment; explanations have been shown to improve understanding of AI advice [3, 52, 79]. | 7 | Reported |
| P07-1-08 | S1 | Constructs | Self-assessment (calibration of estimated vs actual performance), reliance (Agreement/Switch Fraction), appropriate reliance (RAIR, RSR, Accuracy-wid), performance (Accuracy), subjective trust (TiA-Trust). | None given | 8, 9 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-2-01 | S1 | Task | Multi-choice logical reasoning: context paragraph, question, four options; one option is the ground truth. Simulates decision making in a reading comprehension setting. | Task where users can find a need to rely on AI and where reliance carries risk; humans incentivised can reason correctly but may perceive a benefit in AI advice; DKE has been shown in logical reasoning [16, 43]; straightforward for laypeople but with increasing difficulty creates room for AI advice. | 4, 5 | Reported |
| P07-2-02 | S1 | Dataset | Publicly available Reclor dataset (https://whyu.me/reclor/), described as having characteristically high difficulty and used in prior human-AI team work [3]. | As stated in the cell to the left | 5 | Reported |
| P07-2-03 | S1 | Pilot study for task selection | 10 Prolific participants each worked on 30 questions randomly sampled from the Reclor validation set, giving choice and confidence per task. Difficulty of each task assessed from the 6 participants who passed all attention checks (number answering correctly). | Need two batches of similar difficulty to compare before/after the intervention, and tutorial tasks that may trigger DKE (mistakes made with high confidence). | 7 | Reported |
| P07-2-04 | S1 | Batch size and batches | Batch size set to 6. Two batches of tasks of similar difficulty (informed by average pilot accuracy). | Most participants spend around 1 minute per task. | 7 | Reported |
| P07-2-05 | S1 | Tutorial tasks | Four tutorial tasks, selected like the other batches; from a six-task set the tasks with the lowest and highest accuracy were removed. | To make the tutorial effective but not cumbersome; the strategy creates a batch similar in difficulty to the other batches. | 7 | Reported |
| P07-2-06 | S1 | AI model | LogiFormer (graph transformer network) trained on Reclor; used to generate logic-units-based explanations. | Logic units (text spans) may better reveal how AI reaches decisions than token-level highlights, which are hard to interpret [69, 81, 86]. | 5, 6 | Reported |
| P07-2-07 | S1 | Explanation formula | Important logic units from the self-attention matrix A ∈ R^{n×n} of the last layer: "E = Argmax_k ( ∑_{j=1}^{j=n} A_ij ), (1)" where E is the top-k logic units receiving most attention (sum along each column). k = 5. Explanations generated per option; spans extracted from the context paragraph and each option. | None given (k = 5 "to highlight the most important logic units") | 5, 6 | Reported |
| P07-2-08 | S1 | AI accuracy | Per six-task batch the AI was configured to give correct advice on four tasks and misleading advice on two, "So the accuracy of AI systems is around 66.7%". In the tutorial, correct on two of four tasks. | None given | 7, 8 | Reported |
| P07-2-09 | S1 | AI advice is configured, not model output | Correctness of advice was set by the researchers (configured per batch) rather than taken from the model's predictions; the paper does not report LogiFormer's own accuracy. | None given | 7, 8 | Inferred (from "we configured the AI advice to be correct on two of them" and "the AI system was configured to provide correct advice on four"; no model accuracy given anywhere) |
| P07-2-10 | S1 | Interface | Stage 1 page: context, task counter (e.g. "Task 1/16"), four option boxes, "Confirm and continue" button. Stage 2: same task with "AI advice" and "Your choice" boxes; in XAI conditions logic units highlighted in light blue in the context and in the AI-suggested option. | None given | 5, 6 | Reported |
| P07-2-11 | S1 | Tutorial page | Correct answer shown in a light blue box; participant's final decision and AI advice in dark blue boxes; contrastive explanation at the bottom (shown when the participant did not choose the correct answer). Explanations for each option of the four tutorial tasks were written manually and made available on the OSF companion page. | Contrastive explanations pointing out why the correct answer is right and why the user's choice is wrong; no off-the-shelf toolkit gives such persuasive explanations; to reveal that users may be less capable than they believe [1, 38, 36]. | 6, 7 | Reported |
| P07-2-12 | S1 | Submit delay | Submit button deactivated for 30 seconds on each task page (including tutorial); 5 seconds on attention check pages. | Quality control; trial runs estimated at least 1 minute per task; attention check pages do not require deliberation. | 5 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-3-01 | S1 | Factorial design | 2 x 2 factorial: (1) No Tutorial, No XAI; (2) Tutorial, No XAI; (3) No Tutorial, XAI; (4) Tutorial, XAI. | To study the effect of each factor and their interaction. | 7 | Reported |
| P07-3-02 | S1 | Tutorial manipulation | Tutorial conditions: four tutorial tasks with performance feedback and contrastive explanation for the correct answer against a wrong choice. No-tutorial conditions: the same four tasks presented as normal tasks without feedback or explanation. | To avoid any learning effect. | 7, 8, 9 | Reported |
| P07-3-03 | S1 | XAI manipulation | XAI conditions: top-5 logic units highlighted as explanation for AI advice. | None given | 8 | Reported |
| P07-3-04 | S1 | Between/within | Conditions between subjects; each participant did batch 1, a tutorial batch, and batch 2, giving a within-subject before/after comparison. | Need two batches of similar difficulty to compare performance before and after the intervention. | 6, 7, 9 | Reported |
| P07-3-05 | S1 | Condition assignment | "Participants were then assigned to one experimental condition"; distribution was "balanced" (63/62/62/62). The assignment method is not described. | None given | 9 | Reported |
| P07-3-06 | S1 | Batch order and task order | One batch randomly assigned as first batch for each participant; task order shuffled within each batch. | To avoid any ordering effect. | 8 | Reported |
| P07-3-07 | S1 | Controlled factors | Same instructions for all; two-stage process in all conditions; AI accuracy fixed per batch; the only difference between conditions is whether the tutorial is presented and whether explanations are provided. | Two-stage setup similar to update condition in [33]; in line with findings that people first decide alone then consider system advice [32]; fits research on trust in two-stage decision making [13]. | 5, 7, 9 | Reported |
| P07-3-08 | S1 | Covariates | ATI (Affinity for Technology Interaction) and TiA Propensity to Trust, both measured in the pre-task questionnaire. | To account for affinity with technology and possible effects of trust on reliance [47, 76]. | 8 | Reported |
| P07-3-09 | S1 | Self-assessment grouping (quasi-factor) | Participants grouped post hoc into underestimation (Self-assessment < 0), accurate (= 0), overestimation (> 0) from batch 1; also into performance quartiles (high = top 25%, low = bottom 25%). | See P07-1-03 | 10, 11 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-4-01 | S1 | Platform | Prolific (main study and pilot). | None given | 7, 8 | Reported |
| P07-4-02 | S1 | Eligibility | Proficient English speakers, above 18, approval rate of at least 90% on Prolific. | None given | 8 | Reported |
| P07-4-03 | S1 | Sample size justification | G*Power power analysis for the 2 x 2 design: effect size f = 0.25 (moderate), alpha = 0.0125 (Bonferroni 0.05/4), power (1 − β) = 0.8, 4 conditions; required N = 244. | Correct for error inflation from testing multiple hypotheses. | 8 | Reported |
| P07-4-04 | S1 | Recruited | 314 recruited. | To accommodate potential exclusion. | 8 | Reported |
| P07-4-05 | S1 | Exclusions | Excluded if failed at least one attention check: 65 participants. Final N = 249 (mean age 38, SD = 12.8; 48.6% female, 51.4% male). | None given | 8, 9 | Reported |
| P07-4-06 | S1 | Number of attention checks | Section 3.1: "we employed three attention check questions during the study process"; Section 4.4: "we added four attention check questions spread out at random through the different stages of the procedure". | To ensure participant reliability and genuine work on the tasks [56]; to ensure reliability of questionnaire and task responses [30]. | 5, 9 | Reported (inconsistent) |
| P07-4-07 | S1 | Attention check form | Explicit instruction embedded in a context paragraph or question asking to select a specific option, e.g. "Confirm that you have read the context by selecting answer B." (in the context paragraph once, in the question twice). | See P07-4-06 | 5 | Reported |
| P07-4-08 | S1 | Payment (main study) | £2.5, an hourly wage of £7.5 (estimated completion time 20 minutes). Bonus £0.1 for every correct decision in the 16 trial cases. Actual mean time about 32 minutes (SD = 11). | Incentivising correct decisions operationalises the "vulnerability" discussed by Lee and See [47] as a contextual requirement for appropriate reliance. | 8, 9 | Reported |
| P07-4-09 | S1 | Payment (pilot) | Hourly wage of £7.5 (estimated completion time 33 minutes) and bonus of £0.05 per correct decision. | None given | 7 | Reported |
| P07-4-10 | S1 | Pilot sample | 10 Prolific participants; 6 passed all attention checks and were used for difficulty estimates. | None given | 7 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-5-01 | S1 | Procedure | Instructions; pre-task questionnaire (ATI, TiA-PtT); Task Batch 1 (6 tasks); post-task questionnaire (self-assessment, TiA-Trust); Tutorial Batch (4 tasks, performance feedback in tutorial conditions); Task Batch 2 (6 tasks); post-task questionnaire (self-assessment, TiA-Trust, helpfulness of explanations). 16 tasks in total. | None given | 9 | Reported |
| P07-5-02 | S1 | Trial procedure | Each task: stage 1 initial decision with task information only; stage 2 same task with AI advice (and explanation in XAI conditions), opportunity to change the choice. | See P07-3-07 | 5 | Reported |
| P07-5-03 | S1 | Tutorial trials in no-tutorial conditions | Participants worked on the four trial cases "without any difference with the task batch", no extra information. Implies they also saw AI advice in the two-stage format. | None given | 9 | Inferred (from "without any difference with the task batch") |
| P07-5-04 | S1 | Feedback during task | Performance feedback (correct answer, contrastive explanation) only on tutorial batch in tutorial conditions; no feedback reported for task batches. | See P07-2-11 | 6, 7, 8 | Reported |
| P07-5-05 | S1 | Agreement Fraction | "Agreement Fraction = Number of decisions same as the system / Total number of decisions" | Commonly used in literature [83, 87]. | 8 | Reported |
| P07-5-06 | S1 | Switch Fraction | "Switch Fraction = Number of decisions user switched to agree with the system / Total number of decisions with initial disagreement" | As above | 8 | Reported |
| P07-5-07 | S1 | Accuracy | "Accuracy = Number of correct final decisions / Total number of decisions" | Measures performance with AI assistance. | 8 | Reported |
| P07-5-08 | S1 | Accuracy-wid | "Accuracy-wid = Number of correct final decisions with initial disagreement / Total number of decisions with initial disagreement" | Overview of appropriate reliance under initial disagreement; cases without initial disagreement do not clearly signal reliance. | 8 | Reported |
| P07-5-09 | S1 | Reliance patterns (Table 1) | From Schemmer et al. [66]: d_i incorrect, AI correct, d_f correct = Positive AI reliance; d_i incorrect, AI correct, d_f incorrect = Negative self-reliance; d_i correct, AI incorrect, d_f correct = Positive self-reliance; d_i correct, AI incorrect, d_f incorrect = Negative AI reliance. | None given | 8 | Reported |
| P07-5-10 | S1 | RAIR | "RAIR = Positive AI reliance / (Positive AI reliance + Negative self-reliance)" | Assesses appropriate reliance from one of two dimensions; followed [66]. | 8 | Reported |
| P07-5-11 | S1 | RSR | "RSR = Positive self-reliance / (Positive self-reliance + Negative AI reliance)" | As above | 8 | Reported |
| P07-5-12 | S1 | Self-assessment question | After each batch: "From the previous 6 questions, how many questions do you estimate to have been answered correctly? (after receiving AI advice)". | None given | 8 | Reported |
| P07-5-13 | S1 | Degree of Miscalibration | "Degree of Miscalibration = \|Estimated correct number - Actual correct number\|"; range [0,6]. | None given | 8, 9 | Reported |
| P07-5-14 | S1 | Self-assessment | "Self-assessment = Estimated correct number - Actual correct number"; range [-6,6]; < 0 underestimation, = 0 accurate, > 0 overestimation. | None given | 8, 9, 10 | Reported |
| P07-5-15 | S1 | Actual correct number basis | Self-assessment compares the estimate with the actual number correct; the question asks about answers "after receiving AI advice", so the comparison is against final decisions. | None given | 8 | Inferred (from the wording of the question; the paper does not say explicitly whether final or initial decisions are counted) (unsure) |
| P07-5-16 | S1 | Helpfulness of explanation | XAI conditions only, after batch 2: "To what extent was the explanation (i.e., the highlighted words/phrases) helpful in making your final decision?" 5-point Likert, not helpful to very helpful. | None given | 8, 9 | Reported |
| P07-5-17 | S1 | TiA-Trust and TiA-PtT | Trust in Automation questionnaire [41]: subscales Propensity to Trust (pre-task) and Trust in Automation (after each batch); 5-point Likert. | Validated instrument to measure subjective trust [76]; possible effects of trust on reliance [47]. | 8, 9 | Reported |
| P07-5-18 | S1 | ATI | Affinity for Technology Interaction Scale [28], pre-task, 6-point Likert. | To account for affinity with technology [76]. | 8, 9 | Reported |
| P07-5-19 | S1 | Time on task | Time spent was recorded and compared across conditions and groups. | None given | 9, 10, 13 | Reported |
| P07-5-20 | S1 | Instructions on AI accuracy | The paper does not say whether participants were told the AI's accuracy; the procedure and interface descriptions mention no accuracy information shown to participants. | None given | 5, 7, 8, 9 | Inferred (from the absence of any such information in the procedure and interface descriptions) (unsure) |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-6-01 | S1 | Analysed sample | Only participants who passed all attention checks (N = 249). | Deemed more reliable. | 9 | Reported |
| P07-6-02 | S1 | Non-parametric tests | Non-parametric tests used to verify hypotheses. | All dependent variables are not normally distributed. | 10 | Reported |
| P07-6-03 | S1 | Significance threshold | Bonferroni-corrected alpha 0.05/4 = 0.0125 used as main threshold; some tables also mark 0.05. | Correction for testing multiple hypotheses. | 8, 10, 11, 12 | Reported |
| P07-6-04 | S1 | H1 test | Kruskal-Wallis H-tests across three self-assessment groups (all four conditions pooled), metrics from batch 1 (6 tasks); post-hoc Mann-Whitney tests with Bonferroni-adjusted alpha 0.0125. | Batch 1 not affected by the tutorial. | 10 | Reported |
| P07-6-05 | S1 | H2 test | Wilcoxon signed rank tests of Degree of Miscalibration before vs after tutorial, tutorial conditions only, excluding participants accurate in batch 1 (N = 87); separately for under- and overestimators. | None given | 11 | Reported |
| P07-6-06 | S1 | H3 test | Wilcoxon signed rank tests on reliance measures before vs after tutorial, separately for under- and overestimators; one-sided: decrease for underestimators, increase for overestimators. Also for accurate participants. | None given | 11 | Reported |
| P07-6-07 | S1 | Self-assessment change vs reliance change | Spearman rank-order correlations, separately for over- and underestimators; Agreement and Switch Fraction excluded. | Tutorial effect on these two was insignificant. | 11, 12 | Reported |
| P07-6-08 | S1 | Explanation effect on improvement | Kruskal-Wallis H-test on improvement (batch 2 minus batch 1) by explanation presence, 87 miscalibrated tutorial participants; then under (37) and over (50) separately. | None given | 11, 12, 13 | Reported |
| P07-6-09 | S1 | H4 test | Two-way ANOVA (Tutorial x XAI) on batch-2 measures. | Only batch 2 used, as batch 1 is not affected by the intervention. | 12, 13 | Reported |
| P07-6-10 | S1 | DKE quartile analysis | Kruskal-Wallis H-tests of reliance measures, high vs low accuracy group (batch 1); post-hoc Mann-Whitney with alpha 0.0125; Kruskal-Wallis on time spent. Batch 2 not used. | Follows the original study and replications [29, 43]; tutorial shown to calibrate self-assessment, so batch 2 excluded. | 12, 13 | Reported |
| P07-6-11 | S1 | Trust analyses | Wilcoxon signed rank test of trust before vs after tutorial; ANCOVA on trust (aggregated over both batches) with self-assessment group and covariates ATI and TiA-PtT (F, p, η²); Spearman correlations TiA-PtT with TiA-Trust and with reliance variables. | AN(C)OVAs used despite possible non-normality because they are robust to Likert-type ordinal data [60]; trust aggregated because no difference before vs after tutorial. | 13, 14 | Reported |
| P07-6-12 | S1 | Unit of analysis | Measures computed per participant per batch (fractions over the batch's decisions), then compared across participants or within participants across batches. | None given | 8, 10, 11 | Inferred (from batch-level formulas and per-participant Wilcoxon / Kruskal-Wallis tests) |
| P07-6-13 | S1 | Repeated measures | Within-participant before/after handled by Wilcoxon signed rank tests on batch-level measures; no mixed models reported. | None given | 11 | Inferred (only these paired tests are described for repeated measures) |
| P07-6-14 | S1 | Use of ANOVA vs non-parametric statement | Paper says non-parametric tests were used "to verify our hypotheses" because DVs are not normal, but H4 was tested with two-way ANOVA. | See P07-6-11 for AN(C)OVA justification (stated for trust analyses) | 10, 12, 13 | Reported (inconsistent) (unsure) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-7-01 | S1 | Group sizes | Per condition 15-20 underestimators, 15-25 accurate, 20-30 overestimators in batch 1; no significant time differences across conditions or self-assessment groups. | None given | 9, 10 | Reported |
| P07-7-02 | S1 | Overall performance below AI | Mean accuracy 56.9% (SD = 0.16) over two batches, below AI accuracy of 66.7%; Agreement Fraction 0.665 (SD = 0.17), Switch Fraction 0.453 (SD = 0.27). | None given | 10 | Reported |
| P07-7-03 | S1 | H1 supported | Overestimators had significantly lower values on all measures (Table 3, all p ≤ .004); e.g. Accuracy Under 0.72, Accurate 0.61, Over 0.45; RAIR 0.65 / 0.58 / 0.27. Post hoc: non-overestimators better except on RSR. | Overestimators relied less on AI and showed less appropriate reliance under disagreement. | 10, 11 | Reported |
| P07-7-04 | S1 | Underestimators best | Underestimators had significantly higher Accuracy, Accuracy-wid and RSR than accurate participants, with similar Agreement/Switch Fraction. | Improvement mainly due to appropriate reliance. | 10, 11 | Reported |
| P07-7-05 | S1 | XAI null in batch 1 | No difference in reliance or accuracy between XAI and non-XAI conditions in batch 1, nor within self-assessment groups. | None given | 11 | Reported |
| P07-7-06 | S1 | H2 supported | Degree of Miscalibration from 1.67 ± 0.91 to 1.14 ± 1.04, T = 1175.0, p < 0.001; underestimators T = 229.0, p = 0.002; overestimators T = 381.5, p = 0.012. | None given | 11 | Reported |
| P07-7-07 | S1 | H3 partial | No significant change in Agreement or Switch Fraction. Underestimators significantly worse after tutorial (Accuracy, Accuracy-wid, RAIR, RSR). Overestimators improved on Accuracy-wid, RAIR, RSR at 0.05 but not at 0.0125. Accurate participants: no significant difference. | Possible causes: calibrating underestimation may produce overconfidence or illusion of superiority; trust eroded by observing AI mistakes in tutorial (algorithm aversion [12]). | 11, 14 | Reported |
| P07-7-08 | S1 | Correlations | Overestimators: strong negative correlation between self-assessment change and Accuracy (ρ = -0.770), Accuracy-wid (-0.745), RAIR (-0.566), RSR (-0.359). Underestimators: significant only for Accuracy and Accuracy-wid at 0.0125. | None given | 12 | Reported |
| P07-7-09 | S1 | Explanations null | No significant effect of logic-units explanations on improvement (Table 6); helpfulness: 57.2% slightly or very slightly helpful, 28.3% positive. | Possible: explanations fail Wang et al.'s desiderata; may induce automation bias; logic units still hard to interpret; no input collected on perceived understanding. | 10, 12, 14 | Reported |
| P07-7-10 | S1 | H4 not supported | Two-way ANOVA on batch 2: no significant effect of Tutorial, XAI or interaction at 0.0125 (e.g. Tutorial on RAIR F = 4.70, p = .031). | Opposing effects on under- vs overestimators cancel across conditions (Figure 4 shows similar distributions). | 12, 13 | Reported |
| P07-7-11 | S1 | DKE check by quartile | High accuracy group (63): 35 under, 21 accurate, 7 over (11.1%). Low accuracy group (63): 46 over (73.0%), 6 accurate, 11 under. 101 of 249 overestimated in batch 1. Low group had significantly lower reliance and appropriate reliance (Table 8). Time: low ~34 min vs high ~30 min, p = 0.018 described as non-significant / borderline. | Aligns with Dunning and Kruger; validates motivation. | 12, 13 | Reported |
| P07-7-12 | S1 | Trust unaffected by tutorial | Trust 2.996 to 3.016, T = 1063.5, p = 0.952. ANCOVA: only TiA-PtT significant (F = 10.21, p = .002, η² = .040); self-assessment group not. TiA-PtT and TiA-Trust ρ(249) = 0.22, p < .001; no correlation of TiA-PtT with reliance. | None given | 13, 14 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P07-8-01 | S1 | Identification of DKE | Participants with DKE cannot be pre-identified; they are determined by performance assessment, which may be affected by other factors and lead to biased results. | None given | 15 | Reported |
| P07-8-02 | S1 | Batch difficulty | Despite the pilot, the authors cannot be certain the two batches were perceived the same on average. | None given | 15 | Reported |
| P07-8-03 | S1 | Cognitive biases in crowdsourcing | Analysed with the Cognitive Biases Checklist [15]: self-interest bias possible (monetary compensation), mitigated by attention checks; familiarity bias and availability bias possible from Reclor content. | None given | 15 | Reported |
| P07-8-04 | S1 | Transferability | All analyses based on a logical reasoning task most laypeople can handle; real applications may involve expertise, familiarity and input modality. Authors argue DKE replicates across domains, so findings remain relevant. | None given | 15 | Reported |
| P07-8-05 | S1 | Explanation understanding | Did not gather explicit input from participants on perceived understanding of the explanations. | None given | 14 | Reported |
| P07-8-06 | S1 | Tutorial side effects | Tutorial may lead underestimators to overestimate themselves or to algorithm aversion; tutorials for one bias should be checked before broad use. | None given | 14, 15 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P07-9-01 | Sample size justification | G*Power analysis, f = 0.25, alpha = 0.0125, power 0.8, 4 conditions, N = 244 required | 8 | Reported |
| P07-9-02 | Eligibility criteria | Proficient English, age over 18, approval rate at least 90%; no country or expertise criterion stated | 8 | Reported |
| P07-9-03 | Exclusion criteria and number excluded | Failed at least one attention check; 65 excluded from 314 | 8 | Reported |
| P07-9-04 | Attention or manipulation checks | Attention checks reported (three on p.5, four on p.9: inconsistent); no manipulation check reported | 5, 9 | Reported |
| P07-9-05 | Payment and basis of bonus | £2.5 (£7.5/h); £0.1 per correct decision in 16 trial cases | 8 | Reported |
| P07-9-06 | How condition assignment was done | States participants "were assigned" and distribution was balanced; method (e.g. random) not stated | 9 | Not reported |
| P07-9-07 | Order of trials within a participant | Batch order randomised; tasks shuffled within batch; batch-tutorial-batch sequence fixed | 8, 9 | Reported |
| P07-9-08 | How task instances were selected | Pilot with 10 participants on 30 Reclor validation tasks; difficulty-matched batches of 6; tutorial set of 4 | 7 | Reported |
| P07-9-09 | AI accuracy: what and on which data | Configured advice: 4 of 6 correct per batch (~66.7%), 2 of 4 in tutorial; LogiFormer's own accuracy not reported | 7, 8 | Reported |
| P07-9-10 | Whether participants were told the AI's accuracy | Not stated | 5, 7, 8, 9 | Not reported |
| P07-9-11 | Training, practice trials, feedback | Tutorial batch with performance feedback and contrastive explanations in tutorial conditions; no separate practice trials or feedback on task batches reported | 6, 7, 9 | Reported |
| P07-9-12 | Unit of analysis | Not stated explicitly; per-participant batch-level measures implied | 8, 10, 11 | Not reported |
| P07-9-13 | Handling of repeated measures | Paired Wilcoxon signed rank tests for before/after tutorial | 11, 13 | Reported |
| P07-9-14 | Correction for multiple comparisons | Bonferroni, alpha = 0.0125 | 8, 10, 13 | Reported |
| P07-9-15 | Pre-registration | No mention | 1-16 | Not reported |
| P07-9-16 | Availability of data, materials or code | Code and data on GitHub (https://github.com/RichardHGL/CHI2023_DKE); tutorial explanations on OSF companion page (no link given) | 6, 9 | Reported |
| P07-9-17 | Ethics approval | No mention of ethics approval or informed consent | 1-16 | Not reported |
