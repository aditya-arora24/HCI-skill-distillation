# Methodology taxonomy: experimental user studies in AI-assisted decision making

Built only from the paper extractions in /home/claude/tax/ext/. Papers merged so far: P01, P02, P03.

Rule from the supervisors: "When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

At this stage each entry rests on one to three papers. P01: hotel review deception detection, Prolific crowd workers, SVM advice with or without LIME explanations, sequential two-step decisions with free revision. P02: income prediction from tabular census profiles, Amazon Mechanical Turk workers, a model whose confidence score (Experiment 1, "S1") or Shapley-based local explanation (Experiment 2, "S2") was shown or not; participants predicted alone, then chose their own or the AI's prediction. P02's two experiments are kept separate (S1, S2) as its supervisors' note asks. P03: low-carb ingredient replacement in meal images (two choices from lists of about 10), Amazon Mechanical Turk workers in the US, a simulated AI with 75% accuracy and feature-based explanations; six reported conditions (no AI; two simple explainable AI conditions, "SXAI"; three cognitive forcing function conditions, "CFF": on demand, update, wait), each participant seeing two conditions in two blocks. Agreement among two or three papers is still thin evidence; nothing here should be read as a general rule.

## Categories

- C1 Research question and hypotheses: what the study asks, which constructs it targets, and the hypotheses and research model.
- C2 Task scenario and materials: the task, data, instance selection, AI model and its accuracy, and the interface.
- C3 Experimental conditions: manipulations, baselines, controlled factors, assignment, between/within design.
- C4 Participants: recruitment, eligibility, sample size, exclusions, attention checks, incentives.
- C5 Measurement and data collection: procedure, trial sequence, training, feedback, and each measure with its definition.
- C6 Analysis: comparisons, unit of analysis, repeated measures, tests and models, thresholds, corrections.
- C7 Validity threats and limitations: threats to internal and external validity and the boundaries of the findings.

## C1 Research question and hypotheses

### T-C1-01: Framing the research aim around a reliance or trust-calibration construct

- **Decision it addresses:** Should the study target appropriate reliance, trust calibration or overreliance, should it treat the target as a state, a metric or both, and which dependent variables follow from that?
- **Options seen in the papers:**
  - Define both a target state and a metric: P01 defines appropriate reliance (AR) as a performance-based state and Appropriateness of Reliance (AoR) as a two-dimensional metric, then studies how explanations affect both, in P01 (deceptive hotel review classification; Prolific crowd workers; SVM advice with or without LIME explanations).
  - Treat the two dimensions of the metric as separate dependent variables: RAIR and RSR get separate hypotheses, in P01 (same context).
  - Frame the aim as trust calibration: helping people trust or distrust the AI case by case, as distinct from raising trust overall, in P02 S1 and S2 (income prediction; MTurk workers; AI confidence scores in S1, local explanations in S2). Reason: enhancing trust in an inferior model is deceiving.
  - Read the construct from behaviour only: trust is inferred from switching to and agreeing with the AI, not from self-report, in P02 S1 and S2, because "subjective self-reported trust may not be a reliable indicator for trusting behaviors".
  - Frame the aim as reducing overreliance with interventions grounded in a theory of reasoning: overreliance is people following an AI suggestion even when it is wrong and they would have done better alone; the study asks whether cognitive forcing functions (interventions at decision time meant to disrupt heuristic reasoning and cause analytical thinking) reduce it compared with simple explainable AI and a no-AI baseline, in P03 (meal carb replacement; MTurk; simulated AI with explanations). Reason: dual-process theory; people rarely engage analytically with each recommendation and explanation and instead form general heuristics about following the AI; clinical studies suggest cognitive forcing beats educational strategies.
  - Weigh the benefit against a cost to the user: P03 expected stricter interventions to make people think harder but to be found complex and less usable, and made acceptability part of the aim, in P03.
- **Applies when:** P01's framing fits when the study needs to say whether reliance was appropriate case by case, split by whether the advice was correct (metric), and whether the human-AI team outperformed both parts (state). P02's framing fits when the manipulation is information meant to signal when the AI is more or less reliable (confidence, explanation) and trust is judged by behaviour across AI confidence levels. P03's framing fits when the manipulation changes how people engage with the advice (timing, request, delay) and the concern is following wrong advice, together with what the intervention costs the user. Each framing is seen in one paper.
- **Cautions:** P01's motivation is that prior work uses AR inconsistently, as a binary target state or as a metric (P01-1-01). Defining AR by performance only leaves out ethical appropriateness, for example oversight duties in high-stake decisions (P01-8-09). P02 measured only the behavioural side of trust calibration, not participants' mental model of the AI (P02-5-13, P02-8-04). P03's framing covers only one side of reliance: it measures overreliance on wrong AI predictions but has no measure of under-reliance on correct ones (P03-1-02, P03-5-09).
- **Depends on / affects:** Determines T-C5-05, T-C5-06 and T-C5-08; feeds T-C1-02; P02's framing leads to T-C2-06 and T-C6-06; P03's framing leads to T-C3-04, T-C5-10 and T-C1-04.
- **Agreement across papers:** Differ in framing, agree in aim. All three target whether people rely on the AI in the right cases rather than how much they rely overall; P01 calls this appropriate reliance and splits it into two ratios, P02 calls it trust calibration and reads it from behaviour across AI confidence levels, and P03 targets only overreliance on wrong advice and adds the user's acceptance of the intervention.
- **Evidence:** P01-1-01, P01-1-03, P01-8-09, P02-1-07, P02-1-08, P02-5-13, P02-8-04, P03-1-01, P03-1-02, P03-1-03, P03-1-07, P03-5-09
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C1-02: Stating hypotheses and an integrated research model with mediators

- **Decision it addresses:** Which hypotheses to state, whether to give them a direction, whether to leave some questions open, and whether to combine them into one model with mediating constructs.
- **Options seen in the papers:**
  - Directional and non-directional hypotheses side by side: P01 left H1a (explanations → RSR) without a direction because prior work pointed both ways, and gave directions for the others (H1b, H2, H3a, H3b, H4, H5a, H5b), in P01 (hotel reviews; crowd workers; LIME explanations).
  - Integrated research model: all hypotheses combined into one model (Explanations → change in self-confidence and trust → RAIR and RSR, plus direct paths Explanations → RAIR and → RSR), in P01.
  - Mediator construct definitions: trust as a belief in the integrity, benevolence, trustworthiness and predictability of the specific AI advisor (not AI in general, not instance-level); confidence as a person's belief that their own decision is correct, studied as the change after advice rather than the absolute level, in P01.
  - Directional hypotheses for the main manipulation plus open research questions for exploratory factors, with no mediators: in P02 S1, H1 ("Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence.") and H2 (showing confidence improves accuracy of AI-assisted predictions), with RQ1 (showing the AI's prediction vs not) and RQ2 (knowing to have more domain knowledge than the AI) left open; in P02 S2, H3 and H4 (local explanation could support trust calibration and improve AI-assisted predictions) (income prediction; MTurk).
  - Chained hypotheses: P02's H2 rests on H1 ("if H1 holds, then humans may be able to adopt the AI's recommendation at the right time and avoid following wrong recommendations"), in P02 S1. P03's H1b ("Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams.") is presented as following "consequently" from H1a ("Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams in situations where the AI's top prediction is incorrect."), in P03 (meal carb replacement; MTurk; simulated AI).
  - A hypothesis about a trade-off between benefit and acceptability: H2 ("There will be a negative correlation between the self-reported acceptability of the interface and the performance of human+AI teams in situations where the AI's prediction is incorrect."), in P03. Reason: cognitive forcing adds effort, so people would over-rely less but like such interfaces less.
  - Per-condition expectations stated from theory and related work, not as numbered hypotheses: on demand as light cognitive forcing (engagement because requested), update as motivating engagement when the AI disagrees (curiosity), wait as letting the user form a hypothesis to check against the AI, in P03.
- **Applies when:** P01's integrated model fits when the study wants to explain why a manipulation changes reliance, not only whether it does. P02's direct hypotheses plus open RQs fit when the study tests whether an information display changes behaviour and explores other factors alongside it. P03's hypotheses fit when the study compares groups of interventions on the cases where the AI is wrong and expects a cost in acceptability. Each approach is seen in one paper.
- **Cautions:** P01 found no effect of explanations on trust (H4) and noted prior research shows this depends on many confounding factors (P01-7-08). Its choice of change in confidence over absolute level rests on an authors' hypothesis, not a test (P01-1-13). The model is tested with SEM (T-C6-03), which needs a matching analysis plan. In P02 S1, H1 was supported but H2 was rejected, so a chained hypothesis failed at its second link: calibrated trust did not bring better accuracy (P02-7-07, P02-7-09). Both S2 hypotheses were rejected (P02-7-10, P02-7-11). P03's chain also failed at its second link: H1a was supported but H1b was not, because CFF and SXAI did not differ over all instances (P03-7-10, P03-7-01). P03's H2 names "self-reported acceptability" but no single acceptability measure is defined; it was tested through four subjective items (P03-5-16, T-C5-10). P03's per-condition expectations were not tested as hypotheses and no within-category differences were found (P03-7-06).
- **Depends on / affects:** Requires T-C1-01; measures in T-C5-05, T-C5-07, T-C5-08 and T-C5-10; analysis in T-C6-02, T-C6-03, T-C6-04 and T-C6-06.
- **Agreement across papers:** Differ. P01 builds a mediator model with self-reported trust and confidence as mediators; P02 states direct hypotheses and open RQs, with trust as behaviour rather than a mediating belief; P03 states direct hypotheses on the wrong-advice cases plus a benefit-cost trade-off. P02 and P03 agree in an outcome: in both, a hypothesis chained to a supported first hypothesis was not supported.
- **Evidence:** P01-1-04, P01-1-05, P01-1-06, P01-1-07, P01-1-08, P01-1-09, P01-1-10, P01-1-11, P01-1-12, P01-1-13, P01-1-14, P01-7-08, P02-1-01, P02-1-02, P02-1-03, P02-1-04, P02-1-05, P02-1-06, P02-7-07, P02-7-09, P02-7-10, P02-7-11, P03-1-04, P03-1-05, P03-1-06, P03-1-08, P03-5-16, P03-7-01, P03-7-06, P03-7-10
- **Support:** 3 papers (P01, P02, P03); Reported (P03 acceptability measure link Inferred).

### T-C1-03: Deciding which kind of AI error the study is about

- **Decision it addresses:** Is the study about AI errors that humans could identify (systematic errors), errors the AI itself signals through low confidence, or only random errors?
- **Options seen in the papers:**
  - Focus on settings where a significant share of instances have systematic, identifiable AI errors, in P01 (hotel reviews; SVM). The authors argue that with only random errors the answer is "relatively simple": always rely if the AI is better on average, never if worse.
  - Focus on how reliable the AI is case by case, as signalled by its confidence: calibration "for cases where AI is more or less reliable", with instances sampled across AI confidence levels, in P02 S1 and S2 (income prediction; model accuracy 84%).
  - Design one systematic error type into a simulated AI: the AI misrecognises the image and suggests replacing the second-highest-carb ingredient, which the meal design makes a wrong choice; error type and prevalence are set by the researchers, in P03 (meal carb replacement; simulated AI, 75% accuracy).
- **Applies when:** P01's focus fits when the research question is about whether people can tell correct from incorrect advice. P02's focus fits when the AI has a calibrated confidence that tracks its chance of error (T-C2-06). P03's designed error fits when the study needs full control over which cases the AI gets wrong and how (T-C2-03).
- **Cautions:** Random errors still lower the reachable AoR, so "optimal AoR" (RSR = RAIR = 1) is likely only a theoretical goal (P01-8-08). In P02, low-confidence cases were also hard for humans, so human and AI errors were aligned and calibrated trust did not raise accuracy (P02-7-09, P02-7-12); P02 says results may differ where error boundaries are complementary (P02-8-06). P03's single designed error type means results concern one kind of mistake (visual misrecognition) (P03-2-15).
- **Depends on / affects:** Shapes instance selection in T-C2-02, the AI accuracy decision in T-C2-03 and the human-AI performance profile in T-C2-07.
- **Agreement across papers:** Differ. All centre on cases where the AI is wrong or likely to be wrong. P01 and P03 target systematic errors humans could spot (P03 designs them directly into a simulated AI), while P02 targets errors flagged by AI confidence; P02's results show those cases were also hard for humans, whereas in P03 humans without AI did better than AI-assisted groups on the wrong-advice cases (P03-7-02).
- **Evidence:** P01-1-02, P01-8-08, P02-2-10, P02-7-09, P02-7-12, P02-8-06, P03-2-03, P03-2-06, P03-2-15, P03-7-02
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C1-04: Checking whether an intervention benefits some participant groups more than others

- **Decision it addresses:** Whether to audit if the intervention helps some kinds of participants more, widening gaps between them (intervention-generated inequalities), and which individual difference to use.
- **Options seen in the papers:**
  - Audit by Need for Cognition (NFC): a four-item NFC questionnaire (the four items with the highest factor loading from Cacioppo et al., same subset as prior work) completed after the first block; participants split at the median into low and high NFC; performance and subjective ratings compared between groups, then the CFF vs SXAI effect tested separately within each group, with chi-square tests on decision types within groups, in P03 (meal carb replacement; MTurk; simulated AI). Stated as an audit, not a numbered hypothesis. Reason: high-NFC people are taken as the already privileged group, since prior work suggests they benefit more from complex interface features; NFC chosen over race or gender because the relevant variable is intrinsic cognitive motivation.
- **Applies when:** The intervention asks for extra cognitive effort, so its benefit may depend on how much people like to think. Seen only in P03.
- **Cautions:** In P03 the CFF benefit on wrong-advice cases held mostly for high-NFC participants (overall performance 0.02 vs 0.11, d = .57); low-NFC participants improved on carb source detection but not overall (P03-7-12). The subjective cost also appeared only in the high-NFC group (lower trust and preference, higher complexity with CFF) (P03-7-13). High-NFC participants did better at baseline (P03-7-11). The authors call this "a limited internal audit" (P03-8-04). A median split turns a continuous score into two groups; P03 gives no reason for the split (P03-4-12).
- **Depends on / affects:** Follows from T-C1-01; adds a moderator to T-C3-03; measured in T-C5-01's procedure; analysed with T-C6-02; see T-C7-03.
- **Agreement across papers:** Single paper; P01 and P02 do not audit by participant group.
- **Evidence:** P03-1-09, P03-3-13, P03-4-12, P03-5-17, P03-6-12, P03-7-11, P03-7-12, P03-7-13, P03-8-03, P03-8-04
- **Support:** 1 paper (P03); Reported.

## C2 Task scenario and materials

### T-C2-01: Choosing the task and data set

- **Decision it addresses:** Which decision task and which labelled data set to use.
- **Options seen in the papers:**
  - Binary text classification with a ground-truth data set: deciding whether a hotel review is deceptive or genuine, using the Ott et al. data set of 400 deceptive and 400 genuine reviews, where deceptive reviews were written by crowd workers (which gives the ground truth), in P01 (Prolific crowd workers; SVM advice). Both classes are equally distributed.
  - Binary prediction from tabular profiles with a public data set: predicting whether a person's annual income exceeds $50K from demographic and job information, using the 1994 Census Adult Data Set (UCI; 48,842 instances, 14 attributes; binary income above/below $50K as ground truth); the 8 most important attributes, chosen by Gradient Boosting Decision Tree feature importance, are both the model features and the profile shown to participants, in P02 S1 and S2 (MTurk workers).
  - Multi-choice task with researcher-defined ground truth: from a meal image, choose the ingredient highest in carbohydrates (list of about 10) and a low-carb replacement similar in flavour (list of roughly 10); "correct" is the optimal replacement in flavour similarity and carb reduction for the highest-carb ingredient, computed from a flavour database (FlavorDB); chance is about 1% for the overall decision and 10% for carb source detection, in P03 (MTurk; simulated AI). Reason: nutrition is approachable for laypeople, while experts such as judges and clinicians are hard and costly to reach.
- **Applies when:** A task with known ground truth is wanted and the participant pool is lay crowd workers. P01 notes deception detection of digital information is often done in online communities. P02 adds aids so lay people can reach performance near the AI's (T-C2-07). P03's choice fits when the study wants a domain lay people can reason about, and a task with two sub-decisions that can be scored separately (T-C5-09).
- **Cautions:** P01 and P02 give no reason for choosing their task (P01-2-01, P02-2-01). P01's task is hard: humans do only slightly better than chance, which makes appropriate reliance hard because discriminating good from bad advice needs domain knowledge (P01-8-01); P01's human accuracy was about 54-56% (P01-7-01). P01's measurement concept is limited to classification tasks (P01-8-03). P02's task is contrived: participants are not held responsible for outcomes, which P02 tries to offset with an outcome-based bonus (P02-8-02). P03 calls its single non-critical task a key limitation (P03-8-01), and does not say how meals or images were chosen or sourced (P03-2-05).
- **Depends on / affects:** Affects T-C2-02, T-C2-03, T-C2-07, T-C4-01, T-C5-09; see T-C7-01 and T-C7-03.
- **Agreement across papers:** Agree on a task with known ground truth and lay crowd workers. Differ in task form (binary in P01 and P02; two linked choices from about 10 options in P03), data type (text, tabular, images), source of ground truth (public data set vs researcher-built lookup), and in whether participants get domain-knowledge aids (chance column in P02 only).
- **Evidence:** P01-2-01, P01-2-02, P01-2-10, P01-7-01, P01-8-01, P01-8-03, P02-2-01, P02-2-02, P02-2-03, P02-2-04, P02-8-02, P03-2-01, P03-2-02, P03-2-05, P03-2-10, P03-2-18, P03-2-19, P03-8-01
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C2-02: Selecting the task instances shown to participants

- **Decision it addresses:** Which and how many instances each participant sees, and how they are balanced.
- **Options seen in the papers:**
  - Stratified sampling by confusion-matrix class: from a 32-review test set, four reviews from each class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant, in P01 (hotel reviews; SVM). Reason given: "to isolate the effects of discriminating AI advice" and to have a high-performing AI that still gives incorrect advice.
  - Stratified sampling by AI confidence level: the 50%–100% confidence range split into five bins of 10% each, with 8 trials randomly sampled from each bin per participant (40 trials), drawn from held-out data, in P02 S1 (S2 used the same setup) (income prediction; model accuracy 84%). Reason: the focus is calibration where the AI is more or less reliable; this increases cases where the AI was less certain and allows comparing across certainty levels.
  - Designed instances with a fixed number of wrong-advice cases: every meal has one ingredient with substantially more carbs than the rest, so the AI's designed error is a wrong choice; 26 questions in two blocks of 13, the first of each block a practice question dropped from analysis; six questions with incorrect AI predictions, three per block, in P03 (meal carb replacement; simulated AI).
- **Applies when:** P01's sampling fits when the study needs enough cases of correct and incorrect advice to compute reliance on each (T-C5-05). P02's sampling fits when the study tests calibration across AI confidence levels and treats confidence level as a within-participant factor (T-C3-01, T-C6-06). P03's design fits when the AI is simulated and the researchers can fix exactly which instances get wrong advice, and when conditions change between blocks.
- **Cautions:** The samplings set the accuracy participants experience below the model's overall accuracy in P01 (50%) and P02 (75%) (see T-C2-03; P02-2-11); in P03 the 75% is set directly (18 of 24 analysed questions correct, assuming practice questions had correct advice, which is not stated; P03-2-09). P01 does not say whether all participants saw the same 16 reviews or a fresh sample (P01-2-04), and does not report trial order (P01-5-06). P02 samples per participant and randomises the order of the 40 trials (P02-2-10, P02-5-06). In P02 the low-confidence trials were also hard for humans (P02-7-09). P03's description of order is ambiguous: positions of questions were fixed while the order of correct and incorrect questions was "randomized for each participant" (P03-5-04); the source of the meal images is not reported (P03-2-05). With six wrong-advice questions per participant, P03's key comparisons rest on few trials per person.
- **Depends on / affects:** Follows from T-C1-03; determines T-C2-03; enables T-C5-05 and T-C6-06; P03's blocks tie to T-C3-01.
- **Agreement across papers:** Agree on over-representing or fixing cases where AI advice is wrong or less reliable; differ in how (confusion-matrix class and sentiment, AI confidence bin, or designed meals), in number of trials (16, 40, 24 analysed plus 2 practice) and in reporting of order.
- **Evidence:** P01-2-03, P01-2-04, P01-3-07, P01-5-06, P02-2-06, P02-2-10, P02-2-11, P02-5-06, P02-7-09, P03-2-03, P03-2-04, P03-2-05, P03-2-08, P03-2-09, P03-5-04
- **Support:** 3 papers (P01, P02, P03); Reported (P03 75% consistency Inferred).

### T-C2-03: Setting the AI model and its accuracy in the study

- **Decision it addresses:** Which AI model to use, how accurate it is, and how accurate it is on the instances participants actually see.
- **Options seen in the papers:**
  - Real trained model with high overall accuracy, down-sampled to a fixed experienced accuracy: Support Vector Machine with 86% accuracy ("similar to the performance in related literature"), but "The down-sampled AI performance is 50 % for both conditions" because 8 of 16 shown reviews are TP/TN and 8 are FP/FN, in P01 (hotel reviews; crowd workers).
  - Real trained model with high overall accuracy, with experienced accuracy lowered by confidence-stratified sampling: full model 84% and partial model (without marital status) 83% on a reserved test set; AI accuracy on the experiment trials 75% in S1 and again in S2, in P02 (income prediction; MTurk).
  - Checking model calibration before showing confidence: P02 found its models' predicted probabilities matched outcome probabilities very well, in P02 (see T-C2-06).
  - Simulated AI with accuracy set by design: no machine learning model trained; 75% accuracy at recognising the highest-carb ingredient; suggestions generated from a lookup table of each ingredient's ten most flavour-similar replacements, with flavour similarity "F_AB = |A∩B| / |A∪B|" for flavour-molecule sets A and B, then ranked by the harmonic mean of flavour similarity and percent carb reduction, top four shown, in P03 (meal carb replacement; MTurk). Reasons: control over the type and prevalence of AI errors; Jaccard-style similarity because molecules the ingredients do not share also matter; harmonic mean to optimise both flavour and carbs.
- **Applies when:** P01's setup fits when the design needs equal numbers of correct and incorrect advice cases. P02's fits when sampling is by AI confidence and the AI should stay somewhat better than the participants (T-C2-07). P03's simulated AI fits when the study needs exact control over which errors occur and how often, and does not need a real model's behaviour.
- **Cautions:** P01 does not say on which data the 86% was computed (P01-2-05). With experienced AI accuracy at 50% and human accuracy near chance, the team did not beat the human in P01, so complementary team performance was not reached (P01-7-07). P02 names the Gradient Boosting Decision Tree only as the feature-selection model; the extraction notes the advice model's type is not named (P02-2-03). P02 reports a 70/30 train/trial split but gives accuracies "on a reserved 20% test set", an inconsistency (P02-2-06, P02-9-09). P03 gives no reason for the 75% level (P03-2-07), and a simulated AI's confidence values are not tied to real model probabilities (T-C2-06). Keep the overall and experienced accuracy apart when reporting.
- **Depends on / affects:** Follows from T-C2-02; relates to T-C1-03, T-C2-06 (calibration), T-C2-07 (human vs AI performance), T-C5-02 (what participants are told) and T-C5-06 (team performance compares against AI performance).
- **Agreement across papers:** P01 and P02 agree in reporting an overall model accuracy and a lower experienced accuracy caused by stratified sampling (86% to 50% in P01; 84% to 75% in P02). P03 differs: it uses no trained model and sets 75% directly, so overall and experienced accuracy are the same by design. P02 and P03 happen to share a 75% experienced accuracy, with humans below it in both (65% in P02, P02-7-08; 0.17 overall performance without AI in P03, P03-7-01).
- **Evidence:** P01-2-05, P01-2-06, P01-3-07, P01-7-07, P02-2-03, P02-2-06, P02-2-07, P02-2-08, P02-2-11, P02-2-12, P02-7-08, P02-9-09, P03-2-06, P03-2-07, P03-2-10, P03-2-11, P03-2-12, P03-7-01, P03-8-05, P03-9-09
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C2-04: Choosing the explanation technique

- **Decision it addresses:** Which kind of AI explanation to show, and whether explanations are the manipulation or part of all AI conditions.
- **Options seen in the papers:**
  - Local feature importance for text: LIME, with words highlighted by their computed influence on the AI's decision, showing direction of effect, and values split into three effect sizes following Lai et al., in P01 (hotel reviews; SVM). Chosen as the most common technique for textual data and "the most modern form of explanation to maximize the impact of our results".
  - Local feature contribution for tabular data: a bar chart of each attribute's contribution to the prediction, computed with the Shapley method; orange bars mean higher likelihood of income above 50K, blue bars higher likelihood below 50K, and a light blue bottom bar shows the base chance, in P02 S2 (income prediction; full model with prediction shown; 9 new participants). Described as a state-of-the-art local explanation technique.
  - Feature-based explanation for each suggestion, held constant across all AI conditions: for each of the top four replacements, estimated carb reduction and flavour similarity shown as bars, in P03 (meal carb replacement; simulated AI). Intended to be comparable to explanations from techniques such as SHAP. Here the manipulation is how and when the explanation is reached (T-C3-04), not the explanation itself.
- **Applies when:** P01 and P02 S2 fit when the study tests whether local explanations change reliance or trust calibration (LIME on text, Shapley contributions on tabular data). P03's fits when the study tests how people engage with a typical explanation and holds its content fixed.
- **Cautions:** Using only one explanation type limits generalisability (P01-8-02). P01 names counterfactual and global explanations as future work (P01-8-11). In P02 S2 the explanation did not change switching relative to baseline and switching stayed roughly constant across confidence levels; it did not improve accuracy, with "a reverse trend" (P02-7-10, P02-7-11). P02's possible reasons: inferring confidence from summed contributions may not be obvious without ML training; people may judge whether the top features are sensible; information overload; the specific visual design; the algorithm may not reflect prediction certainty (P02-7-10, P02-8-08). P02's explanation results rest on 9 new participants compared with non-concurrent groups (T-C3-01). In P03, explanations shown at once (SXAI) went with lower performance than no AI on wrong-advice questions (0.03 vs 0.18 overall) (P03-7-02). P03 states its results support prior work that proxy-task evaluations of simple explainable AI likely give more optimistic results than actual decision tasks (P03-7-14).
- **Depends on / affects:** Part of the manipulation in T-C3-02 (P01, P02); held constant in T-C3-03 (P03); shown through T-C2-05; an alternative to T-C2-06; its timing is in T-C3-04.
- **Agreement across papers:** Agree on the kind of technique (local, feature-based, chosen as common or comparable to state of the art). Outcomes differ: explanations raised RAIR in P01 (P01-7-02), did not change switching or accuracy in P02 S2, and in P03 immediately shown explanations left people following wrong advice more than people without AI. Task, measure, comparison groups and the role of the explanation (manipulated vs constant) differ, so this is not a direct conflict.
- **Evidence:** P01-2-07, P01-7-02, P01-8-02, P01-8-11, P02-2-15, P02-7-10, P02-7-11, P02-8-08, P03-2-13, P03-3-03, P03-7-02, P03-7-14
- **Support:** 3 papers (P01, P02 S2, P03); Reported.

### T-C2-05: Designing the interface and how advice is presented

- **Decision it addresses:** How the task, the AI's advice and any explanation appear on screen, and how the final decision is entered.
- **Options seen in the papers:**
  - Two-step interface adapted from Lai et al.: Step 1 shows the plain review ("Please determine if the review below is genuine or fake."); Step 2 shows "Now again but with the help of an AI.", the AI prediction ("The AI predicts that the below review is fake.") and, in the explanation condition, a colour scale from Fake to Genuine with highlighted words, in P01 (hotel reviews; crowd workers).
  - Advice as a plain statement without explanation, e.g. "the AI predicts that the review is fake", in P01's control condition.
  - Profile table with a "Chance" column: the eight attributes in a table with each value's chance out of 10 of income above $50K (ranges for continuous values shown on mouse hover), in P02 S1 and S2 (see T-C2-07).
  - Advice with a confidence statement in frequency form, "The model's prediction is correct N times out of 10 on individuals similar to this one", in P02 S1 (T-C2-06); with a bar-chart explanation in P02 S2 (T-C2-04).
  - Final decision as a choice between the participant's own and the model's prediction, taken automatically when the two agree (with-prediction conditions), in P02 S1.
  - A 10-second countdown on each trial before the submit button is enabled, "Encouraging participants to pay more attention in each decision", in P02 S1.
  - Study run on the authors' own website, reached from MTurk, in P02.
  - Image with two pull-down menus for the decision; AI shows the recognised ingredients ("The main ingredients on this plate are: ...") and the top four replacements with explanation bars; the second menu fills with the ten replacements for whichever ingredient the participant chose; condition-specific elements are a "See AI's suggestion" button (on demand), an "AI is processing the image" message for 30 seconds (wait) and a confidence line (uncertainty), in P03 (meal carb replacement; MTurk; simulated AI).
- **Applies when:** P01's and P02's interfaces fit a design with an initial decision before advice (T-C5-04); P02's choice format fits when the measure counts switches to the AI's prediction (T-C5-05). P03's interface fits when the advice-interaction procedure varies by condition (T-C3-04) while the advice content stays the same.
- **Cautions:** P01 gives no reason for its interface choices (P01-2-08). P01's advice shows only the predicted label; no AI confidence is reported as shown. P02 gives no reason for the choice format or the automatic final decision on agreement (P02-5-03, P02-5-04); because of it, agreement percentage includes trials where no choice was made (P02-5-09). P03 gives no reason for the pull-down format or the ingredient list (P03-2-02, P03-2-14). A forced delay appears in two papers with different purposes: P02's 10-second countdown is an attention aid in all conditions, P03's 30-second wait is a manipulation; P03 reports no time-on-task or click data to show how the delay or the on-demand button was used (P03-5-20).
- **Depends on / affects:** Implements T-C5-04, T-C3-02 and T-C3-04; shows T-C2-04 and T-C2-06; the chance column belongs to T-C2-07; the countdown relates to T-C4-03.
- **Agreement across papers:** P01 and P02 agree on showing an unaided decision step before AI information; P03 shows the AI's suggestion with the task in most conditions and uses an unaided step only in its update condition. They differ in what AI information appears (label only; label with confidence or explanation; ingredient list and ranked suggestions with explanation) and in how the final decision is taken (free revision in P01; choice between own and AI prediction in P02; menu selection in P03).
- **Evidence:** P01-2-08, P01-2-09, P02-2-04, P02-2-05, P02-2-13, P02-2-15, P02-2-16, P02-5-03, P02-5-04, P02-5-05, P02-5-09, P03-2-02, P03-2-14, P03-2-16, P03-2-17, P03-3-05, P03-3-07, P03-5-20
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C2-06: Showing the AI's confidence for each prediction

- **Decision it addresses:** Whether to show the AI's confidence with its advice, how to define it, in what format and on which cases.
- **Options seen in the papers:**
  - Not shown: advice is the predicted label only, in P01 (T-C2-05), in P02's without-confidence conditions, and in P03's conditions other than uncertainty.
  - Shown as a frequency on every trial: confidence defined as the model's predicted probability for the most likely outcome (50% to 100% for a binary prediction), stated as "The model's prediction is correct N times out of 10 on individuals similar to this one", where N is the confidence probability times 10, rounded, in P02 S1 (income prediction; MTurk; model accuracy 84%). Frequency form chosen "Like the chance number", which used frequencies because "prior work shows that people understand frequencies better than probabilities".
  - Shown as a percentage only when the AI is uncertain: "The AI is X % confident in its suggestion." (an example shows 87%), in P03's uncertainty condition (meal carb replacement; simulated AI). Reason: it captures another common approach in human-AI interfaces.
  - Calibration check before use: P02 checked that the models' predicted probabilities matched outcome probabilities, because some ML models are poorly calibrated, in P02.
- **Applies when:** P02's version fits when the study asks whether people can tell case by case when to trust the AI, and the model's probabilities are well calibrated. P03's version fits when confidence is one variant of a typical explainable AI interface rather than the focus of the study.
- **Cautions:** Showing confidence depends on calibrated probabilities; some models (e.g. SVM) do not meet this, possibly addressed by Platt Scaling or Isotonic Regression (P02-8-03). A numeric score may not be read meaningfully by all people, and confidence alone may not build a good mental model (P02-8-05). In P02 S1 showing confidence calibrated switching and agreement (P02-7-04, P02-7-07) but did not improve accuracy (P02-7-09). The effect was uneven: little difference at 50–80% confidence, lower trust below 60%, higher trust above 80% (P02-7-04). P03 does not report the criterion for "uncertain" or how the X values were set, and its AI was simulated (P03-2-17); its uncertainty condition did not differ from the plain explanation condition on any measure (P03-7-06).
- **Depends on / affects:** A manipulation in T-C3-02; needs the calibration check in T-C2-03; analysed in T-C6-06; compared with explanations (T-C2-04) in P02 S2.
- **Agreement across papers:** Differ. P02 shows a calibrated frequency on every trial and finds calibrated behaviour; P03 shows a percentage only on uncertain cases and finds no difference from explanation alone; P01 shows no confidence. Format, timing and analysis differ, so the outcomes cannot be compared directly.
- **Evidence:** P02-2-05, P02-2-08, P02-2-09, P02-2-13, P02-7-04, P02-7-07, P02-7-09, P02-8-03, P02-8-05, P03-2-17, P03-3-04, P03-7-06
- **Support:** 2 papers (P02, P03); Reported.

### T-C2-07: Setting human knowledge and performance relative to the AI

- **Decision it addresses:** How well participants should be able to do the task compared with the AI, and whether to give lay participants domain knowledge or knowledge the AI lacks.
- **Options seen in the papers:**
  - No knowledge aid, with humans near chance: P01's human accuracy was about 54-56% and the experienced AI accuracy 50%, in P01 (hotel reviews; crowd workers).
  - Design for comparable performance: P02 designed the task so lay participants could perform comparably to the AI, because setups where humans are much worse than the model (e.g. 87% vs 51% in Lai and Tan) by default reward reliance on the AI; humans reached 65% vs AI 75% on the trials, in P02 S1 (income prediction; MTurk).
  - Domain-knowledge aid: a "Chance" column giving, for each attribute value, the chance out of 10 of earning above $50K, from training-data percentages, to boost MTurk workers' domain knowledge (ecological validity); described as analogous to statistics experts know, while participants still have to combine single-attribute chances, in P02 S1 and S2. Training with feedback also aimed to boost domain knowledge (T-C5-03).
  - Making participants aware of knowledge the AI lacks: a partial model trained without marital status, participants told so, and the attribute marked "extra information for you", in P02 S1 (RQ2). The focus was on knowing to have more knowledge, not on an inferior model.
  - No knowledge aid, with a domain chosen to be approachable for lay people and humans well below the AI overall: overall performance without AI 0.17 vs AI 75%, but on the AI's designed errors humans without AI did better than AI-assisted groups (overall 0.18 vs 0.03 and 0.09; carb source 0.49 vs 0.08 and 0.27), in P03 (meal carb replacement; MTurk; simulated AI).
- **Applies when:** P02's comparable-performance design fits when the question is trust calibration rather than whether people follow a much better AI. As a deliberate design goal, seen only in P02; P01 and P03 are contrasting cases. P03's profile fits when the study wants the AI to be clearly better on average but wrong in ways humans can catch.
- **Cautions:** In P02 the chance numbers came from the same data the model was trained on, so human and AI error boundaries were largely aligned and there was no accuracy gain (P02-7-12). P02 asks future studies to characterise or control human performance and error-boundary alignment, not only overall performance (P02-8-07). The partial-model manipulation had no effect; the authors say the two models had similar accuracy (83% vs 84%) and the extra attribute may not have given enough advantage (P02-7-03). In P01, near-chance humans made appropriate reliance hard (P01-8-01; T-C7-01). In P03, human+AI teams still did worse than the AI alone (P03-7-03); P03 does not state the profile as a design goal.
- **Depends on / affects:** Linked to T-C2-01, T-C2-03, T-C5-03 and T-C7-01; the partial model is a factor in T-C3-02.
- **Agreement across papers:** Only P02 sets relative performance as a design goal; P01's near-chance humans are the kind of setup P02 tries to avoid (P01-8-01, P02-1-09). P03 differs from both: humans are far below the AI overall but, unlike in P02, their errors are not aligned with the AI's designed errors.
- **Evidence:** P01-2-06, P01-7-01, P01-8-01, P02-1-04, P02-1-09, P02-2-05, P02-2-07, P02-2-14, P02-7-03, P02-7-08, P02-7-12, P02-8-07, P03-2-01, P03-7-01, P03-7-02, P03-7-03
- **Support:** 1 paper as a design choice (P02), with P01 and P03 as contrast; Reported.

## C3 Experimental conditions

### T-C3-01: Choosing between- or within-subject design and assigning participants

- **Decision it addresses:** Whether each participant sees one condition or several, how they are assigned, and how a later condition is compared with earlier ones.
- **Options seen in the papers:**
  - Between-subject online experiment with two conditions and random assignment ("To control for internal validity"), with a within-participant sequence of two decisions per trial, in P01 (hotel reviews; Prolific crowd workers; SVM advice with or without LIME).
  - Between-subject factorial with a within-participant factor from instance sampling: 2x2x2 (confidence shown or not; prediction shown or not; full or partial model), 8 conditions, "we randomly assigned 9 participants to each condition"; AI confidence level (five bins, 8 trials each) varies within participant, in P02 S1 (income prediction; MTurk).
  - Adding one new condition later and comparing it with earlier groups: S2 ran a single explanation condition and combined it with two S1 conditions (no-info baseline and confidence; full model, prediction shown) as a 3-level factor, in P02 S2. The new group was recruited separately, with no random assignment across the three levels (Inferred).
  - Mixed between- and within-subject design with condition as both factors: each participant saw two of nine conditions, one per block of 13 questions, with a different condition randomly assigned to each block; not every participant saw both a CFF and an SXAI condition, so the data are unbalanced, in P03 (meal carb replacement; MTurk; simulated AI).
- **Applies when:** Between-subject assignment fits when the manipulation could carry over if a participant saw both conditions; P01 does not state this reason and gives no reason for the between-subject choice. P02's factorial fits when several display factors are explored together, and its within factor when the sampling variable (AI confidence) is of interest. P03's design fits when many conditions are compared and each participant can only take part briefly (about 15 minutes); it requires an analysis that handles repeated and unbalanced measures (T-C6-01, T-C6-02).
- **Cautions:** None of the papers reports the randomisation method (P01-3-06, P02-3-06; P03 says only "randomly", P03-3-10). In P01, assignment happened after the attention question (P01-5-01). P02 S2's comparison groups were not recruited at the same time or randomly assigned, so the three-level comparison is not a randomised one (P02-3-11). P03 does not say whether the order of the two conditions was counterbalanced (P03-3-11) and gives no reason for the design (P03-3-09); 12 participants who drew only unreported exploratory conditions were dropped (P03-3-12).
- **Depends on / affects:** Interacts with T-C5-04 (within-trial sequence) and T-C2-02 (confidence bins, blocks); affects T-C6-01, T-C6-02 and T-C6-06.
- **Agreement across papers:** Differ. P01 and P02 assign the main manipulation between subjects (P02 adding a within-participant confidence-level factor and, in S2, reusing S1 groups); P03 varies the condition both between and within participants.
- **Evidence:** P01-3-01, P01-3-05, P01-3-06, P01-5-01, P02-3-01, P02-3-05, P02-3-06, P02-3-09, P02-3-10, P02-3-11, P03-3-09, P03-3-10, P03-3-11, P03-3-12, P03-4-09
- **Support:** 3 papers (P01, P02, P03); Reported (P02 S2 lack of random assignment Inferred; P03 order counterbalancing unknown).

### T-C3-02: Defining the manipulation and the baseline condition

- **Decision it addresses:** What the treatment is, what it is compared with, and whether a no-AI condition is needed.
- **Options seen in the papers:**
  - AI advice without explanation as the baseline, AI advice plus feature-importance explanation as the treatment, in P01 (hotel reviews; crowd workers; SVM, LIME).
  - AI prediction with no further information ("no info") as the baseline and confidence shown as the treatment, in P02 S1; with two further factors, prediction shown vs blind delegation (T-C3-04) and full vs partial model (T-C2-07) (income prediction; MTurk).
  - Several information types in one factor: no info vs confidence vs explanation, in P02 S2.
  - No separate no-AI condition; human-alone performance is taken from the initial decision recorded before advice, in P01 and P02 (Inferred in both: only AI conditions are named, and human accuracy comes from the initial decision).
  - A separate no-AI condition (image and menus only) plus two comparison groups of conditions: simple explainable AI (explanation; uncertainty) as the comparison and cognitive forcing functions (on demand; update; wait) as the treatment; analysed first by group, then by condition within group; the no-AI group is compared with AI groups on the same wrong-advice questions, in P03 (meal carb replacement; MTurk; simulated AI). Explanation and uncertainty reflect common interface designs.
  - Running more conditions than reported: nine conditions run, three exploratory ones not reported, in P03.
- **Applies when:** P01 and P02 fit when the question is about the effect of information added on top of AI advice and the design already records an unaided decision (T-C5-04). P03's fits when the treatment is a way of interacting with the advice and the study needs to show whether AI help is worse than no help on the cases where the AI is wrong.
- **Cautions:** The human-alone baseline from an initial decision is measured inside the AI-assisted session, so it depends on the sequential setup and its side effects (T-C7-02). P02 ran S2 only with the full model and the prediction shown: model completeness had no effect in S1, and without the prediction participants could still work it out from the explanation bars (P02-3-09). P02's model-completeness factor had no effect (P02-7-03). P03 found no differences within either group of conditions (P03-7-06), and gives no reason for grouping conditions into categories (P03-3-08). P03 does not describe the three unreported conditions (P03-8-06).
- **Depends on / affects:** Uses T-C2-04, T-C2-05, T-C2-06 and T-C3-04; requires T-C5-04 for the human-alone baseline in P01 and P02; feeds T-C5-06, T-C6-02 and T-C6-06.
- **Agreement across papers:** P01 and P02 agree on AI advice without extra information as the baseline and on taking human-alone performance from the initial decision rather than a no-AI condition. P03 differs: it has a separate no-AI condition and an AI-with-explanation comparison group. Treatments differ (explanation in P01; confidence in P02 S1, confidence and explanation in P02 S2; advice-interaction procedures in P03).
- **Evidence:** P01-3-02, P01-3-03, P01-3-04, P01-2-09, P02-3-02, P02-3-03, P02-3-04, P02-3-09, P02-3-10, P02-5-10, P02-7-03, P03-3-01, P03-3-02, P03-3-03, P03-3-04, P03-3-08, P03-6-01, P03-6-02, P03-7-06, P03-8-06
- **Support:** 3 papers (P01, P02, P03); Reported (baseline and treatments) and Inferred (no no-AI condition in P01 and P02).

### T-C3-03: Controlling factors across conditions and using covariates

- **Decision it addresses:** Which factors to hold equal across conditions and whether to adjust for covariates or moderators.
- **Options seen in the papers:**
  - Hold material factors equal: same confusion-matrix and sentiment sampling and the same 50% experienced AI accuracy in both conditions, in P01 (hotel reviews; SVM).
  - Hold material factors equal: the same confidence-stratified sampling and 75% experienced AI accuracy in all conditions of S1 and in S2, in P02 (income prediction).
  - Hold material factors and advice content equal: the same 26 questions with three wrong-advice questions per block, and the same suggestion and explanation in every AI condition (on demand and wait show content identical to the explanation condition), in P03 (meal carb replacement; simulated AI).
  - Give feedback in all conditions so participants who do not see predictions still experience the AI's performance, in P02 S1.
  - Randomise trial order, in P02 S1; in P03 the order of correct and incorrect questions was "randomized for each participant" in wording that is ambiguous (P03-5-04).
  - Tailor instructions to the assigned condition, in P02 S1.
  - No covariates in the analysis: demographics were collected but not used in the reported models, in P01 (Inferred from the SEM, which contains only explanations, change in self-confidence, trust, RAIR and RSR), P02 (Inferred from ANOVAs that contain only the design factors and AI confidence level) and P03 (Inferred from mixed models with condition or category as fixed effect and participant as random effect).
  - An individual difference used as a moderator by splitting the sample rather than as a covariate: NFC median split, in P03 (T-C1-04).
- **Applies when:** Conditions should differ only in the manipulation.
- **Cautions:** P01 does not report trial order, so order is not shown to be controlled (P01-5-06). P02 does not say how instructions differed by condition or give a reason (P02-3-07). P02 S2's comparison groups were not concurrent (T-C3-01). P03 does not report whether condition order across blocks was counterbalanced (P03-3-11).
- **Depends on / affects:** Relies on T-C2-02 and T-C2-03; affects T-C6-02 and T-C6-03; moderator in T-C1-04.
- **Agreement across papers:** Agree on holding materials and AI accuracy equal across conditions and on using no covariates; P02 reports randomised trial order, P03 reports it ambiguously and P01 does not report it; only P03 uses a moderator split.
- **Evidence:** P01-3-07, P01-3-08, P01-5-06, P02-2-11, P02-2-12, P02-3-07, P02-3-08, P02-5-06, P02-6-01, P02-6-07, P03-2-08, P03-3-05, P03-3-07, P03-3-11, P03-3-13, P03-5-04, P03-6-03
- **Support:** 3 papers (P01, P02, P03); Reported (controlled materials, order, feedback) and Inferred (no covariates).

### T-C3-04: Choosing when and whether participants see the AI's advice (advice-interaction procedure)

- **Decision it addresses:** Whether participants see the AI's recommendation at all before the final decision, and if so when and how: at once, after their own decision, on request, after a delay, or not at all (blind delegation).
- **Options seen in the papers:**
  - Prediction shown after the participant's own decision: in P01 (all trials) and in P02 S1 (with-prediction conditions) and S2 (see T-C5-04).
  - Blind delegation: the prediction is hidden and the participant chooses whether to delegate to the AI, with feedback after every trial so the AI's performance is still experienced, in P02 S1 (without-prediction conditions; income prediction; MTurk). Reason: delegation without seeing the prediction happens in real cases (delegation beforehand, AI latency) and is "a stricter test of trust and trust calibration", following Bansal et al.
  - Shown immediately with the task: suggestion and explanation shown at once (P03's SXAI conditions), in P03 (meal carb replacement; MTurk; simulated AI).
  - On demand: advice hidden until the participant clicks "See AI's suggestion", in P03. Expected to be light cognitive forcing, since engagement follows an explicit request; related work suggests unsolicited contradicting advice may trigger reactance.
  - Update: initial decision without AI, then advice shown and the decision may be changed, used as a cognitive forcing condition, in P03. Expected to motivate engagement, especially when the AI disagrees; related work on anchoring.
  - Wait: "AI is processing the image" shown for 30 seconds before the advice, in P03. Expected to let the user form a hypothesis while waiting; prior work found a slow algorithm improved user accuracy.
- **Applies when:** P02's blind delegation fits when the study is about trust where people must decide to delegate before seeing the AI's output. P03's procedures fit when the study tests whether forcing more thought around the advice reduces overreliance. Blind delegation is seen only in P02; on demand and wait only in P03.
- **Cautions:** Switch percentage has a different denominator in the two P02 versions (disagreement trials vs all trials) (P02-5-08), so compare levels with care. In P02 S1 showing the prediction did not change switching (P02-7-02), and calibration by confidence held with and without the prediction (P02-7-06, P02-7-07). Blind delegation does not work with explanations that reveal the prediction (P02-3-09). In P03 the CFF group did better than SXAI on wrong-advice questions (overall 0.09 vs 0.03, d = .37; carb source 0.27 vs 0.08, d = .66) but not over all questions (0.33 vs 0.35, d = .03), was rated more complex, and still did worse than no AI on wrong-advice questions (P03-7-01, P03-7-02, P03-7-03, P03-7-07). The three CFF procedures did not differ from each other (P03-7-06). P03 reports no click or timing data, so how often on-demand advice was opened is unknown (P03-5-20). The benefit was concentrated in high-NFC participants (T-C1-04).
- **Depends on / affects:** A factor in T-C3-01 and T-C3-02; measured with T-C5-05; blind delegation relies on feedback in T-C5-03; the update procedure is T-C5-04 used as a treatment; costs measured in T-C5-10; see T-C7-02.
- **Agreement across papers:** Differ. P01 always shows advice after an initial decision; P02 varies whether the prediction is seen; P03 varies when and how it is seen. P02 and P03 both treat hiding or delaying the advice as a stricter or more demanding way of using the AI, but test it with different measures (switching vs overreliance on wrong advice).
- **Evidence:** P02-1-03, P02-3-03, P02-3-08, P02-3-09, P02-5-08, P02-7-02, P02-7-06, P02-7-07, P03-1-08, P03-3-03, P03-3-05, P03-3-06, P03-3-07, P03-5-20, P03-7-01, P03-7-02, P03-7-03, P03-7-06, P03-7-07
- **Support:** 3 papers (P01 as fixed procedure; P02 S1 and P03 as manipulations); Reported.

## C4 Participants

### T-C4-01: Recruiting participants and describing the sample

- **Decision it addresses:** Where to recruit, which eligibility criteria to set, and what to report about the sample.
- **Options seen in the papers:**
  - Crowd platform without reported eligibility criteria: Prolific, with no country, language, approval-rate or expertise criteria reported, in P01 (hotel review deception detection).
  - Crowd platform without reported eligibility criteria: Amazon Mechanical Turk, with participants brought to the authors' website and asked first for consent, in P02 S1 (income prediction). S2's platform is not stated; the paper says S2 "had the same setup as Experiment 1" (Inferred MTurk).
  - Crowd platform with minimal eligibility criteria: Amazon Mechanical Turk, adults residing in the United States, one participation per person, recruited in three batches, in P03 (meal carb replacement).
  - Demographics collected at the end and reported (age μ = 27.5, σ = 8.5; 46% male, 54% female; education levels), in P01.
  - Demographics reported as gender counts and age bins (S1: 19 women, 2 declined to state gender; 16 aged 18–29, 32 aged 30–39, 15 aged 40–49, 9 over 50), in P02.
  - Optional demographic survey at the beginning, completed by 191 of 199 (M_age = 37.09, SD = 10.74; 65.44% male; education levels), in P03.
- **Applies when:** The task is one lay people can do; P01 justifies crowd workers because deception detection of digital information is often done in online communities. P02 treats lay people as a proxy for experts ("human grounded evaluation") and boosts their domain knowledge (T-C2-07). P03 chooses a lay-friendly domain because experts are hard and costly to reach.
- **Cautions:** Crowd workers may limit generalisability; P01 suggests professional deception-detection services for future work (P01-8-06). P02 notes real experts would be desirable but are expensive (P02-8-01). P01 and P02 report no eligibility criteria (P01-4-02, P02-9-02); P03 reports only US residence and single participation, not language or approval rate (P03-9-02).
- **Depends on / affects:** Linked to T-C2-01 (task suits the pool) and T-C2-07; see T-C7-03.
- **Agreement across papers:** Agree: all three use crowd platforms with lay participants and name non-expertise as a limit or a cost-driven choice. Eligibility reporting is absent in P01 and P02 and partial in P03; demographics are collected at the end in P01 and at the start (optional) in P03.
- **Evidence:** P01-4-01, P01-4-02, P01-4-09, P01-5-17, P01-8-06, P02-2-16, P02-4-01, P02-4-03, P02-4-05, P02-4-08, P02-4-09, P02-8-01, P02-9-02, P03-2-01, P03-4-01, P03-4-02, P03-4-08, P03-5-18, P03-8-07, P03-9-02
- **Support:** 3 papers (P01, P02, P03); Reported (P02 S2 platform Inferred).

### T-C4-02: Deciding the sample size

- **Decision it addresses:** How many participants to recruit and how to justify it.
- **Options seen in the papers:**
  - Fixed number without justification: 200 participants, final N = 199 (Control = 100, Feature importance = 99), no power analysis, in P01 (two between-subject conditions; crowd workers).
  - Fixed number per cell without justification: 72 participants, 9 per condition across 8 conditions, in P02 S1; 9 participants in the single new condition of P02 S2; no power analysis or reason given (MTurk).
  - Fixed total without justification, with large exclusions: 260 recruited, 199 analysed after excluding 49 for poor-quality responses and 12 who saw only unreported conditions, no power analysis, in P03 (MTurk; two of nine conditions per participant).
- **Applies when:** None of the papers gives reasoning that could guide another study.
- **Cautions:** An effect on RSR seen in an earlier, smaller pretest by the same team was not significant in P01's larger sample (P01-4-03, P01-7-12), a sign that small pilots can mislead. Several key effects in P01 were at p = 0.05 or p < 0.1 (P01-7-02), so the study may be near the edge of its power; P01 does not discuss this. P02 has 9 participants per between-subject cell, and its S2 explanation results rest on 9 new participants (P02-4-02, P02-4-04). In P03 nearly a quarter of recruits were excluded (61 of 260) (P03-4-06), and with random per-block assignment the number per condition is not reported.
- **Depends on / affects:** Affects T-C6-02, T-C6-03, T-C6-05 and T-C6-06; exclusions in T-C4-03.
- **Agreement across papers:** Agree that none justifies its sample size; sizes differ widely (about 100 per condition in P01, 9 per condition in P02, 199 spread over two blocks each in P03).
- **Evidence:** P01-4-03, P01-4-05, P01-7-02, P01-7-12, P02-4-02, P02-4-04, P02-9-01, P03-4-03, P03-4-06, P03-4-07, P03-9-01
- **Support:** 3 papers (P01, P02, P03); Reported (P03 absence of justification Inferred).

### T-C4-03: Using attention and manipulation checks and excluding participants

- **Decision it addresses:** Which checks to include and on what grounds to exclude participants.
- **Options seen in the papers:**
  - Attention question at the start (state the colour of grass), in P01 (Prolific; hotel reviews).
  - Exclusion of participants who fail a check: one participant excluded in P01.
  - Checks for missing data and outliers before analysis (none found), in P01.
  - No checks or exclusions, with a 10-second countdown per trial before submission to encourage attention, in P02 S1 (MTurk; 40 trials).
  - No attention check; exclusion by a behavioural quality rule: 49 participants removed because, for more than 55% of the questions, they chose to replace an ingredient that was not on the plate (these participants also had accuracy of 0), in P03 (MTurk; meal carb replacement).
  - Exclusion for design reasons: 12 participants removed because they were assigned only to unreported exploratory conditions, in P03.
- **Applies when:** Online crowd studies where inattentive responses are a risk. P03's rule fits tasks where some answers are plainly impossible (choosing something not shown).
- **Cautions:** P01 states the exclusion reason inconsistently, as a "failed manipulation check" (p.12) and as a failed attention check (p.15), and no manipulation check is described (P01-4-04, P01-4-07). No exclusion criteria were set in advance in P01. P02 describes no attention checks, manipulation checks or exclusions in either experiment (P02-4-10, P02-9-03, P02-9-04). P03 gives no reason for its 55% cut-off and does not say whether it was set before data collection (P03-4-04); it describes no attention or manipulation check (P03-4-11, P03-9-04). Report the checks and the rule before data collection.
- **Depends on / affects:** Part of the procedure in T-C5-01; affects final N in T-C4-02; the countdown is part of T-C2-05.
- **Agreement across papers:** Differ: P01 uses an attention question and excluded one participant; P02 uses no checks and relies on a per-trial countdown; P03 uses no checks but excludes by a behavioural rule, removing far more participants (49 of 260).
- **Evidence:** P01-4-04, P01-4-06, P01-4-07, P01-4-10, P02-4-10, P02-5-05, P02-9-03, P02-9-04, P03-4-04, P03-4-05, P03-4-11, P03-9-03, P03-9-04
- **Support:** 3 papers (P01, P02, P03); Reported (P03 absence of attention check Inferred).

### T-C4-04: Setting payment and performance incentives

- **Decision it addresses:** How much to pay and whether to reward correct decisions.
- **Options seen in the papers:**
  - Base payment plus a per-correct-decision bonus: 5.83 Euro base plus 12 Cents for every correct decision, with training classifications not counted, "To incentivize the participants", in P01 (Prolific; 16 two-step trials).
  - Base payment plus reward and penalty on the final decision: $3 base, +5 cents if the final prediction is correct, −2 cents if wrong; average bonus $1.16, average total $4.16 for a half-hour experiment, in P02 S1 (MTurk; 40 trials). Reason: to improve ecological validity and because "Prior research showed that such a reward design is effective in motivating participants to optimize the decision outcome"; P02 also uses it to offset the contrived task (P02-8-02).
  - Base payment plus a prize for the top performer: $2.5 for a study of about 15 minutes (estimated $10 per hour), and a $3 bonus to the top performer of each batch, "to motivate participants to perform well", in P03 (MTurk; 26 questions).
- **Applies when:** The study wants participants to try to be accurate.
- **Cautions:** P01 does not say whether the bonus is paid on the initial decision, the final decision or both (P01-4-08). In a two-step design this matters, because it changes what participants are motivated to get right at each step. P02 states the bonus is on the final prediction (P02-4-06). P02 S2's payment is not reported separately (P02-4-07). P03's top-performer prize rewards few participants and does not say how performance was ranked (P03-4-10).
- **Depends on / affects:** Interacts with T-C5-04.
- **Agreement across papers:** Agree on base pay plus a performance bonus; differ in form (per-correct bonus in P01; reward and penalty per final decision in P02; one prize per batch in P03).
- **Evidence:** P01-4-08, P02-4-06, P02-4-07, P02-8-02, P02-9-05, P03-4-09, P03-4-10, P03-9-05
- **Support:** 3 papers (P01, P02, P03); Reported.

## C5 Measurement and data collection

### T-C5-01: Ordering the study procedure

- **Decision it addresses:** In what order participants go through checks, instructions, training, main trials and questionnaires.
- **Options seen in the papers:**
  - Attention question → random assignment → introduction to the task and to the AI (with or without explanations) → two training tasks with feedback → 16 main two-step tasks → trust questionnaire and demographics, in P01 (hotel reviews; Prolific).
  - Accept on MTurk → experimental website → consent → instructions tailored to condition (goal of the task, how to read the profile table) → 20 training trials with feedback → told own and model's accuracy for the last 10 training trials → 40 task trials with feedback → demographic survey, in P02 S1 (income prediction). S2 used the same setup; its training is not separately described.
  - Consent and instructions (with optional demographics at the beginning) → block 1 of 13 questions in one randomly assigned condition, starting with a practice question → questionnaire on the block → NFC questionnaire → block 2 of 13 in a different condition → questionnaire on the block, in P03 (meal carb replacement; MTurk).
- **Applies when:** P01's order fits when trust is measured once, about the AI advisor as a whole, after all trials. P02's fits when trust is read from behaviour within trials, so no post-task trust questionnaire is needed. P03's fits when each participant meets two conditions and subjective ratings are needed for each.
- **Cautions:** None of the papers gives reasons for the order (P01-5-01, P02-5-01, P02-5-07, P03-5-01). Measuring trust only at the end gives one value per participant and no change over trials. P02 S2's training details are not described (P02-5-14). In P03 the NFC questionnaire sits between the two blocks, after one condition has been experienced (P03-5-17).
- **Depends on / affects:** Contains T-C4-03, T-C5-02, T-C5-03, T-C5-04, T-C5-08, T-C5-10 and the NFC measure in T-C1-04.
- **Agreement across papers:** Agree on instructions before the main trials. Differ in training (2 trials, 20 trials, or one practice question per block), feedback during main trials (P02 only), when subjective measures are taken (once at the end in P01; per block in P03; none in P02) and when demographics are asked (end in P01 and P02; start in P03).
- **Evidence:** P01-5-01, P01-5-17, P02-4-08, P02-5-01, P02-5-02, P02-5-03, P02-5-07, P02-5-14, P03-5-01, P03-5-02, P03-5-17, P03-5-18
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C5-02: Deciding what participants are told about the AI's performance

- **Decision it addresses:** Whether to tell participants how accurate the AI is, and what else to tell them about the AI.
- **Options seen in the papers:**
  - General intuition only: participants given "a general intuition of the AI but not with specific performance information", in P01 (SVM 86% overall, 50% on shown reviews).
  - Accuracy from training plus per-trial feedback: after 20 training trials participants were told their own and the model's accuracy for the last 10 training trials, and after each task trial whether they and the model were correct; no overall accuracy figure was given, in P02 S1 (model 84% overall, 75% on trials).
  - Telling participants what the AI does not use: partial-model participants were told the model did not consider marital status, in P02 S1.
  - Not reported: P03 does not say whether the AI's 75% accuracy was disclosed; only the uncertainty condition showed per-item confidence, and only on uncertain cases, in P03 (meal carb replacement; simulated AI).
- **Applies when:** P01 gives no reason. P02's approach fits when participants should learn the AI's accuracy, including for different cases, from experience.
- **Cautions:** When the overall and experienced accuracy differ (86% vs 50% in P01), any stated figure could mislead; P01 avoided giving one but does not say this was the reason. In P02 only experienced figures were given, and the experienced accuracy (75%) is below the test accuracy (84%) (P02-2-11, P02-9-10). P03's gap (P03-9-10) leaves unclear what participants expected of the AI.
- **Depends on / affects:** Related to T-C2-03, T-C2-07 and T-C5-03.
- **Agreement across papers:** Differ: P01 gave no performance information; P02 gave accuracy over training trials and per-trial correctness feedback; P03 does not report it. None states the model's overall accuracy to participants.
- **Evidence:** P01-5-02, P01-2-05, P01-2-06, P02-2-11, P02-2-14, P02-5-02, P02-9-10, P03-2-17, P03-9-10
- **Support:** 3 papers (P01, P02, P03); Reported (P03 not reported).

### T-C5-03: Providing training and feedback

- **Decision it addresses:** Whether to give practice trials, and whether to give feedback in practice and in the main trials.
- **Options seen in the papers:**
  - Two training tasks with feedback, to familiarise participants with the task, the AI and, by condition, its explanations; training not counted in results; no feedback during the main tasks, in P01 (hotel reviews; crowd workers).
  - Twenty training trials, each followed by the actual income category, the AI's prediction and, in with-confidence conditions, the AI's confidence; then an accuracy summary; feedback after each of the 40 main trials on whether participant and model were correct, in P02 S1 (income prediction; MTurk). Reasons: so participants could learn from feedback and assess the AI's accuracy for different cases, to boost domain knowledge, and so that participants without visible predictions still experience the AI's performance.
  - One practice question at the start of each block, discarded from analysis, and no other training reported, in P03 (meal carb replacement; MTurk). Reason: to help participants get familiar with a new design (each block has a different condition). Feedback during the task is not reported.
- **Applies when:** P01's approach fits when the study wants participants to understand the interface but not to learn the AI's accuracy from outcome feedback during the main trials. P02's fits when participants should learn from outcomes when the AI is right, and when predictions are hidden (T-C3-04). P03's per-block practice fits when conditions change within a session.
- **Cautions:** P01 gives no reason for withholding feedback in main trials (P01-5-04). With only two training tasks, participants see little of the AI before the main trials; P03 gives even less (one question per block). P02 S2's training is not separately described (P02-5-14). P03 does not say whether participants got feedback (P03-5-03, P03-9-11). None of the papers tests the effect of feedback itself.
- **Depends on / affects:** Related to T-C5-02, T-C2-03, T-C2-07 and T-C3-04.
- **Agreement across papers:** Differ: P01 gives two practice trials and no feedback in the main trials; P02 gives 20 practice trials and feedback throughout; P03 gives one practice question per block and does not report feedback. All three drop practice trials from analysis.
- **Evidence:** P01-5-03, P01-5-04, P02-3-08, P02-5-02, P02-5-03, P02-5-14, P02-9-11, P03-2-04, P03-5-02, P03-5-03, P03-6-13, P03-9-11
- **Support:** 3 papers (P01, P02, P03); Reported (P03 feedback not reported).

### T-C5-04: Recording an initial decision before AI advice

- **Decision it addresses:** Whether participants decide alone first and then see the AI advice (sequential, judge-advisor style), or see the advice straight away, and whether the initial decision is a measure or a treatment.
- **Options seen in the papers:**
  - Sequential two-step trial with free revision: read the review without AI advice, classify it and rate confidence; then see the AI advice (with or without explanation); then may change the decision and rate confidence again, in P01 (hotel reviews; crowd workers; 16 trials). Reason: following the judge-advisor system paradigm, to keep track of how the human would have decided without advice; "For the AoR measurement concept, sequential task processing is essential".
  - Sequential trial with a choice: (1) own prediction, (2) AI information per condition, (3) choose own or model's prediction as final, taken automatically when they agree in with-prediction conditions, (4) feedback, in P02 S1 (income prediction; MTurk; 40 trials in random order); S2 used the same setup. No reason given.
  - Initial decision as one treatment condition only ("update"): participants decide without AI, then see advice and may update; other AI conditions show advice without an initial decision, and a separate no-AI condition supplies human-alone performance, in P03 (meal carb replacement; MTurk; simulated AI). Reason: expected to motivate engagement with the advice (T-C3-04).
- **Applies when:** P01 and P02: the reliance measure needs the unaided decision (T-C5-05), or the study has no separate no-AI condition (T-C3-02); in P02 it supplies human-alone accuracy and the disagreement trials used by switch percentage. P03: the study tests whether deciding first reduces overreliance, and measures human-alone performance in its own condition.
- **Cautions:** The sequential setup changes the task: deciding first may prepare people mentally, may reduce over-reliance, and may cause anchoring; it may not be possible in real settings, so the measure is "an approximation of real human behavior" (P01-8-04). P01 suggests anchoring may explain its low RAIR (29.59% in control) (P01-7-04). P01 does not report trial order (P01-5-06); P02 randomised it (P02-5-06). P02 uses the same sequence without discussing these side effects (P02-5-03). P03 does not report whether initial decisions in the update condition were recorded or analysed (P03-5-19), and update did not differ from the other CFF conditions (P03-7-06). See T-C7-02 for alternatives.
- **Depends on / affects:** Required by T-C5-05 (P01, P02 measures), T-C5-06, T-C5-07 and T-C5-09 in P01 and P02; supports T-C3-02; a treatment in T-C3-04; see T-C7-02; interacts with T-C4-04.
- **Agreement across papers:** P01 and P02 agree on recording an unaided decision first on every trial as a measurement device, and differ in the final step (free revision with confidence ratings in P01; choice between own and AI prediction in P02); only P01 gives a reason. P03 differs: it uses the same sequence as an intervention in one condition, which matches P01's warning that deciding first may reduce over-reliance.
- **Evidence:** P01-3-05, P01-5-05, P01-5-06, P01-7-04, P01-8-04, P02-5-03, P02-5-04, P02-5-06, P02-5-08, P02-5-10, P03-1-08, P03-3-06, P03-5-19, P03-7-06
- **Support:** 3 papers (P01, P02, P03); Reported (P03 recording of initial decisions not reported).

### T-C5-05: Choosing a reliance measure

- **Decision it addresses:** How to measure whether people relied on the AI when they should and not when they should not.
- **Options seen in the papers:**
  - Case-based reliance outcomes from the initial decision, the advice and the final decision: correct AI reliance (CAIR), incorrect self-reliance (under-reliance), correct self-reliance (CSR), incorrect AI reliance (over-reliance), in P01 (binary classification; sequential trials).
  - Relative AI reliance: "Relative AI reliance (RAIR) = Σ_{i=0}^{N} CAIR_i / Σ_{i=0}^{N} CA_i" (Eq. 1). CAIR_i is one if the original human decision was wrong, the AI recommendation was correct and the decision after the recommendation is correct; CA_i is one if the original human decision was wrong and the AI advice was correct, regardless of the final decision. In P01.
  - Relative self-reliance: "Relative self-reliance (RSR) = Σ_{i=0}^{N} CSR_i / Σ_{i=0}^{N} IA_i" (Eq. 2). CSR_i is one if the initial human decision was correct, the AI advice was incorrect and the decision after advice is correct; IA_i is one if the initial human decision was correct and the AI advice was incorrect. In P01.
  - Two-dimensional metric: "Appropriateness of Reliance (AoR) = (RSR; RAIR)" (Eq. 3), each between 0 and 1; RSR = RAIR = 1 is "optimal AoR". In P01.
  - Switch percentage: "Percentage of trials in which the participant used the AI's prediction as final." With the prediction shown, the percentage of trials using the AI's prediction among trials where participant and AI disagreed; with the prediction hidden, the percentage of trials in which participants chose to delegate to the AI among all trials. Treated as a stricter measure of trust because it counts only disagreements that require an intentional switch, in P02 S1 and S2 (income prediction; MTurk).
  - Agreement percentage: percentage of trials in which the final prediction agreed with the AI's, including automatically agreed trials, used in prior research, in P02 S1 and S2.
  - Calibration read by splitting switch and agreement percentages by AI confidence level (T-C6-06), in P02.
  - Overreliance without an initial decision: "Percentage of agreement with the AI when the AI made incorrect predictions"; with human error, "Percentage of incorrect decisions (different from AI's suggestion) when the AI made incorrect predictions"; each decision on a wrong-advice question classed as overrely, human error or correct, for the overall decision and for carb source detection separately, in P03 (meal carb replacement; MTurk; simulated AI; six wrong-advice questions per participant).
- **Applies when:** P01's measure fits when the task is classification, the design records an initial decision, and the instance set contains both cases where the human is wrong and the AI right and cases where the human is right and the AI wrong. P02's measures fit when the study is about trust calibration across AI confidence levels rather than split by AI correctness; switch percentage also works with blind delegation (T-C3-04). P03's measure fits when there is no initial decision in most conditions, the AI's wrong cases are known by design, and the task has more than two options so that wrong answers can differ from the AI's.
- **Cautions:** In P01, cases where the initial decision and AI advice agree are excluded, because reliance cannot be identified there; cases where the final decision differs from both are also outside the measure (P01-5-07, P01-8-07). Optimal AoR is likely only a theoretical goal (P01-8-08). P01's concept is limited to classification (P01-8-03). Keeping RAIR and RSR apart matters: in P01 explanations raised RAIR but did not change RSR, which the authors read as RAIR not rising simply through relying more (P01-7-02, P01-7-03). P02's switch percentage counts switches without splitting by whether the AI was correct, so calibration only shows through the confidence-level split (P02-5-08, P02-7-04). P02's agreement percentage includes trials agreed from the start, so it mixes initial agreement with switching (P02-5-09). The two switch-percentage definitions use different denominators (P02-5-08). P03's overreliance counts agreement with wrong advice without knowing whether the person would have chosen the same alone, and covers only the wrong-advice side, so under-reliance on correct advice is not measured (P03-5-09). In P03, CFF lowered overreliance on carb source detection (0.64 vs 0.48) but not on the overall decision (0.30 vs 0.26, n.s.) (P03-7-04, P03-7-05).
- **Depends on / affects:** P01's and P02's measures require T-C5-04; all depend on T-C2-02; defined by T-C1-01; analysed in T-C6-01, T-C6-02 and T-C6-06; related to T-C5-06 and T-C5-08.
- **Agreement across papers:** Differ. P01 and P02 build their main measure on disagreement between the initial decision and the AI (P01 excludes agreement cases; P02's switch percentage with prediction shown counts only disagreements); P03 uses no initial decision. P01 and P03 split by whether the AI was correct (P01 also by whether the human was), while P02 splits by AI confidence level and calls the measure trust. P01 and P03 both name over-reliance as following incorrect AI advice, but P01 measures it relative to the human's initial correct decision (RSR) and P03 as raw agreement on wrong-advice cases.
- **Evidence:** P01-5-07, P01-5-08, P01-5-09, P01-5-10, P01-7-02, P01-7-03, P01-8-03, P01-8-07, P01-8-08, P02-5-08, P02-5-09, P02-7-04, P03-1-02, P03-5-09, P03-5-10, P03-5-11, P03-7-04, P03-7-05
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C5-06: Judging appropriate reliance by team performance

- **Decision it addresses:** How to decide whether the human-AI team reached appropriate reliance or did better than the human and the AI alone.
- **Options seen in the papers:**
  - Performance-based state: "Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} the performance after AI advice, P_H the human's own performance and P_AI the AI's performance, in P01 (following Talone and Wang and Yin).
  - Condition linking the reliance metric to complementary team performance: "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), where IA is the number of instances where the human is initially correct and gets incorrect advice and CA the number where the human is initially incorrect and gets correct advice; "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." In P01.
  - Comparing AI-assisted accuracy with AI accuracy and with human accuracy, across AI confidence levels, without a formal state definition: the difference between AI-assisted and AI accuracy is analysed, in P02 S1 (income prediction; MTurk).
  - Comparing AI-assisted groups with a no-AI group and with the AI's set accuracy, over all questions and on wrong-advice questions, without a formal state definition, in P03 (meal carb replacement; MTurk; simulated AI 75%).
- **Applies when:** P01's state fits when the study wants a yes/no judgement of whether the team beat both the human and the AI. P02's comparison fits when the question is whether the team gains in particular confidence ranges. P03's fits when human-alone performance comes from a separate no-AI group (T-C3-02).
- **Cautions:** AR here is about performance only, not ethics (P01-8-09). In P01 the team was not significantly better than the human, so AR was not reached; "Further means would be necessary to reach AR." (P01-7-07). The result depends on the experienced AI accuracy (50% in P01; T-C2-03) and on task difficulty (T-C7-01). In P02 S1, AI-assisted predictions were not more accurate than the AI alone, even at low confidence, and humans were less accurate than the AI at every confidence level (P02-7-09); the authors attribute this to aligned error boundaries (P02-7-12). In P03, AI help raised performance over no AI on all questions, but on wrong-advice questions the no-AI group did best, and human+AI teams did worse than the AI alone (P03-7-01, P03-7-03).
- **Depends on / affects:** Requires T-C5-05, T-C5-09, and either T-C5-04 (P01, P02) or a no-AI condition (P03, T-C3-02); compared in T-C6-02; linked to T-C2-07 and T-C7-01.
- **Agreement across papers:** Agree that no study's team beat both the human and the AI; differ in the reason given (near-chance humans and 50% experienced AI accuracy in P01; aligned human and AI errors in P02; heuristic overreliance on the AI in P03) and in whether a formal AR state is defined (P01 only).
- **Evidence:** P01-5-11, P01-5-12, P01-7-07, P01-8-09, P02-5-11, P02-7-09, P02-7-12, P03-1-01, P03-6-02, P03-7-01, P03-7-03
- **Support:** 3 papers (P01, P02, P03); Reported.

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
  - Accuracy, used because both classes are equally distributed; human accuracy from the initial decisions over all 16 instances and AI-assisted accuracy from the revised decisions, in P01 (balanced binary classification).
  - Accuracy of three predictions per trial: the participant's own before AI information, the AI's, and the final AI-assisted one; plus the difference between AI-assisted and AI accuracy, analysed by AI confidence level, in P02 S1 and S2 (income prediction).
  - Several performance measures for a two-part decision, reported over all questions and separately for wrong-advice questions: overall performance ("Percentage of top replacements, including the correct ingredient to be replaced and the top replacement for it"), carb source detection performance ("Percentage of correct selections of ingredients to be replaced"), carb reduction ("Percentage of carbohydrate reduction with respect to replaced ingredients") and flavor similarity ("Percentage of flavor similarity with respect to replaced ingredients"), in P03 (meal carb replacement; chance about 1% overall, 10% carb source).
- **Applies when:** P01 and P02: the design records both the initial and the final decision; P01 uses accuracy because classes are balanced. P03: the decision has parts that can be scored separately and graded outcomes (carb reduction, flavour), and human-alone performance comes from a no-AI group.
- **Cautions:** P01 describes accuracy as "the percentage of correctly classified images" although the stimuli are text reviews, a reporting inconsistency (P01-5-16). Accuracy may not suit imbalanced classes; P01's reason for using it is the balance. The P02 extraction gives no reason for using accuracy and no class balance on the trials (P02-5-10). P03 gives no reasons for its measures (P03-5-05 to P03-5-08); in P03 results differed by measure (e.g. CFF lowered overreliance on carb source detection but not on the overall decision, P03-7-04, P03-7-05), so the choice of measure matters.
- **Depends on / affects:** P01 and P02 require T-C5-04; used in T-C5-06 and T-C6-02.
- **Agreement across papers:** P01 and P02 agree on accuracy of the initial and final decisions; P02 also reports AI accuracy on the trials and breaks results down by AI confidence level. P03 differs: several partial and graded measures, split by whether the AI was correct, with no initial decision in most conditions.
- **Evidence:** P01-2-10, P01-5-16, P02-5-10, P02-5-11, P02-7-08, P03-2-18, P03-2-19, P03-5-05, P03-5-06, P03-5-07, P03-5-08, P03-7-04, P03-7-05
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C5-10: Measuring the subjective cost of an intervention (preference, workload, complexity)

- **Decision it addresses:** Whether and how to measure what an intervention costs the user (how much they like it, how demanding and how complex it feels), alongside its effect on performance.
- **Options seen in the papers:**
  - Single 5-point Likert items after each block (1 = Strongly disagree to 5 = Strongly agree): preference, "I would like to use this system frequently."; mental demand, "I found this task difficult."; system complexity, "The system was complex."; together with trust (T-C5-08), in P03 (meal carb replacement; MTurk; simulated AI; two conditions per participant).
  - Relating these ratings to performance by correlation, separately for questions where the AI was correct and incorrect, to test the trade-off hypothesis H2, in P03 (T-C6-02).
- **Applies when:** The intervention is expected to help performance by adding effort, so acceptance may suffer (T-C1-02). Seen only in P03.
- **Cautions:** H2 refers to "self-reported acceptability", but no single acceptability measure is defined; the link to these four items is inferred from the analysis (P03-5-16). The items are single items with no reported source or reliability. In P03, CFF was rated more complex than SXAI (2.95 vs 2.64), but preference and mental demand did not differ between CFF and SXAI (P03-7-07); trust and preference were negatively correlated with performance on wrong-advice questions (P03-7-08). The cost was found only among high-NFC participants (P03-7-13). P03 warns that systems using cognitive forcing may see less adoption and suggests applying it adaptively (P03-8-02).
- **Depends on / affects:** Follows from T-C1-01 and T-C1-02; placed in T-C5-01; analysed in T-C6-02; see T-C1-04 and T-C7-03.
- **Agreement across papers:** Single paper; P01 and P02 measure no subjective cost.
- **Evidence:** P03-1-06, P03-1-07, P03-5-12, P03-5-14, P03-5-15, P03-5-16, P03-7-07, P03-7-08, P03-7-13, P03-8-02
- **Support:** 1 paper (P03); Reported (acceptability link Inferred).

## C6 Analysis

### T-C6-01: Choosing the unit of analysis and handling repeated trials

- **Decision it addresses:** Whether to analyse at the trial or participant level, and how to treat many trials per participant.
- **Options seen in the papers:**
  - Aggregate trials per participant: per-participant ratios (RAIR, RSR) and a sum (change in confidence), analysed at participant level (N = 199), with no trial-level or mixed model, in P01 (16 trials per participant; between-subject).
  - Aggregate trials per participant and per AI confidence level, keeping confidence level as a within-participant factor: degrees of freedom F(1, 64) for between factors and F(4, 256) for confidence-level effects in S1, and F(2, 24) and F(8, 96) in S2, imply a mixed (repeated-measures) ANOVA on per-participant percentages per confidence level, in P02 (40 trials, 8 per confidence bin).
  - Mixed-effects models with participant as a random effect, because each participant saw two conditions so measurements were not independent, and because mixed models handle the imbalance; whether the outcome was entered per trial or per participant-block is not stated, in P03 (two blocks of 12 analysed questions; six wrong-advice questions per participant).
  - Decision as the unit for distributions of decision types: chi-square tests on decisions on wrong-advice questions (N = 663, Inferred to be a decision count), in P03.
- **Applies when:** P01's and P02's aggregation fits when the measures are defined as ratios, sums or percentages over trials (T-C5-05, T-C5-07); P02's version fits when a trial-level property (AI confidence) is a factor. P03's mixed models fit when participants contribute to more than one condition and the data are unbalanced.
- **Cautions:** None of the papers clearly states its unit of analysis. P01 and P02 are inferred, in P01 from its formulas and SEM sample size (P01-6-03, P01-6-04), in P02 from degrees of freedom (P02-6-05, P02-6-06, P02-9-12, P02-9-13); P03 states the random effect but not the unit (P03-6-10, P03-9-12). Per-participant ratios rest on few cases: with 16 trials in P01, only some fall into the CA or IA denominators; in P02 each confidence level has 8 trials per participant, and switch percentage with prediction shown counts only disagreement trials (P02-5-08); in P03 each participant has six wrong-advice questions. P03's chi-square tests treat decisions as independent although several come from the same participant; the paper does not discuss this.
- **Depends on / affects:** Follows from T-C5-05, T-C5-07 and T-C3-01; affects T-C6-02, T-C6-03 and T-C6-06.
- **Agreement across papers:** Differ. P01 and P02 aggregate trials to the participant level with no trial-level model (P02 keeping a within-participant factor); P03 models participant as a random effect and also runs decision-level tests. Only P03 states how it handled repeated measures.
- **Evidence:** P01-6-03, P01-6-04, P02-5-08, P02-6-05, P02-6-06, P02-9-12, P02-9-13, P03-6-03, P03-6-09, P03-6-10, P03-9-12, P03-9-13
- **Support:** 3 papers (P01, P02, P03); Inferred (P01, P02, P03 unit), Reported (P03 random effect).

### T-C6-02: Comparing conditions and comparing team with human and AI

- **Decision it addresses:** Which tests to use for differences between conditions and for judging whether the team beat the human or AI.
- **Options seen in the papers:**
  - t-tests "after controlling for normality" between conditions on RAIR, RSR, change in confidence and accuracies, in P01 (two between-subject conditions).
  - Comparing the human-to-AI-assisted accuracy difference between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02), and comparing AI-assisted accuracy with human accuracy and down-sampled AI performance to judge CTP/AR, in P01.
  - Factorial ANOVAs: a four-factor ANOVA (confidence × prediction × model completeness × model confidence level) on switch percentage, with ANOVAs on agreement percentage and AI-assisted accuracy and an analysis of the difference between AI-assisted and AI accuracy, in P02 S1 (8 between-subject conditions plus within-participant confidence level).
  - ANOVA with a 3-level information factor and its interaction with confidence level, followed by Tukey's HSD post-hoc test between the three levels, on switch percentage; the same factor tested on agreement percentage and AI-assisted accuracy, in P02 S2.
  - Analysis of variance with mixed-effects models (category or condition fixed, participant random), first by category (no AI, SXAI, CFF), then within categories; post-hoc Student's t-tests with Holm-Bonferroni correction; marginal means with standard errors; Cohen's d computed with the random effect taken into account (following Westfall et al.); fractional denominator degrees of freedom from unbalanced data, in P03 (meal carb replacement; mixed design).
  - Restricting the analysis to the questions where the AI was wrong and comparing AI groups with the no-AI group on the same questions, in P03.
  - Chi-square tests comparing the distribution of decision types (overrely, human error, correct) between categories, in P03.
  - Pearson correlations between subjective ratings and performance, separately for correct and incorrect AI predictions, in P03 (unit not stated).
- **Applies when:** P01's t-tests fit two independent groups with participant-level outcomes. P02's ANOVAs fit factorial designs with a within-participant factor. P03's mixed models fit designs where participants contribute to more than one condition with unbalanced data; its split by AI correctness fits when the effect is expected mainly on wrong-advice cases.
- **Cautions:** P01 reports a significant between-condition difference in the human-to-AI-assisted gain but also says team performance was not significantly different from human accuracy (P01-7-06, P01-7-07); be clear which comparison supports which claim. Shapiro's test showed non-normal variables (P01-6-06), yet t-tests were used; P01 does not explain this. P02 reports no assumption checks (P02-6-12). P03 reports no assumption checks either; the unit of its correlations is not stated (P03-6-08); and its Table 2 gives the same F value for both human-error rows (P03-7-05), a possible reporting error. In P03 the CFF vs SXAI difference appeared only on wrong-advice questions, not over all questions (P03-7-01, P03-7-02), so reporting only all-question results would have hidden it.
- **Depends on / affects:** Uses T-C6-01, T-C5-06, T-C5-09, T-C5-10; see T-C6-05 and T-C6-06; NFC subgroup analyses in T-C1-04.
- **Agreement across papers:** Differ in tests, each matching its design (two groups; factorial with a within factor; mixed design with unbalanced data). None reports adequate assumption handling. P01 and P03 both look separately at cases where the AI was wrong (P01 through RSR; P03 by restricting the analysis).
- **Evidence:** P01-6-01, P01-6-02, P01-6-06, P01-7-06, P01-7-07, P02-6-01, P02-6-03, P02-6-04, P02-6-07, P02-6-08, P02-6-09, P02-6-12, P03-6-01, P03-6-02, P03-6-03, P03-6-04, P03-6-05, P03-6-06, P03-6-07, P03-6-08, P03-6-09, P03-7-01, P03-7-02, P03-7-05
- **Support:** 3 papers (P01, P02, P03); Reported.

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
  - Conventional threshold implied but not stated: results called significant at p values such as .035, .028, .021, .011 and .005 (Inferred .05); Tukey's HSD for the S2 post-hoc comparisons; no correction across the S1 ANOVAs; error bars of ±1 standard error; results reported as F and p values, in P02.
  - Threshold not stated, post-hoc correction and effect sizes reported: "significantly" used to mean statistically significant, with no alpha stated (results such as p = .03 and p = .04 called significant; Inferred .05); Holm-Bonferroni for post-hoc pairwise t-tests; Cohen's d for comparisons, computed accounting for the random effect; marginal means with standard errors, in P03.
- **Applies when:** None of the papers gives reasons for its threshold. P03 gives a reason for its correction (to account for multiple comparisons).
- **Cautions:** Treating p < 0.1 as support and making many tests without correction raises the risk of false positives (P01-6-10, P01-6-12). Key findings in P01 rest on these lenient levels, e.g. H1b at p < 0.1 (P01-7-02), H2 and H3b at p < 0.1 (P01-7-05, P01-7-10). P02 runs several ANOVAs in S1 with no correction described (P02-9-14), and its alpha level is not stated (P02-6-11). P03's correction covers post-hoc pairwise tests only; it runs many omnibus tests and correlations across measures and NFC subgroups without a stated correction (P03-6-05, P03-6-11).
- **Depends on / affects:** Applies to T-C6-02, T-C6-03, T-C6-04, T-C6-06; linked to T-C4-02.
- **Agreement across papers:** Differ: P01 treats p < 0.1 as support; P02 and P03 imply .05 without stating it. None corrects across its main tests; P02 (Tukey's HSD) and P03 (Holm-Bonferroni) correct post-hoc comparisons. Only P03 reports standardised effect sizes for group differences (Cohen's d).
- **Evidence:** P01-6-10, P01-6-12, P01-6-13, P01-7-02, P01-7-05, P01-7-10, P01-7-11, P02-6-08, P02-6-10, P02-6-11, P02-9-14, P03-6-05, P03-6-06, P03-6-07, P03-6-11, P03-7-08, P03-7-09, P03-9-14
- **Support:** 3 papers (P01, P02, P03); Reported (P02 and P03 thresholds Inferred).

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
- **Agreement across papers:** Single paper; P01 has no confidence-level factor. P03 shows confidence in one condition but does not analyse by confidence level; it splits results by whether the AI was correct instead (T-C6-02).
- **Evidence:** P02-6-01, P02-6-02, P02-6-03, P02-6-07, P02-6-08, P02-7-04, P02-7-05, P02-7-06, P02-7-07, P02-7-09, P02-7-10
- **Support:** 1 paper (P02); Reported.

## C7 Validity threats and limitations

### T-C7-01: Task difficulty and human knowledge limit appropriate reliance

- **Decision it addresses:** Whether participants have enough task knowledge, and knowledge different enough from the AI's, to tell good from bad advice and to add to the AI.
- **Options seen in the papers:**
  - Hard task with lay participants: deception detection, where humans do only slightly better than chance, in P01 (crowd workers; human accuracy about 54-56%).
  - Moderate task with lay participants given knowledge aids: human accuracy 65% in S1 and 63% in S2 vs AI 75% on the trials, in P02 (MTurk; income prediction; chance column and training), but with human and AI errors largely aligned.
  - Lay-friendly task where humans alone can catch the AI's designed errors but still follow them when given advice: on wrong-advice questions, no-AI participants did better than all AI-assisted groups (carb source 0.49 vs 0.08 SXAI and 0.27 CFF), in P03 (MTurk; meal carb replacement; simulated AI). The authors explain this by heuristic, not analytical, engagement with the AI.
- **Applies when:** Choosing a task and pool (T-C2-01, T-C2-07, T-C4-01).
- **Cautions:** P01 reports that its task makes appropriate reliance hard because discrimination needs domain knowledge (P01-8-01). P01 suggests measuring newly learned knowledge (performance before and after working with the AI) as a mediator in future work (P01-8-11). In P02 the aids came from the same data as the model, so low-confidence cases were hard for both and accuracy did not improve (P02-7-09, P02-7-12). P02 says results may differ where error boundaries are complementary, for example when humans have unique knowledge (P02-8-06, P02-8-09). P03 shows knowledge is not the only limit: even with humans able to spot the error alone, AI-assisted groups over-relied (P03-7-03); people higher in Need for Cognition did better and gained more from cognitive forcing (P03-7-11, P03-7-12).
- **Depends on / affects:** Affects T-C2-01, T-C2-07, T-C4-01, T-C5-06; motivation differences in T-C1-04.
- **Agreement across papers:** Differ in cause. P01 and P02 agree that limited human knowledge relative to the AI limited gains from AI advice (near-chance humans in P01; humans whose knowledge overlapped the AI's in P02); P03 locates the limit in how people engage with the advice, since its humans could catch the errors without AI.
- **Evidence:** P01-8-01, P01-7-01, P01-8-11, P02-7-08, P02-7-09, P02-7-11, P02-7-12, P02-8-01, P02-8-06, P02-8-09, P03-1-01, P03-7-02, P03-7-03, P03-7-11, P03-7-12
- **Support:** 3 papers (P01, P02, P03); Reported.

### T-C7-02: Side effects of the sequential decision setup and alternatives

- **Decision it addresses:** How the deciding-alone-first design may bias reliance, and what else could estimate the unaided decision.
- **Options seen in the papers:**
  - Accept the sequential setup as an approximation, in P01: it may prepare people, reduce over-reliance and cause anchoring; it may not exist in real settings.
  - Alternatives named but not tried: simulate a human model from a data set of people solving the task without AI, or use a latent construct; both are also approximations and should be compared in future work, in P01.
  - Treat the sequential setup as an intervention and measure the human-alone baseline in a separate no-AI condition instead, in P03 (update condition; related work on anchoring cited) (meal carb replacement; MTurk).
- **Applies when:** Any design using T-C5-04, which P01 and P02 use on every trial and P03 in one condition. The discussion of side effects and alternatives is seen in P01; P03 builds a condition on the same effect.
- **Cautions:** P01 links anchoring to its low RAIR (29.59% in control, read as "a severe share of under-reliance") (P01-7-04). P02 uses a sequential setup without discussing these effects (P02-5-03). In P03 the update condition did not differ from the other cognitive forcing conditions (P03-7-06), and P03 does not report analysing its initial decisions (P03-5-19), so it does not measure the size of the sequential effect itself.
- **Depends on / affects:** Qualifies T-C5-04, T-C5-05, T-C3-02; P03's use in T-C3-04.
- **Agreement across papers:** P01 and P03 agree that deciding first may change reliance on the advice (P01 as a side effect, possibly lowering over-reliance; P03 as an intended effect); P02 uses the same kind of setup without comment.
- **Evidence:** P01-8-04, P01-8-05, P01-7-04, P02-5-03, P03-1-08, P03-3-06, P03-5-19, P03-7-06
- **Support:** 2 papers discuss it (P01, P03); Reported.

### T-C7-03: Limits on generalising the findings

- **Decision it addresses:** Which parts of the design limit how far results carry to other settings.
- **Options seen in the papers:**
  - P01 names: crowd workers rather than professionals (P01-8-06); one explanation type, LIME (P01-8-02); a measurement concept for classification only (P01-8-03); an experiment "conducted in a limited scope" (P01-8-10).
  - P02 names: non-expert participants (P02-8-01); a contrived task with no responsibility for outcomes, with ethical care needed for future studies with more real-world impact (P02-8-02); dependence on calibrated model probabilities (P02-8-03); mental model not measured (P02-8-04); drawbacks of confidence scores (P02-8-05); aligned human and AI error boundaries (P02-8-06); different human-AI performance profiles across studies, so studies should characterise or control human performance and error-boundary alignment (P02-8-07); one explanation design and algorithm (P02-8-08).
  - P03 names: a single non-critical decision task as the key limitation, with some confidence in generalising because experts also use heuristics (P03-8-01); a usability cost that may limit adoption (P03-8-02); possible intervention-generated inequalities by Need for Cognition (P03-8-03); a limited internal audit (P03-8-04). It also states as design choices, not limits: a simulated AI (P03-8-05), three run but unreported conditions (P03-8-06) and lay participants (P03-8-07). It adds that proxy-task evaluations likely give more optimistic results than actual decision tasks (P03-7-14).
- **Applies when:** Writing the limitations of any study of this type; also when planning which factors to vary.
- **Cautions:** P01 also excludes human-AI collaboration cases (final decision differs from both initial decision and advice) from scope (P01-8-07). P02 explains its differences from Lai and Tan by different human-AI performance profiles (P02-8-07), a reason not to carry findings across setups without checking that profile. P03 does not list its simulated AI or its unreported conditions as limitations, although both bear on how far results carry (P03-8-05, P03-8-06).
- **Depends on / affects:** Relates to T-C1-04, T-C2-01, T-C2-03, T-C2-04, T-C2-06, T-C2-07, T-C3-02, T-C4-01, T-C5-05, T-C5-08, T-C5-10.
- **Agreement across papers:** Agree that lay crowd participants and a single task or explanation design limit generalisation; P02 adds the contrived task, calibrated probabilities, error-boundary alignment and unmeasured mental models; P03 adds non-critical stakes, user acceptance and unequal benefits across participants.
- **Evidence:** P01-8-02, P01-8-03, P01-8-06, P01-8-07, P01-8-10, P02-8-01, P02-8-02, P02-8-03, P02-8-04, P02-8-05, P02-8-06, P02-8-07, P02-8-08, P03-7-14, P03-8-01, P03-8-02, P03-8-03, P03-8-04, P03-8-05, P03-8-06, P03-8-07
- **Support:** 3 papers (P01, P02, P03); Reported.
