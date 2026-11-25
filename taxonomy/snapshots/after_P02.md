# Methodology taxonomy: experimental user studies in AI-assisted decision making

Built only from the paper extractions in /home/claude/tax/ext/. Papers merged so far: P01, P02.

Rule from the supervisors: "When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

At this stage each entry rests on one or two papers. P01: hotel review deception detection, Prolific crowd workers, SVM advice with or without LIME explanations, sequential two-step decisions with free revision. P02: income prediction from tabular census profiles, Amazon Mechanical Turk workers, a model whose confidence score (Experiment 1, "S1") or Shapley-based local explanation (Experiment 2, "S2") was shown or not; participants predicted alone, then chose their own or the AI's prediction. P02's two experiments are kept separate (S1, S2) as its supervisors' note asks. Agreement between two papers is still thin evidence; nothing here should be read as a general rule.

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

- **Decision it addresses:** Should the study target appropriate reliance or trust calibration, should it treat the target as a state, a metric or both, and which dependent variables follow from that?
- **Options seen in the papers:**
  - Define both a target state and a metric: P01 defines appropriate reliance (AR) as a performance-based state and Appropriateness of Reliance (AoR) as a two-dimensional metric, then studies how explanations affect both, in P01 (deceptive hotel review classification; Prolific crowd workers; SVM advice with or without LIME explanations).
  - Treat the two dimensions of the metric as separate dependent variables: RAIR and RSR get separate hypotheses, in P01 (same context).
  - Frame the aim as trust calibration: helping people trust or distrust the AI case by case, as distinct from raising trust overall, in P02 S1 and S2 (income prediction; MTurk workers; AI confidence scores in S1, local explanations in S2). Reason: enhancing trust in an inferior model is deceiving.
  - Read the construct from behaviour only: trust is inferred from switching to and agreeing with the AI, not from self-report, in P02 S1 and S2, because "subjective self-reported trust may not be a reliable indicator for trusting behaviors".
- **Applies when:** P01's framing fits when the study needs to say whether reliance was appropriate case by case, split by whether the advice was correct (metric), and whether the human-AI team outperformed both parts (state). P02's framing fits when the manipulation is information meant to signal when the AI is more or less reliable (confidence, explanation) and trust is judged by behaviour across AI confidence levels. Each framing is seen in one paper.
- **Cautions:** P01's motivation is that prior work uses AR inconsistently, as a binary target state or as a metric (P01-1-01). Defining AR by performance only leaves out ethical appropriateness, for example oversight duties in high-stake decisions (P01-8-09). P02 measured only the behavioural side of trust calibration, not participants' mental model of the AI (P02-5-13, P02-8-04).
- **Depends on / affects:** Determines T-C5-05, T-C5-06 and T-C5-08; feeds T-C1-02; P02's framing leads to T-C2-06 and T-C6-06.
- **Agreement across papers:** Differ in framing, agree in aim. Both target whether people rely on the AI in the right cases rather than how much they rely overall; P01 calls this appropriate reliance and splits it into two ratios, P02 calls it trust calibration and reads it from behaviour across AI confidence levels.
- **Evidence:** P01-1-01, P01-1-03, P01-8-09, P02-1-07, P02-1-08, P02-5-13, P02-8-04
- **Support:** 2 papers (P01, P02); Reported.

### T-C1-02: Stating hypotheses and an integrated research model with mediators

- **Decision it addresses:** Which hypotheses to state, whether to give them a direction, whether to leave some questions open, and whether to combine them into one model with mediating constructs.
- **Options seen in the papers:**
  - Directional and non-directional hypotheses side by side: P01 left H1a (explanations → RSR) without a direction because prior work pointed both ways, and gave directions for the others (H1b, H2, H3a, H3b, H4, H5a, H5b), in P01 (hotel reviews; crowd workers; LIME explanations).
  - Integrated research model: all hypotheses combined into one model (Explanations → change in self-confidence and trust → RAIR and RSR, plus direct paths Explanations → RAIR and → RSR), in P01.
  - Mediator construct definitions: trust as a belief in the integrity, benevolence, trustworthiness and predictability of the specific AI advisor (not AI in general, not instance-level); confidence as a person's belief that their own decision is correct, studied as the change after advice rather than the absolute level, in P01.
  - Directional hypotheses for the main manipulation plus open research questions for exploratory factors, with no mediators: in P02 S1, H1 ("Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence.") and H2 (showing confidence improves accuracy of AI-assisted predictions), with RQ1 (showing the AI's prediction vs not) and RQ2 (knowing to have more domain knowledge than the AI) left open; in P02 S2, H3 and H4 (local explanation could support trust calibration and improve AI-assisted predictions) (income prediction; MTurk).
  - Chained hypotheses: P02's H2 rests on H1 ("if H1 holds, then humans may be able to adopt the AI's recommendation at the right time and avoid following wrong recommendations"), in P02 S1.
- **Applies when:** P01's integrated model fits when the study wants to explain why a manipulation changes reliance, not only whether it does. P02's direct hypotheses plus open RQs fit when the study tests whether an information display changes behaviour and explores other factors alongside it. Each approach is seen in one paper.
- **Cautions:** P01 found no effect of explanations on trust (H4) and noted prior research shows this depends on many confounding factors (P01-7-08). Its choice of change in confidence over absolute level rests on an authors' hypothesis, not a test (P01-1-13). The model is tested with SEM (T-C6-03), which needs a matching analysis plan. In P02 S1, H1 was supported but H2 was rejected, so a chained hypothesis failed at its second link: calibrated trust did not bring better accuracy (P02-7-07, P02-7-09). Both S2 hypotheses were rejected (P02-7-10, P02-7-11).
- **Depends on / affects:** Requires T-C1-01; measures in T-C5-05, T-C5-07 and T-C5-08; analysis in T-C6-02, T-C6-03, T-C6-04 and T-C6-06.
- **Agreement across papers:** Differ. P01 builds a mediator model with self-reported trust and confidence as mediators; P02 states direct hypotheses and open RQs, with trust as behaviour rather than a mediating belief.
- **Evidence:** P01-1-04, P01-1-05, P01-1-06, P01-1-07, P01-1-08, P01-1-09, P01-1-10, P01-1-11, P01-1-12, P01-1-13, P01-1-14, P01-7-08, P02-1-01, P02-1-02, P02-1-03, P02-1-04, P02-1-05, P02-1-06, P02-7-07, P02-7-09, P02-7-10, P02-7-11
- **Support:** 2 papers (P01, P02); Reported.

### T-C1-03: Deciding which kind of AI error the study is about

- **Decision it addresses:** Is the study about AI errors that humans could identify (systematic errors), errors the AI itself signals through low confidence, or only random errors?
- **Options seen in the papers:**
  - Focus on settings where a significant share of instances have systematic, identifiable AI errors, in P01 (hotel reviews; SVM). The authors argue that with only random errors the answer is "relatively simple": always rely if the AI is better on average, never if worse.
  - Focus on how reliable the AI is case by case, as signalled by its confidence: calibration "for cases where AI is more or less reliable", with instances sampled across AI confidence levels, in P02 S1 and S2 (income prediction; model accuracy 84%).
- **Applies when:** P01's focus fits when the research question is about whether people can tell correct from incorrect advice. P02's focus fits when the AI has a calibrated confidence that tracks its chance of error (T-C2-06). Each focus is seen in one paper.
- **Cautions:** Random errors still lower the reachable AoR, so "optimal AoR" (RSR = RAIR = 1) is likely only a theoretical goal (P01-8-08). In P02, low-confidence cases were also hard for humans, so human and AI errors were aligned and calibrated trust did not raise accuracy (P02-7-09, P02-7-12); P02 says results may differ where error boundaries are complementary (P02-8-06).
- **Depends on / affects:** Shapes instance selection in T-C2-02, the AI accuracy decision in T-C2-03 and the human-AI performance profile in T-C2-07.
- **Agreement across papers:** Differ. Both centre on cases where the AI is wrong or likely to be wrong, but P01 targets systematic errors humans could spot, while P02 targets errors flagged by AI confidence; P02's results show those cases were also hard for humans.
- **Evidence:** P01-1-02, P01-8-08, P02-2-10, P02-7-09, P02-7-12, P02-8-06
- **Support:** 2 papers (P01, P02); Reported.

## C2 Task scenario and materials

### T-C2-01: Choosing the task and data set

- **Decision it addresses:** Which decision task and which labelled data set to use.
- **Options seen in the papers:**
  - Binary text classification with a ground-truth data set: deciding whether a hotel review is deceptive or genuine, using the Ott et al. data set of 400 deceptive and 400 genuine reviews, where deceptive reviews were written by crowd workers (which gives the ground truth), in P01 (Prolific crowd workers; SVM advice). Both classes are equally distributed.
  - Binary prediction from tabular profiles with a public data set: predicting whether a person's annual income exceeds $50K from demographic and job information, using the 1994 Census Adult Data Set (UCI; 48,842 instances, 14 attributes; binary income above/below $50K as ground truth); the 8 most important attributes, chosen by Gradient Boosting Decision Tree feature importance, are both the model features and the profile shown to participants, in P02 S1 and S2 (MTurk workers).
- **Applies when:** A binary task with known ground truth is wanted and the participant pool is lay crowd workers. P01 notes deception detection of digital information is often done in online communities. P02 adds aids so lay people can reach performance near the AI's (T-C2-07).
- **Cautions:** Neither paper gives a reason for choosing its task (P01-2-01, P02-2-01). P01's task is hard: humans do only slightly better than chance, which makes appropriate reliance hard because discriminating good from bad advice needs domain knowledge (P01-8-01); P01's human accuracy was about 54-56% (P01-7-01). P01's measurement concept is limited to classification tasks (P01-8-03). P02's task is contrived: participants are not held responsible for outcomes, which P02 tries to offset with an outcome-based bonus (P02-8-02).
- **Depends on / affects:** Affects T-C2-02, T-C2-03, T-C2-07, T-C4-01, T-C5-09; see T-C7-01.
- **Agreement across papers:** Agree on a binary task with a public ground-truth data set and lay crowd workers; differ in data type (text vs tabular) and in whether participants get domain-knowledge aids (none in P01; chance column in P02).
- **Evidence:** P01-2-01, P01-2-02, P01-2-10, P01-7-01, P01-8-01, P01-8-03, P02-2-01, P02-2-02, P02-2-03, P02-2-04, P02-8-02
- **Support:** 2 papers (P01, P02); Reported.

### T-C2-02: Selecting the task instances shown to participants

- **Decision it addresses:** Which and how many instances each participant sees, and how they are balanced.
- **Options seen in the papers:**
  - Stratified sampling by confusion-matrix class: from a 32-review test set, four reviews from each class (True Positive, False Positive, True Negative, False Negative), two with positive and two with negative sentiment, giving 16 reviews per participant, in P01 (hotel reviews; SVM). Reason given: "to isolate the effects of discriminating AI advice" and to have a high-performing AI that still gives incorrect advice.
  - Stratified sampling by AI confidence level: the 50%–100% confidence range split into five bins of 10% each, with 8 trials randomly sampled from each bin per participant (40 trials), drawn from held-out data, in P02 S1 (S2 used the same setup) (income prediction; model accuracy 84%). Reason: the focus is calibration where the AI is more or less reliable; this increases cases where the AI was less certain and allows comparing across certainty levels.
- **Applies when:** P01's sampling fits when the study needs enough cases of correct and incorrect advice to compute reliance on each (T-C5-05). P02's sampling fits when the study tests calibration across AI confidence levels and treats confidence level as a within-participant factor (T-C3-01, T-C6-06).
- **Cautions:** Both samplings set the accuracy participants experience below the model's overall accuracy: 50% in P01 and 75% in P02 (see T-C2-03; P02-2-11). P01 does not say whether all participants saw the same 16 reviews or a fresh sample (P01-2-04), and does not report trial order (P01-5-06). P02 samples per participant and randomises the order of the 40 trials (P02-2-10, P02-5-06). In P02 the low-confidence trials were also hard for humans (P02-7-09).
- **Depends on / affects:** Follows from T-C1-03; determines T-C2-03; enables T-C5-05 and T-C6-06.
- **Agreement across papers:** Agree on stratified sampling to over-represent cases where AI advice is less reliable; differ in the stratifying variable (confusion-matrix class and sentiment vs AI confidence bin) and in number of trials (16 vs 40).
- **Evidence:** P01-2-03, P01-2-04, P01-3-07, P01-5-06, P02-2-06, P02-2-10, P02-2-11, P02-5-06, P02-7-09
- **Support:** 2 papers (P01, P02); Reported.

### T-C2-03: Setting the AI model and its accuracy in the study

- **Decision it addresses:** Which AI model to use, how accurate it is, and how accurate it is on the instances participants actually see.
- **Options seen in the papers:**
  - Real trained model with high overall accuracy, down-sampled to a fixed experienced accuracy: Support Vector Machine with 86% accuracy ("similar to the performance in related literature"), but "The down-sampled AI performance is 50 % for both conditions" because 8 of 16 shown reviews are TP/TN and 8 are FP/FN, in P01 (hotel reviews; crowd workers).
  - Real trained model with high overall accuracy, with experienced accuracy lowered by confidence-stratified sampling: full model 84% and partial model (without marital status) 83% on a reserved test set; AI accuracy on the experiment trials 75% in S1 and again in S2, in P02 (income prediction; MTurk).
  - Checking model calibration before showing confidence: P02 found its models' predicted probabilities matched outcome probabilities very well, in P02 (see T-C2-06).
- **Applies when:** P01's setup fits when the design needs equal numbers of correct and incorrect advice cases. P02's fits when sampling is by AI confidence and the AI should stay somewhat better than the participants (T-C2-07).
- **Cautions:** P01 does not say on which data the 86% was computed (P01-2-05). With experienced AI accuracy at 50% and human accuracy near chance, the team did not beat the human in P01, so complementary team performance was not reached (P01-7-07). P02 names the Gradient Boosting Decision Tree only as the feature-selection model; the extraction notes the advice model's type is not named (P02-2-03). P02 reports a 70/30 train/trial split but gives accuracies "on a reserved 20% test set", an inconsistency (P02-2-06, P02-9-09). Keep the overall and experienced accuracy apart when reporting.
- **Depends on / affects:** Follows from T-C2-02; relates to T-C2-06 (calibration), T-C2-07 (human vs AI performance), T-C5-02 (what participants are told) and T-C5-06 (team performance compares against AI performance).
- **Agreement across papers:** Agree that both report an overall model accuracy and a lower experienced accuracy caused by stratified sampling (86% to 50% in P01; 84% to 75% in P02); differ in how far it falls and so whether the AI stays above the humans (about level with near-chance humans in P01; 75% vs 65% in P02, P02-7-08).
- **Evidence:** P01-2-05, P01-2-06, P01-3-07, P01-7-07, P02-2-03, P02-2-06, P02-2-07, P02-2-08, P02-2-11, P02-2-12, P02-7-08, P02-9-09
- **Support:** 2 papers (P01, P02); Reported.

### T-C2-04: Choosing the explanation technique

- **Decision it addresses:** Which kind of AI explanation to show when explanations are the manipulation.
- **Options seen in the papers:**
  - Local feature importance for text: LIME, with words highlighted by their computed influence on the AI's decision, showing direction of effect, and values split into three effect sizes following Lai et al., in P01 (hotel reviews; SVM). Chosen as the most common technique for textual data and "the most modern form of explanation to maximize the impact of our results".
  - Local feature contribution for tabular data: a bar chart of each attribute's contribution to the prediction, computed with the Shapley method; orange bars mean higher likelihood of income above 50K, blue bars higher likelihood below 50K, and a light blue bottom bar shows the base chance, in P02 S2 (income prediction; full model with prediction shown; 9 new participants). Described as a state-of-the-art local explanation technique.
- **Applies when:** The study tests whether local explanations change reliance or trust calibration; LIME on text in P01, Shapley contributions on tabular data in P02 S2.
- **Cautions:** Using only one explanation type limits generalisability (P01-8-02). P01 names counterfactual and global explanations as future work (P01-8-11). In P02 S2 the explanation did not change switching relative to baseline and switching stayed roughly constant across confidence levels; it did not improve accuracy, with "a reverse trend" (P02-7-10, P02-7-11). P02's possible reasons: inferring confidence from summed contributions may not be obvious without ML training; people may judge whether the top features are sensible; information overload; the specific visual design; the algorithm may not reflect prediction certainty (P02-7-10, P02-8-08). P02's explanation results rest on 9 new participants compared with non-concurrent groups (T-C3-01).
- **Depends on / affects:** Part of the manipulation in T-C3-02; shown through T-C2-05; an alternative to T-C2-06.
- **Agreement across papers:** Agree on the kind of technique (local feature importance, chosen as common or state of the art). Outcomes differ: explanations raised RAIR in P01 (P01-7-02) but did not change switching or accuracy in P02 S2. Task (text vs tabular), measure (RAIR vs switch percentage) and comparison groups differ, so this is not a direct conflict.
- **Evidence:** P01-2-07, P01-7-02, P01-8-02, P01-8-11, P02-2-15, P02-7-10, P02-7-11, P02-8-08
- **Support:** 2 papers (P01, P02 S2); Reported.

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
- **Applies when:** The design uses an initial decision before advice (T-C5-04). P02's choice format fits when the measure counts switches to the AI's prediction (T-C5-05).
- **Cautions:** P01 gives no reason for its interface choices (P01-2-08). P01's advice shows only the predicted label; no AI confidence is reported as shown. P02 gives no reason for the choice format or the automatic final decision on agreement (P02-5-03, P02-5-04); because of it, agreement percentage includes trials where no choice was made (P02-5-09).
- **Depends on / affects:** Implements T-C5-04 and T-C3-02; shows T-C2-04 and T-C2-06; the chance column belongs to T-C2-07; the countdown relates to T-C4-03.
- **Agreement across papers:** Agree on showing an unaided decision step before AI information; differ in what AI information appears (label only vs label with confidence or explanation) and in how the final decision is taken (free revision in P01 vs choice between own and AI prediction in P02).
- **Evidence:** P01-2-08, P01-2-09, P02-2-04, P02-2-05, P02-2-13, P02-2-15, P02-2-16, P02-5-03, P02-5-04, P02-5-05, P02-5-09
- **Support:** 2 papers (P01, P02); Reported.

### T-C2-06: Showing the AI's confidence for each prediction

- **Decision it addresses:** Whether to show the AI's confidence with its advice, how to define it and in what format.
- **Options seen in the papers:**
  - Not shown: advice is the predicted label only, in P01 (T-C2-05) and in P02's without-confidence conditions.
  - Shown as a frequency: confidence defined as the model's predicted probability for the most likely outcome (50% to 100% for a binary prediction), stated as "The model's prediction is correct N times out of 10 on individuals similar to this one", where N is the confidence probability times 10, rounded, in P02 S1 (income prediction; MTurk; model accuracy 84%). Frequency form chosen "Like the chance number", which used frequencies because "prior work shows that people understand frequencies better than probabilities".
  - Calibration check before use: P02 checked that the models' predicted probabilities matched outcome probabilities, because some ML models are poorly calibrated, in P02.
- **Applies when:** The study asks whether people can tell case by case when to trust the AI, and the model's probabilities are well calibrated. Seen only in P02 (S1).
- **Cautions:** Showing confidence depends on calibrated probabilities; some models (e.g. SVM) do not meet this, possibly addressed by Platt Scaling or Isotonic Regression (P02-8-03). A numeric score may not be read meaningfully by all people, and confidence alone may not build a good mental model (P02-8-05). In P02 S1 showing confidence calibrated switching and agreement (P02-7-04, P02-7-07) but did not improve accuracy (P02-7-09). The effect was uneven: little difference at 50–80% confidence, lower trust below 60%, higher trust above 80% (P02-7-04).
- **Depends on / affects:** A manipulation in T-C3-02; needs the calibration check in T-C2-03; analysed in T-C6-06; compared with explanations (T-C2-04) in P02 S2.
- **Agreement across papers:** Single paper shows confidence (P02); P01 shows the label only, so no comparison of effects.
- **Evidence:** P02-2-05, P02-2-08, P02-2-09, P02-2-13, P02-7-04, P02-7-07, P02-7-09, P02-8-03, P02-8-05
- **Support:** 1 paper (P02); Reported.

### T-C2-07: Setting human knowledge and performance relative to the AI

- **Decision it addresses:** How well participants should be able to do the task compared with the AI, and whether to give lay participants domain knowledge or knowledge the AI lacks.
- **Options seen in the papers:**
  - No knowledge aid, with humans near chance: P01's human accuracy was about 54-56% and the experienced AI accuracy 50%, in P01 (hotel reviews; crowd workers).
  - Design for comparable performance: P02 designed the task so lay participants could perform comparably to the AI, because setups where humans are much worse than the model (e.g. 87% vs 51% in Lai and Tan) by default reward reliance on the AI; humans reached 65% vs AI 75% on the trials, in P02 S1 (income prediction; MTurk).
  - Domain-knowledge aid: a "Chance" column giving, for each attribute value, the chance out of 10 of earning above $50K, from training-data percentages, to boost MTurk workers' domain knowledge (ecological validity); described as analogous to statistics experts know, while participants still have to combine single-attribute chances, in P02 S1 and S2. Training with feedback also aimed to boost domain knowledge (T-C5-03).
  - Making participants aware of knowledge the AI lacks: a partial model trained without marital status, participants told so, and the attribute marked "extra information for you", in P02 S1 (RQ2). The focus was on knowing to have more knowledge, not on an inferior model.
- **Applies when:** P02's comparable-performance design fits when the question is trust calibration rather than whether people follow a much better AI. As a deliberate design goal, seen only in P02; P01 is a contrasting case.
- **Cautions:** In P02 the chance numbers came from the same data the model was trained on, so human and AI error boundaries were largely aligned and there was no accuracy gain (P02-7-12). P02 asks future studies to characterise or control human performance and error-boundary alignment, not only overall performance (P02-8-07). The partial-model manipulation had no effect; the authors say the two models had similar accuracy (83% vs 84%) and the extra attribute may not have given enough advantage (P02-7-03). In P01, near-chance humans made appropriate reliance hard (P01-8-01; T-C7-01).
- **Depends on / affects:** Linked to T-C2-01, T-C2-03, T-C5-03 and T-C7-01; the partial model is a factor in T-C3-02.
- **Agreement across papers:** Only P02 sets relative performance as a design goal; P01's near-chance humans are the kind of setup P02 tries to avoid (P01-8-01, P02-1-09).
- **Evidence:** P01-2-06, P01-7-01, P01-8-01, P02-1-04, P02-1-09, P02-2-05, P02-2-07, P02-2-14, P02-7-03, P02-7-08, P02-7-12, P02-8-07
- **Support:** 1 paper as a design choice (P02), with P01 as contrast; Reported.

## C3 Experimental conditions

### T-C3-01: Choosing between- or within-subject design and assigning participants

- **Decision it addresses:** Whether each participant sees one condition or several, how they are assigned, and how a later condition is compared with earlier ones.
- **Options seen in the papers:**
  - Between-subject online experiment with two conditions and random assignment ("To control for internal validity"), with a within-participant sequence of two decisions per trial, in P01 (hotel reviews; Prolific crowd workers; SVM advice with or without LIME).
  - Between-subject factorial with a within-participant factor from instance sampling: 2x2x2 (confidence shown or not; prediction shown or not; full or partial model), 8 conditions, "we randomly assigned 9 participants to each condition"; AI confidence level (five bins, 8 trials each) varies within participant, in P02 S1 (income prediction; MTurk).
  - Adding one new condition later and comparing it with earlier groups: S2 ran a single explanation condition and combined it with two S1 conditions (no-info baseline and confidence; full model, prediction shown) as a 3-level factor, in P02 S2. The new group was recruited separately, with no random assignment across the three levels (Inferred).
- **Applies when:** Between-subject assignment fits when the manipulation could carry over if a participant saw both conditions; P01 does not state this reason and gives no reason for the between-subject choice. P02's factorial fits when several display factors are explored together, and its within factor when the sampling variable (AI confidence) is of interest.
- **Cautions:** Neither paper reports the randomisation method (P01-3-06, P02-3-06). In P01, assignment happened after the attention question (P01-5-01). P02 S2's comparison groups were not recruited at the same time or randomly assigned, so the three-level comparison is not a randomised one (P02-3-11).
- **Depends on / affects:** Interacts with T-C5-04 (within-trial sequence) and T-C2-02 (confidence bins); affects T-C6-01, T-C6-02 and T-C6-06.
- **Agreement across papers:** Agree on between-subject random assignment for the main manipulation; differ in number of factors (one vs three), in P02's within-participant confidence-level factor, and in S2's reuse of S1 groups.
- **Evidence:** P01-3-01, P01-3-05, P01-3-06, P01-5-01, P02-3-01, P02-3-05, P02-3-06, P02-3-09, P02-3-10, P02-3-11
- **Support:** 2 papers (P01, P02); Reported (P02 S2 lack of random assignment Inferred).

### T-C3-02: Defining the manipulation and the baseline condition

- **Decision it addresses:** What the treatment is, what it is compared with, and whether a no-AI condition is needed.
- **Options seen in the papers:**
  - AI advice without explanation as the baseline, AI advice plus feature-importance explanation as the treatment, in P01 (hotel reviews; crowd workers; SVM, LIME).
  - AI prediction with no further information ("no info") as the baseline and confidence shown as the treatment, in P02 S1; with two further factors, prediction shown vs blind delegation (T-C3-04) and full vs partial model (T-C2-07) (income prediction; MTurk).
  - Several information types in one factor: no info vs confidence vs explanation, in P02 S2.
  - No separate no-AI condition; human-alone performance is taken from the initial decision recorded before advice, in P01 and P02 (Inferred in both: only AI conditions are named, and human accuracy comes from the initial decision).
- **Applies when:** The question is about the effect of information added on top of AI advice, and the design already records an unaided decision (T-C5-04).
- **Cautions:** The human-alone baseline from an initial decision is measured inside the AI-assisted session, so it depends on the sequential setup and its side effects (T-C7-02). P02 ran S2 only with the full model and the prediction shown: model completeness had no effect in S1, and without the prediction participants could still work it out from the explanation bars (P02-3-09). P02's model-completeness factor had no effect (P02-7-03).
- **Depends on / affects:** Uses T-C2-04, T-C2-05 and T-C2-06; requires T-C5-04 for the human-alone baseline; feeds T-C5-06, T-C6-02 and T-C6-06.
- **Agreement across papers:** Agree on AI advice without extra information as the baseline and on taking human-alone performance from the initial decision rather than a no-AI condition; differ in treatments (explanation in P01; confidence in P02 S1, confidence and explanation in P02 S2).
- **Evidence:** P01-3-02, P01-3-03, P01-3-04, P01-2-09, P02-3-02, P02-3-03, P02-3-04, P02-3-09, P02-3-10, P02-5-10, P02-7-03
- **Support:** 2 papers (P01, P02); Reported (baseline and treatments) and Inferred (no no-AI condition).

### T-C3-03: Controlling factors across conditions and using covariates

- **Decision it addresses:** Which factors to hold equal across conditions and whether to adjust for covariates.
- **Options seen in the papers:**
  - Hold material factors equal: same confusion-matrix and sentiment sampling and the same 50% experienced AI accuracy in both conditions, in P01 (hotel reviews; SVM).
  - Hold material factors equal: the same confidence-stratified sampling and 75% experienced AI accuracy in all conditions of S1 and in S2, in P02 (income prediction).
  - Give feedback in all conditions so participants who do not see predictions still experience the AI's performance, in P02 S1.
  - Randomise trial order, in P02 S1.
  - Tailor instructions to the assigned condition, in P02 S1.
  - No covariates in the analysis: demographics were collected but not used in the reported models, in P01 (Inferred from the SEM, which contains only explanations, change in self-confidence, trust, RAIR and RSR) and P02 (Inferred from ANOVAs that contain only the design factors and AI confidence level).
- **Applies when:** Conditions should differ only in the manipulation.
- **Cautions:** P01 does not report trial order, so order is not shown to be controlled (P01-5-06). P02 does not say how instructions differed by condition or give a reason (P02-3-07). P02 S2's comparison groups were not concurrent (T-C3-01).
- **Depends on / affects:** Relies on T-C2-02 and T-C2-03; affects T-C6-02 and T-C6-03.
- **Agreement across papers:** Agree on holding materials and experienced AI accuracy equal across conditions and on using no covariates; P02 also reports randomised trial order, which P01 does not report.
- **Evidence:** P01-3-07, P01-3-08, P01-5-06, P02-2-11, P02-2-12, P02-3-07, P02-3-08, P02-5-06, P02-6-01, P02-6-07
- **Support:** 2 papers (P01, P02); Reported (controlled materials, order, feedback) and Inferred (no covariates).

### T-C3-04: Showing the AI's prediction or asking for blind delegation

- **Decision it addresses:** Whether participants see the AI's recommendation before the final decision, or decide whether to delegate to the AI without seeing it.
- **Options seen in the papers:**
  - Prediction shown: the AI's prediction appears after the participant's own decision, in P01 (all trials) and in P02 S1 (with-prediction conditions) and S2.
  - Blind delegation: the prediction is hidden and the participant chooses whether to delegate to the AI, with feedback after every trial so the AI's performance is still experienced, in P02 S1 (without-prediction conditions; income prediction; MTurk). Reason: delegation without seeing the prediction happens in real cases (delegation beforehand, AI latency) and is "a stricter test of trust and trust calibration", following Bansal et al.
- **Applies when:** The study is about trust where people must decide to delegate before seeing the AI's output. Blind delegation seen only in P02 S1.
- **Cautions:** Switch percentage has a different denominator in the two versions (disagreement trials vs all trials) (P02-5-08), so compare levels with care. In P02 S1 showing the prediction did not change switching (P02-7-02), and calibration by confidence held with and without the prediction (P02-7-06, P02-7-07). Blind delegation does not work with explanations that reveal the prediction (P02-3-09).
- **Depends on / affects:** A factor in T-C3-01 and T-C3-02; measured with T-C5-05; relies on feedback in T-C5-03.
- **Agreement across papers:** Only P02 varies this; P01 always shows the prediction.
- **Evidence:** P02-1-03, P02-3-03, P02-3-08, P02-3-09, P02-5-08, P02-7-02, P02-7-06, P02-7-07
- **Support:** 1 paper (P02, S1); Reported.

## C4 Participants

### T-C4-01: Recruiting participants and describing the sample

- **Decision it addresses:** Where to recruit, which eligibility criteria to set, and what to report about the sample.
- **Options seen in the papers:**
  - Crowd platform without reported eligibility criteria: Prolific, with no country, language, approval-rate or expertise criteria reported, in P01 (hotel review deception detection).
  - Crowd platform without reported eligibility criteria: Amazon Mechanical Turk, with participants brought to the authors' website and asked first for consent, in P02 S1 (income prediction). S2's platform is not stated; the paper says S2 "had the same setup as Experiment 1" (Inferred MTurk).
  - Demographics collected at the end and reported (age μ = 27.5, σ = 8.5; 46% male, 54% female; education levels), in P01.
  - Demographics reported as gender counts and age bins (S1: 19 women, 2 declined to state gender; 16 aged 18–29, 32 aged 30–39, 15 aged 40–49, 9 over 50), in P02.
- **Applies when:** The task is one lay people can do; P01 justifies crowd workers because deception detection of digital information is often done in online communities. P02 treats lay people as a proxy for experts ("human grounded evaluation") and boosts their domain knowledge (T-C2-07).
- **Cautions:** Crowd workers may limit generalisability; P01 suggests professional deception-detection services for future work (P01-8-06). P02 notes real experts would be desirable but are expensive (P02-8-01). Neither paper reports eligibility criteria (P01-4-02, P02-9-02).
- **Depends on / affects:** Linked to T-C2-01 (task suits the pool) and T-C2-07; see T-C7-03.
- **Agreement across papers:** Agree: both use crowd platforms with lay participants, report no eligibility criteria, and name non-expertise as a limit.
- **Evidence:** P01-4-01, P01-4-02, P01-4-09, P01-5-17, P01-8-06, P02-2-16, P02-4-01, P02-4-03, P02-4-05, P02-4-08, P02-4-09, P02-8-01, P02-9-02
- **Support:** 2 papers (P01, P02); Reported (P02 S2 platform Inferred).

### T-C4-02: Deciding the sample size

- **Decision it addresses:** How many participants to recruit and how to justify it.
- **Options seen in the papers:**
  - Fixed number without justification: 200 participants, final N = 199 (Control = 100, Feature importance = 99), no power analysis, in P01 (two between-subject conditions; crowd workers).
  - Fixed number per cell without justification: 72 participants, 9 per condition across 8 conditions, in P02 S1; 9 participants in the single new condition of P02 S2; no power analysis or reason given (MTurk).
- **Applies when:** Neither paper gives reasoning that could guide another study.
- **Cautions:** An effect on RSR seen in an earlier, smaller pretest by the same team was not significant in P01's larger sample (P01-4-03, P01-7-12), a sign that small pilots can mislead. Several key effects in P01 were at p = 0.05 or p < 0.1 (P01-7-02), so the study may be near the edge of its power; P01 does not discuss this. P02 has 9 participants per between-subject cell, and its S2 explanation results rest on 9 new participants (P02-4-02, P02-4-04).
- **Depends on / affects:** Affects T-C6-02, T-C6-03, T-C6-05 and T-C6-06.
- **Agreement across papers:** Agree that neither justifies its sample size; sizes differ widely (about 100 per condition in P01 vs 9 per condition in P02).
- **Evidence:** P01-4-03, P01-4-05, P01-7-02, P01-7-12, P02-4-02, P02-4-04, P02-9-01
- **Support:** 2 papers (P01, P02); Reported.

### T-C4-03: Using attention and manipulation checks and excluding participants

- **Decision it addresses:** Which checks to include and on what grounds to exclude participants.
- **Options seen in the papers:**
  - Attention question at the start (state the colour of grass), in P01 (Prolific; hotel reviews).
  - Exclusion of participants who fail a check: one participant excluded in P01.
  - Checks for missing data and outliers before analysis (none found), in P01.
  - No checks or exclusions, with a 10-second countdown per trial before submission to encourage attention, in P02 S1 (MTurk; 40 trials).
- **Applies when:** Online crowd studies where inattentive responses are a risk.
- **Cautions:** P01 states the exclusion reason inconsistently, as a "failed manipulation check" (p.12) and as a failed attention check (p.15), and no manipulation check is described (P01-4-04, P01-4-07). No exclusion criteria were set in advance in P01. P02 describes no attention checks, manipulation checks or exclusions in either experiment (P02-4-10, P02-9-03, P02-9-04). Report the checks and the rule before data collection.
- **Depends on / affects:** Part of the procedure in T-C5-01; affects final N in T-C4-02; the countdown is part of T-C2-05.
- **Agreement across papers:** Differ: P01 uses an attention question and excluded one participant; P02 uses no checks and relies on a per-trial countdown.
- **Evidence:** P01-4-04, P01-4-06, P01-4-07, P01-4-10, P02-4-10, P02-5-05, P02-9-03, P02-9-04
- **Support:** 2 papers (P01, P02); Reported.

### T-C4-04: Setting payment and performance incentives

- **Decision it addresses:** How much to pay and whether to reward correct decisions.
- **Options seen in the papers:**
  - Base payment plus a per-correct-decision bonus: 5.83 Euro base plus 12 Cents for every correct decision, with training classifications not counted, "To incentivize the participants", in P01 (Prolific; 16 two-step trials).
  - Base payment plus reward and penalty on the final decision: $3 base, +5 cents if the final prediction is correct, −2 cents if wrong; average bonus $1.16, average total $4.16 for a half-hour experiment, in P02 S1 (MTurk; 40 trials). Reason: to improve ecological validity and because "Prior research showed that such a reward design is effective in motivating participants to optimize the decision outcome"; P02 also uses it to offset the contrived task (P02-8-02).
- **Applies when:** The study wants participants to try to be accurate.
- **Cautions:** P01 does not say whether the bonus is paid on the initial decision, the final decision or both (P01-4-08). In a two-step design this matters, because it changes what participants are motivated to get right at each step. P02 states the bonus is on the final prediction (P02-4-06). P02 S2's payment is not reported separately (P02-4-07).
- **Depends on / affects:** Interacts with T-C5-04.
- **Agreement across papers:** Agree on base pay plus a per-correct bonus; differ in that P02 also penalises wrong final predictions and states which decision the bonus is based on.
- **Evidence:** P01-4-08, P02-4-06, P02-4-07, P02-8-02, P02-9-05
- **Support:** 2 papers (P01, P02); Reported.

## C5 Measurement and data collection

### T-C5-01: Ordering the study procedure

- **Decision it addresses:** In what order participants go through checks, instructions, training, main trials and questionnaires.
- **Options seen in the papers:**
  - Attention question → random assignment → introduction to the task and to the AI (with or without explanations) → two training tasks with feedback → 16 main two-step tasks → trust questionnaire and demographics, in P01 (hotel reviews; Prolific).
  - Accept on MTurk → experimental website → consent → instructions tailored to condition (goal of the task, how to read the profile table) → 20 training trials with feedback → told own and model's accuracy for the last 10 training trials → 40 task trials with feedback → demographic survey, in P02 S1 (income prediction). S2 used the same setup; its training is not separately described.
- **Applies when:** P01's order fits when trust is measured once, about the AI advisor as a whole, after all trials. P02's fits when trust is read from behaviour within trials, so no post-task trust questionnaire is needed.
- **Cautions:** Neither paper gives reasons for the order (P01-5-01, P02-5-01, P02-5-07). Measuring trust only at the end gives one value per participant and no change over trials. P02 S2's training details are not described (P02-5-14).
- **Depends on / affects:** Contains T-C4-03, T-C5-02, T-C5-03, T-C5-04, T-C5-08.
- **Agreement across papers:** Agree on instructions → training with feedback → main trials → demographics at the end; differ in training length (2 vs 20), feedback during main trials (P02 only) and a post-task trust questionnaire (P01 only).
- **Evidence:** P01-5-01, P01-5-17, P02-4-08, P02-5-01, P02-5-02, P02-5-03, P02-5-07, P02-5-14
- **Support:** 2 papers (P01, P02); Reported.

### T-C5-02: Deciding what participants are told about the AI's performance

- **Decision it addresses:** Whether to tell participants how accurate the AI is, and what else to tell them about the AI.
- **Options seen in the papers:**
  - General intuition only: participants given "a general intuition of the AI but not with specific performance information", in P01 (SVM 86% overall, 50% on shown reviews).
  - Accuracy from training plus per-trial feedback: after 20 training trials participants were told their own and the model's accuracy for the last 10 training trials, and after each task trial whether they and the model were correct; no overall accuracy figure was given, in P02 S1 (model 84% overall, 75% on trials).
  - Telling participants what the AI does not use: partial-model participants were told the model did not consider marital status, in P02 S1.
- **Applies when:** P01 gives no reason. P02's approach fits when participants should learn the AI's accuracy, including for different cases, from experience.
- **Cautions:** When the overall and experienced accuracy differ (86% vs 50% in P01), any stated figure could mislead; P01 avoided giving one but does not say this was the reason. In P02 only experienced figures were given, and the experienced accuracy (75%) is below the test accuracy (84%) (P02-2-11, P02-9-10).
- **Depends on / affects:** Related to T-C2-03, T-C2-07 and T-C5-03.
- **Agreement across papers:** Differ: P01 gave no performance information; P02 gave accuracy over training trials and per-trial correctness feedback. Neither states the model's overall test accuracy to participants.
- **Evidence:** P01-5-02, P01-2-05, P01-2-06, P02-2-11, P02-2-14, P02-5-02, P02-9-10
- **Support:** 2 papers (P01, P02); Reported.

### T-C5-03: Providing training and feedback

- **Decision it addresses:** Whether to give practice trials, and whether to give feedback in practice and in the main trials.
- **Options seen in the papers:**
  - Two training tasks with feedback, to familiarise participants with the task, the AI and, by condition, its explanations; training not counted in results; no feedback during the main tasks, in P01 (hotel reviews; crowd workers).
  - Twenty training trials, each followed by the actual income category, the AI's prediction and, in with-confidence conditions, the AI's confidence; then an accuracy summary; feedback after each of the 40 main trials on whether participant and model were correct, in P02 S1 (income prediction; MTurk). Reasons: so participants could learn from feedback and assess the AI's accuracy for different cases, to boost domain knowledge, and so that participants without visible predictions still experience the AI's performance.
- **Applies when:** P01's approach fits when the study wants participants to understand the interface but not to learn the AI's accuracy from outcome feedback during the main trials. P02's fits when participants should learn from outcomes when the AI is right, and when predictions are hidden (T-C3-04).
- **Cautions:** P01 gives no reason for withholding feedback in main trials (P01-5-04). With only two training tasks, participants see little of the AI before the main trials. P02 S2's training is not separately described (P02-5-14). Neither paper tests the effect of feedback itself.
- **Depends on / affects:** Related to T-C5-02, T-C2-03, T-C2-07 and T-C3-04.
- **Agreement across papers:** Differ: P01 gives two practice trials and no feedback in the main trials; P02 gives 20 practice trials and feedback throughout.
- **Evidence:** P01-5-03, P01-5-04, P02-3-08, P02-5-02, P02-5-03, P02-5-14, P02-9-11
- **Support:** 2 papers (P01, P02); Reported.

### T-C5-04: Recording an initial decision before AI advice

- **Decision it addresses:** Whether participants decide alone first and then see the AI advice (sequential, judge-advisor style), or see the advice straight away.
- **Options seen in the papers:**
  - Sequential two-step trial with free revision: read the review without AI advice, classify it and rate confidence; then see the AI advice (with or without explanation); then may change the decision and rate confidence again, in P01 (hotel reviews; crowd workers; 16 trials). Reason: following the judge-advisor system paradigm, to keep track of how the human would have decided without advice; "For the AoR measurement concept, sequential task processing is essential".
  - Sequential trial with a choice: (1) own prediction, (2) AI information per condition, (3) choose own or model's prediction as final, taken automatically when they agree in with-prediction conditions, (4) feedback, in P02 S1 (income prediction; MTurk; 40 trials in random order); S2 used the same setup. No reason given.
- **Applies when:** The reliance measure needs the unaided decision (T-C5-05), or the study has no separate no-AI condition (T-C3-02). In P02 it supplies human-alone accuracy and the disagreement trials used by switch percentage.
- **Cautions:** The sequential setup changes the task: deciding first may prepare people mentally, may reduce over-reliance, and may cause anchoring; it may not be possible in real settings, so the measure is "an approximation of real human behavior" (P01-8-04). P01 suggests anchoring may explain its low RAIR (29.59% in control) (P01-7-04). P01 does not report trial order (P01-5-06); P02 randomised it (P02-5-06). P02 uses the same sequence without discussing these side effects (P02-5-03). See T-C7-02 for alternatives.
- **Depends on / affects:** Required by T-C5-05, T-C5-06, T-C5-07 and T-C5-09; supports T-C3-02; see T-C7-02; interacts with T-C4-04.
- **Agreement across papers:** Agree on recording an unaided decision first; differ in the final step (free revision with confidence ratings in P01; choice between own and AI prediction in P02), and only P01 gives a reason.
- **Evidence:** P01-3-05, P01-5-05, P01-5-06, P01-7-04, P01-8-04, P02-5-03, P02-5-04, P02-5-06, P02-5-08, P02-5-10
- **Support:** 2 papers (P01, P02); Reported.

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
- **Applies when:** P01's measure fits when the task is classification, the design records an initial decision, and the instance set contains both cases where the human is wrong and the AI right and cases where the human is right and the AI wrong. P02's measures fit when the study is about trust calibration across AI confidence levels rather than split by AI correctness; switch percentage also works with blind delegation (T-C3-04).
- **Cautions:** In P01, cases where the initial decision and AI advice agree are excluded, because reliance cannot be identified there; cases where the final decision differs from both are also outside the measure (P01-5-07, P01-8-07). Optimal AoR is likely only a theoretical goal (P01-8-08). P01's concept is limited to classification (P01-8-03). Keeping RAIR and RSR apart matters: in P01 explanations raised RAIR but did not change RSR, which the authors read as RAIR not rising simply through relying more (P01-7-02, P01-7-03). P02's switch percentage counts switches without splitting by whether the AI was correct, so calibration only shows through the confidence-level split (P02-5-08, P02-7-04). P02's agreement percentage includes trials agreed from the start, so it mixes initial agreement with switching (P02-5-09). The two switch-percentage definitions use different denominators (P02-5-08).
- **Depends on / affects:** Requires T-C5-04 and T-C2-02; defined by T-C1-01; analysed in T-C6-01 and T-C6-06; related to T-C5-06 and T-C5-08.
- **Agreement across papers:** Differ. Both build their main measure on disagreement between the initial decision and the AI (P01 excludes agreement cases; P02's switch percentage with prediction shown counts only disagreements), but P01 splits by whether the human and the AI were correct, while P02 splits by AI confidence level and calls the measure trust.
- **Evidence:** P01-5-07, P01-5-08, P01-5-09, P01-5-10, P01-7-02, P01-7-03, P01-8-03, P01-8-07, P01-8-08, P02-5-08, P02-5-09, P02-7-04
- **Support:** 2 papers (P01, P02); Reported.

### T-C5-06: Judging appropriate reliance by team performance

- **Decision it addresses:** How to decide whether the human-AI team reached appropriate reliance or did better than the human and the AI alone.
- **Options seen in the papers:**
  - Performance-based state: "Appropriate Reliance(AR) = 1, if P_{H&AI} > max(P_H, P_AI); 0, otherwise" (Eq. 4), with P_{H&AI} the performance after AI advice, P_H the human's own performance and P_AI the AI's performance, in P01 (following Talone and Wang and Yin).
  - Condition linking the reliance metric to complementary team performance: "CTP = 1, if RSR ∗ IA > (1 − RAIR) ∗ CA; 0, otherwise" (Eq. 6), where IA is the number of instances where the human is initially correct and gets incorrect advice and CA the number where the human is initially incorrect and gets correct advice; "Provided that nothing changes in the cases where the initial decision of the human and the AI advice are the same." In P01.
  - Comparing AI-assisted accuracy with AI accuracy and with human accuracy, across AI confidence levels, without a formal state definition: the difference between AI-assisted and AI accuracy is analysed, in P02 S1 (income prediction; MTurk).
- **Applies when:** P01's state fits when the study wants a yes/no judgement of whether the team beat both the human and the AI. P02's comparison fits when the question is whether the team gains in particular confidence ranges.
- **Cautions:** AR here is about performance only, not ethics (P01-8-09). In P01 the team was not significantly better than the human, so AR was not reached; "Further means would be necessary to reach AR." (P01-7-07). The result depends on the experienced AI accuracy (50% in P01; T-C2-03) and on task difficulty (T-C7-01). In P02 S1, AI-assisted predictions were not more accurate than the AI alone, even at low confidence, and humans were less accurate than the AI at every confidence level (P02-7-09); the authors attribute this to aligned error boundaries (P02-7-12).
- **Depends on / affects:** Requires T-C5-04, T-C5-05, T-C5-09; compared in T-C6-02; linked to T-C2-07 and T-C7-01.
- **Agreement across papers:** Agree that neither study's team beat both the human and the AI; differ in the reason given (near-chance humans and 50% experienced AI accuracy in P01; aligned human and AI errors in P02) and in whether a formal AR state is defined (P01 only).
- **Evidence:** P01-5-11, P01-5-12, P01-7-07, P01-8-09, P02-5-11, P02-7-09, P02-7-12
- **Support:** 2 papers (P01, P02); Reported.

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
- **Applies when:** P01's questionnaire fits when trust in the specific AI advisor is a mediator, measured once per participant. P02's behavioural measure fits when the interest is trusting behaviour per trial and per AI confidence level.
- **Cautions:** A questionnaire at the end cannot show change across trials. Explanations had no effect on self-reported trust in P01, which the authors link to many confounding factors (P01-7-08); that trust did predict RAIR and RSR (P01-7-09). P02 did not measure participants' mental model directly, only the behaviour (P02-5-13, P02-8-04).
- **Depends on / affects:** Construct defined in T-C1-01 and T-C1-02; placed in T-C5-01; used in T-C6-03 (P01) and T-C6-06 (P02).
- **Agreement across papers:** Differ. P01 uses a self-report scale as a mediator and found it predicted reliance (P01-7-09); P02 rejects self-report, citing prior work, and uses behaviour. P02 did not test self-report, so the two do not directly conflict.
- **Evidence:** P01-1-12, P01-5-15, P01-7-08, P01-7-09, P02-1-08, P02-5-12, P02-5-13, P02-8-04
- **Support:** 2 papers (P01, P02); Reported.

### T-C5-09: Measuring task performance

- **Decision it addresses:** How to measure human, AI and AI-assisted performance.
- **Options seen in the papers:**
  - Accuracy, used because both classes are equally distributed; human accuracy from the initial decisions over all 16 instances and AI-assisted accuracy from the revised decisions, in P01 (balanced binary classification).
  - Accuracy of three predictions per trial: the participant's own before AI information, the AI's, and the final AI-assisted one; plus the difference between AI-assisted and AI accuracy, analysed by AI confidence level, in P02 S1 and S2 (income prediction).
- **Applies when:** The design records both the initial and the final decision. P01 uses accuracy because classes are balanced.
- **Cautions:** P01 describes accuracy as "the percentage of correctly classified images" although the stimuli are text reviews, a reporting inconsistency (P01-5-16). Accuracy may not suit imbalanced classes; P01's reason for using it is the balance. The P02 extraction gives no reason for using accuracy and no class balance on the trials (P02-5-10).
- **Depends on / affects:** Requires T-C5-04; used in T-C5-06 and T-C6-02.
- **Agreement across papers:** Agree on accuracy of the initial and final decisions; P02 also reports AI accuracy on the trials and breaks results down by AI confidence level.
- **Evidence:** P01-2-10, P01-5-16, P02-5-10, P02-5-11, P02-7-08
- **Support:** 2 papers (P01, P02); Reported.

## C6 Analysis

### T-C6-01: Choosing the unit of analysis and handling repeated trials

- **Decision it addresses:** Whether to analyse at the trial or participant level, and how to treat many trials per participant.
- **Options seen in the papers:**
  - Aggregate trials per participant: per-participant ratios (RAIR, RSR) and a sum (change in confidence), analysed at participant level (N = 199), with no trial-level or mixed model, in P01 (16 trials per participant; between-subject).
  - Aggregate trials per participant and per AI confidence level, keeping confidence level as a within-participant factor: degrees of freedom F(1, 64) for between factors and F(4, 256) for confidence-level effects in S1, and F(2, 24) and F(8, 96) in S2, imply a mixed (repeated-measures) ANOVA on per-participant percentages per confidence level, in P02 (40 trials, 8 per confidence bin).
- **Applies when:** The measures are defined as ratios, sums or percentages over trials (T-C5-05, T-C5-07). P02's version fits when a trial-level property (AI confidence) is a factor.
- **Cautions:** Neither paper states its unit of analysis or how it handled repeated measures; both are inferred, in P01 from its formulas and SEM sample size (P01-6-03, P01-6-04), in P02 from degrees of freedom (P02-6-05, P02-6-06, P02-9-12, P02-9-13). Per-participant ratios rest on few cases: with 16 trials in P01, only some fall into the CA or IA denominators; in P02 each confidence level has 8 trials per participant, and switch percentage with prediction shown counts only disagreement trials (P02-5-08).
- **Depends on / affects:** Follows from T-C5-05 and T-C5-07; affects T-C6-02, T-C6-03 and T-C6-06.
- **Agreement across papers:** Agree on aggregating trials to the participant level with no trial-level model, and on not stating it; differ in that P02 keeps a within-participant factor.
- **Evidence:** P01-6-03, P01-6-04, P02-5-08, P02-6-05, P02-6-06, P02-9-12, P02-9-13
- **Support:** 2 papers (P01, P02); Inferred.

### T-C6-02: Comparing conditions and comparing team with human and AI

- **Decision it addresses:** Which tests to use for differences between conditions and for judging whether the team beat the human or AI.
- **Options seen in the papers:**
  - t-tests "after controlling for normality" between conditions on RAIR, RSR, change in confidence and accuracies, in P01 (two between-subject conditions).
  - Comparing the human-to-AI-assisted accuracy difference between conditions (2.45 pp vs −1.56 pp; t = 2.29, p = 0.02), and comparing AI-assisted accuracy with human accuracy and down-sampled AI performance to judge CTP/AR, in P01.
  - Factorial ANOVAs: a four-factor ANOVA (confidence × prediction × model completeness × model confidence level) on switch percentage, with ANOVAs on agreement percentage and AI-assisted accuracy and an analysis of the difference between AI-assisted and AI accuracy, in P02 S1 (8 between-subject conditions plus within-participant confidence level).
  - ANOVA with a 3-level information factor and its interaction with confidence level, followed by Tukey's HSD post-hoc test between the three levels, on switch percentage; the same factor tested on agreement percentage and AI-assisted accuracy, in P02 S2.
- **Applies when:** P01's t-tests fit two independent groups with participant-level outcomes. P02's ANOVAs fit factorial designs with a within-participant factor.
- **Cautions:** P01 reports a significant between-condition difference in the human-to-AI-assisted gain but also says team performance was not significantly different from human accuracy (P01-7-06, P01-7-07); be clear which comparison supports which claim. Shapiro's test showed non-normal variables (P01-6-06), yet t-tests were used; P01 does not explain this. P02 reports no assumption checks (P02-6-12).
- **Depends on / affects:** Uses T-C6-01, T-C5-06, T-C5-09; see T-C6-05 and T-C6-06.
- **Agreement across papers:** Differ in tests, each matching its design (two groups vs factorial with a within factor); neither reports adequate assumption handling.
- **Evidence:** P01-6-01, P01-6-02, P01-6-06, P01-7-06, P01-7-07, P02-6-01, P02-6-03, P02-6-04, P02-6-07, P02-6-08, P02-6-09, P02-6-12
- **Support:** 2 papers (P01, P02); Reported.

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
- **Applies when:** Neither paper gives reasons for its thresholds.
- **Cautions:** Treating p < 0.1 as support and making many tests without correction raises the risk of false positives (P01-6-10, P01-6-12). Key findings in P01 rest on these lenient levels, e.g. H1b at p < 0.1 (P01-7-02), H2 and H3b at p < 0.1 (P01-7-05, P01-7-10). P02 runs several ANOVAs in S1 with no correction described (P02-9-14), and its alpha level is not stated (P02-6-11).
- **Depends on / affects:** Applies to T-C6-02, T-C6-03, T-C6-04, T-C6-06; linked to T-C4-02.
- **Agreement across papers:** Differ: P01 treats p < 0.1 as support; P02 implies .05. Neither corrects across its main tests; only P02 uses a post-hoc correction (Tukey's HSD).
- **Evidence:** P01-6-10, P01-6-12, P01-6-13, P01-7-02, P01-7-05, P01-7-10, P01-7-11, P02-6-08, P02-6-10, P02-6-11, P02-9-14
- **Support:** 2 papers (P01, P02); Reported (P02 threshold Inferred).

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
- **Agreement across papers:** Single paper; P01 has no confidence-level factor.
- **Evidence:** P02-6-01, P02-6-02, P02-6-03, P02-6-07, P02-6-08, P02-7-04, P02-7-05, P02-7-06, P02-7-07, P02-7-09, P02-7-10
- **Support:** 1 paper (P02); Reported.

## C7 Validity threats and limitations

### T-C7-01: Task difficulty and human knowledge limit appropriate reliance

- **Decision it addresses:** Whether participants have enough task knowledge, and knowledge different enough from the AI's, to tell good from bad advice and to add to the AI.
- **Options seen in the papers:**
  - Hard task with lay participants: deception detection, where humans do only slightly better than chance, in P01 (crowd workers; human accuracy about 54-56%).
  - Moderate task with lay participants given knowledge aids: human accuracy 65% in S1 and 63% in S2 vs AI 75% on the trials, in P02 (MTurk; income prediction; chance column and training), but with human and AI errors largely aligned.
- **Applies when:** Choosing a task and pool (T-C2-01, T-C2-07, T-C4-01).
- **Cautions:** P01 reports that its task makes appropriate reliance hard because discrimination needs domain knowledge (P01-8-01). P01 suggests measuring newly learned knowledge (performance before and after working with the AI) as a mediator in future work (P01-8-11). In P02 the aids came from the same data as the model, so low-confidence cases were hard for both and accuracy did not improve (P02-7-09, P02-7-12). P02 says results may differ where error boundaries are complementary, for example when humans have unique knowledge (P02-8-06, P02-8-09).
- **Depends on / affects:** Affects T-C2-01, T-C2-07, T-C4-01, T-C5-06.
- **Agreement across papers:** Agree that limited human knowledge relative to the AI limited gains from AI advice; differ in cause (near-chance humans in P01; humans whose knowledge overlapped the AI's in P02).
- **Evidence:** P01-8-01, P01-7-01, P01-8-11, P02-7-08, P02-7-09, P02-7-11, P02-7-12, P02-8-01, P02-8-06, P02-8-09
- **Support:** 2 papers (P01, P02); Reported.

### T-C7-02: Side effects of the sequential decision setup and alternatives

- **Decision it addresses:** How the deciding-alone-first design may bias reliance, and what else could estimate the unaided decision.
- **Options seen in the papers:**
  - Accept the sequential setup as an approximation, in P01: it may prepare people, reduce over-reliance and cause anchoring; it may not exist in real settings.
  - Alternatives named but not tried: simulate a human model from a data set of people solving the task without AI, or use a latent construct; both are also approximations and should be compared in future work, in P01.
- **Applies when:** Any design using T-C5-04, which both P01 and P02 use. The discussion of side effects and alternatives is seen only in P01.
- **Cautions:** P01 links anchoring to its low RAIR (29.59% in control, read as "a severe share of under-reliance") (P01-7-04). P02 uses a sequential setup without discussing these effects (P02-5-03).
- **Depends on / affects:** Qualifies T-C5-04, T-C5-05, T-C3-02.
- **Agreement across papers:** Only P01 discusses these effects; P02 uses the same kind of setup without comment, so there is no comparison of views.
- **Evidence:** P01-8-04, P01-8-05, P01-7-04, P02-5-03
- **Support:** 1 paper discusses it (P01); Reported.

### T-C7-03: Limits on generalising the findings

- **Decision it addresses:** Which parts of the design limit how far results carry to other settings.
- **Options seen in the papers:**
  - P01 names: crowd workers rather than professionals (P01-8-06); one explanation type, LIME (P01-8-02); a measurement concept for classification only (P01-8-03); an experiment "conducted in a limited scope" (P01-8-10).
  - P02 names: non-expert participants (P02-8-01); a contrived task with no responsibility for outcomes, with ethical care needed for future studies with more real-world impact (P02-8-02); dependence on calibrated model probabilities (P02-8-03); mental model not measured (P02-8-04); drawbacks of confidence scores (P02-8-05); aligned human and AI error boundaries (P02-8-06); different human-AI performance profiles across studies, so studies should characterise or control human performance and error-boundary alignment (P02-8-07); one explanation design and algorithm (P02-8-08).
- **Applies when:** Writing the limitations of any study of this type; also when planning which factors to vary.
- **Cautions:** P01 also excludes human-AI collaboration cases (final decision differs from both initial decision and advice) from scope (P01-8-07). P02 explains its differences from Lai and Tan by different human-AI performance profiles (P02-8-07), a reason not to carry findings across setups without checking that profile.
- **Depends on / affects:** Relates to T-C2-01, T-C2-04, T-C2-06, T-C2-07, T-C4-01, T-C5-05, T-C5-08.
- **Agreement across papers:** Agree that lay crowd participants and a single explanation design limit generalisation; P02 adds the contrived task, calibrated probabilities, error-boundary alignment and unmeasured mental models.
- **Evidence:** P01-8-02, P01-8-03, P01-8-06, P01-8-07, P01-8-10, P02-8-01, P02-8-02, P02-8-03, P02-8-04, P02-8-05, P02-8-06, P02-8-07, P02-8-08
- **Support:** 2 papers (P01, P02); Reported.
