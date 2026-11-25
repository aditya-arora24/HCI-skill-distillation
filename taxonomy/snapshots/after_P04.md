# Methodology taxonomy: experimental user studies in AI-assisted decision making

Built only from the paper extractions in /home/claude/tax/ext/. Papers merged so far: P01, P02, P03, P04.

Rule from the supervisors: "When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

At this stage each entry rests on one to four papers. P01: hotel review deception detection, Prolific crowd workers, SVM advice with or without LIME explanations, sequential two-step decisions with free revision. P02: income prediction from tabular census profiles, Amazon Mechanical Turk workers, a model whose confidence score (Experiment 1, "S1") or Shapley-based local explanation (Experiment 2, "S2") was shown or not; participants predicted alone, then chose their own or the AI's prediction. P02's two experiments are kept separate (S1, S2) as its supervisors' note asks. P03: low-carb ingredient replacement in meal images (two choices from lists of about 10), Amazon Mechanical Turk workers in the US, a simulated AI with 75% accuracy and feature-based explanations; six reported conditions (no AI; two simple explainable AI conditions, "SXAI"; three cognitive forcing function conditions, "CFF": on demand, update, wait), each participant seeing two conditions in two blocks. P04: binary sentiment classification of beer and book reviews (Beer, Amzbook) and four-option LSAT logical-reasoning questions, Amazon Mechanical Turk workers in the US, a RoBERTa model with calibrated confidence (84% on the sentiment study items, 65% on LSAT) shown in every AI condition, with or without explanations (Explain-Top-1, Explain-Top-2, Adaptive; AI- or expert-written), advice shown before the human attempts the task; between-subjects with about 100 per condition and a separate unassisted Human condition. P04's pilot on Beer ("S1") and pilots estimating unassisted accuracy ("S2") are kept apart from its final study ("S3"). Agreement among two to four papers is still thin evidence; nothing here should be read as a general rule.

## Categories

- C1 Research question and hypotheses: what the study asks, which constructs it targets, and the hypotheses and research model.
- C2 Task scenario and materials: the task, data, instance selection, AI model and its accuracy, and the interface.
- C3 Experimental conditions: manipulations, baselines, controlled factors, assignment, between/within design.
- C4 Participants: recruitment, eligibility, sample size, exclusions, attention checks, incentives.
- C5 Measurement and data collection: procedure, trial sequence, training, feedback, and each measure with its definition.
- C6 Analysis: comparisons, unit of analysis, repeated measures, tests and models, thresholds, corrections.
- C7 Validity threats and limitations: threats to internal and external validity and the boundaries of the findings.

## C1 Research question and hypotheses

### T-C1-01: Framing the research aim around a reliance, trust-calibration or team-performance construct

- **Decision it addresses:** Should the study target appropriate reliance, trust calibration, overreliance or complementary team performance, should it treat the target as a state, a metric or both, and which dependent variables follow from that?
- **Options seen in the papers:**
  - Define both a target state and a metric: appropriate reliance (AR) as a performance-based state and Appropriateness of Reliance (AoR) as a two-dimensional metric, with its two dimensions (RAIR, RSR) as separate dependent variables with separate hypotheses, in P01 (deceptive hotel review classification; Prolific crowd workers; SVM advice with or without LIME explanations).
  - Frame the aim as trust calibration: helping people trust or distrust the AI case by case, as distinct from raising trust overall, in P02 S1 and S2 (income prediction; MTurk; confidence scores in S1, local explanations in S2). Reason: enhancing trust in an inferior model is deceiving. Trust is read from behaviour only (switching to and agreeing with the AI), because "subjective self-reported trust may not be a reliable indicator for trusting behaviors".
  - Frame the aim as reducing overreliance with interventions grounded in a theory of reasoning: overreliance is following an AI suggestion even when it is wrong and the person would have done better alone; the study asks whether cognitive forcing functions (decision-time interventions meant to disrupt heuristic reasoning) reduce it compared with simple explainable AI and no AI, and weighs this against the interventions' acceptability, in P03 (meal carb replacement; MTurk; simulated AI with explanations). Reason: dual-process theory; people rarely engage analytically with each recommendation and instead form heuristics about following the AI.
  - Frame the aim as complementary team performance: ask whether explanations help the team beat both the human and the AI working alone, and whether they add value over simply showing the AI's confidence; the outcome is end-to-end team accuracy, in P04 S3 (sentiment and LSAT; MTurk; RoBERTa with confidence). Reasons: a rational developer would deploy a team only if it adds utility; proxy tasks can lead to different, misleading conclusions; prior gains from explanations came where the AI alone beat the best team.
- **Applies when:** P01's framing fits when the study needs to say whether reliance was appropriate case by case, split by whether the advice was correct (metric), and whether the team beat both parts (state). P02's fits when the manipulation signals when the AI is more or less reliable and trust is judged by behaviour across AI confidence levels. P03's fits when the manipulation changes how people engage with the advice, the concern is following wrong advice, and the intervention may cost the user. P04's fits when the question is whether a team is worth deploying at all, so the team must beat the better of human and AI, and human and AI accuracy are comparable (T-C2-07). Each framing is seen in one paper.
- **Cautions:** P01's motivation is that prior work uses AR inconsistently, as a binary target state or as a metric (P01-1-01). Defining AR by performance only leaves out ethical appropriateness (P01-8-09). P02 measured only the behavioural side of trust calibration, not participants' mental model (P02-5-13, P02-8-04). P03 measures overreliance on wrong AI predictions but not under-reliance on correct ones (P03-1-02, P03-5-09). P04 judges the team on accuracy only, not speed or other dimensions, and notes complementarity could be defined on several metrics (P04-8-01); it has no case-based reliance measure, only agreement and accuracy split by AI correctness (T-C5-05).
- **Depends on / affects:** Determines T-C5-05, T-C5-06 and T-C5-08; feeds T-C1-02; P02's framing leads to T-C2-06 and T-C6-06; P03's to T-C3-04, T-C5-10 and T-C1-04; P04's to T-C3-02 (baselines), T-C5-06 and T-C2-07.
- **Agreement across papers:** Differ in framing. P01, P02 and P03 target whether people rely on the AI in the right cases rather than how much (appropriate reliance with two ratios; trust calibration across confidence levels; overreliance on wrong advice plus acceptance). P04 targets the team's accuracy relative to both partners and treats reliance only as a means to it.
- **Evidence:** P01-1-01, P01-1-03, P01-8-09, P02-1-07, P02-1-08, P02-5-13, P02-8-04, P03-1-01, P03-1-02, P03-1-03, P03-1-07, P03-5-09, P04-1-01, P04-1-02, P04-1-03, P04-1-04, P04-8-01
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C1-02: Stating hypotheses and an integrated research model with mediators

- **Decision it addresses:** Which hypotheses to state, whether to give them a direction, whether to leave some questions open, where the hypotheses come from, and whether to combine them into one model with mediating constructs.
- **Options seen in the papers:**
  - Directional and non-directional hypotheses side by side: H1a (explanations → RSR) left without a direction because prior work pointed both ways; directions for H1b, H2, H3a, H3b, H4, H5a, H5b, in P01 (hotel reviews; crowd workers; LIME).
  - Integrated research model with mediators: Explanations → change in self-confidence and trust → RAIR and RSR, plus direct paths, in P01. Trust is a belief in the integrity, benevolence, trustworthiness and predictability of the specific AI advisor; confidence is the belief that one's own decision is correct, studied as the change after advice.
  - Directional hypotheses for the main manipulation plus open research questions, with no mediators: P02 S1 H1 ("Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence.") and H2 (showing confidence improves accuracy of AI-assisted predictions), with RQ1 (showing the AI's prediction vs not) and RQ2 (knowing to have more domain knowledge than the AI) open; P02 S2 H3 and H4 (local explanation could support trust calibration and improve AI-assisted predictions) (income prediction; MTurk).
  - Chained hypotheses: P02's H2 rests on H1 ("if H1 holds, then humans may be able to adopt the AI's recommendation at the right time and avoid following wrong recommendations"). P03's H1b ("Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams.") follows "consequently" from H1a ("Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams in situations where the AI's top prediction is incorrect."), in P03 (meal carb replacement; MTurk; simulated AI).
  - A benefit-versus-acceptability hypothesis: H2 ("There will be a negative correlation between the self-reported acceptability of the interface and the performance of human+AI teams in situations where the AI's prediction is incorrect."), in P03; per-condition expectations (on demand, update, wait) stated from theory, not as numbered hypotheses.
  - Comparative hypotheses between conditions, formulated from pilot results, including one of no difference from a baseline: H1 ("Among current explanation strategies, explaining the predicted class will perform better than explaining both classes."), H2 ("The better strategies, Explain-Top-1, will still perform similarly to simply showing confidence."), H3 ("Our proposed Adaptive explanations, which combines benefits of existing strategies, will improve performance."), H4 ("Adaptive explanations would perform even better if AI could generate higher quality explanations."), stated for sentiment; for LSAT H4 omitted and H1–H3 tested with expert explanations because AI explanations could not be generated, in P04 S3 (MTurk; RoBERTa). Hypotheses for subjective ratings were not pre-registered; those ratings were analysed only post hoc.
- **Applies when:** P01's model fits when the study wants to explain why a manipulation changes reliance. P02's direct hypotheses plus open RQs fit when testing one display while exploring other factors. P03's fit when comparing groups of interventions on wrong-advice cases with an expected acceptability cost. P04's fit when pilots have already shown which conditions are promising (T-C1-05) and several conditions are compared with a strong baseline. Each approach is seen in one paper.
- **Cautions:** P01 found no effect of explanations on trust (H4), noting this depends on many confounding factors (P01-7-08); its choice of change in confidence rests on an untested authors' hypothesis (P01-1-13); its model needs SEM (T-C6-03). In P02 S1 H1 was supported but H2 rejected (P02-7-07, P02-7-09); both S2 hypotheses were rejected (P02-7-10, P02-7-11). P03's H1a was supported but H1b was not (P03-7-10, P03-7-01); its "self-reported acceptability" has no single measure and was tested through four items (P03-5-16, T-C5-10); no within-category differences were found (P03-7-06). In P04, H1, H3 and H4 were not supported, and P04 states it "could not reject" H2 (P04-7-04 to P04-7-07). P04 reports no pre-registration of its main hypotheses (P04-9-15).
- **Depends on / affects:** Requires T-C1-01; may follow from T-C1-05; measures in T-C5-05, T-C5-07, T-C5-08 and T-C5-10; analysis in T-C6-02, T-C6-03, T-C6-04 and T-C6-06.
- **Agreement across papers:** Differ. P01 builds a mediator model; P02 states direct hypotheses and open RQs; P03 states direct hypotheses on wrong-advice cases plus a trade-off; P04 states comparative hypotheses between conditions derived from a pilot, with no mediators. In P02 and P03 a hypothesis chained to a supported first hypothesis failed; in P04 none of the hypotheses predicting an improvement was supported.
- **Evidence:** P01-1-04, P01-1-05, P01-1-06, P01-1-07, P01-1-08, P01-1-09, P01-1-10, P01-1-11, P01-1-12, P01-1-13, P01-1-14, P01-7-08, P02-1-01, P02-1-02, P02-1-03, P02-1-04, P02-1-05, P02-1-06, P02-7-07, P02-7-09, P02-7-10, P02-7-11, P03-1-04, P03-1-05, P03-1-06, P03-1-08, P03-5-16, P03-7-01, P03-7-06, P03-7-10, P04-1-05, P04-1-06, P04-1-07, P04-1-08, P04-1-09, P04-1-10, P04-1-11, P04-7-04, P04-7-05, P04-7-06, P04-7-07, P04-9-15
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 acceptability measure link Inferred).

### T-C1-03: Deciding which kind of AI error the study is about

- **Decision it addresses:** Is the study about AI errors that humans could identify (systematic errors), errors the AI itself signals through low confidence, or only random errors?
- **Options seen in the papers:**
  - Focus on settings where a significant share of instances have systematic, identifiable AI errors, in P01 (hotel reviews; SVM). With only random errors the answer is "relatively simple": always rely if the AI is better on average, never if worse.
  - Focus on how reliable the AI is case by case, as signalled by its confidence, with instances sampled across confidence levels, in P02 S1 and S2 (income prediction; model accuracy 84%).
  - Design one systematic error type into a simulated AI: it misrecognises the image and suggests replacing the second-highest-carb ingredient; type and prevalence set by the researchers, in P03 (meal carb replacement; 75% accuracy).
  - Build the aid around low-confidence errors: Adaptive explanations argue for both top classes only below a confidence threshold, because the pilot showed Explain-Top-2 helped when the classifier erred but not otherwise, and mistakes correlate with low confidence, in P04 S3 (sentiment; calibrated RoBERTa; 84%).
- **Applies when:** P01's focus fits when the question is whether people can tell correct from incorrect advice. P02's and P04's fit when the AI has a calibrated confidence that tracks its chance of error (T-C2-06). P03's designed error fits when the study needs full control over which cases the AI gets wrong (T-C2-03).
- **Cautions:** Random errors still lower the reachable AoR, so optimal AoR is likely only a theoretical goal (P01-8-08). In P02 low-confidence cases were also hard for humans, so calibrated trust did not raise accuracy (P02-7-09, P02-7-12); results may differ where error boundaries are complementary (P02-8-06). P03's single error type concerns one kind of mistake (P03-2-15). In P04 Adaptive explanations lowered agreement on low-confidence cases but did not raise team accuracy, because users still had to catch high-confidence mistakes ("unknown unknowns") (P04-7-10); comparable accuracy did not guarantee different errors, since on Amzbook the AI's errors correlated more strongly with humans' (P04-7-11).
- **Depends on / affects:** Shapes T-C2-02, T-C2-03, T-C2-04 (Adaptive) and T-C2-07.
- **Agreement across papers:** Differ. All centre on cases where the AI is wrong or likely to be. P01 and P03 target systematic errors humans could spot; P02 and P04 rely on low AI confidence to flag errors, and both find that overlap between human and AI errors limits the gain (aligned error boundaries in P02; high-confidence mistakes and Amzbook error correlation in P04). In P03 humans without AI did better than AI-assisted groups on the wrong-advice cases (P03-7-02).
- **Evidence:** P01-1-02, P01-8-08, P02-2-10, P02-7-09, P02-7-12, P02-8-06, P03-2-03, P03-2-06, P03-2-15, P03-7-02, P04-2-19, P04-7-10, P04-7-11
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C1-04: Checking whether an intervention benefits some participant groups more than others

- **Decision it addresses:** Whether to audit if the intervention helps some kinds of participants more, widening gaps between them (intervention-generated inequalities), and which individual difference to use.
- **Options seen in the papers:**
  - Audit by Need for Cognition (NFC): a four-item NFC questionnaire (the four highest-loading items from Cacioppo et al., as in prior work) after the first block; median split into low and high NFC; performance and subjective ratings compared between groups, then the CFF vs SXAI effect tested within each group, with chi-square tests on decision types, in P03 (meal carb replacement; MTurk; simulated AI). Stated as an audit, not a hypothesis. Reason: high-NFC people are taken as the already privileged group; NFC chosen over race or gender because the relevant variable is intrinsic cognitive motivation.
- **Applies when:** The intervention asks for extra cognitive effort, so its benefit may depend on how much people like to think. Seen only in P03.
- **Cautions:** In P03 the CFF benefit on wrong-advice cases held mostly for high-NFC participants (overall performance 0.02 vs 0.11, d = .57); low-NFC participants improved on carb source detection but not overall (P03-7-12). The subjective cost also appeared only in the high-NFC group (P03-7-13). High-NFC participants did better at baseline (P03-7-11). The authors call this "a limited internal audit" (P03-8-04). P03 gives no reason for the median split (P03-4-12).
- **Depends on / affects:** Follows from T-C1-01; adds a moderator to T-C3-03; measured in T-C5-01's procedure; analysed with T-C6-02; see T-C7-03.
- **Agreement across papers:** Single paper; P01, P02 and P04 do not audit by participant group. P04 names user expertise as a possible moderator it did not explore, saying this would need lay and expert users or a within-subject design (P04-8-03).
- **Evidence:** P03-1-09, P03-3-13, P03-4-12, P03-5-17, P03-6-12, P03-7-11, P03-7-12, P03-7-13, P03-8-03, P03-8-04, P04-8-03
- **Support:** 1 paper (P03); Reported.

### T-C1-05: Using pilot studies to set hypotheses, conditions and design values

- **Decision it addresses:** Whether to run pilots before the main study, and what to use them for (choosing conditions, forming hypotheses, estimating human accuracy, setting screening).
- **Options seen in the papers:**
  - Pilot comparing candidate conditions: three between-subject conditions (prediction and confidence only; Explain-Top-1; Explain-Top-2), 50 workers each, 50 Beer reviews, logistic regression model, used "to iterate on the hypotheses and the associated explanation conditions for our main study", in P04 S1. Its results led to the Adaptive condition, to expert explanations as an "upper bound on explanation quality" (pilot users were confused when explanations did not make intuitive sense), and to hypotheses H1–H4.
  - Pilots to estimate unassisted human accuracy per data set (another 150 crowd workers; 87% Beer, 85% Amzbook, 67% LSAT), used to choose study items so AI accuracy was comparable (84%; 65%), in P04 S2.
  - Pilot observations used to set screening: a stricter LSAT screening because low-quality workers who might cheat were seen more for this task in pilots, in P04.
  - An earlier, smaller pretest by the same team, mentioned in P01.
- **Applies when:** Conditions, hypotheses or the human-AI accuracy match must be tuned before the main study. Described in detail only in P04.
- **Cautions:** P04's pilot found "no significant changes or improvements in aggregated team accuracy" (test not named) (P04-6-12, P04-7-01). P04 does not report pilot eligibility or payment (P04-4-16) and describes S2 only in a footnote. P01's pretest effect on RSR was not significant in the larger sample (P01-4-03, P01-7-12), so pilot effects can mislead.
- **Depends on / affects:** Feeds T-C1-02, T-C2-04, T-C2-07, T-C3-02 and T-C4-03.
- **Agreement across papers:** Only P01 and P04 mention pilots; only P04 says how they shaped the design.
- **Evidence:** P01-4-03, P01-7-12, P04-1-05, P04-2-06, P04-2-09, P04-2-13, P04-2-15, P04-2-19, P04-3-01, P04-3-02, P04-4-01, P04-4-02, P04-4-06, P04-4-16, P04-6-12, P04-7-01
- **Support:** 2 papers (P04 in detail; P01 a mention); Reported.

## C2 Task scenario and materials

### T-C2-01: Choosing the task and data set

- **Decision it addresses:** Which decision task and which labelled data set to use.
- **Options seen in the papers:**
  - Binary text classification with a ground-truth data set: is a hotel review deceptive or genuine, using the Ott et al. data set of 400 deceptive and 400 genuine reviews (deceptive ones written by crowd workers, which gives the ground truth; classes balanced), in P01 (Prolific; SVM).
  - Binary prediction from tabular profiles with a public data set: does annual income exceed $50K, using the 1994 Census Adult Data Set (UCI; 48,842 instances, 14 attributes); the 8 most important attributes by Gradient Boosting Decision Tree feature importance are the model features and the profile shown, in P02 S1 and S2 (MTurk).
  - Multi-choice task with researcher-defined ground truth: from a meal image, choose the highest-carb ingredient (list of about 10) and a low-carb replacement similar in flavour (about 10); "correct" is computed from a flavour database (FlavorDB); chance about 1% overall and 10% for carb source detection, in P03 (MTurk; simulated AI). Reason: nutrition is approachable for laypeople, while experts are hard and costly to reach.
  - Several data sets and task types under the same conditions: binary sentiment (mostly positive or negative) on Beer and Amzbook reviews, 50 per data set, and 20 LSAT logical-reasoning questions with four options and one correct answer, in P04 S3 (MTurk; RoBERTa). Reasons: sentiment is popular in prior human-AI teaming studies, needs little domain expertise and suits crowdsourcing; two sentiment data sets "to improve the generalization of our results"; LSAT is more challenging but needs only common-sense reasoning.
- **Applies when:** A task with known ground truth and a lay crowd pool. P02 adds aids so lay people approach the AI's performance (T-C2-07). P03's fits a lay-friendly domain with two sub-decisions scored separately (T-C5-09). P04's fits when the study wants to see whether results hold across data sets and task types.
- **Cautions:** P01 and P02 give no reason for their task (P01-2-01, P02-2-01). P01's task is hard: humans do only slightly better than chance (about 54-56%), which makes appropriate reliance hard (P01-8-01, P01-7-01); its measurement concept is limited to classification (P01-8-03). P02's task is contrived, with no responsibility for outcomes, offset by an outcome bonus (P02-8-02). P03 calls its single non-critical task a key limitation (P03-8-01) and does not say how meals or images were chosen (P03-2-05). P04 names domain differences (binary vs multiple options) as possible confounds (P04-8-07) and limits its claims to crowdsourcing tasks, not high-stakes expert domains (P04-8-02); LSAT items take about a minute vs about 17 seconds per review, so fewer were used (P04-2-15).
- **Depends on / affects:** Affects T-C2-02, T-C2-03, T-C2-07, T-C4-01, T-C5-09; see T-C7-01 and T-C7-03.
- **Agreement across papers:** Agree on a task with known ground truth and lay crowd workers. Differ in task form (binary in P01, P02 and P04 sentiment; multi-option in P03 and P04 LSAT), data type (text, tabular, images), number of tasks (only P04 uses more than one), source of ground truth, and domain-knowledge aids (P02 only).
- **Evidence:** P01-2-01, P01-2-02, P01-2-10, P01-7-01, P01-8-01, P01-8-03, P02-2-01, P02-2-02, P02-2-03, P02-2-04, P02-8-02, P03-2-01, P03-2-02, P03-2-05, P03-2-10, P03-2-18, P03-2-19, P03-8-01, P04-2-01, P04-2-02, P04-2-15, P04-8-02, P04-8-07
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C2-02: Selecting the task instances shown to participants

- **Decision it addresses:** Which and how many instances each participant sees, and how they are balanced and ordered.
- **Options seen in the papers:**
  - Stratified sampling by confusion-matrix class: from a 32-review test set, four reviews from each of TP, FP, TN, FN, two positive and two negative in sentiment, 16 per participant, in P01 (hotel reviews; SVM). Reason: "to isolate the effects of discriminating AI advice" with a high-performing AI that still errs.
  - Stratified sampling by AI confidence level: 50%–100% split into five 10% bins, 8 trials sampled per bin per participant (40 trials) from held-out data, in P02 S1 and S2 (income prediction; 84%). Reason: more cases where the AI is less certain, and comparison across levels.
  - Designed instances with a fixed number of wrong-advice cases: each meal has one ingredient much higher in carbs; 26 questions in two blocks of 13, the first of each a practice question dropped from analysis; six wrong-advice questions, three per block, in P03 (meal carb replacement; simulated AI).
  - Selecting test-set instances to hit a target AI accuracy with balanced error types: 50 "unambiguous" examples per sentiment data set chosen so the AI's accuracy was 84% with equal false positive and false negative rates; 20 LSAT questions from a prep book, checked not easily searchable online and not in the training data; one fixed order for all conditions within a data set, in P04 S3. Reasons: unambiguous items keep the task objective ("If the ground-truth answer was unclear, one cannot compute or compare the accuracy of decisions"); 84% matches pilot human accuracy.
- **Applies when:** P01's fits when reliance must be computed on both correct and incorrect advice (T-C5-05). P02's fits when calibration across confidence levels is tested (T-C3-01, T-C6-06). P03's fits when the AI is simulated and wrong-advice instances can be fixed, with conditions changing between blocks. P04's fits when a real model is used and the target is an AI accuracy comparable to humans on one fixed item set for everyone (T-C2-07).
- **Cautions:** Sampling sets experienced accuracy below the model's overall accuracy in P01 (50%) and P02 (75%) (T-C2-03; P02-2-11); P03 sets 75% directly (assuming practice questions had correct advice, not stated; P03-2-09); P04 reports accuracy only on the selected items (P04-9-09). P01 does not say whether all saw the same 16 reviews (P01-2-04) or report trial order (P01-5-06). P02 samples per participant and randomises order (P02-2-10, P02-5-06); its low-confidence trials were also hard for humans (P02-7-09). P03's order wording is ambiguous (P03-5-04), its image source unreported (P03-2-05), and its key comparisons rest on six wrong-advice questions per person. P04 uses the same fixed order for all participants (P04-5-04, P04-9-07).
- **Depends on / affects:** Follows from T-C1-03; determines T-C2-03; enables T-C5-05 and T-C6-06; P03's blocks tie to T-C3-01; P04's target ties to T-C2-07.
- **Agreement across papers:** Differ. P01, P02 and P03 over-represent or fix cases where advice is wrong or less reliable (by confusion-matrix class, confidence bin or design); P04 fixes the overall AI accuracy (16% wrong on sentiment) with balanced error types. Trials per participant differ (16, 40, 24 analysed plus 2 practice, 50 or 20), as does order (not reported, random, ambiguous, fixed).
- **Evidence:** P01-2-03, P01-2-04, P01-3-07, P01-5-06, P02-2-06, P02-2-10, P02-2-11, P02-5-06, P02-7-09, P03-2-03, P03-2-04, P03-2-05, P03-2-08, P03-2-09, P03-5-04, P04-2-09, P04-2-15, P04-5-04, P04-9-07, P04-9-08, P04-9-09
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 75% consistency Inferred).

### T-C2-03: Setting the AI model and its accuracy in the study

- **Decision it addresses:** Which AI model to use, how accurate it is, and how accurate it is on the instances participants actually see.
- **Options seen in the papers:**
  - Real model, high overall accuracy, down-sampled to a fixed experienced accuracy: SVM with 86% accuracy ("similar to the performance in related literature"), but "The down-sampled AI performance is 50 % for both conditions" (8 of 16 reviews TP/TN, 8 FP/FN), in P01 (hotel reviews).
  - Real model, high overall accuracy, experienced accuracy lowered by confidence-stratified sampling: full model 84% and partial model (without marital status) 83% on a reserved test set; 75% on the trials in S1 and S2, in P02 (income prediction). P02 checked that predicted probabilities matched outcome probabilities (T-C2-06).
  - Simulated AI with accuracy set by design: 75% at recognising the highest-carb ingredient; suggestions from a lookup table of each ingredient's ten most flavour-similar replacements, with flavour similarity "F_AB = |A∩B| / |A∪B|" for flavour-molecule sets A and B, ranked by the harmonic mean of flavour similarity and percent carb reduction, top four shown, in P03 (meal carb replacement). Reasons: control over type and prevalence of errors; molecules not shared also matter; optimise flavour and carbs together.
  - Real model with calibrated confidence, with accuracy on the shown items set by item selection: per sentiment data set a fine-tuned RoBERTa classifier (AllenNLP), labels binarised, 80/20 train/test split, minority class oversampled, validation set for hyper-parameters, confidence calibrated by isotonic regression because RoBERTa scores were poorly calibrated; 84% on the study items; for LSAT, RoBERTa fine-tuned on ReClor, 65% on the 20 questions, in P04 S3. The pilot used logistic regression.
- **Applies when:** P01's setup fits when equal numbers of correct and incorrect advice are needed. P02's fits sampling by confidence with the AI somewhat better than participants (T-C2-07). P03's fits when exact control over errors matters more than a real model's behaviour. P04's fits when a real model is wanted but its accuracy on the shown items must match human accuracy.
- **Cautions:** P01 does not say on which data the 86% was computed (P01-2-05); with 50% experienced AI accuracy and near-chance humans the team did not beat the human (P01-7-07). P02 does not name the advice model's type (P02-2-03) and reports a 70/30 split but accuracies "on a reserved 20% test set" (P02-2-06, P02-9-09). P03 gives no reason for 75% (P03-2-07), and a simulated AI's confidence is not tied to real probabilities (T-C2-06). P04 does not report held-out test accuracy or the pilot model's accuracy (P04-9-09). Keep overall and experienced accuracy apart when reporting.
- **Depends on / affects:** Follows from T-C2-02; relates to T-C1-03, T-C2-06, T-C2-07, T-C5-02 and T-C5-06.
- **Agreement across papers:** P01 and P02 report an overall accuracy and a lower experienced accuracy (86% to 50%; 84% to 75%). P04 also uses a real model with experienced accuracy set by item selection but reports only the experienced figure. P03 uses no trained model. P02 and P04 both attend to calibration (P04 corrects it with isotonic regression). Humans were below the AI in P02 (65% vs 75%) and P03 (0.17 overall without AI), and close to it in P04 (T-C2-07).
- **Evidence:** P01-2-05, P01-2-06, P01-3-07, P01-7-07, P02-2-03, P02-2-06, P02-2-07, P02-2-08, P02-2-11, P02-2-12, P02-7-08, P02-9-09, P03-2-06, P03-2-07, P03-2-10, P03-2-11, P03-2-12, P03-7-01, P03-8-05, P03-9-09, P04-2-06, P04-2-07, P04-2-08, P04-2-11, P04-2-14, P04-9-09
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C2-04: Choosing the explanation technique, strategy and source

- **Decision it addresses:** Which kind of AI explanation to show, how much it explains, who writes it, and whether explanations are the manipulation or part of all AI conditions.
- **Options seen in the papers:**
  - Local feature importance for text: LIME, words highlighted by influence and direction, values split into three effect sizes following Lai et al., in P01 (hotel reviews; SVM). Chosen as the most common technique for text and "the most modern form of explanation".
  - Local feature contribution for tabular data: Shapley-based bar chart per attribute (orange: more likely above 50K; blue: below; light blue bar: base chance), in P02 S2 (income prediction; 9 new participants).
  - Feature-based explanation held constant across all AI conditions: carb reduction and flavour similarity bars for each of the top four suggestions, meant to be comparable to techniques such as SHAP, in P03 (simulated AI). The manipulation is how and when the explanation is reached (T-C3-04).
  - Inline saliency highlights in the text from LIME on RoBERTa, in P04 S3 (sentiment). Reasons: inline so users need not go back and forth between input and explanation; RoBERTa with LIME was ranked highest by human judges in an explainer comparison (details in an appendix not in the copy). The pilot used the linear model's feature weights.
  - Natural-language arguments for candidate answers, written by experts, for LSAT: book explanations condensed to at most two sentences, and matching arguments crafted for the other options; experts did not set predictions or confidence, in P04. Reasons: highlights cannot show logical constructs; no automated method gave reasonable explanations.
  - Varying how much is explained: Explain-Top-1 (predicted class only), Explain-Top-2 (top two classes, colour-coded), Adaptive (Top-2 below a confidence threshold, Top-1 above; threshold the median confidence, 89.2% Beer and 88.9% Amzbook, giving 25 items each), in P04. Top-1/Top-2 follow prior designs; Top-2 follows Wang et al.'s "multiple outcomes".
  - Varying explanation source: AI-generated vs expert explanations (one author chose one short convincing phrase per class) as an "upper bound on explanation quality", in P04; explanations always shown with recommendation and confidence.
- **Applies when:** P01 and P02 S2 fit testing whether local explanations change reliance or calibration. P03's fits testing how people engage with a typical explanation of fixed content. P04's fit testing whether explanations add value over confidence, and whether the strategy or quality of explanation matters.
- **Cautions:** One explanation type limits generalisability (P01-8-02); P01 names counterfactual and global explanations as future work (P01-8-11). In P02 S2 explanations did not change switching or accuracy ("a reverse trend"), possibly because confidence is hard to infer from contributions, people judge whether top features make sense, overload, design or algorithm (P02-7-10, P02-7-11, P02-8-08), on 9 non-concurrent participants (T-C3-01). In P03 immediately shown explanations went with worse performance than no AI on wrong advice (0.03 vs 0.18) (P03-7-02), and proxy-task evaluations likely give more optimistic results (P03-7-14). In P04 no explanation condition beat confidence alone (P04-7-04 to P04-7-07); explaining the top prediction helped when the AI was right and hurt when it was wrong (Beer, LSAT), netting little (P04-7-08), except on Amzbook (P04-7-09); in the pilot explanations raised reliance on incorrect advice, less so with Top-2 (P04-7-01); expert explanations were preferred but did not raise accuracy (P04-7-13). P04's median threshold was not optimised (P04-8-06), its LSAT threshold is not reported (P04-2-12), and it tried only two presentation formats (P04-8-04).
- **Depends on / affects:** Part of the manipulation in T-C3-02 (P01, P02, P04); held constant in T-C3-03 (P03); shown through T-C2-05; an alternative or addition to T-C2-06; timing in T-C3-04; Adaptive draws on T-C1-03; P04's conditions came from T-C1-05.
- **Agreement across papers:** Agree on local explanations. Outcomes differ: explanations raised RAIR in P01 (P01-7-02); no change in P02 S2; in P03 and P04 explanations shown with the advice went with more following of wrong advice. Comparison groups differ (plain prediction in P01 and P02; no AI and other procedures in P03; confidence in P04), so this is not a direct conflict.
- **Evidence:** P01-2-07, P01-7-02, P01-8-02, P01-8-11, P02-2-15, P02-7-10, P02-7-11, P02-8-08, P03-2-13, P03-3-03, P03-7-02, P03-7-14, P04-2-03, P04-2-04, P04-2-05, P04-2-06, P04-2-10, P04-2-12, P04-2-13, P04-2-16, P04-2-19, P04-3-07, P04-7-01, P04-7-04, P04-7-05, P04-7-06, P04-7-07, P04-7-08, P04-7-09, P04-7-13, P04-8-04, P04-8-06
- **Support:** 4 papers (P01, P02 S2, P03, P04); Reported.

### T-C2-05: Designing the interface and how advice is presented

- **Decision it addresses:** How the task, the AI's advice and any explanation appear on screen, and how the final decision is entered.
- **Options seen in the papers:**
  - Two-step interface adapted from Lai et al.: Step 1 the plain review ("Please determine if the review below is genuine or fake."); Step 2 "Now again but with the help of an AI.", the prediction ("The AI predicts that the below review is fake.") and, with explanations, a Fake-to-Genuine colour scale with highlighted words, in P01. The control shows only the plain statement.
  - Profile table with a "Chance" column (chance out of 10 of income above $50K per value; ranges on mouse hover), in P02 S1 and S2 (T-C2-07); advice with a frequency-form confidence statement (S1, T-C2-06) or a bar-chart explanation (S2, T-C2-04).
  - Final decision as a choice between own and model prediction, taken automatically when they agree, in P02 S1; a 10-second countdown before submit is enabled, "Encouraging participants to pay more attention in each decision"; study run on the authors' own website.
  - Image with two pull-down menus; AI lists recognised ingredients and the top four replacements with bars; condition-specific "See AI's suggestion" button, a 30-second "AI is processing the image" message, and a confidence line, in P03 (meal carb replacement).
  - Task and AI in separate areas with the AI pointing at an answer: review on the left, answer buttons on the right; the AI ("Marvin") hovers above the recommended button with its confidence under it; highlights coloured to match the buttons; progress and running accuracy shown, in P04 S3 (sentiment). For LSAT, all AI information on a separate right pane "To discourage participants from blindly following the AI"; confidence rescaled so the top two classes sum to 100%.
- **Applies when:** P01's and P02's fit a design with an initial decision (T-C5-04); P02's choice format fits counting switches (T-C5-05). P03's fits varying the advice-interaction procedure with fixed content (T-C3-04). P04's fits when advice is shown at once and the layout is used to nudge people to attempt the task first without forcing an initial decision.
- **Cautions:** P01 gives no reason for its interface (P01-2-08) and shows no confidence. P02 gives no reason for the choice format or automatic agreement (P02-5-03, P02-5-04), which puts no-choice trials into agreement percentage (P02-5-09). P03 gives no reason for its menus or ingredient list (P03-2-02, P03-2-14). Forced delays serve different purposes: P02's countdown is an attention aid in all conditions, P03's wait is a manipulation; P03 reports no time or click data (P03-5-20). P04 gives no reasons for its sentiment layout (P04-2-17), and its running accuracy display is a form of feedback (T-C5-03).
- **Depends on / affects:** Implements T-C5-04, T-C3-02 and T-C3-04; shows T-C2-04 and T-C2-06; the chance column belongs to T-C2-07; the countdown relates to T-C4-03.
- **Agreement across papers:** P01 and P02 show an unaided step before AI information; P03 shows advice with the task in most conditions and P04 in all; P04 instead uses pane placement for LSAT. They differ in what AI information appears and in how the final decision is taken (free revision; choice between own and AI; menu selection; answer buttons).
- **Evidence:** P01-2-08, P01-2-09, P02-2-04, P02-2-05, P02-2-13, P02-2-15, P02-2-16, P02-5-03, P02-5-04, P02-5-05, P02-5-09, P03-2-02, P03-2-14, P03-2-16, P03-2-17, P03-3-05, P03-3-07, P03-5-20, P04-2-17, P04-2-18, P04-3-11, P04-5-05
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C2-06: Showing the AI's confidence for each prediction

- **Decision it addresses:** Whether to show the AI's confidence with its advice, how to define it, in what format, on which cases, and whether it is a treatment or part of the baseline.
- **Options seen in the papers:**
  - Not shown: label only, in P01, P02's without-confidence conditions and P03's conditions other than uncertainty.
  - Shown as a frequency on every trial, as the treatment: the model's predicted probability for the most likely outcome (50% to 100%), stated as "The model's prediction is correct N times out of 10 on individuals similar to this one", N the probability times 10, rounded, in P02 S1 (income prediction; 84%). Frequency form because "prior work shows that people understand frequencies better than probabilities".
  - Shown as a percentage only when the AI is uncertain: "The AI is X % confident in its suggestion.", in P03's uncertainty condition (simulated AI). Reason: another common interface approach.
  - Shown on every trial as part of the baseline AI condition and all explanation conditions: calibrated confidence (isotonic regression) under the recommended answer; for LSAT rescaled so the top two classes sum to 100%, in P04 S3. Reason: most models' confidence correlates with their likelihood to err and showing uncertainty can help decisions, so confidence-only is a "stronger and broadly acknowledged baseline" (T-C3-02).
  - Calibration check or correction before use: P02 checked calibration; P04 corrected poor calibration with isotonic regression on a validation set.
- **Applies when:** P02's version fits when the question is whether people can tell case by case when to trust the AI, with well-calibrated probabilities. P03's fits when confidence is one variant of a typical explainable AI interface. P04's fits when confidence is the baseline that other aids must beat.
- **Cautions:** Confidence needs calibrated probabilities; some models (e.g. SVM) are not, possibly fixed by Platt Scaling or Isotonic Regression (P02-8-03); P04 found RoBERTa poorly calibrated (P04-2-11). Numbers may not be read meaningfully by all, and confidence alone may not build a good mental model (P02-8-05). In P02 S1 confidence calibrated switching and agreement (P02-7-04, P02-7-07) but not accuracy (P02-7-09), unevenly across levels (P02-7-04). P03 does not report its "uncertain" criterion or how X was set (P03-2-17); its uncertainty condition did not differ from explanation alone (P03-7-06). In P04, of 90 participants who mentioned confidence, 27% reported an explicit threshold, mostly 80 to 100 (P04-7-16).
- **Depends on / affects:** A manipulation in T-C3-02 (P02, P03) or its baseline (P04); needs T-C2-03's calibration step; analysed in T-C6-06; compared or combined with T-C2-04.
- **Agreement across papers:** Differ. P02 treats confidence as the treatment against a no-information baseline and finds calibrated behaviour; P03 shows it only on uncertain cases and finds no difference from explanation alone; P04 treats it as the baseline, and confidence-only teams reached complementary accuracy (P04-7-02); P01 shows none. Format, timing and role differ, so outcomes cannot be compared directly.
- **Evidence:** P02-2-05, P02-2-08, P02-2-09, P02-2-13, P02-7-04, P02-7-07, P02-7-09, P02-8-03, P02-8-05, P03-2-17, P03-3-04, P03-7-06, P04-2-11, P04-2-17, P04-2-18, P04-3-03, P04-7-02, P04-7-16
- **Support:** 3 papers (P02, P03, P04); Reported.

### T-C2-07: Setting human knowledge and performance relative to the AI

- **Decision it addresses:** How well participants should be able to do the task compared with the AI, and whether to give lay participants domain knowledge or knowledge the AI lacks.
- **Options seen in the papers:**
  - No knowledge aid, with humans near chance: human accuracy about 54-56%, experienced AI accuracy 50%, in P01 (hotel reviews).
  - Design for comparable performance with knowledge aids: P02 designed the task so lay participants could perform comparably to the AI, because setups where humans are much worse (e.g. 87% vs 51% in Lai and Tan) by default reward reliance; humans 65% vs AI 75%, in P02 S1 (income prediction). A "Chance" column per attribute value, from training-data percentages, boosts domain knowledge (described as analogous to experts' statistics), with training feedback (T-C5-03).
  - Making participants aware of knowledge the AI lacks: a partial model without marital status, participants told so, the attribute marked "extra information for you", in P02 S1 (RQ2).
  - Match AI accuracy to average human accuracy by choosing study items: pilot unassisted accuracy 87% Beer, 85% Amzbook, 67% LSAT; AI 84% and 65% on the items, in P04 (sentiment and LSAT; MTurk). Reasons: complementary performance is harder to observe when one partner is much more accurate ("If explanations cannot provide value in such settings, it will be even more difficult to show complementary performance when teammates have disparate skills."); it simulates settings with a strong incentive to deploy teams, where blindly following the AI is unlikely to give the best result.
  - Checking error overlap per example: unassisted accuracy per example, binned, plotted against whether the AI was correct, in P04.
  - No knowledge aid, a lay-friendly domain, humans well below the AI overall (0.17 vs 75%) but better than AI-assisted groups on the AI's designed errors (overall 0.18 vs 0.03 and 0.09; carb source 0.49 vs 0.08 and 0.27), in P03 (simulated AI).
- **Applies when:** A comparable-performance design fits when the question is calibration or complementarity rather than whether people follow a much better AI; as a deliberate goal it is seen in P02 (by knowledge aids) and P04 (by item selection). P03's profile fits when the AI should be clearly better on average but wrong in ways humans can catch.
- **Cautions:** In P02 the chance numbers came from the model's training data, so human and AI errors were aligned and accuracy did not improve (P02-7-12); P02 asks future studies to characterise or control error-boundary alignment, not only overall performance (P02-8-07). The partial model had no effect, perhaps because accuracies were similar (83% vs 84%) (P02-7-03). P04 likewise found comparable accuracy does not guarantee complementary partners: on Amzbook AI errors correlated more with humans' (P04-7-11); P04 considers only comparable accuracy (P04-8-08); its unassisted Human condition scored 0.82 on Beer, below the 87% pilot figure used to set the match (P04-6-04, P04-7-02). Near-chance humans made appropriate reliance hard in P01 (P01-8-01). In P03 teams still did worse than the AI alone (P03-7-03), and the profile is not stated as a goal.
- **Depends on / affects:** Linked to T-C2-01, T-C2-02, T-C2-03, T-C5-03 and T-C7-01; set from pilots in T-C1-05; the partial model is a factor in T-C3-02.
- **Agreement across papers:** P02 and P04 agree on comparable human and AI performance as a design goal and both warn that overall accuracy is not enough (error-boundary alignment; error correlation). They differ in method and outcome: P04's teams reached complementary performance, P02's did not. P01's near-chance humans are the setup P02 avoids (P01-8-01, P02-1-09); P03's humans are far below the AI overall but their errors are not aligned with the AI's designed errors.
- **Evidence:** P01-2-06, P01-7-01, P01-8-01, P02-1-04, P02-1-09, P02-2-05, P02-2-07, P02-2-14, P02-7-03, P02-7-08, P02-7-12, P02-8-07, P03-2-01, P03-7-01, P03-7-02, P03-7-03, P04-1-12, P04-2-09, P04-2-15, P04-5-10, P04-6-04, P04-7-02, P04-7-11, P04-8-08
- **Support:** 2 papers as a design choice (P02, P04), with P01 and P03 as contrast; Reported.

## C3 Experimental conditions

### T-C3-01: Choosing between- or within-subject design and assigning participants

- **Decision it addresses:** Whether each participant sees one condition or several, how they are assigned, and how a later condition is compared with earlier ones.
- **Options seen in the papers:**
  - Between-subject online experiment, two conditions, random assignment ("To control for internal validity"), with two decisions per trial, in P01 (hotel reviews; Prolific).
  - Between-subject factorial with a within-participant factor from instance sampling: 2x2x2 (confidence shown or not; prediction shown or not; full or partial model), "we randomly assigned 9 participants to each condition"; AI confidence level (five bins) varies within participant, in P02 S1 (income prediction; MTurk).
  - Adding a condition later and comparing it with earlier groups: S2's explanation condition combined with two S1 conditions as a 3-level factor, recruited separately, with no random assignment across levels (Inferred), in P02 S2.
  - Mixed design with condition as both factors: each participant saw two of nine conditions, one per block, randomly assigned; unbalanced data, in P03 (meal carb replacement; MTurk).
  - Between-subject with many conditions per data set and each data set recruited separately: random assignment to one of 6 conditions (Beer, Amzbook) or 5 (LSAT), about 100 per condition, including an unassisted Human condition, in P04 S3 (MTurk); "between-subjects" is named only for the pilot (3 conditions of 50), so it is Inferred for S3.
- **Applies when:** Between-subject assignment fits when a manipulation could carry over; P01 and P04 give no reason for it. P02's factorial fits exploring several display factors, its within factor when the sampling variable is of interest. P03's fits many conditions with short sessions (about 15 minutes) and needs an analysis for repeated, unbalanced measures (T-C6-01, T-C6-02). P04's fits comparing several conditions plus an unassisted group with large groups per condition.
- **Cautions:** None reports the randomisation method (P01-3-06, P02-3-06, P03-3-10, P04-9-06). In P01 assignment followed the attention question (P01-5-01). P02 S2's groups were not concurrent or randomised (P02-3-11). P03 does not say whether condition order was counterbalanced (P03-3-11), gives no reason for the design (P03-3-09), and dropped 12 participants who drew only unreported conditions (P03-3-12). P04 does not say whether the Human condition was recruited with the other conditions (P04-4-12), and notes a within-subject design would be needed to study the role of expertise (P04-8-03).
- **Depends on / affects:** Interacts with T-C5-04 and T-C2-02; affects T-C6-01, T-C6-02 and T-C6-06.
- **Agreement across papers:** Differ. P01, P02 and P04 assign the main manipulation between subjects (P02 adding a within-participant confidence factor and, in S2, reusing S1 groups); P03 varies the condition both between and within participants.
- **Evidence:** P01-3-01, P01-3-05, P01-3-06, P01-5-01, P02-3-01, P02-3-05, P02-3-06, P02-3-09, P02-3-10, P02-3-11, P03-3-09, P03-3-10, P03-3-11, P03-3-12, P03-4-09, P04-3-02, P04-3-08, P04-3-09, P04-4-12, P04-8-03, P04-9-06
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P02 S2 lack of random assignment and P04 S3 between-subjects Inferred; P03 order counterbalancing unknown).

### T-C3-02: Defining the manipulation and the baseline conditions

- **Decision it addresses:** What the treatment is, what it is compared with (AI baseline, human-alone baseline, AI-alone reference), and whether a no-AI condition is needed.
- **Options seen in the papers:**
  - AI advice without explanation as the baseline, advice plus feature-importance explanation as the treatment, in P01 (hotel reviews; SVM, LIME).
  - AI prediction with no further information ("no info") as the baseline and confidence as the treatment, with further factors prediction shown vs blind delegation (T-C3-04) and full vs partial model (T-C2-07), in P02 S1; no info vs confidence vs explanation in one factor, in P02 S2 (income prediction).
  - No separate no-AI condition; human-alone performance taken from the initial decision before advice, in P01 and P02 (Inferred in both).
  - A separate no-AI condition plus two groups of AI conditions: simple explainable AI (explanation; uncertainty) as comparison and cognitive forcing functions (on demand; update; wait) as treatment, analysed by group then within group, with the no-AI group compared on the same wrong-advice questions, in P03 (meal carb replacement; simulated AI). Nine conditions were run, three exploratory ones not reported.
  - Two baselines and an AI-alone reference: a separate unassisted Human condition and Team (Conf), showing recommendation and confidence without explanation; recommendation without confidence was not run; AI accuracy on the study items is the AI-alone reference, drawn with the "Complementary zone", in P04 S3 (sentiment and LSAT). Reason: Team (Conf) "serves as a stronger and broadly acknowledged baseline than the alternative, i.e., displaying AI's recommendation without confidence".
  - Treatments crossing explanation strategy with source, named Team (Strategy, Source): sentiment Team (Explain-Top-1, AI), (Explain-Top-2, AI), (Adaptive, AI), (Adaptive, Expert); LSAT Top-1, Top-2 and Adaptive, all Expert; added from pilot results, in P04.
- **Applies when:** P01 and P02 fit testing information added on top of AI advice when the design already records an unaided decision (T-C5-04). P03's fits when the treatment is a way of interacting with the advice and the study must show whether AI help is worse than none on wrong-advice cases. P04's fits when the study asks whether an addition beats the strongest simple alternative and whether the team beats both human and AI.
- **Cautions:** A human-alone baseline from an initial decision is measured inside the AI-assisted session and depends on the sequential setup (T-C7-02). P02 ran S2 only with the full model and prediction shown (P02-3-09); its model-completeness factor had no effect (P02-7-03). P03 found no differences within either group (P03-7-06), gives no reason for the grouping (P03-3-08) and does not describe the unreported conditions (P03-8-06). P04's results say whether explanations add value over confidence, not over a plain prediction (P04-3-04); strategy and source are not fully crossed; whether the Human condition was recruited with the others is not stated (P04-4-12).
- **Depends on / affects:** Uses T-C2-04, T-C2-05, T-C2-06 and T-C3-04; requires T-C5-04 for the human-alone baseline in P01 and P02; feeds T-C5-06, T-C6-02 and T-C6-06; P04's conditions came from T-C1-05.
- **Agreement across papers:** Differ on the human baseline: P01 and P02 take it from an initial decision; P03 and P04 run a separate no-AI condition. Differ on the AI baseline: plain prediction in P01 and P02, explanation conditions in P03, prediction with confidence in P04. P02 and P04 make opposite choices about confidence: P02 tests it as a treatment over a no-information baseline, P04 uses it as the baseline because a prediction without confidence is weaker. Only P04 names an explicit AI-alone reference.
- **Evidence:** P01-3-02, P01-3-03, P01-3-04, P01-2-09, P02-3-02, P02-3-03, P02-3-04, P02-3-09, P02-3-10, P02-5-10, P02-7-03, P03-3-01, P03-3-02, P03-3-03, P03-3-04, P03-3-08, P03-6-01, P03-6-02, P03-7-06, P03-8-06, P04-3-03, P04-3-04, P04-3-05, P04-3-06, P04-3-07, P04-4-12
- **Support:** 4 papers (P01, P02, P03, P04); Reported (baselines and treatments) and Inferred (no no-AI condition in P01 and P02).

### T-C3-03: Controlling factors across conditions and using covariates

- **Decision it addresses:** Which factors to hold equal across conditions and whether to adjust for covariates or moderators.
- **Options seen in the papers:**
  - Hold material factors equal: same sampling and 50% experienced AI accuracy in both conditions, in P01; same confidence-stratified sampling and 75% in all conditions, in P02; the same 26 questions with three wrong-advice questions per block and identical suggestions and explanations in every AI condition, in P03.
  - Hold AI accuracy (84%), equal false positive and false negative rates, the item set and the item order the same in all conditions of a data set, and the explanation source fixed to expert for LSAT, in P04 S3.
  - Give feedback in all conditions so participants who do not see predictions still experience the AI's performance, in P02 S1.
  - Trial order: randomised in P02 S1; "randomized for each participant" in ambiguous wording in P03 (P03-5-04); the same fixed order for all conditions in P04.
  - Tailor instructions to the assigned condition, in P02 S1 and P04 S3 (meaning and position of prediction, confidence and explanations).
  - No covariates in the analysis: P01 (Inferred from the SEM), P02 (Inferred from ANOVAs with only design factors and confidence level), P03 (Inferred from mixed models), P04 (Inferred, unsure: none named).
  - An individual difference used as a moderator by splitting the sample: NFC median split, in P03 (T-C1-04).
- **Applies when:** Conditions should differ only in the manipulation.
- **Cautions:** P01 does not report trial order (P01-5-06). P02 does not say how instructions differed or why (P02-3-07); P04 gives no reasons either (P04-5-03). P02 S2's comparison groups were not concurrent (T-C3-01). P03 does not report counterbalancing of condition order (P03-3-11). P04's single fixed order holds order equal across conditions but gives no reason (P04-5-04).
- **Depends on / affects:** Relies on T-C2-02 and T-C2-03; affects T-C6-02 and T-C6-03; moderator in T-C1-04.
- **Agreement across papers:** Agree on holding materials and AI accuracy equal across conditions and on using no covariates. Differ on trial order (not reported in P01, random in P02, ambiguous in P03, fixed in P04); only P03 uses a moderator split.
- **Evidence:** P01-3-07, P01-3-08, P01-5-06, P02-2-11, P02-2-12, P02-3-07, P02-3-08, P02-5-06, P02-6-01, P02-6-07, P03-2-08, P03-3-05, P03-3-07, P03-3-11, P03-3-13, P03-5-04, P03-6-03, P04-3-10, P04-3-12, P04-5-03, P04-5-04
- **Support:** 4 papers (P01, P02, P03, P04); Reported (controlled materials, order, feedback) and Inferred (no covariates).

### T-C3-04: Choosing when and whether participants see the AI's advice (advice-interaction procedure)

- **Decision it addresses:** Whether participants see the AI's recommendation before the final decision, and if so when and how: at once, after their own decision, on request, after a delay, or not at all (blind delegation).
- **Options seen in the papers:**
  - After the participant's own decision: in P01 (all trials) and P02 S1 (with-prediction conditions) and S2 (T-C5-04).
  - Blind delegation: prediction hidden, the participant chooses whether to delegate, with feedback after every trial, in P02 S1 (income prediction). Reason: delegation without seeing the prediction happens in real cases and is "a stricter test of trust and trust calibration", following Bansal et al.
  - Immediately with the task: in P03's SXAI conditions (meal carb replacement; simulated AI) and in all AI conditions of P04 S3 (sentiment and LSAT), where advice appears before the human attempts the task; for LSAT the AI sits on a separate pane to encourage solving first.
  - On demand: advice hidden until "See AI's suggestion" is clicked, in P03; expected as light cognitive forcing; unsolicited contradicting advice may trigger reactance.
  - Update: initial decision without AI, then advice and a chance to change, as a cognitive forcing condition, in P03; related work on anchoring.
  - Wait: "AI is processing the image" for 30 seconds before the advice, in P03; meant to let the user form a hypothesis; a slow algorithm improved accuracy in prior work.
- **Applies when:** P02's blind delegation fits when people must decide to delegate before seeing the AI's output. P03's procedures fit testing whether forcing more thought around the advice reduces overreliance. P04's fixed immediate display fits when the advice timing is not under study, though P04 itself lists it as a limitation. Blind delegation is seen only in P02; on demand and wait only in P03.
- **Cautions:** P02's switch percentage uses different denominators in the two versions (P02-5-08); showing the prediction did not change switching (P02-7-02), and calibration held either way (P02-7-06, P02-7-07); blind delegation does not work with explanations that reveal the prediction (P02-3-09). In P03 CFF beat SXAI on wrong-advice questions (overall 0.09 vs 0.03, d = .37; carb source 0.27 vs 0.08, d = .66) but not over all questions (0.33 vs 0.35, d = .03), was rated more complex, and still did worse than no AI on wrong advice (P03-7-01, P03-7-02, P03-7-03, P03-7-07); the three CFF procedures did not differ (P03-7-06); no click or timing data were reported (P03-5-20); the benefit was concentrated in high-NFC participants (T-C1-04). P04 says showing the prediction first made independent reasoning "almost impossible" and risks anchoring (P04-8-05); participants described using the AI more as a prior guide (47%) than a post check (25%), with more prior-guide use in sentiment than LSAT, attributed to the LSAT pane placement (P04-7-14).
- **Depends on / affects:** A factor in T-C3-01 and T-C3-02; measured with T-C5-05; blind delegation relies on feedback in T-C5-03; update is T-C5-04 used as a treatment; costs in T-C5-10; strategies in T-C5-11; see T-C7-02.
- **Agreement across papers:** Differ. P01 always shows advice after an initial decision and P04 always before the human's attempt; P02 varies whether the prediction is seen; P03 varies when and how. P02 and P03 treat hiding or delaying advice as a stricter or more demanding use of the AI; P03 (immediate display did worst on wrong advice) and P04 (anchoring named as a limit) both point to risks of showing advice at once.
- **Evidence:** P02-1-03, P02-3-03, P02-3-08, P02-3-09, P02-5-08, P02-7-02, P02-7-06, P02-7-07, P03-1-08, P03-3-03, P03-3-05, P03-3-06, P03-3-07, P03-5-20, P03-7-01, P03-7-02, P03-7-03, P03-7-06, P03-7-07, P04-3-11, P04-7-14, P04-8-05
- **Support:** 4 papers (P01 and P04 as fixed procedures; P02 S1 and P03 as manipulations); Reported.

## C4 Participants

### T-C4-01: Recruiting participants and describing the sample

- **Decision it addresses:** Where to recruit, which eligibility criteria to set, and what to report about the sample.
- **Options seen in the papers:**
  - Crowd platform without reported eligibility criteria: Prolific, in P01 (hotel reviews); Amazon Mechanical Turk with participants brought to the authors' website and asked first for consent, in P02 S1 (S2's platform Inferred MTurk from "the same setup").
  - Crowd platform with minimal criteria: MTurk, adults residing in the US, one participation per person, three batches, in P03 (meal carb replacement).
  - Crowd platform with stricter quality criteria: MTurk workers in the US, prior approval rating at least 97%, at least 1,000 approved tasks, same filters for LSAT, in P04 S3 (sentiment and LSAT); pilot eligibility not reported; language not stated.
  - Demographics: collected at the end and reported (age μ = 27.5, σ = 8.5; 46% male; education), in P01; gender counts and age bins, in P02; optional survey at the start, completed by 191 of 199 (M_age = 37.09; 65.44% male; education), in P03.
- **Applies when:** The task is one lay people can do. P01 justifies crowd workers because deception detection is often done in online communities; P02 treats lay people as a proxy for experts ("human grounded evaluation") and boosts their knowledge (T-C2-07); P03 picks a lay-friendly domain because experts are costly; P04 picks tasks amenable to crowdsourcing (T-C2-01).
- **Cautions:** Crowd workers may limit generalisability: P01 suggests professional services (P01-8-06), P02 says experts would be desirable but are expensive (P02-8-01), and P04 says results may not carry to high-stakes domains with expert users (P04-8-02). P01 and P02 report no eligibility criteria (P01-4-02, P02-9-02); P03 reports only US residence and single participation (P03-9-02); P04 reports country and approval criteria but not language, and none for its pilots (P04-9-02, P04-4-16).
- **Depends on / affects:** Linked to T-C2-01 and T-C2-07; see T-C7-03.
- **Agreement across papers:** Agree: all four use crowd platforms with lay participants and name non-expertise as a limit or a cost-driven choice. Eligibility reporting ranges from none (P01, P02) to partial (P03) to approval-rate filters (P04).
- **Evidence:** P01-4-01, P01-4-02, P01-4-09, P01-5-17, P01-8-06, P02-2-16, P02-4-01, P02-4-03, P02-4-05, P02-4-08, P02-4-09, P02-8-01, P02-9-02, P03-2-01, P03-4-01, P03-4-02, P03-4-08, P03-5-18, P03-8-07, P03-9-02, P04-4-03, P04-4-04, P04-4-16, P04-8-02, P04-9-02
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P02 S2 platform Inferred).

### T-C4-02: Deciding the sample size

- **Decision it addresses:** How many participants to recruit and how to justify it.
- **Options seen in the papers:**
  - Fixed number without justification: 200 participants, final N = 199 (100 and 99 per condition), in P01.
  - Fixed number per cell without justification: 9 per condition across 8 conditions (72) in P02 S1; 9 in the single new condition of P02 S2.
  - Fixed total without justification, with large exclusions: 260 recruited, 199 analysed, in P03 (two of nine conditions per participant).
  - Fixed number per condition without justification: about 100 per condition (93 to 101 after filtering) from 566 (Beer), 552 (Amzbook) and 508 (LSAT) recruited; 50 per pilot condition and another 150 for the human-accuracy pilots, in P04.
- **Applies when:** None of the papers gives reasoning that could guide another study; none reports a power analysis.
- **Cautions:** An RSR effect in P01's smaller pretest was not significant in the larger sample (P01-4-03, P01-7-12), and several key P01 effects were at p = 0.05 or p < 0.1 (P01-7-02). P02's S2 explanation results rest on 9 participants (P02-4-02, P02-4-04). P03 excluded nearly a quarter of recruits (P03-4-06) and does not report numbers per condition. P04 reports totals inconsistently: "1626 users" equals the number recruited before screening, while "more than 1,500 participants" also appears (P04-4-11), and 35% of 508 LSAT recruits (about 178) does not fit "100 participants per condition" (P04-4-10).
- **Depends on / affects:** Affects T-C6-02, T-C6-03, T-C6-05 and T-C6-06; exclusions in T-C4-03.
- **Agreement across papers:** Agree that none justifies its sample size; sizes differ widely (about 100 per condition in P01 and P04; 9 per condition in P02; 199 spread over two blocks each in P03).
- **Evidence:** P01-4-03, P01-4-05, P01-7-02, P01-7-12, P02-4-02, P02-4-04, P02-9-01, P03-4-03, P03-4-06, P03-4-07, P03-9-01, P04-4-01, P04-4-02, P04-4-09, P04-4-10, P04-4-11, P04-4-15, P04-9-01
- **Support:** 4 papers (P01, P02, P03, P04); Reported (absence of justification Inferred in P03 and P04).

### T-C4-03: Using attention checks, screening and exclusions

- **Decision it addresses:** Which checks or screening to include and on what grounds to exclude participants.
- **Options seen in the papers:**
  - Attention question at the start (state the colour of grass), one participant excluded, and checks for missing data and outliers (none found), in P01 (Prolific).
  - No checks or exclusions, with a 10-second countdown per trial to encourage attention, in P02 S1 (MTurk; 40 trials).
  - No attention check; exclusion by a behavioural rule: 49 removed for choosing, on more than 55% of questions, an ingredient not on the plate (these also had accuracy 0); 12 removed for design reasons (only unreported conditions), in P03 (MTurk).
  - Screening test before the main task: correctly label four of six reviews; for LSAT both of two questions, stricter because low-quality workers who might cheat were seen more for this task in pilots, in P04 S3. Reason: to familiarise participants and verify understanding.
  - Post hoc exclusion by response speed and response pattern: median labelling time under 2 seconds or the same label for all items (sentiment); median response time under three seconds (LSAT), in P04 S3. Reason: data quality.
- **Applies when:** Online crowd studies where inattentive responses are a risk. P03's rule fits tasks where some answers are plainly impossible. P04's speed rule fits many quick trials; its screening fits when task understanding must be checked before assignment.
- **Cautions:** P01 states its exclusion reason inconsistently ("failed manipulation check" vs failed attention check), describes no manipulation check (P01-4-04, P01-4-07) and set no criteria in advance. P02 describes no checks or exclusions (P02-4-10, P02-9-03, P02-9-04). P03 gives no reason for its 55% cut-off or whether it was set in advance (P03-4-04) and has no attention or manipulation check (P03-4-11, P03-9-04). P04 gives no reason for the 2- and 3-second cut-offs, reports retention only as percentages that combine screening and filtering (84% sentiment; 35% LSAT) (P04-9-03), and has no in-task attention or manipulation check (P04-9-04). Report checks and rules before data collection.
- **Depends on / affects:** Part of T-C5-01; affects final N in T-C4-02; the countdown is part of T-C2-05; P04's screening also serves as training (T-C5-03) and was set from pilots (T-C1-05).
- **Agreement across papers:** Differ: an attention question (P01), a countdown (P02), a behavioural rule (P03), a screening test plus speed and pattern rules (P04). P03 and P04 both exclude by behaviour; P04's screening removes the largest share (65% of LSAT recruits did not pass and complete).
- **Evidence:** P01-4-04, P01-4-06, P01-4-07, P01-4-10, P02-4-10, P02-5-05, P02-9-03, P02-9-04, P03-4-04, P03-4-05, P03-4-11, P03-9-03, P03-9-04, P04-4-05, P04-4-06, P04-4-07, P04-4-08, P04-4-09, P04-4-10, P04-9-03, P04-9-04
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 absence of attention check Inferred).

### T-C4-04: Setting payment and performance incentives

- **Decision it addresses:** How much to pay and whether and how to reward correct decisions.
- **Options seen in the papers:**
  - Base payment plus a per-correct-decision bonus: 5.83 Euro base plus 12 Cents per correct decision, training not counted, "To incentivize the participants", in P01 (Prolific; 16 two-step trials).
  - Base payment plus reward and penalty on the final decision: $3 base, +5 cents if correct, −2 cents if wrong; average total $4.16 for half an hour, in P02 S1 (MTurk). Reasons: ecological validity, and "Prior research showed that such a reward design is effective in motivating participants to optimize the decision outcome"; also offsets the contrived task (P02-8-02).
  - Base payment plus a prize for the top performer: $2.5 for about 15 minutes and $3 to the top performer of each batch, in P03 (MTurk).
  - Low base, per-correct bonus, accuracy-threshold bonuses and a survey bonus: sentiment $0.50 base, $0.05 per correct decision, +$0.50 above 90% or +$1.00 above 95% accuracy, $0.25 for the survey (average $3.35, 13 minutes, $15.77 per hour); LSAT $0.50 base, $0.30 per correct answer, $0.25 survey, +$1, $2 or $3 at 30%, 50% or 85% accuracy (average $6.30, 16 minutes, $23.34 per hour), in P04 S3 (MTurk). Reason: to motivate performance in the complementary zone; with AI accuracy fixed at 84%, the sentiment bonus thresholds could not be reached by blindly following the AI.
- **Applies when:** The study wants participants to try to be accurate. P04's thresholds above AI accuracy fit when the study wants people to try to beat the AI, not just follow it.
- **Cautions:** P01 does not say whether the bonus is on the initial or final decision (P01-4-08), which matters in a two-step design. P02 states it is on the final prediction (P02-4-06); S2's payment is not reported separately (P02-4-07). P03's prize rewards few and does not say how performance was ranked (P03-4-10). P04's LSAT thresholds (30%, 50%, 85%) are not tied to AI accuracy in the same way, and no reason is given beyond motivation (P04-4-14).
- **Depends on / affects:** Interacts with T-C5-04; P04's thresholds depend on T-C2-03 and T-C2-07.
- **Agreement across papers:** Agree on base pay plus a performance bonus; differ in form (per-correct in P01; reward and penalty in P02; one prize per batch in P03; per-correct plus accuracy thresholds in P04). Only P04 ties the bonus to AI accuracy and reports an hourly wage from actual times.
- **Evidence:** P01-4-08, P02-4-06, P02-4-07, P02-8-02, P02-9-05, P03-4-09, P03-4-10, P03-9-05, P04-3-10, P04-4-13, P04-4-14, P04-9-05
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

## C5 Measurement and data collection

### T-C5-01: Ordering the study procedure

- **Decision it addresses:** In what order participants go through checks, instructions, training, main trials and questionnaires.
- **Options seen in the papers:**
  - Attention question → random assignment → introduction to task and AI → two training tasks with feedback → 16 main two-step tasks → trust questionnaire and demographics, in P01 (hotel reviews; Prolific).
  - Accept on MTurk → website → consent → condition-tailored instructions → 20 training trials with feedback → own and model's accuracy for the last 10 training trials → 40 trials with feedback → demographics, in P02 S1 (S2 same setup; its training not separately described).
  - Consent and instructions (optional demographics) → block 1 of 13 in one condition, starting with a practice question → block questionnaire → NFC questionnaire → block 2 in another condition → block questionnaire, in P03 (meal carb replacement; MTurk).
  - Landing page explaining payment → task and data-set-specific examples → screening (four of six; LSAT two of two) → random assignment → condition-specific instructions on the AI's prediction, confidence and explanations → 50 items (LSAT 20) one by one with feedback → survey on helpfulness, explanation usefulness and strategy, in P04 S3 (MTurk).
- **Applies when:** P01's fits when trust is measured once, after all trials. P02's fits when trust is read from behaviour, so no post-task questionnaire is needed. P03's fits when each participant meets two conditions and needs ratings for each. P04's fits when screening must come before assignment and subjective and open-ended answers are collected once at the end.
- **Cautions:** None of the papers gives reasons for the order (P01-5-01, P02-5-01, P02-5-07, P03-5-01, P04-5-01, P04-5-03). A questionnaire only at the end gives one value per participant. P02 S2's training is not described (P02-5-14). P03's NFC questionnaire comes after one condition has been experienced (P03-5-17).
- **Depends on / affects:** Contains T-C4-03, T-C5-02, T-C5-03, T-C5-04, T-C5-08, T-C5-10, T-C5-11 and the NFC measure in T-C1-04.
- **Agreement across papers:** Agree on instructions before the main trials. Differ in training (2 trials, 20 trials, one practice question per block, or a screening test), feedback during main trials (P02 and P04 only), when subjective measures are taken (end in P01 and P04; per block in P03; none in P02) and when demographics are asked (end in P01 and P02; start in P03).
- **Evidence:** P01-5-01, P01-5-17, P02-4-08, P02-5-01, P02-5-02, P02-5-03, P02-5-07, P02-5-14, P03-5-01, P03-5-02, P03-5-17, P03-5-18, P04-5-01, P04-5-02, P04-5-03, P04-5-05, P04-5-06
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C5-02: Deciding what participants are told about the AI's performance

- **Decision it addresses:** Whether to tell participants how accurate the AI is, and what else to tell them about the AI.
- **Options seen in the papers:**
  - General intuition only: "a general intuition of the AI but not with specific performance information", in P01 (SVM 86% overall, 50% on shown reviews).
  - Accuracy from training plus per-trial feedback: own and model's accuracy for the last 10 training trials, then after each trial whether they and the model were correct; no overall figure, in P02 S1 (84% overall, 75% on trials).
  - Telling participants what the AI does not use (marital status), in P02 S1.
  - Per-item calibrated confidence on every trial, immediate correctness feedback after each item and a running accuracy display; whether the overall AI accuracy was stated is not reported, in P04 S3 (84% and 65% on study items).
  - Not reported: P03 does not say whether its 75% was disclosed (meal carb replacement; simulated AI).
- **Applies when:** P01 gives no reason. P02's approach fits when participants should learn the AI's accuracy for different cases from experience. P04's fits when per-item confidence is the main cue to the AI's reliability.
- **Cautions:** When overall and experienced accuracy differ (86% vs 50% in P01), any stated figure could mislead; P01 does not say this was its reason. In P02 only experienced figures were given (P02-2-11, P02-9-10). P03's and P04's gaps (P03-9-10, P04-9-10) leave unclear what participants expected of the AI.
- **Depends on / affects:** Related to T-C2-03, T-C2-06, T-C2-07 and T-C5-03.
- **Agreement across papers:** Differ: no performance information (P01); accuracy over training plus correctness feedback (P02); per-item confidence plus feedback (P04); not reported (P03). None reports stating the model's overall accuracy to participants.
- **Evidence:** P01-5-02, P01-2-05, P01-2-06, P02-2-11, P02-2-14, P02-5-02, P02-9-10, P03-2-17, P03-9-10, P04-5-05, P04-9-10
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 and P04 disclosure not reported).

### T-C5-03: Providing training and feedback

- **Decision it addresses:** Whether to give practice trials, and whether to give feedback in practice and in the main trials.
- **Options seen in the papers:**
  - Two training tasks with feedback, not counted in results; no feedback during the main tasks, in P01 (hotel reviews).
  - Twenty training trials, each followed by the actual outcome, the AI's prediction and, where relevant, its confidence; an accuracy summary; feedback after each of the 40 main trials, in P02 S1 (income prediction). Reasons: to learn from feedback and assess the AI's accuracy for different cases, boost domain knowledge, and let participants without visible predictions experience the AI's performance.
  - One practice question at the start of each block, discarded from analysis, in P03 (meal carb replacement). Reason: to get familiar with each new design. Feedback not reported.
  - A screening phase that doubles as training, data-set-specific examples on the landing page, then immediate correctness feedback after every main item with a running accuracy display, in P04 S3 (sentiment and LSAT). Reason for screening: to familiarise participants and verify understanding.
- **Applies when:** P01's fits when participants should understand the interface but not learn the AI's accuracy from outcomes. P02's fits when they should learn when the AI is right, and when predictions are hidden (T-C3-04). P03's fits when conditions change within a session. P04's fits when task understanding is checked before assignment and outcomes are shown throughout.
- **Cautions:** P01 gives no reason for withholding feedback (P01-5-04); two training tasks (P01) or one question per block (P03) show little of the AI beforehand. P02 S2's training is not described (P02-5-14). P03 does not say whether there was feedback (P03-5-03, P03-9-11). P04 gives no reason for its feedback (P04-5-05). None tests the effect of feedback itself.
- **Depends on / affects:** Related to T-C5-02, T-C2-03, T-C2-07, T-C3-04 and T-C4-03.
- **Agreement across papers:** Differ: P02 and P04 give feedback throughout the main trials, P01 does not, P03 does not report it. P01, P02 and P03 use practice trials dropped from analysis; P04 uses a screening test instead.
- **Evidence:** P01-5-03, P01-5-04, P02-3-08, P02-5-02, P02-5-03, P02-5-14, P02-9-11, P03-2-04, P03-5-02, P03-5-03, P03-6-13, P03-9-11, P04-4-05, P04-5-01, P04-5-02, P04-5-05, P04-9-11
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 feedback not reported).

### T-C5-04: Recording an initial decision before AI advice

- **Decision it addresses:** Whether participants decide alone first and then see the AI advice (sequential, judge-advisor style), or see the advice straight away, and whether the initial decision is a measure or a treatment.
- **Options seen in the papers:**
  - Sequential two-step trial with free revision: classify alone and rate confidence; see the advice; may change and rate again, in P01 (hotel reviews; 16 trials). Reason: the judge-advisor paradigm, to know how the human would have decided alone; "For the AoR measurement concept, sequential task processing is essential".
  - Sequential trial with a choice: own prediction → AI information → choose own or model's prediction (automatic when they agree) → feedback, in P02 S1 and S2 (income prediction; 40 trials, random order). No reason given.
  - Initial decision as one treatment condition only ("update"); other conditions show advice without one, and a separate no-AI condition supplies human-alone performance, in P03 (meal carb replacement). Reason: expected to motivate engagement (T-C3-04).
  - No initial decision in any condition: advice shown before the human attempts the task, human-alone accuracy from a separate unassisted condition, and for LSAT a separate AI pane to encourage solving first, in P04 S3.
- **Applies when:** P01 and P02: the reliance measure needs the unaided decision (T-C5-05), or there is no no-AI condition (T-C3-02). P03: the study tests whether deciding first reduces overreliance. P04: the outcome is team accuracy and human-alone accuracy comes from its own condition.
- **Cautions:** Deciding first may prepare people, reduce over-reliance and cause anchoring, and may not exist in real settings, so the measure is "an approximation of real human behavior" (P01-8-04); P01 links anchoring to its low RAIR (P01-7-04). P02 uses the sequence without discussing these effects (P02-5-03). P03 does not report whether update's initial decisions were analysed (P03-5-19), and update did not differ from other CFF conditions (P03-7-06). P04 names the opposite risk: showing advice first makes independent reasoning "almost impossible" and risks anchoring (P04-8-05). See T-C7-02.
- **Depends on / affects:** Required by T-C5-05, T-C5-06, T-C5-07 and T-C5-09 in P01 and P02; supports T-C3-02; a treatment in T-C3-04; see T-C7-02; interacts with T-C4-04.
- **Agreement across papers:** Differ. P01 and P02 record an unaided decision on every trial as a measurement device (differing in the final step); P03 uses the sequence as an intervention in one condition; P04 records none and treats its absence as a limitation. P01 and P04 both name anchoring, but for opposite designs (deciding first vs seeing advice first).
- **Evidence:** P01-3-05, P01-5-05, P01-5-06, P01-7-04, P01-8-04, P02-5-03, P02-5-04, P02-5-06, P02-5-08, P02-5-10, P03-1-08, P03-3-06, P03-5-19, P03-7-06, P04-3-11, P04-8-05
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P03 recording of initial decisions not reported).

### T-C5-05: Choosing a reliance measure

- **Decision it addresses:** How to measure whether people relied on the AI when they should and not when they should not.
- **Options seen in the papers:**
  - Case-based outcomes from initial decision, advice and final decision: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance), in P01 (binary classification; sequential trials).
  - Relative AI reliance: "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1); CAIR_i is one if the original decision was wrong, the AI correct and the final decision correct; CA_i is one if the original decision was wrong and the AI correct. In P01.
  - Relative self-reliance: "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2); CSR_i is one if the initial decision was correct, the AI incorrect and the final decision correct; IA_i is one if the initial decision was correct and the AI incorrect. In P01.
  - Two-dimensional metric: "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3), each between 0 and 1; RSR = RAIR = 1 is "optimal AoR". In P01.
  - Switch percentage: "Percentage of trials in which the participant used the AI's prediction as final." With the prediction shown, among disagreement trials; with it hidden, delegations among all trials. Treated as a stricter trust measure, in P02 S1 and S2 (income prediction).
  - Agreement percentage: trials where the final prediction agreed with the AI's, including automatic agreement, in P02 S1 and S2; both split by AI confidence level (T-C6-06).
  - Overreliance without an initial decision: "Percentage of agreement with the AI when the AI made incorrect predictions"; human error: "Percentage of incorrect decisions (different from AI's suggestion) when the AI made incorrect predictions"; each wrong-advice decision classed as overrely, human error or correct, for the overall decision and carb source separately, in P03 (meal carb replacement; six wrong-advice questions per participant).
  - Human-AI agreement without an initial decision: "Relative agreement rates between humans and AI (i.e., does the final human decision match the AI's suggestion?)", split by whether AI confidence was above the Adaptive threshold, used because Adaptive effects were clearer in agreement than in team accuracy; alongside team accuracy split by AI correctness (T-C5-09), in P04 S3 (sentiment and LSAT).
- **Applies when:** P01's fits classification with an initial decision and instances where human and AI each are right while the other is wrong. P02's fit calibration across confidence levels; switch percentage also works with blind delegation (T-C3-04). P03's fits designs without an initial decision where the AI's wrong cases are known and wrong answers can differ from the AI's. P04's fits when there is no initial decision and the question is whether a display changes agreement on low- vs high-confidence cases.
- **Cautions:** P01 excludes cases where initial decision and advice agree, and cases where the final decision differs from both (P01-5-07, P01-8-07); optimal AoR is likely only theoretical (P01-8-08); the concept is for classification only (P01-8-03); keeping RAIR and RSR apart showed explanations raised RAIR without changing RSR (P01-7-02, P01-7-03). P02's switch percentage does not split by AI correctness (P02-5-08, P02-7-04), its agreement percentage mixes initial agreement with switching (P02-5-09), and the two switch definitions use different denominators (P02-5-08). P03's overreliance does not know what the person would have chosen alone and does not measure under-reliance (P03-5-09); CFF lowered overreliance on carb source but not overall (P03-7-04, P03-7-05). P04's agreement likewise has no initial decision to separate independent agreement from following; it is presented descriptively (P04-6-08); Adaptive explanations lowered agreement below the threshold without raising accuracy (P04-7-10).
- **Depends on / affects:** P01's and P02's measures require T-C5-04; all depend on T-C2-02; defined by T-C1-01; analysed in T-C6-01, T-C6-02 and T-C6-06; related to T-C5-06, T-C5-08 and T-C5-11.
- **Agreement across papers:** Differ. P01 and P02 build on disagreement between the initial decision and the AI; P03 and P04 use no initial decision. P01, P03 and P04 split by whether the AI was correct (P04 through accuracy, not a reliance measure); P02 and P04 split agreement by AI confidence (levels in P02, a threshold in P04). P01 and P03 both name over-reliance as following incorrect advice, measured relative to the initial decision (P01) or as raw agreement (P03).
- **Evidence:** P01-5-07, P01-5-08, P01-5-09, P01-5-10, P01-7-02, P01-7-03, P01-8-03, P01-8-07, P01-8-08, P02-5-08, P02-5-09, P02-7-04, P03-1-02, P03-5-09, P03-5-10, P03-5-11, P03-7-04, P03-7-05, P04-5-08, P04-5-09, P04-6-08, P04-7-10
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C5-06: Judging appropriate reliance or complementarity by team performance

- **Decision it addresses:** How to decide whether the human-AI team reached appropriate reliance or did better than the human and the AI alone.
- **Options seen in the papers:**
  - Performance-based state: "Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} the performance after advice, P_H the human's and P_AI the AI's, in P01 (following Talone and Wang and Yin).
  - Condition linking the reliance metric to complementary team performance: "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), IA and CA as in T-C5-05 counts; "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." In P01.
  - Comparing AI-assisted accuracy with AI and human accuracy across AI confidence levels, analysing the AI-assisted minus AI difference, in P02 S1.
  - Comparing AI-assisted groups with a no-AI group and the AI's set accuracy, over all and wrong-advice questions, in P03.
  - Complementary zone: team accuracy in "( max (Human, AI) , 1 ]", with human accuracy from a separate unassisted condition and AI accuracy on the study items; the question "Is Δ𝐵 > 0?" asks whether explanations add to a recommendation in this zone; checked descriptively, in P04 S3.
- **Applies when:** P01's state fits a yes/no judgement of whether the team beat both. P02's fits asking where in the confidence range the team gains. P03's and P04's fit when human-alone performance comes from a separate group (T-C3-02); P04's fits when the question is whether an added aid moves the team further into the zone.
- **Cautions:** AR here is about performance only, not ethics (P01-8-09). P01's team did not beat the human (P01-7-07), with 50% experienced AI accuracy (T-C2-03) and a hard task (T-C7-01). In P02 S1 AI-assisted predictions were never more accurate than the AI, attributed to aligned error boundaries (P02-7-09, P02-7-12). In P03 AI help raised performance over all questions, but no-AI did best on wrong advice and teams were below the AI alone (P03-7-01, P03-7-03). P04 tests no difference between team and AI or team and human; complementarity is read from means and 95% intervals (P04-6-04).
- **Depends on / affects:** Requires T-C5-05, T-C5-09, and either T-C5-04 (P01, P02) or a no-AI condition (P03, P04; T-C3-02); compared in T-C6-02; linked to T-C2-07 and T-C7-01.
- **Agreement across papers:** Differ in outcome. In P01, P02 and P03 no team beat both the human and the AI (reasons given: near-chance humans and 50% AI accuracy; aligned errors; heuristic overreliance). In P04 every team condition on every data set was complementary, including the confidence-only baseline (e.g. Beer 0.89 ± 0.05 vs AI 0.84 vs human 0.82 ± 0.09) (P04-7-02, P04-7-03), in a design built for comparable accuracy with bonuses set above AI accuracy. Setups and tests differ, so this is not a direct conflict. Only P01 defines a formal state; only P04 defines the zone.
- **Evidence:** P01-5-11, P01-5-12, P01-7-07, P01-8-09, P02-5-11, P02-7-09, P02-7-12, P03-1-01, P03-6-02, P03-7-01, P03-7-03, P04-1-03, P04-3-05, P04-6-04, P04-7-02, P04-7-03
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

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

- **Decision it addresses:** How to measure trust in the AI and when: by questionnaire, by behaviour, or both.
- **Options seen in the papers:**
  - Four-item questionnaire after the main tasks, 7-point Likert, based on validated scales: "I think I can trust the AI.", "The AI can be trusted to provide reliable support.", "I trust the AI to keep my best interests in mind." and "In my opinion, the AI is trustworthy."; Cronbach's Alpha 0.89, in P01 (hotel reviews; crowd workers).
  - Behaviour only, no questionnaire: switch and agreement percentages (T-C5-05) taken as trust, because "Prior work suggests that subjective self-reported trust may not be a reliable indicator for trusting behaviors [16, 29], which are what ultimately matter in AI-assisted decision tasks.", in P02 S1 and S2 (income prediction; MTurk).
  - Single item after each block: "I trust this AI's suggestions for optimal replacement.", 5-point Likert, not asked in the no-AI condition, in P03 (meal carb replacement; MTurk; two conditions per participant).
- **Applies when:** P01's questionnaire fits when trust in the specific AI advisor is a mediator, measured once per participant. P02's behavioural measure fits when the interest is trusting behaviour per trial and per AI confidence level. P03's single item fits when trust is one of several subjective ratings per condition and is related to performance (T-C5-10).
- **Cautions:** A questionnaire at the end cannot show change across trials. Explanations had no effect on self-reported trust in P01, which the authors link to many confounding factors (P01-7-08); that trust did predict RAIR and RSR (P01-7-09). P02 did not measure participants' mental model directly, only the behaviour (P02-5-13, P02-8-04). P03's single item has no reported reliability or source (P03-5-13). In P03 trust did not differ between CFF and SXAI overall (P03-7-07) but was lower with CFF among high-NFC participants (P03-7-13); higher trust went with worse performance on wrong-advice questions (r = −.24 overall) and with more overreliance on carb source detection (r = .14) (P03-7-08, P03-7-09).
- **Depends on / affects:** Construct defined in T-C1-01 and T-C1-02; placed in T-C5-01; used in T-C6-03 (P01), T-C6-06 (P02) and T-C6-02 correlations (P03); related to T-C5-10.
- **Agreement across papers:** Differ in method. P01 and P03 use self-report (a four-item scale at the end vs a single item per block) and both find it linked to reliance (P01-7-09; P03-7-08, P03-7-09); P02 rejects self-report, citing prior work, and uses behaviour. P02 did not test self-report, so the papers do not directly conflict.
- **Evidence:** P01-1-12, P01-5-15, P01-7-08, P01-7-09, P02-1-08, P02-5-12, P02-5-13, P02-8-04, P03-5-13, P03-7-07, P03-7-08, P03-7-09, P03-7-13
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C5-09: Measuring task performance

- **Decision it addresses:** How to measure human, AI and AI-assisted performance.
- **Options seen in the papers:**
  - Accuracy, used because both classes are equally distributed; human accuracy from initial decisions and AI-assisted accuracy from revised decisions, in P01 (balanced binary classification).
  - Accuracy of three predictions per trial (own, AI, final) plus AI-assisted minus AI accuracy, by AI confidence level, in P02 S1 and S2 (income prediction).
  - Several measures for a two-part decision, over all questions and for wrong-advice questions: overall performance ("Percentage of top replacements, including the correct ingredient to be replaced and the top replacement for it"), carb source detection ("Percentage of correct selections of ingredients to be replaced"), carb reduction ("Percentage of carbohydrate reduction with respect to replaced ingredients") and flavor similarity ("Percentage of flavor similarity with respect to replaced ingredients"), in P03 (chance about 1% overall, 10% carb source).
  - Team accuracy of the final decision per condition, as an average with a 95% confidence interval, split by whether the AI was correct; plus unassisted accuracy per example, binned against AI correctness, to grade example difficulty, in P04 S3 (sentiment and LSAT).
- **Applies when:** P01 and P02: the design records initial and final decisions; P01 uses accuracy because classes are balanced. P03: the decision has parts scored separately and graded outcomes, with a no-AI group. P04: the outcome is team accuracy against separate human and AI references, and item difficulty for humans is of interest.
- **Cautions:** P01 describes accuracy as "the percentage of correctly classified images" although the stimuli are text (P01-5-16); accuracy may not suit imbalanced classes. P02 gives no reason for accuracy or class balance on the trials (P02-5-10). P03 gives no reasons for its measures (P03-5-05 to P03-5-08), and results differed by measure (P03-7-04, P03-7-05). P04 measures accuracy only, not speed or other dimensions (P04-8-01); in P04 split accuracy showed effects that cancelled out in overall accuracy (P04-7-08).
- **Depends on / affects:** P01 and P02 require T-C5-04; used in T-C5-06 and T-C6-02.
- **Agreement across papers:** P01 and P02 agree on accuracy of initial and final decisions; P02 also breaks results down by confidence. P03 and P04 measure without an initial decision and split by AI correctness; P03 uses several partial and graded measures, P04 one accuracy measure plus a per-item difficulty profile.
- **Evidence:** P01-2-10, P01-5-16, P02-5-10, P02-5-11, P02-7-08, P03-2-18, P03-2-19, P03-5-05, P03-5-06, P03-5-07, P03-5-08, P03-7-04, P03-7-05, P04-5-07, P04-5-08, P04-5-10, P04-7-08, P04-8-01
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C5-10: Measuring subjective ratings of an intervention (cost and perceived usefulness)

- **Decision it addresses:** Whether and how to measure what users think of an intervention (how much they like it, how demanding, complex or useful it feels), alongside its effect on performance.
- **Options seen in the papers:**
  - Single 5-point Likert items after each block (1 = Strongly disagree to 5 = Strongly agree): preference, "I would like to use this system frequently."; mental demand, "I found this task difficult."; system complexity, "The system was complex."; with trust (T-C5-08), in P03 (meal carb replacement; MTurk; two conditions per participant). Related to performance by correlation, separately for correct and incorrect AI predictions, to test H2 (T-C6-02).
  - Two post-task usefulness items (Strongly disagree to Strongly agree): "AI's assistance (e.g., the information it displayed) helped me solve the task" and "AI's explanations in particular helped me solve the task.", once at the end, reported as percentages without tests, in P04 S3 (sentiment and LSAT; between-subjects).
- **Applies when:** P03's fits when the intervention is expected to help by adding effort, so acceptance may suffer (T-C1-02). P04's fits when perceived usefulness of an aid is compared across conditions without hypotheses.
- **Cautions:** P03's H2 names "self-reported acceptability" but defines no single measure (P03-5-16); its items have no reported source or reliability. In P03 CFF was rated more complex (2.95 vs 2.64) but preference and mental demand did not differ (P03-7-07); trust and preference were negatively correlated with performance on wrong advice (P03-7-08); the cost appeared only among high-NFC participants (P03-7-13); P03 warns of lower adoption and suggests adaptive use (P03-8-02). P04 did not pre-register hypotheses for its ratings and so ran no tests (P04-6-07, P04-8-09); improvements over confidence were marginal except for Team (Adaptive, Expert) (e.g. AI usefulness Beer 70% vs 57%), and explanations were rated less useful than the AI overall; the preferred expert explanations did not raise accuracy (P04-7-12, P04-7-13).
- **Depends on / affects:** Follows from T-C1-01 and T-C1-02; placed in T-C5-01; analysed in T-C6-02; see T-C1-04, T-C5-11 and T-C7-03.
- **Agreement across papers:** Agree in outcome: in P03 and P04 subjective ratings did not track performance gains (P03: trust and preference went with worse performance on wrong advice; P04: preferred explanations did not improve accuracy, consistent with P03 as P04 notes). Differ in framing (cost vs usefulness), timing (per block vs end) and analysis (correlations vs descriptive only). P01 and P02 measure neither.
- **Evidence:** P03-1-06, P03-1-07, P03-5-12, P03-5-14, P03-5-15, P03-5-16, P03-7-07, P03-7-08, P03-7-13, P03-8-02, P04-5-06, P04-5-11, P04-6-07, P04-7-12, P04-7-13, P04-8-09
- **Support:** 2 papers (P03, P04); Reported (P03 acceptability link Inferred).

### T-C5-11: Collecting and coding how participants say they used the AI

- **Decision it addresses:** Whether to ask participants how they used the AI's advice, confidence and explanations, and how to analyse the answers.
- **Options seen in the papers:**
  - Open-ended question at the end, "Describe how you used the information Marvin (the AI) provided.", coded with a codebook built by two annotators from a subset; 30 random responses per team condition and data set (28 unique, 2 overlapping to compute agreement); 409 responses used after removing 11 of poor quality; Cohen's κ mean 0.71 (SD 0.18), raw agreement 93% ± 6.5%; reported as counts and percentages per code, in P04 S3 (sentiment and LSAT). Codes: Overall Collaboration Approach (mutually exclusive): Mostly Follow AI, AI as Prior Guide, AI as Post Check, Mostly Ignore AI; Usage of Explanation (can overlap): Used Expl., Speed Read, Validate AI; Usage of Confidence: Used Conf., Conf. Threshold; Others: Fall Back to AI, Updated Strategy. Reason: to understand how users collaborated with the AI in different tasks.
- **Applies when:** The study wants to know how people used the AI and its explanations or confidence, beyond accuracy and agreement. Seen only in P04.
- **Cautions:** These are self-reports. In P04 over 70% partly took the AI into account (Prior Guide 47%, Post Check 25%, Mostly Ignore 22%, Mostly Follow 6%) (P04-7-14); mostly ignoring varied by domain (LSAT 11%, Beer 23%, Amzbook 30%) (P04-7-15); 27% of those mentioning confidence named a threshold (P04-7-16); 13% fell back to the AI when unsure, and the share using explanations to validate the AI is given as 17% in the text and 17 (5%) in the table, with denominators not stated (P04-7-17).
- **Depends on / affects:** Placed in T-C5-01; complements T-C5-05 and T-C5-10; informs T-C3-04 (prior guide vs post check) and T-C2-06 (confidence thresholds).
- **Agreement across papers:** Single paper; no comparison yet.
- **Evidence:** P04-5-12, P04-5-13, P04-5-14, P04-5-15, P04-5-16, P04-6-09, P04-7-14, P04-7-15, P04-7-16, P04-7-17
- **Support:** 1 paper (P04); Reported.

## C6 Analysis

### T-C6-01: Choosing the unit of analysis and handling repeated trials

- **Decision it addresses:** Whether to analyse at the trial or participant level, and how to treat many trials per participant.
- **Options seen in the papers:**
  - Aggregate trials per participant: ratios (RAIR, RSR) and a sum (change in confidence) at participant level (N = 199), no trial-level or mixed model, in P01 (16 trials; between-subject).
  - Aggregate per participant and per AI confidence level, keeping confidence as a within factor: F(1, 64) and F(4, 256) in S1, F(2, 24) and F(8, 96) in S2 imply a mixed (repeated-measures) ANOVA on per-participant percentages, in P02 (40 trials, 8 per bin).
  - Mixed-effects models with participant as a random effect, because each participant saw two conditions and to handle imbalance; whether the outcome was per trial or per participant-block is not stated, in P03; plus chi-square tests on decisions (N = 663, Inferred a decision count).
  - Not stated: per-condition average accuracy with 95% CI and about 100 participants per condition suggests per-participant accuracy averaged per condition; handling of the 50 (or 20) trials per participant not described, in P04 S3 (Inferred).
- **Applies when:** P01's and P02's aggregation fits measures defined as ratios, sums or percentages over trials (T-C5-05, T-C5-07); P02's when a trial-level property is a factor. P03's mixed models fit participants in more than one condition with unbalanced data.
- **Cautions:** None clearly states its unit: inferred in P01 from formulas and SEM N (P01-6-03, P01-6-04), in P02 from degrees of freedom (P02-6-05, P02-6-06, P02-9-12, P02-9-13), in P04 from figures (P04-6-05, P04-6-06, P04-9-12, P04-9-13); P03 states the random effect but not the unit (P03-6-10, P03-9-12). Per-participant ratios rest on few cases (some of 16 trials in P01; 8 per level in P02, fewer for disagreement-based switching, P02-5-08; six wrong-advice questions in P03). P03's chi-square tests treat decisions from the same participant as independent, which the paper does not discuss.
- **Depends on / affects:** Follows from T-C5-05, T-C5-07 and T-C3-01; affects T-C6-02, T-C6-03 and T-C6-06.
- **Agreement across papers:** Differ. P01 and P02 aggregate to the participant level (P02 keeping a within factor), and P04 appears to; P03 models participant as a random effect and also runs decision-level tests. Only P03 states how it handled repeated measures.
- **Evidence:** P01-6-03, P01-6-04, P02-5-08, P02-6-05, P02-6-06, P02-9-12, P02-9-13, P03-6-03, P03-6-09, P03-6-10, P03-9-12, P03-9-13, P04-6-05, P04-6-06, P04-9-12, P04-9-13
- **Support:** 4 papers (P01, P02, P03, P04); Inferred (unit in all four), Reported (P03 random effect).

### T-C6-02: Comparing conditions and comparing team with human and AI

- **Decision it addresses:** Which tests to use for differences between conditions and for judging whether the team beat the human or AI, and which measures to test at all.
- **Options seen in the papers:**
  - t-tests "after controlling for normality" between conditions on RAIR, RSR, change in confidence and accuracies; the human-to-AI-assisted gain compared between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02); AI-assisted accuracy compared with human and down-sampled AI performance to judge CTP/AR, in P01 (two conditions).
  - Factorial ANOVAs: confidence × prediction × model completeness × confidence level on switch percentage, with ANOVAs on agreement and AI-assisted accuracy and on AI-assisted minus AI accuracy, in P02 S1; a 3-level information factor × confidence level with Tukey's HSD, in P02 S2.
  - Mixed-effects ANOVA (category or condition fixed, participant random), first by category then within; post-hoc Student's t-tests with Holm-Bonferroni; marginal means with standard errors; Cohen's d accounting for the random effect (following Westfall et al.); fractional denominator degrees of freedom, in P03. Also an analysis restricted to wrong-advice questions comparing AI groups with no AI, chi-square tests on decision types, and Pearson correlations between ratings and performance (unit not stated).
  - Pairwise tests for each hypothesis: "Student's T-tests with Bonferroni correction" for Top-1 vs Top-2, Conf vs Top-1, Adaptive vs Conf, and Adaptive Expert vs Adaptive AI, per data set, with statistics reported as z values, in P04 S3.
  - Descriptive comparisons only for complementarity (team vs AI and human), agreement and accuracy split by AI correctness (means with intervals), in P04.
  - No significance tests on measures without pre-registered hypotheses: "Since we did not pre-register hypotheses for the subjective ratings and only analyzed them post-hoc, we do not perform/claim statistical significant analysis on these metrics.", in P04; qualitative codes reported as counts (T-C5-11).
- **Applies when:** P01's t-tests fit two independent groups. P02's ANOVAs fit factorial designs with a within factor. P03's mixed models fit participants in more than one condition with unbalanced data; its wrong-advice split fits effects expected mainly there. P04's pairwise tests fit a set of planned comparisons, one per hypothesis, among many between-subject conditions.
- **Cautions:** P01 reports a significant between-condition gain but says team performance was not significantly different from human accuracy (P01-7-06, P01-7-07); Shapiro's test showed non-normal variables yet t-tests were used (P01-6-06). P02, P03 and P04 report no assumption checks (P02-6-12, P04-6-10). P03's correlation unit is not stated (P03-6-08) and its Table 2 repeats an F value (P03-7-05); its CFF vs SXAI difference appeared only on wrong-advice questions (P03-7-01, P03-7-02). P04 names t-tests but reports z statistics (P04-6-01); its split-by-correctness findings, where effects run in opposite directions, are not tested (P04-6-08, P04-7-08).
- **Depends on / affects:** Uses T-C6-01, T-C5-06, T-C5-09, T-C5-10; see T-C6-05 and T-C6-06; NFC subgroup analyses in T-C1-04.
- **Agreement across papers:** Differ in tests, each matching its design. None reports adequate assumption handling. P01, P03 and P04 look separately at cases where the AI was wrong (RSR; restricted analysis; descriptive split). P04 alone limits testing to pre-stated hypotheses and reports the rest descriptively.
- **Evidence:** P01-6-01, P01-6-02, P01-6-06, P01-7-06, P01-7-07, P02-6-01, P02-6-03, P02-6-04, P02-6-07, P02-6-08, P02-6-09, P02-6-12, P03-6-01, P03-6-02, P03-6-03, P03-6-04, P03-6-05, P03-6-06, P03-6-07, P03-6-08, P03-6-09, P03-7-01, P03-7-02, P03-7-05, P04-6-01, P04-6-03, P04-6-04, P04-6-07, P04-6-08, P04-6-10, P04-7-08
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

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

- **Decision it addresses:** Which significance level to use, whether to correct for multiple tests, and which effect sizes or intervals to report.
- **Options seen in the papers:**
  - Lenient thresholds without correction: p = 0.05 reported as significant in t-tests; SEM paths at p < 0.1 called "supported"; no correction; standardized coefficients and percentage-point differences only, in P01.
  - Conventional threshold implied but not stated (Inferred .05); Tukey's HSD for S2 post-hoc comparisons; no correction across S1 ANOVAs; ±1 SE error bars; F and p values, in P02.
  - Threshold not stated (Inferred .05); Holm-Bonferroni for post-hoc pairwise t-tests; Cohen's d accounting for the random effect; marginal means with standard errors, in P03.
  - Threshold not stated (differences with p from .19 to .87 called not significant); Bonferroni correction across the hypothesis tests, family size not stated; means with 95% confidence intervals, in P04 S3.
- **Applies when:** None of the papers gives reasons for its threshold. P03 gives a reason for its correction (multiple comparisons).
- **Cautions:** Treating p < 0.1 as support and testing many effects without correction raises false-positive risk (P01-6-10, P01-6-12); key P01 findings rest on these levels (P01-7-02, P01-7-05, P01-7-10). P02 runs several S1 ANOVAs without correction (P02-9-14) and states no alpha (P02-6-11). P03 corrects only post-hoc tests, not its many omnibus tests and correlations across measures and NFC subgroups (P03-6-05, P03-6-11). P04 does not say how many comparisons the Bonferroni family contains (P04-6-02) and reports no standardised effect sizes in the extraction; with all its main results non-significant, the threshold choice did not decide any claim (P04-6-11).
- **Depends on / affects:** Applies to T-C6-02, T-C6-03, T-C6-04, T-C6-06; linked to T-C4-02.
- **Agreement across papers:** Differ: P01 treats p < 0.1 as support; P02, P03 and P04 imply .05 without stating it. Only P04 corrects its main hypothesis tests (Bonferroni); P02 (Tukey's HSD) and P03 (Holm-Bonferroni) correct post-hoc comparisons only. Only P03 reports standardised effect sizes (Cohen's d); P04 reports 95% intervals.
- **Evidence:** P01-6-10, P01-6-12, P01-6-13, P01-7-02, P01-7-05, P01-7-10, P01-7-11, P02-6-08, P02-6-10, P02-6-11, P02-9-14, P03-6-05, P03-6-06, P03-6-07, P03-6-11, P03-7-08, P03-7-09, P03-9-14, P04-6-01, P04-6-02, P04-6-11, P04-9-14
- **Support:** 4 papers (P01, P02, P03, P04); Reported (P02, P03 and P04 thresholds Inferred).

### T-C6-06: Testing trust calibration as an interaction with AI confidence level

- **Decision it addresses:** How to show statistically that a display makes people trust the AI more when it is more reliable and less when it is less reliable.
- **Options seen in the papers:**
  - Display × AI confidence level interaction on the trust measure: showing confidence × confidence level on switch percentage, F(4, 256) = 15.8, p < .001, and on agreement percentage, F(4, 256) = 3.82, p = .005, in P02 S1 (income prediction; MTurk).
  - Control check within the no-display conditions: an ANOVA on the without-confidence conditions to check that trust stayed level across confidence levels (F(4, 128) = 1.84, p = .126), in P02 S1.
  - Three-way interaction to check calibration holds across another factor: confidence × prediction × confidence level, not significant (F(4, 256) = 0.266, p = .899), in P02 S1.
  - Information factor × confidence level with Tukey's HSD between levels (F(8, 96) = 3.81, p < .001 for the interaction), in P02 S2.
- **Applies when:** Instances are sampled across AI confidence levels (T-C2-02) and confidence level is a within-participant factor. Seen only in P02.
- **Cautions:** In P02 S1 calibrated switching did not bring accuracy gains (P02-7-09), so test calibration and accuracy separately. The calibration effect was concentrated at the ends of the confidence range (P02-7-04). Repeated-measures handling is not stated (T-C6-01).
- **Depends on / affects:** Requires T-C2-02, T-C2-06 or T-C2-04, and T-C5-05; part of T-C6-02; see T-C6-05.
- **Agreement across papers:** Single paper tests it; P01 has no confidence-level factor. P03 shows confidence in one condition but splits results by AI correctness instead (T-C6-02). P04 splits agreement by whether confidence was above the Adaptive threshold, a two-level version of the same idea, but only descriptively (P04-5-09, P04-6-08).
- **Evidence:** P02-6-01, P02-6-02, P02-6-03, P02-6-07, P02-6-08, P02-7-04, P02-7-05, P02-7-06, P02-7-07, P02-7-09, P02-7-10, P04-5-09, P04-6-08
- **Support:** 1 paper (P02) for the test; P04 descriptive only; Reported.

## C7 Validity threats and limitations

### T-C7-01: Task difficulty and human knowledge limit appropriate reliance and complementarity

- **Decision it addresses:** Whether participants have enough task knowledge, and knowledge different enough from the AI's, to tell good from bad advice and to add to the AI.
- **Options seen in the papers:**
  - Hard task with lay participants: humans only slightly better than chance, in P01 (crowd workers; about 54-56%).
  - Moderate task with knowledge aids: humans 65% (S1) and 63% (S2) vs AI 75% on the trials, but with human and AI errors largely aligned, in P02 (MTurk; income prediction; chance column and training).
  - Lay-friendly task where humans alone can catch the AI's designed errors but still follow them when advised: on wrong-advice questions no-AI participants did better than all AI-assisted groups (carb source 0.49 vs 0.08 SXAI and 0.27 CFF), explained by heuristic engagement, in P03 (MTurk; simulated AI).
  - Comparable human and AI accuracy by design, with error overlap varying by data set: Beer and LSAT had many items the AI got right but humans struggled with; Amzbook showed less potential for synergy, with AI errors more correlated with humans', in P04 S3 (MTurk; sentiment and LSAT).
- **Applies when:** Choosing a task and pool (T-C2-01, T-C2-07, T-C4-01).
- **Cautions:** P01's task makes appropriate reliance hard (P01-8-01); P01 suggests measuring newly learned knowledge as a mediator (P01-8-11). In P02 the aids came from the model's data, so hard cases were hard for both (P02-7-09, P02-7-12); results may differ with complementary error boundaries, e.g. unique human knowledge (P02-8-06, P02-8-09). P03 shows knowledge is not the only limit: AI-assisted groups over-relied even where humans could spot the error (P03-7-03), and higher-NFC people did better and gained more (P03-7-11, P03-7-12). In P04 teams were complementary but explanations did not add to it, because users still had to catch high-confidence AI mistakes (P04-7-10); mostly ignoring the AI was most common on Amzbook (30%) (P04-7-15), where explanations helped on AI errors, possibly because humans got most of those right (P04-7-09).
- **Depends on / affects:** Affects T-C2-01, T-C2-07, T-C4-01, T-C5-06; motivation differences in T-C1-04.
- **Agreement across papers:** Differ in cause. P01 and P02 locate the limit in human knowledge relative to the AI (near chance; overlapping with the AI's); P03 in how people engage with advice; P04 in how far human and AI errors differ, even at comparable accuracy. P02 and P04 agree that error overlap matters beyond overall accuracy.
- **Evidence:** P01-8-01, P01-7-01, P01-8-11, P02-7-08, P02-7-09, P02-7-11, P02-7-12, P02-8-01, P02-8-06, P02-8-09, P03-1-01, P03-7-02, P03-7-03, P03-7-11, P03-7-12, P04-5-10, P04-7-09, P04-7-10, P04-7-11, P04-7-15
- **Support:** 4 papers (P01, P02, P03, P04); Reported.

### T-C7-02: Side effects of advice timing: the sequential setup and its alternatives

- **Decision it addresses:** How deciding alone first, or seeing advice first, may bias reliance, and what else could estimate the unaided decision.
- **Options seen in the papers:**
  - Accept the sequential setup as an approximation, in P01: it may prepare people, reduce over-reliance and cause anchoring, and may not exist in real settings.
  - Alternatives named but not tried: simulate a human model from data of people solving the task without AI, or use a latent construct; both also approximations, in P01.
  - Treat the sequential setup as an intervention and measure the human-alone baseline in a separate no-AI condition, in P03 (update condition; anchoring work cited).
  - Show advice first in every condition and take the human baseline from a separate unassisted condition, while naming the advice-first design as a limit: independent reasoning "almost impossible", risk of anchoring; for LSAT a separate AI pane as a soft nudge to solve first, in P04 S3.
- **Applies when:** Any design using T-C5-04 (every trial in P01 and P02; one condition in P03) or showing advice before the human's own attempt (P03's other conditions; P04). Discussion of side effects is seen in P01, P03 and P04.
- **Cautions:** P01 links anchoring to its low RAIR (29.59% in control, "a severe share of under-reliance") (P01-7-04). P02 uses a sequential setup without discussing these effects (P02-5-03). P03's update condition did not differ from other CFF conditions (P03-7-06), and P03 does not report analysing its initial decisions (P03-5-19), so it does not measure the sequential effect itself. P04 did not vary advice timing, so it cannot measure the anchoring it names; its self-reported strategies suggest the LSAT pane shifted use from prior guide toward post check (P04-7-14).
- **Depends on / affects:** Qualifies T-C5-04, T-C5-05, T-C3-02; P03's use in T-C3-04.
- **Agreement across papers:** P01, P03 and P04 agree that advice timing changes how people use the advice. Anchoring is named for both designs: by P01 for deciding first and by P04 for seeing advice first. P03 uses deciding first as an intended remedy. P02 uses the sequential setup without comment.
- **Evidence:** P01-8-04, P01-8-05, P01-7-04, P02-5-03, P03-1-08, P03-3-06, P03-5-19, P03-7-06, P04-3-11, P04-7-14, P04-8-05
- **Support:** 3 papers discuss it (P01, P03, P04); Reported.

### T-C7-03: Limits on generalising the findings

- **Decision it addresses:** Which parts of the design limit how far results carry to other settings.
- **Options seen in the papers:**
  - P01 names: crowd workers rather than professionals (P01-8-06); one explanation type, LIME (P01-8-02); a measurement concept for classification only (P01-8-03); an experiment "conducted in a limited scope" (P01-8-10).
  - P02 names: non-expert participants (P02-8-01); a contrived task with no responsibility for outcomes (P02-8-02); dependence on calibrated probabilities (P02-8-03); mental model not measured (P02-8-04); drawbacks of confidence scores (P02-8-05); aligned error boundaries (P02-8-06); different human-AI performance profiles across studies (P02-8-07); one explanation design and algorithm (P02-8-08).
  - P03 names: a single non-critical task (P03-8-01); a usability cost that may limit adoption (P03-8-02); possible intervention-generated inequalities (P03-8-03); a limited internal audit (P03-8-04). It states as design choices: a simulated AI (P03-8-05), three unreported conditions (P03-8-06) and lay participants (P03-8-07); and that proxy-task evaluations likely give more optimistic results (P03-7-14).
  - P04 names: accuracy as the only outcome dimension (P04-8-01); tasks amenable to crowdsourcing, not high-stakes expert domains (P04-8-02); user expertise not explored (P04-8-03); two explanation presentation formats (P04-8-04); advice shown before the human's attempt, risking anchoring (P04-8-05); an unoptimised median threshold using only AI confidence (P04-8-06); domain differences as possible confounds (P04-8-07); comparable skills only (P04-8-08); subjective ratings not tested (P04-8-09); "conducted in a limited scope" (P04-8-10).
- **Applies when:** Writing the limitations of any study of this type; also when planning which factors to vary.
- **Cautions:** P01 also excludes cases where the final decision differs from both initial decision and advice (P01-8-07). P02 explains its differences from Lai and Tan by different human-AI performance profiles (P02-8-07), a reason not to carry findings across setups without checking that profile; P04's comparable-accuracy design is one such profile. P03 does not list its simulated AI or unreported conditions as limitations (P03-8-05, P03-8-06). P04's internal inconsistencies in reporting (participant totals, t vs z statistics) limit how exactly it can be reproduced (P04-4-10, P04-4-11, P04-6-01).
- **Depends on / affects:** Relates to T-C1-04, T-C2-01, T-C2-03, T-C2-04, T-C2-06, T-C2-07, T-C3-02, T-C3-04, T-C4-01, T-C5-05, T-C5-08, T-C5-09, T-C5-10.
- **Agreement across papers:** Agree that lay crowd participants and a single task or explanation design limit generalisation; P01 and P04 use the same phrase, "limited scope". P02 adds the contrived task, calibration, error-boundary alignment and mental models; P03 adds non-critical stakes, acceptance and unequal benefits; P04 adds single-metric outcomes, advice timing, expertise and the comparable-skill setting.
- **Evidence:** P01-8-02, P01-8-03, P01-8-06, P01-8-07, P01-8-10, P02-8-01, P02-8-02, P02-8-03, P02-8-04, P02-8-05, P02-8-06, P02-8-07, P02-8-08, P03-7-14, P03-8-01, P03-8-02, P03-8-03, P03-8-04, P03-8-05, P03-8-06, P03-8-07, P04-4-10, P04-4-11, P04-6-01, P04-8-01, P04-8-02, P04-8-03, P04-8-04, P04-8-05, P04-8-06, P04-8-07, P04-8-08, P04-8-09, P04-8-10
- **Support:** 4 papers (P01, P02, P03, P04); Reported.
