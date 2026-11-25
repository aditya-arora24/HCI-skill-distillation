# Methodology taxonomy: experimental user studies in AI-assisted decision making

Built only from the paper extractions in /home/claude/tax/ext/. Papers merged so far: P01.

Rule from the supervisors: "When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

At this stage every entry rests on one paper (P01: hotel review deception detection, Prolific crowd workers, SVM advice with or without LIME explanations, sequential two-step decisions). Nothing here should be read as a general rule yet.

## Categories

- C1 Research question and hypotheses: what the study asks, which constructs it targets, and the hypotheses and research model.
- C2 Task scenario and materials: the task, data, instance selection, AI model and its accuracy, and the interface.
- C3 Experimental conditions: manipulations, baselines, controlled factors, assignment, between/within design.
- C4 Participants: recruitment, eligibility, sample size, exclusions, attention checks, incentives.
- C5 Measurement and data collection: procedure, trial sequence, training, feedback, and each measure with its definition.
- C6 Analysis: comparisons, unit of analysis, repeated measures, tests and models, thresholds, corrections.
- C7 Validity threats and limitations: threats to internal and external validity and the boundaries of the findings.

## C1 Research question and hypotheses

### T-C1-01: Framing the research aim around a reliance construct

- **Decision it addresses:** Should the study treat appropriate reliance as a target state, as a metric, or both, and which dependent variables follow from that?
- **Options seen in the papers:**
  - Define both a target state and a metric: P01 defines appropriate reliance (AR) as a performance-based state and Appropriateness of Reliance (AoR) as a two-dimensional metric, then studies how explanations affect both, in P01 (deceptive hotel review classification; Prolific crowd workers; SVM advice with or without LIME explanations).
  - Treat the two dimensions of the metric as separate dependent variables: RAIR and RSR get separate hypotheses, in P01 (same context).
- **Applies when:** The study needs to say whether reliance was appropriate case by case (metric) and whether the human-AI team outperformed both parts (state). Seen only in P01.
- **Cautions:** P01's motivation is that prior work uses AR inconsistently, as a binary target state or as a metric (P01-1-01). Defining AR by performance only leaves out ethical appropriateness, for example oversight duties in high-stake decisions (P01-8-09).
- **Depends on / affects:** Determines T-C5-05 and T-C5-06; feeds T-C1-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-1-01, P01-1-03, P01-8-09
- **Support:** 1 paper (P01); Reported.

### T-C1-02: Stating hypotheses and an integrated research model with mediators

- **Decision it addresses:** Which hypotheses to state, whether to give them a direction, and whether to combine them into one model with mediating constructs.
- **Options seen in the papers:**
  - Directional and non-directional hypotheses side by side: P01 left H1a (explanations → RSR) without a direction because prior work pointed both ways, and gave directions for the others (H1b, H2, H3a, H3b, H4, H5a, H5b), in P01 (hotel reviews; crowd workers; LIME explanations).
  - Integrated research model: all hypotheses combined into one model (Explanations → change in self-confidence and trust → RAIR and RSR, plus direct paths Explanations → RAIR and → RSR), in P01.
  - Mediator construct definitions: trust as a belief in the integrity, benevolence, trustworthiness and predictability of the specific AI advisor (not AI in general, not instance-level); confidence as a person's belief that their own decision is correct, studied as the change after advice rather than the absolute level, in P01.
- **Applies when:** The study wants to explain why a manipulation changes reliance, not only whether it does. Seen only in P01.
- **Cautions:** P01 found no effect of explanations on trust (H4) and noted prior research shows this depends on many confounding factors (P01-7-08). Its choice of change in confidence over absolute level rests on an authors' hypothesis, not a test (P01-1-13). The model is tested with SEM (T-C6-03), which needs a matching analysis plan.
- **Depends on / affects:** Requires T-C1-01; measures in T-C5-07 and T-C5-08; analysis in T-C6-03 and T-C6-04.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-1-04, P01-1-05, P01-1-06, P01-1-07, P01-1-08, P01-1-09, P01-1-10, P01-1-11, P01-1-12, P01-1-13, P01-1-14, P01-7-08
- **Support:** 1 paper (P01); Reported.

### T-C1-03: Deciding which kind of AI error the study is about

- **Decision it addresses:** Is the study about AI errors that humans could identify (systematic errors), or only random errors?
- **Options seen in the papers:**
  - Focus on settings where a significant share of instances have systematic, identifiable AI errors, in P01 (hotel reviews; SVM). The authors argue that with only random errors the answer is "relatively simple": always rely if the AI is better on average, never if worse.
- **Applies when:** The research question is about whether people can tell correct from incorrect advice. Seen only in P01.
- **Cautions:** Random errors still lower the reachable AoR, so "optimal AoR" (RSR = RAIR = 1) is likely only a theoretical goal (P01-8-08).
- **Depends on / affects:** Shapes instance selection in T-C2-02 and the AI accuracy decision in T-C2-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-1-02, P01-8-08
- **Support:** 1 paper (P01); Reported.

## C2 Task scenario and materials

### T-C2-01: Choosing the task and data set

- **Decision it addresses:** Which decision task and which labelled data set to use.
- **Options seen in the papers:**
  - Binary text classification with a ground-truth data set: deciding whether a hotel review is deceptive or genuine, using the Ott et al. data set of 400 deceptive and 400 genuine reviews, where deceptive reviews were written by crowd workers (which gives the ground truth), in P01 (Prolific crowd workers; SVM advice). Both classes are equally distributed.
- **Applies when:** A binary classification task with known ground truth is wanted, and the participant pool is crowd workers. P01 notes deception detection of digital information is often done in online communities. Seen only in P01.
- **Cautions:** P01 gives no reason for choosing the task (P01-2-01). The task is hard: humans do only slightly better than chance, which makes appropriate reliance hard because discriminating good from bad advice needs domain knowledge (P01-8-01). P01's human accuracy was about 54-56% (P01-7-01). P01's measurement concept is limited to classification tasks (P01-8-03).
- **Depends on / affects:** Affects T-C2-02, T-C2-03, T-C4-01, T-C5-09; see T-C7-01.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-01, P01-2-02, P01-2-10, P01-7-01, P01-8-01, P01-8-03
- **Support:** 1 paper (P01); Reported.

### T-C2-02: Selecting the task instances shown to participants

- **Decision it addresses:** Which and how many instances each participant sees, and how they are balanced.
- **Options seen in the papers:**
  - Stratified sampling by confusion-matrix class: from a 32-review test set, four reviews from each class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant, in P01 (hotel reviews; SVM). Reason given: "to isolate the effects of discriminating AI advice" and to have a high-performing AI that still gives incorrect advice.
- **Applies when:** The study needs enough cases of correct and incorrect advice to compute reliance on each (see T-C5-05). Seen only in P01.
- **Cautions:** This sampling sets the accuracy participants experience to 50%, far below the model's overall accuracy (see T-C2-03). P01 does not say whether all participants saw the same 16 reviews or a fresh sample (P01-2-04), and does not report trial order (P01-5-06).
- **Depends on / affects:** Follows from T-C1-03; determines T-C2-03; enables T-C5-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-03, P01-2-04, P01-3-07, P01-5-06
- **Support:** 1 paper (P01); Reported.

### T-C2-03: Setting the AI model and its accuracy in the study

- **Decision it addresses:** Which AI model to use, how accurate it is, and how accurate it is on the instances participants actually see.
- **Options seen in the papers:**
  - Real trained model with high overall accuracy, down-sampled to a fixed experienced accuracy: Support Vector Machine with 86% accuracy ("similar to the performance in related literature"), but "The down-sampled AI performance is 50 % for both conditions" because 8 of 16 shown reviews are TP/TN and 8 are FP/FN, in P01 (hotel reviews; crowd workers).
- **Applies when:** The design needs equal numbers of correct and incorrect advice cases. Seen only in P01.
- **Cautions:** P01 does not say on which data the 86% was computed (P01-2-05). With experienced AI accuracy at 50% and human accuracy near chance, the team did not beat the human, so complementary team performance was not reached (P01-7-07). Keep the overall and experienced accuracy apart when reporting.
- **Depends on / affects:** Follows from T-C2-02; relates to T-C5-02 (what participants are told) and T-C5-06 (AR compares against AI performance).
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-05, P01-2-06, P01-3-07, P01-7-07
- **Support:** 1 paper (P01); Reported.

### T-C2-04: Choosing the explanation technique

- **Decision it addresses:** Which kind of AI explanation to show when explanations are the manipulation.
- **Options seen in the papers:**
  - Local feature importance for text: LIME, with words highlighted by their computed influence on the AI's decision, showing direction of effect, and values split into three effect sizes following Lai et al., in P01 (hotel reviews; SVM). Chosen as the most common technique for textual data and "the most modern form of explanation to maximize the impact of our results".
- **Applies when:** The task is text classification and the study tests whether explanations change reliance. Seen only in P01.
- **Cautions:** Using only one explanation type limits generalisability (P01-8-02). P01 names counterfactual and global explanations as future work (P01-8-11).
- **Depends on / affects:** Part of the manipulation in T-C3-02; shown through T-C2-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-07, P01-8-02, P01-8-11
- **Support:** 1 paper (P01); Reported.

### T-C2-05: Designing the interface and how advice is presented

- **Decision it addresses:** How the task, the AI's advice and any explanation appear on screen.
- **Options seen in the papers:**
  - Two-step interface adapted from Lai et al.: Step 1 shows the plain review ("Please determine if the review below is genuine or fake."); Step 2 shows "Now again but with the help of an AI.", the AI prediction ("The AI predicts that the below review is fake.") and, in the explanation condition, a colour scale from Fake to Genuine with highlighted words, in P01 (hotel reviews; crowd workers).
  - Advice as a plain statement without explanation, e.g. "the AI predicts that the review is fake", in P01's control condition.
- **Applies when:** The design uses an initial decision before advice (T-C5-04). Seen only in P01.
- **Cautions:** P01 gives no reason for its interface choices (P01-2-08). The advice shows only the predicted label; no AI confidence is reported as shown.
- **Depends on / affects:** Implements T-C5-04 and T-C3-02; shows T-C2-04.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-08, P01-2-09
- **Support:** 1 paper (P01); Reported.

## C3 Experimental conditions

### T-C3-01: Choosing between- or within-subject design and assigning participants

- **Decision it addresses:** Whether each participant sees one condition or several, and how they are assigned.
- **Options seen in the papers:**
  - Between-subject online experiment with two conditions and random assignment ("To control for internal validity"), with a within-participant sequence of two decisions per trial, in P01 (hotel reviews; Prolific crowd workers; SVM advice with or without LIME).
- **Applies when:** The manipulation (here, explanations) could carry over if a participant saw both conditions. P01 does not state this reason; it gives no reason for the between-subject choice. Seen only in P01.
- **Cautions:** P01 reports random assignment but not the method (P01-3-06). Assignment happened after the attention question (P01-5-01).
- **Depends on / affects:** Interacts with T-C5-04 (within-trial sequence); affects T-C6-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-3-01, P01-3-05, P01-3-06, P01-5-01
- **Support:** 1 paper (P01); Reported.

### T-C3-02: Defining the manipulation and the baseline condition

- **Decision it addresses:** What the treatment is, what it is compared with, and whether a no-AI condition is needed.
- **Options seen in the papers:**
  - AI advice without explanation as the baseline, AI advice plus feature-importance explanation as the treatment, in P01 (hotel reviews; crowd workers; SVM, LIME).
  - No separate no-AI condition; human-alone performance is taken from the initial decision recorded before advice in both conditions, in P01 (Inferred: only two conditions named, and human accuracy computed from the initial decision).
- **Applies when:** The question is about the effect of explanations on top of advice, and the design already records an unaided decision (T-C5-04). Seen only in P01.
- **Cautions:** The human-alone baseline from an initial decision is measured inside the AI-assisted session, so it depends on the sequential setup and its side effects (T-C7-02).
- **Depends on / affects:** Uses T-C2-04 and T-C2-05; requires T-C5-04 for the human-alone baseline; feeds T-C5-06 and T-C6-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-3-02, P01-3-03, P01-3-04, P01-2-09
- **Support:** 1 paper (P01); Reported (baseline and treatment) and Inferred (no no-AI condition).

### T-C3-03: Controlling factors across conditions and using covariates

- **Decision it addresses:** Which factors to hold equal across conditions and whether to adjust for covariates.
- **Options seen in the papers:**
  - Hold material factors equal: same confusion-matrix and sentiment sampling and the same 50% experienced AI accuracy in both conditions, in P01 (hotel reviews; SVM).
  - No covariates in the analysis: demographics were collected but not used in the reported models, in P01 (Inferred from the SEM, which contains only explanations, change in self-confidence, trust, RAIR and RSR).
- **Applies when:** Conditions should differ only in the manipulation. Seen only in P01.
- **Cautions:** P01 does not report trial order, so order is not shown to be controlled (P01-5-06).
- **Depends on / affects:** Relies on T-C2-02 and T-C2-03; affects T-C6-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-3-07, P01-3-08, P01-5-06
- **Support:** 1 paper (P01); Reported (controlled materials) and Inferred (no covariates).

## C4 Participants

### T-C4-01: Recruiting participants and describing the sample

- **Decision it addresses:** Where to recruit, which eligibility criteria to set, and what to report about the sample.
- **Options seen in the papers:**
  - Crowd platform without reported eligibility criteria: Prolific, with no country, language, approval-rate or expertise criteria reported, in P01 (hotel review deception detection).
  - Demographics collected at the end and reported (age μ = 27.5, σ = 8.5; 46% male, 54% female; education levels), in P01.
- **Applies when:** The task is one lay people do in everyday life; P01 justifies crowd workers because deception detection of digital information is often done in online communities. Seen only in P01.
- **Cautions:** Crowd workers may limit generalisability; P01 suggests professional deception-detection services for future work (P01-8-06). Not reporting eligibility criteria is a gap (P01-4-02).
- **Depends on / affects:** Linked to T-C2-01 (task suits the pool); see T-C7-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-4-01, P01-4-02, P01-4-09, P01-5-17, P01-8-06
- **Support:** 1 paper (P01); Reported.

### T-C4-02: Deciding the sample size

- **Decision it addresses:** How many participants to recruit and how to justify it.
- **Options seen in the papers:**
  - Fixed number without justification: 200 participants, final N = 199 (Control = 100, Feature importance = 99), no power analysis, in P01 (two between-subject conditions; crowd workers).
- **Applies when:** Seen only in P01; P01 gives no reasoning that could guide another study.
- **Cautions:** An effect on RSR seen in an earlier, smaller pretest by the same team was not significant in this larger sample (P01-4-03, P01-7-12), a sign that small pilots can mislead. Several key effects were at p = 0.05 or p < 0.1 (P01-7-02), so the study may be near the edge of its power; P01 does not discuss this.
- **Depends on / affects:** Affects T-C6-02, T-C6-03 and T-C6-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-4-03, P01-4-05, P01-7-02, P01-7-12
- **Support:** 1 paper (P01); Reported.

### T-C4-03: Using attention and manipulation checks and excluding participants

- **Decision it addresses:** Which checks to include and on what grounds to exclude participants.
- **Options seen in the papers:**
  - Attention question at the start (state the colour of grass), in P01 (Prolific; hotel reviews).
  - Exclusion of participants who fail a check: one participant excluded in P01.
  - Checks for missing data and outliers before analysis (none found), in P01.
- **Applies when:** Online crowd studies where inattentive responses are a risk. Seen only in P01.
- **Cautions:** P01 states the exclusion reason inconsistently, as a "failed manipulation check" (p.12) and as a failed attention check (p.15), and no manipulation check is described (P01-4-04, P01-4-07). No exclusion criteria were set in advance. Report the checks and the rule before data collection.
- **Depends on / affects:** Part of the procedure in T-C5-01; affects final N in T-C4-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-4-04, P01-4-06, P01-4-07, P01-4-10
- **Support:** 1 paper (P01); Reported.

### T-C4-04: Setting payment and performance incentives

- **Decision it addresses:** How much to pay and whether to reward correct decisions.
- **Options seen in the papers:**
  - Base payment plus a per-correct-decision bonus: 5.83 Euro base plus 12 Cents for every correct decision, with training classifications not counted, "To incentivize the participants", in P01 (Prolific; 16 two-step trials).
- **Applies when:** The study wants participants to try to be accurate. Seen only in P01.
- **Cautions:** P01 does not say whether the bonus is paid on the initial decision, the final decision or both (P01-4-08). In a two-step design this matters, because it changes what participants are motivated to get right at each step.
- **Depends on / affects:** Interacts with T-C5-04.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-4-08
- **Support:** 1 paper (P01); Reported.

## C5 Measurement and data collection

### T-C5-01: Ordering the study procedure

- **Decision it addresses:** In what order participants go through checks, instructions, training, main trials and questionnaires.
- **Options seen in the papers:**
  - Attention question → random assignment → introduction to the task and to the AI (with or without explanations) → two training tasks with feedback → 16 main two-step tasks → trust questionnaire and demographics, in P01 (hotel reviews; Prolific).
- **Applies when:** Trust is measured once, about the AI advisor as a whole, after all trials. Seen only in P01.
- **Cautions:** P01 gives no reasons for the order (P01-5-01). Measuring trust only at the end gives one value per participant and no change over trials.
- **Depends on / affects:** Contains T-C4-03, T-C5-02, T-C5-03, T-C5-04, T-C5-08.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-5-01, P01-5-17
- **Support:** 1 paper (P01); Reported.

### T-C5-02: Deciding what participants are told about the AI's performance

- **Decision it addresses:** Whether to tell participants how accurate the AI is.
- **Options seen in the papers:**
  - General intuition only: participants given "a general intuition of the AI but not with specific performance information", in P01 (SVM 86% overall, 50% on shown reviews).
- **Applies when:** Seen only in P01; no reason given.
- **Cautions:** When the overall and experienced accuracy differ (86% vs 50% in P01), any stated figure could mislead; P01 avoided giving one but does not say this was the reason.
- **Depends on / affects:** Related to T-C2-03 and T-C5-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-5-02, P01-2-05, P01-2-06
- **Support:** 1 paper (P01); Reported.

### T-C5-03: Providing training and feedback

- **Decision it addresses:** Whether to give practice trials, and whether to give feedback in practice and in the main trials.
- **Options seen in the papers:**
  - Two training tasks with feedback, to familiarise participants with the task, the AI and, by condition, its explanations; training not counted in results; no feedback during the main tasks, in P01 (hotel reviews; crowd workers).
- **Applies when:** The study wants participants to understand the interface but not to learn the AI's accuracy from outcome feedback during the main trials. Seen only in P01.
- **Cautions:** P01 gives no reason for withholding feedback in main trials (P01-5-04). With only two training tasks, participants see little of the AI before the main trials.
- **Depends on / affects:** Related to T-C5-02 and T-C2-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-5-03, P01-5-04
- **Support:** 1 paper (P01); Reported.

### T-C5-04: Recording an initial decision before AI advice

- **Decision it addresses:** Whether participants decide alone first and then see the AI advice (sequential, judge-advisor style), or see the advice straight away.
- **Options seen in the papers:**
  - Sequential two-step trial: read the review without AI advice, classify it and rate confidence; then see the AI advice (with or without explanation); then may change the decision and rate confidence again, in P01 (hotel reviews; crowd workers; 16 trials). Reason: following the judge-advisor system paradigm, to keep track of how the human would have decided without advice; "For the AoR measurement concept, sequential task processing is essential".
- **Applies when:** The reliance measure needs the unaided decision (T-C5-05), or the study has no separate no-AI condition (T-C3-02). Seen only in P01.
- **Cautions:** The sequential setup changes the task: deciding first may prepare people mentally, may reduce over-reliance, and may cause anchoring; it may not be possible in real settings, so the measure is "an approximation of real human behavior" (P01-8-04). P01 suggests anchoring may explain its low RAIR (29.59% in control) (P01-7-04). Trial order is not reported (P01-5-06). See T-C7-02 for alternatives.
- **Depends on / affects:** Required by T-C5-05, T-C5-06 and T-C5-07; supports T-C3-02; see T-C7-02; interacts with T-C4-04.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-3-05, P01-5-05, P01-5-06, P01-7-04, P01-8-04
- **Support:** 1 paper (P01); Reported.

### T-C5-05: Choosing a reliance measure

- **Decision it addresses:** How to measure whether people relied on the AI when they should and not when they should not.
- **Options seen in the papers:**
  - Case-based reliance outcomes from the initial decision, the advice and the final decision: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance), in P01 (binary classification; sequential trials).
  - Relative AI reliance: "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the decision after the recommendation is correct; CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision. In P01.
  - Relative self-reliance: "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after advice is correct; IA_i is one if the initial human decision was correct and the AI advice was incorrect. In P01.
  - Two-dimensional metric: "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3), each between 0 and 1; RSR = RAIR = 1 is "optimal AoR". In P01.
- **Applies when:** The task is classification, the design records an initial decision, and the instance set contains both cases where the human is wrong and the AI right and cases where the human is right and the AI wrong. Seen only in P01.
- **Cautions:** Cases where the initial decision and AI advice agree are excluded, because reliance cannot be identified there; cases where the final decision differs from both are also outside the measure (P01-5-07, P01-8-07). Optimal AoR is likely only a theoretical goal (P01-8-08). The concept is limited to classification (P01-8-03). Keeping RAIR and RSR apart matters: in P01 explanations raised RAIR but did not change RSR, which the authors read as RAIR not rising simply through relying more (P01-7-02, P01-7-03).
- **Depends on / affects:** Requires T-C5-04 and T-C2-02; defined by T-C1-01; analysed in T-C6-01; related to T-C5-06.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-5-07, P01-5-08, P01-5-09, P01-5-10, P01-7-02, P01-7-03, P01-8-03, P01-8-07, P01-8-08
- **Support:** 1 paper (P01); Reported.

### T-C5-06: Judging appropriate reliance by team performance

- **Decision it addresses:** How to decide whether the human-AI team reached appropriate reliance as an outcome state.
- **Options seen in the papers:**
  - Performance-based state: "Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} the performance after AI advice, P_H the human's own performance and P_AI the AI's performance, in P01 (following Talone and Wang and Yin).
  - Condition linking the reliance metric to complementary team performance: "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), where IA is the number of instances where the human is initially correct and gets incorrect advice and CA the number where the human is initially incorrect and gets correct advice; "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." In P01.
- **Applies when:** The study wants a yes/no judgement of whether the team beat both the human and the AI. Seen only in P01.
- **Cautions:** AR here is about performance only, not ethics (P01-8-09). In P01 the team was not significantly better than the human, so AR was not reached; "Further means would be necessary to reach AR." (P01-7-07). The result depends on the experienced AI accuracy (50% in P01; T-C2-03) and on task difficulty (T-C7-01).
- **Depends on / affects:** Requires T-C5-04, T-C5-05, T-C5-09; compared in T-C6-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-5-11, P01-5-12, P01-7-07, P01-8-09
- **Support:** 1 paper (P01); Reported.

### T-C5-07: Measuring self-confidence

- **Decision it addresses:** Whether and how to measure participants' confidence in their own decisions.
- **Options seen in the papers:**
  - Per-trial rating at both steps: 7-point Likert, "How confident do you feel in your decision?", after the initial decision and after the advice, in P01 (hotel reviews; 16 trials).
  - Change in confidence summed per participant: "Change in self-confidence = Σ_{i=1}^{16} Conf_{H2}, i − Conf_{H}, i" (Eq. 5), with Conf_H confidence when alone and Conf_H2 after advice, in P01.
- **Applies when:** Confidence is a hypothesised mediator between the manipulation and reliance (T-C1-02). Seen only in P01.
- **Cautions:** P01's text says people felt more confident after advice with explanations, but its Table 3 shows a smaller change in the explanation condition (0.06 vs 0.19), so the direction is reported inconsistently (P01-7-05). The choice of change over absolute level is an untested authors' hypothesis (P01-1-13).
- **Depends on / affects:** Requires T-C5-04; used in T-C6-03 and T-C6-04.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-1-13, P01-5-13, P01-5-14, P01-7-05
- **Support:** 1 paper (P01); Reported.

### T-C5-08: Measuring trust in the AI

- **Decision it addresses:** How to measure trust in the AI and when.
- **Options seen in the papers:**
  - Four-item questionnaire after the main tasks, 7-point Likert, based on validated scales: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89, in P01 (hotel reviews; crowd workers).
- **Applies when:** Trust in the specific AI advisor is a mediator, measured once per participant. Seen only in P01.
- **Cautions:** Measured only at the end, so it cannot show change across trials. Explanations had no effect on trust in P01, which the authors link to many confounding factors (P01-7-08); trust did predict RAIR and RSR (P01-7-09).
- **Depends on / affects:** Construct defined in T-C1-02; placed in T-C5-01; used in T-C6-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-1-12, P01-5-15, P01-7-08, P01-7-09
- **Support:** 1 paper (P01); Reported.

### T-C5-09: Measuring task performance

- **Decision it addresses:** How to measure human and AI-assisted performance.
- **Options seen in the papers:**
  - Accuracy, used because both classes are equally distributed; human accuracy from the initial decisions over all 16 instances and AI-assisted accuracy from the revised decisions, in P01 (balanced binary classification).
- **Applies when:** Classes are balanced and the design records both decisions. Seen only in P01.
- **Cautions:** P01 describes accuracy as "the percentage of correctly classified images" although the stimuli are text reviews, a reporting inconsistency (P01-5-16). Accuracy may not suit imbalanced classes; P01's reason for using it is the balance.
- **Depends on / affects:** Requires T-C5-04; used in T-C5-06 and T-C6-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-2-10, P01-5-16
- **Support:** 1 paper (P01); Reported.

## C6 Analysis

### T-C6-01: Choosing the unit of analysis and handling repeated trials

- **Decision it addresses:** Whether to analyse at the trial or participant level, and how to treat many trials per participant.
- **Options seen in the papers:**
  - Aggregate trials per participant: per-participant ratios (RAIR, RSR) and a sum (change in confidence), analysed at participant level (N = 199), with no trial-level or mixed model, in P01 (16 trials per participant; between-subject).
- **Applies when:** The measures are defined as ratios or sums over trials (T-C5-05, T-C5-07). Seen only in P01.
- **Cautions:** P01 does not state its unit of analysis or how it handled repeated measures; both are inferred from its formulas and SEM sample size (P01-6-03, P01-6-04). Per-participant ratios rest on few cases: with 16 trials, only some fall into the CA or IA denominators.
- **Depends on / affects:** Follows from T-C5-05 and T-C5-07; affects T-C6-02 and T-C6-03.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-6-03, P01-6-04
- **Support:** 1 paper (P01); Inferred.

### T-C6-02: Comparing conditions and comparing team with human and AI

- **Decision it addresses:** Which tests to use for differences between conditions and for judging whether the team beat the human or AI.
- **Options seen in the papers:**
  - t-tests "after controlling for normality" between conditions on RAIR, RSR, change in confidence and accuracies, in P01 (two between-subject conditions).
  - Comparing the human-to-AI-assisted accuracy difference between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02), and comparing AI-assisted accuracy with human accuracy and down-sampled AI performance to judge CTP/AR, in P01.
- **Applies when:** Two independent groups and participant-level outcomes. Seen only in P01.
- **Cautions:** P01 reports a significant between-condition difference in the human-to-AI-assisted gain but also says team performance was not significantly different from human accuracy (P01-7-06, P01-7-07); be clear which comparison supports which claim. Shapiro's test showed non-normal variables (P01-6-06), yet t-tests were used; P01 does not explain this.
- **Depends on / affects:** Uses T-C6-01, T-C5-06, T-C5-09; see T-C6-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-6-01, P01-6-02, P01-6-06, P01-7-06, P01-7-07
- **Support:** 1 paper (P01); Reported.

### T-C6-03: Testing the full research model with structural equation modelling

- **Decision it addresses:** How to test a model with several paths and mediators at once.
- **Options seen in the papers:**
  - SEM with pre-checks and robust estimation: missing data analysis, outlier detection, normality testing (Shapiro), MLR estimator (robust standard errors and scaled test statistics) because variables are not normal; logistic model in the Lavaan package (version 0.6-9) in R "Since these dependent variables are between 0 and 1"; fit reported as χ2 0.083 (> 0.05), RMSEA 0 (< 0.05), CFI 1 (> 0.96), TLI 1.02 (> 0.95), SRMR 0.02 (< 0.08); z-values and standardized coefficients reported, in P01 (N = 199; participant-level variables).
- **Applies when:** The study has an integrated research model (T-C1-02) with participant-level variables. Seen only in P01.
- **Cautions:** Coefficients were small (0.00 to 0.13 in absolute value) and no other effect sizes were reported (P01-7-11). No covariates were included (T-C3-03).
- **Depends on / affects:** Requires T-C1-02 and T-C6-01; see T-C6-04 and T-C6-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-6-05, P01-6-06, P01-6-07, P01-6-08, P01-6-09, P01-6-13, P01-7-11
- **Support:** 1 paper (P01); Reported.

### T-C6-04: Testing mediation

- **Decision it addresses:** How to show that a mediator carries part of the manipulation's effect.
- **Options seen in the papers:**
  - Comparing path strength with and without the mediator: P01 concluded partial mediation of explanations → RAIR by change in confidence because "the absolute strength of the relationship also decreased with including the change in confidence", with no formal indirect-effect test, in P01 (SEM; N = 199).
- **Applies when:** Seen only in P01.
- **Cautions:** No formal indirect-effect test was reported (P01-6-11), so the mediation claim is weak. The mediator itself (change in confidence) is reported with an inconsistent direction (P01-7-05).
- **Depends on / affects:** Part of T-C6-03; mediator from T-C5-07.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-6-11, P01-7-05, P01-7-10
- **Support:** 1 paper (P01); Reported.

### T-C6-05: Setting significance thresholds, corrections and effect sizes

- **Decision it addresses:** Which significance level to use, whether to correct for multiple tests, and which effect sizes to report.
- **Options seen in the papers:**
  - Lenient thresholds without correction: t-test results at p = 0.05 reported as significant; SEM levels p < 0.01, p < 0.05 and p < 0.1, with paths at p < 0.1 called "supported"; no correction for multiple comparisons; effects reported as standardized coefficients and percentage-point differences only, in P01.
- **Applies when:** Seen only in P01; no reasons given.
- **Cautions:** Treating p < 0.1 as support and making many tests without correction raises the risk of false positives (P01-6-10, P01-6-12). Key findings in P01 rest on these lenient levels, e.g. H1b at p < 0.1 (P01-7-02), H2 and H3b at p < 0.1 (P01-7-05, P01-7-10).
- **Depends on / affects:** Applies to T-C6-02, T-C6-03, T-C6-04; linked to T-C4-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-6-10, P01-6-12, P01-6-13, P01-7-02, P01-7-05, P01-7-10, P01-7-11
- **Support:** 1 paper (P01); Reported.

## C7 Validity threats and limitations

### T-C7-01: Task difficulty and human knowledge limit appropriate reliance

- **Decision it addresses:** Whether participants have enough task knowledge to tell good from bad advice.
- **Options seen in the papers:**
  - Hard task with lay participants: deception detection, where humans do only slightly better than chance, in P01 (crowd workers; human accuracy about 54-56%).
- **Applies when:** Choosing a task and pool (T-C2-01, T-C4-01). Seen only in P01.
- **Cautions:** P01 reports this makes appropriate reliance hard because discrimination needs domain knowledge (P01-8-01). P01 suggests measuring newly learned knowledge (performance before and after working with the AI) as a mediator in future work (P01-8-11).
- **Depends on / affects:** Affects T-C2-01, T-C4-01, T-C5-06.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-8-01, P01-7-01, P01-8-11
- **Support:** 1 paper (P01); Reported.

### T-C7-02: Side effects of the sequential decision setup and alternatives

- **Decision it addresses:** How the deciding-alone-first design may bias reliance, and what else could estimate the unaided decision.
- **Options seen in the papers:**
  - Accept the sequential setup as an approximation, in P01: it may prepare people, reduce over-reliance and cause anchoring; it may not exist in real settings.
  - Alternatives named but not tried: simulate a human model from a data set of people solving the task without AI, or use a latent construct; both are also approximations and should be compared in future work, in P01.
- **Applies when:** Any design using T-C5-04. Seen only in P01.
- **Cautions:** P01 links anchoring to its low RAIR (29.59% in control, read as "a severe share of under-reliance") (P01-7-04).
- **Depends on / affects:** Qualifies T-C5-04, T-C5-05, T-C3-02.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-8-04, P01-8-05, P01-7-04
- **Support:** 1 paper (P01); Reported.

### T-C7-03: Limits on generalising the findings

- **Decision it addresses:** Which parts of the design limit how far results carry to other settings.
- **Options seen in the papers:**
  - P01 names: crowd workers rather than professionals (P01-8-06); one explanation type, LIME (P01-8-02); a measurement concept for classification only (P01-8-03); an experiment "conducted in a limited scope" (P01-8-10).
- **Applies when:** Writing the limitations of any study of this type; also when planning which factors to vary. Seen only in P01.
- **Cautions:** P01 also excludes human-AI collaboration cases (final decision differs from both initial decision and advice) from scope (P01-8-07).
- **Depends on / affects:** Relates to T-C2-01, T-C2-04, T-C4-01, T-C5-05.
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P01-8-02, P01-8-03, P01-8-06, P01-8-07, P01-8-10
- **Support:** 1 paper (P01); Reported.
