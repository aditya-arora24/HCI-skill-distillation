# P02: Zhang, Liao, Bellamy (2020). Effect of Confidence and Explanation on Accuracy and Trust Calibration in AI-Assisted Decision Making. FAT* 2020.

Paper file: paper.md (arXiv HTML version converted to Markdown; PDF file name not given to the extractor)
Version: arXiv v1 (7 Jan 2020), 11 pages
Page numbers: The copy used has no page numbers. The Page column gives the section number and heading (e.g. "Sec. 3.1.4 Procedure") instead of a page number.
Extracted by: Claude (Opus 5.5), Claude Code subagent   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Keep the two experiments separate

## 0. Study context

### S1: Experiment 1 (Effect of showing AI confidence score)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | Sec. 3 Experiment 1: Effect of showing AI confidence score |
| Task | Income prediction: predict whether a person's annual income exceeds $50K from 8 profile attributes (1994 Census / UCI Adult Data Set), each shown with a "chance" value out of 10; participant made own prediction, then chose own or model's prediction as final | Sec. 3.1.2 Task and Materials; Sec. 3.1.4 Procedure |
| Participants | Amazon Mechanical Turk; N = 72 (19 women, 2 declined to state gender) | Sec. 3.1.1 Participants |
| AI behaviour | ML model trained on a 70% split of the data (model type not stated); full model 84% and partial model (no marital status) 83% on a reserved test set; AI accuracy on experiment trials 75% because of stratified sampling. Depending on condition, the AI's prediction and/or confidence ("The model's prediction is correct N times out of 10 on individuals similar to this one") was shown; in without-prediction conditions participants chose whether to delegate to the AI without seeing its prediction | Sec. 3.1.3 Design; Sec. 3.2.2 Accuracy |
| Design | Mixed: 2 (show vs. not show confidence) x 2 (show vs. not show prediction) x 2 (full vs. partial model) between-subjects = 8 conditions, 9 participants each; AI confidence level (5 bins, 8 trials each) varied within participants | Sec. 3.1.3 Design |
| Main measures | Switch percentage; agreement percentage; participants' own accuracy; AI accuracy; AI-assisted accuracy | Sec. 3.2.1 Trust; Sec. 3.2.2 Accuracy |

### S2: Experiment 2 (Effect of local explanation)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | Sec. 4 Experiment 2: Effect of Local Explanation |
| Task | Same income prediction task and setup as S1 | Sec. 4 Experiment 2: Effect of Local Explanation |
| Participants | N = 9 (4 women); platform not stated for S2 (same setup as S1). For analysis, combined with the full-model, with-prediction baseline and with-confidence conditions of S1 | Sec. 4.1 Experiment Setup; Sec. 4.2 Results |
| AI behaviour | Full model, prediction shown, plus a local explanation (bar chart of each attribute's contribution, Shapley method); AI accuracy on trials 75% | Sec. 4.1 Experiment Setup; Sec. 4.2.2 Accuracy |
| Design | Single condition run (full model, with prediction, with explanation); analysed as a 3-level between-subjects factor (no info vs. confidence vs. explanation) with S1 data, with confidence level within participants | Sec. 4.1 Experiment Setup; Sec. 4.2 Results; Sec. 4.2.1 Trust |
| Main measures | Switch percentage; agreement percentage; human accuracy; AI accuracy; AI-assisted accuracy | Sec. 4.2.1 Trust; Sec. 4.2.2 Accuracy |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-1-01 | S1 | H1 | "Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence." | None given beyond the introduction's argument that confidence scores reflect the chance the AI is correct, so people should rely on AI when confidence is high | Sec. 3 Experiment 1; Sec. 1 Introduction | Reported |
| P02-1-02 | S1 | H2 | "Showing AI confidence score improves accuracy of AI-assisted predictions." | H2 assumes that if H1 holds, humans may adopt the AI's recommendation at the right time and avoid following wrong recommendations | Sec. 3 Experiment 1 | Reported |
| P02-1-03 | S1 | RQ1 | How showing vs. not showing the AI's prediction affects trust, AI-assisted accuracy, and the effect of confidence score on trust calibration. Not showing = blind delegation | Blind delegation happens in real-world scenarios where delegation must happen beforehand or AI decisions have latency; also a stricter test of trust and trust calibration, following Bansal et al. | Sec. 3 Experiment 1 | Reported |
| P02-1-04 | S1 | RQ2 | How knowing to have more domain knowledge than the AI affects humans' trust, AI-assisted accuracy, and the effect of confidence score on trust calibration | Human experts often possess domain knowledge not captured by the training data | Sec. 3 Experiment 1; Sec. 3.1.3 Design | Reported |
| P02-1-05 | S2 | H3 | Showing explanation could support trust calibration | Local explanation is suggested to help people judge whether to trust a particular prediction and could expose uncertainty underlying a prediction | Sec. 4 Experiment 2: Effect of Local Explanation | Reported |
| P02-1-06 | S2 | H4 | Showing explanation could improve AI-assisted predictions | Same as H3 | Sec. 4 Experiment 2: Effect of Local Explanation | Reported |
| P02-1-07 | all | Central construct: trust calibration | Goal is to calibrate trust on a case-by-case basis (knowing when to trust or distrust the AI), stated as distinct from enhancing trust | Enhancing trust for an inferior model is deceiving; high-performance indicators may not help people distinguish cases to trust from those not to | Sec. 1 Introduction; Sec. 2 Related Work | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-2-01 | S1 | Task | Predict whether a person's annual income would exceed $50K based on demographic and job information | Designed so participants could achieve comparable performance to an AI model | Sec. 3 Experiment 1; Sec. 3.1.2 Task and Materials | Reported |
| P02-2-02 | S1 | Dataset | 1994 Census Data, Adult Data Set, UCI Machine Learning Repository; 48,842 instances, 14 attributes; binary income above/below $50K used as ground truth | None given | Sec. 3.1.2 Task and Materials | Reported |
| P02-2-03 | S1 | Feature selection | 8 most important of 14 attributes, by feature importance of a Gradient Boosting Decision Tree model over all the data; used as model features and as profile features shown to participants | None given | Sec. 3.1.2 Task and Materials | Reported |
| P02-2-04 | S1 | Train/test split | Model trained on a 70% random split; prediction trials drawn from the remaining 30% (Sec. 3.1.2). Model accuracies are reported "when evaluated on a reserved 20% test set" (Sec. 3.1.3). The two descriptions of the held-out portion differ (30% vs. 20%) | None given | Sec. 3.1.2 Task and Materials; Sec. 3.1.3 Design | Reported (inconsistent) |
| P02-2-05 | S1 | AI model type | Paper says "ML models are trained"; the model type of the prediction models is not named (GBDT is named only for feature importance) | None given | Sec. 3.1.2 Task and Materials | Reported |
| P02-2-06 | S1 | AI accuracy (test data) | Full model 84%, partial model 83% on reserved test set | Partial model accuracy kept close so the focus was not on trust in an inferior model | Sec. 3.1.3 Design | Reported |
| P02-2-07 | S1 | AI accuracy (experiment trials) | AI accuracy on trials 75%, lower than test accuracy because of stratified sampling | Stratified sampling (see P02-2-10) | Sec. 3.2.2 Accuracy | Reported |
| P02-2-08 | S1 | Confidence calibration check | Authors checked their models and found predicted probabilities matched outcome probabilities very well; method of the check not described | Some ML models' predicted probabilities deviate from true outcome probabilities (poor calibration) | Sec. 3.1.3 Design | Reported |
| P02-2-09 | S1 | Chance column (domain-knowledge aid) | Profile table had a third column showing chance (0 to 10) that a person with that attribute value earns above $50K; computed from training data as percentage x 10, rounded; continuous attributes (Age, Years of Education) computed over a range shown on mouse hover | MTurk workers unlikely familiar with the task, so domain knowledge was boosted; frequencies used because people understand frequencies better than probabilities; analogous to statistics experts have in real-world scenarios | Sec. 3.1.2 Task and Materials | Reported |
| P02-2-10 | S1 | Instance selection | Stratified sampling across confidence levels: confidence range 50% to 100% divided into five 10% bins; 8 trials randomly sampled from each bin per participant (40 trials) | Focus on calibration for cases where AI is more or less reliable; increases number of low-certainty cases and allows comparison across certainty levels | Sec. 3.1.3 Design | Reported |
| P02-2-11 | S1 | Confidence display | "The model's prediction is correct N times out of 10 on individuals similar to this one", N = rounded confidence probability x 10. Confidence defined as the model's predicted probability for the most likely outcome | Like the chance number (frequency format) | Sec. 3.1.3 Design | Reported |
| P02-2-12 | S1 | Partial-model interface | Participants in partial-model condition were told the model did not consider marital status; marital status attribute marked in profile table with text "extra information for you" | To make participants subjectively know they had more domain knowledge than the AI | Sec. 3.1.3 Design | Reported |
| P02-2-13 | S1 | Countdown | 10-second countdown on each trial before the submit button was enabled | Encouraging participants to pay more attention in each decision | Sec. 3.1.4 Procedure | Reported |
| P02-2-14 | S1 | Incentive for ecological validity | Monetary bonus linked to correctness of final prediction (see section 4) | Intended setup close to real-world decisions where humans are motivated to optimize outcomes; prior research shows such reward is effective | Sec. 3.1.2 Task and Materials | Reported |
| P02-2-15 | S2 | Explanation interface | Visual bar chart showing each attribute's contribution to the prediction, generated with the Shapley method; orange bars = higher likelihood above 50K, blue bars = below 50K; light blue bottom bar = base chance | None given beyond H3/H4 motivation | Sec. 4.1 Experiment Setup (Figure 7) | Reported |
| P02-2-16 | S2 | Task and materials otherwise | Same setup as Experiment 1, with explanations instead of confidence scores | None given | Sec. 4 Experiment 2: Effect of Local Explanation | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-3-01 | S1 | Factor: confidence | Show vs. not show AI confidence | Main goal of the experiment (H1, H2) | Sec. 3.1.3 Design | Reported |
| P02-3-02 | S1 | Factor: prediction | Show AI prediction vs. not show (participant chooses whether to delegate without seeing prediction); feedback on correctness given in both | Not-show is a stricter test of trust; feedback lets participants still experience AI performance | Sec. 3.1.3 Design | Reported |
| P02-3-03 | S1 | Factor: model completeness | Full model vs. partial model trained without marital status (most important attribute) | To explore effect of knowing to have more information than the AI (RQ2) | Sec. 3.1.3 Design | Reported |
| P02-3-04 | S1 | Design and assignment | 2x2x2 = 8 conditions; 9 participants randomly assigned to each | None given | Sec. 3.1.3 Design | Reported |
| P02-3-05 | S1 | Within-participant factor | AI confidence level (5 bins) varied within participants via stratified trial sampling; entered as a factor in the ANOVA | Inferred from stratified sampling per participant and its use as a factor in the four-factor ANOVA | Sec. 3.1.3 Design; Sec. 3.2.1 Trust | Inferred |
| P02-3-06 | S1 | Baseline | Without-confidence conditions serve as comparison for confidence | None given | Sec. 3.2.1 Trust | Reported |
| P02-3-07 | S2 | Condition run | Only full-model, with-prediction condition, with local explanation instead of confidence | Full-model only because Exp. 1 showed no significant effect of model completeness; with-prediction only because participants could derive the prediction from the explanation graph | Sec. 4.1 Experiment Setup | Reported |
| P02-3-08 | S2 | Comparison conditions | Data combined with S1's baseline and with-confidence conditions (both full-model, with-prediction): factor "model information" = no info vs. confidence vs. explanation | Goal was to compare explanation with baseline and with confidence | Sec. 4.2 Results; Sec. 4.2.1 Trust | Reported |
| P02-3-09 | S2 | Assignment | How S2 participants were assigned relative to S1 (separate recruitment, not randomised together with S1 conditions) is not described | None given | Sec. 4.1 Experiment Setup | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-4-01 | S1 | Platform | Amazon Mechanical Turk | None given | Sec. 3.1.1 Participants | Reported |
| P02-4-02 | S1 | Sample size | 72 participants (9 per condition x 8) | None given | Sec. 3.1.1 Participants; Sec. 3.1.3 Design | Reported |
| P02-4-03 | S1 | Demographics | 19 women, 2 declined to state gender; 16 aged 18-29, 32 aged 30-39, 15 aged 40-49, 9 over 50 | None given | Sec. 3.1.1 Participants | Reported |
| P02-4-04 | S1 | Payment | Base pay $3 plus bonus of +5 cents per correct final prediction and -2 cents per wrong one; mean bonus $1.16, mean total $4.16 for a half-hour experiment | Prior research showed such a reward design motivates optimizing the decision outcome | Sec. 3.1.2 Task and Materials; Sec. 3.1.4 Procedure | Reported |
| P02-4-05 | S1 | Eligibility, exclusions, attention checks | No eligibility criteria, exclusions or attention checks described | None given | Sec. 3.1.1 Participants; Sec. 3.1.4 Procedure | Reported |
| P02-4-06 | S1 | Consent | Participants gave consent on the experimental website before instructions | None given | Sec. 3.1.4 Procedure | Reported |
| P02-4-07 | S2 | Sample size | 9 participants | None given | Sec. 4.1 Experiment Setup | Reported |
| P02-4-08 | S2 | Demographics | 4 women; 1 aged 18-29, 4 aged 30-39, 2 aged 40-49, 2 above 50 | None given | Sec. 4.1 Experiment Setup | Reported |
| P02-4-09 | S2 | Platform and payment | Not stated separately; S2 "had the same setup as Experiment 1", so MTurk and the same pay scheme are implied | Inferred from "same setup as Experiment 1" | Sec. 4 Experiment 2: Effect of Local Explanation | Inferred (unsure) |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-5-01 | S1 | Instructions | Consent, then instructions on task goal and reading the profile table, tailored to assigned condition | None given | Sec. 3.1.4 Procedure | Reported |
| P02-5-02 | S1 | Training trials | 20 training trials; after each prediction, shown actual income category and AI's prediction (and AI confidence in with-confidence conditions); after training, told own accuracy and model accuracy for the last 10 training trials | So participants could learn from feedback and assess AI accuracy for different cases; to boost domain knowledge and performance | Sec. 3.1.4 Procedure; Sec. 3.1.2 Task and Materials | Reported |
| P02-5-03 | S1 | Task trial sequence | 40 task trials: (1) own prediction; (2) AI information shown per condition; (3) choose own or model's prediction as final; (4) feedback on whether participant and model were correct. In with-prediction conditions, if own prediction agreed with AI, it was automatically taken as final | None given | Sec. 3.1.4 Procedure | Reported |
| P02-5-04 | S1 | Trial order | Order of the 40 trials randomized | None given | Sec. 3.1.3 Design | Reported |
| P02-5-05 | S1 | Post-task | Demographic survey after the 40 task trials | None given | Sec. 3.1.4 Procedure | Reported |
| P02-5-06 | S1 | Switch percentage | Percentage of trials in which participant used the AI's prediction as final. With prediction shown: among trials where participant and AI disagreed. Without prediction: percentage of all trials delegated to AI. No formula given | Self-reported trust may not reliably indicate trusting behaviours; considered a stricter measure than agreement because it counts only intentional switching | Sec. 3.2.1 Trust | Reported |
| P02-5-07 | S1 | Agreement percentage | Percentage of trials in which final prediction agreed with AI's prediction. No formula given | Used in prior research (Lai and Tan) | Sec. 3.2.1 Trust | Reported |
| P02-5-08 | S1 | Accuracy measures | Accuracy of (a) participant's own prediction before AI information, (b) AI prediction, (c) final AI-assisted prediction; also difference between AI-assisted accuracy and AI accuracy | None given | Sec. 3.2.2 Accuracy | Reported |
| P02-5-09 | S1 | Self-reported trust | Not measured; trust measured only behaviourally | Prior work suggests subjective trust may not reliably indicate trusting behaviours, which are what matter | Sec. 3.2.1 Trust | Reported |
| P02-5-10 | S1 | Mental model | Mental model of error boundaries not measured directly | None given (authors state they focused on behavioural manifestation of trust calibration) | Sec. 5.1 Mental Model of Error Boundaries | Reported |
| P02-5-11 | S2 | Procedure and measures | Same setup as S1; switch percentage, agreement percentage, human, AI and AI-assisted accuracy reported | None given | Sec. 4 Experiment 2; Sec. 4.2.1 Trust; Sec. 4.2.2 Accuracy | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-6-01 | S1 | Main test (trust) | Four-factor ANOVA: confidence x prediction x model completeness x model confidence level, on switch percentage; same factors on agreement percentage | None given | Sec. 3.2.1 Trust | Reported |
| P02-6-02 | S1 | Without-confidence ANOVA | Separate ANOVA on without-confidence conditions for main effect of confidence level | To check trust stayed level across confidence levels when confidence not shown | Sec. 3.2.1 Trust | Reported |
| P02-6-03 | S1 | Accuracy ANOVA | ANOVA on AI-assisted accuracy across factors; also analysed difference between AI-assisted accuracy and AI accuracy | None given | Sec. 3.2.2 Accuracy | Reported |
| P02-6-04 | S1 | Unit of analysis and repeated measures | Degrees of freedom F(1,64) for between factors and F(4,256) for confidence level suggest participant-level percentages per confidence bin, with confidence level as a within-participant factor in a mixed ANOVA; the paper does not state the unit or name the ANOVA as repeated-measures | Inferred from reported degrees of freedom (72 participants - 8 cells = 64; 64 x 4 = 256) | Sec. 3.2.1 Trust | Inferred (unsure) |
| P02-6-05 | S2 | Analysis | S2 data combined with S1 full-model, with-prediction baseline and with-confidence conditions; ANOVA with model information (3 levels) and model confidence level; Tukey HSD post-hoc tests | Goal to compare explanation with baseline and confidence | Sec. 4.2 Results; Sec. 4.2.1 Trust | Reported |
| P02-6-06 | S2 | Unit of analysis | F(2,24) and F(8,96) imply 27 participants (9 per group) with confidence level within participants; not stated directly | Inferred from degrees of freedom | Sec. 4.2.1 Trust | Inferred (unsure) |
| P02-6-07 | all | Significance threshold | No alpha level stated; p-values reported exactly | None given | Sec. 3.2 Results; Sec. 4.2 Results | Reported |
| P02-6-08 | all | Multiple comparisons | Tukey HSD used for post-hoc comparisons in S2; no other correction mentioned | None given | Sec. 4.2.1 Trust | Reported |
| P02-6-09 | all | Assumption checks | None described | None given | Sec. 3.2 Results; Sec. 4.2 Results | Reported |
| P02-6-10 | all | Error bars | Error bars show +/- one standard error | None given | Sec. 3.2.1 Trust (Figure 2 caption) | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-7-01 | S1 | Confidence raised switching | Main effect of showing confidence on switch percentage: F(1,64)=4.64, p=.035 | None given | Sec. 3.2.1 Trust | Reported |
| P02-7-02 | S1 | Calibration effect | Interaction of showing confidence x AI confidence level on switch percentage: F(4,256)=15.8, p<.001; trust enhanced above 80% confidence, little difference at 50-80%, possibly lower when shown confidence <60%. On agreement percentage: F(4,256)=3.82, p=.005. H1 supported | None given | Sec. 3.2.1 Trust | Reported |
| P02-7-03 | S1 | Flat trust without confidence | Without confidence, confidence level had no significant effect on switching: F(4,128)=1.84, p=.126 | None given | Sec. 3.2.1 Trust | Reported |
| P02-7-04 | S1 | Null: showing prediction | No main effect of showing prediction on switch percentage: F(1,64)=0.217, p=.643; calibration effect held with and without prediction (three-way interaction F(4,256)=0.266, p=.899; agreement F(4,256)=0.331, p=.857) | None given | Sec. 3.2.1 Trust | Reported |
| P02-7-05 | S1 | Null: model completeness | No effect of model completeness on switching: F(1,64)=0.07, p=.792 | Two models had similar accuracy, so participants acted rationally | Sec. 3.2.1 Trust | Reported |
| P02-7-06 | S1 | Human vs. AI accuracy | Participants' own accuracy 65% (14 of 72 under 60%); AI accuracy 75%; no significant variation across conditions | None given | Sec. 3.2.2 Accuracy | Reported |
| P02-7-07 | S1 | Null: AI-assisted accuracy | No significant effect of confidence or prediction on AI-assisted accuracy; only confidence level (F(4,256)=79.6, p<.001) and its interaction with model completeness (F(4,256)=2.95, p=.021) significant; no factor affected AI-assisted minus AI accuracy. H2 rejected | Correlation between model and human uncertainty: low-confidence trials were also harder for humans; humans less accurate than AI at all confidence levels | Sec. 3.2.2 Accuracy | Reported |
| P02-7-08 | S1 | Unexpected result | Authors expected AI-assisted prediction to beat AI alone at low confidence; it did not | Error boundaries of human and AI largely aligned | Sec. 3.2.2 Accuracy; Sec. 5.2 Alignment of Human's and AI's Error Boundaries | Reported |
| P02-7-09 | S2 | Explanation did not calibrate trust | Model information effect on switching F(2,24)=4.17, p=.028; interaction with confidence level F(8,96)=3.81, p<.001. Tukey: confidence > baseline (p=.011) and > explanation (p<.001); explanation vs. baseline p=.66. Agreement: F(2,24)=0.637, p=.537. H3 rejected | Authors speculate inferring confidence from summed contributions may not be obvious to people without ML training; possible information overload or ignoring; possible limits of visual design or algorithm | Sec. 4.2.1 Trust; Sec. 5.3 Explainability for Trust Calibration | Reported |
| P02-7-10 | S2 | Null: AI-assisted accuracy | Human accuracy 63%, AI 75%; no difference in AI-assisted accuracy across model information conditions, F(2,24)=0.810, p=.457; reverse trend of lower accuracy with explanation. H4 rejected | None given | Sec. 4.2.2 Accuracy | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-8-01 | all | Non-expert participants | Participants not experts in income prediction; mitigated by training and chance column; called "human grounded evaluation" using lay people as proxy | Experiments with real experts can be extremely expensive; participant accuracy only 10% below the model suggests the enhancements worked | Sec. 6 Limitations | Reported |
| P02-8-02 | all | Contrived task | Participants not held responsible for outcomes; mitigated by outcome-based bonus; higher-impact scenarios must be run with caution | Ethical concerns | Sec. 6 Limitations | Reported |
| P02-8-03 | all | Dependence on calibrated probabilities | Showing confidence depends on the model's predicted probabilities being well calibrated; some models (e.g. SVM) are not, possibly addressed by Platt Scaling or Isotonic Regression | None given | Sec. 6 Limitations | Reported |
| P02-8-04 | S1 | Aligned error boundaries | Human and AI error boundaries largely aligned; partial-model condition may not have given humans sufficient advantage; complementary error boundaries might yield accuracy gains (untested) | Model trained on same data and features from which chance numbers were derived | Sec. 5.2 Alignment of Human's and AI's Error Boundaries | Reported |
| P02-8-05 | all | Generalizability across setups | Results differ from Lai and Tan; studies that do not characterize or control human performance profile and error-boundary alignment relative to AI may not generalize | Different human-AI performance relations across setups | Sec. 5.2 Alignment of Human's and AI's Error Boundaries | Reported |
| P02-8-06 | S1 | Mental model not measured | Did not measure mental model directly, only behavioural trust calibration | None given | Sec. 5.1 Mental Model of Error Boundaries | Reported |
| P02-8-07 | S1 | Drawbacks of confidence scores | Confidence scores not always well calibrated; numeric scores may not be interpreted meaningfully by all, especially in complex tasks; may be insufficient to build a mental model | None given | Sec. 5.1 Mental Model of Error Boundaries | Reported |
| P02-8-08 | S2 | Explanation design specificity | Some problems may be specific to the visual design adopted; underlying algorithm may not faithfully reflect prediction certainty; classification model may lack obvious flaws | None given | Sec. 5.3 Explainability for Trust Calibration | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P02-9-01 | Sample size justification | No power analysis or reason for 9 per condition (S1) or 9 participants (S2) | Sec. 3.1.1 Participants; Sec. 3.1.3 Design; Sec. 4.1 Experiment Setup | Not reported |
| P02-9-02 | Eligibility criteria | None stated (no country, language, approval rate or expertise criteria) | Sec. 3.1.1 Participants; Sec. 4.1 Experiment Setup | Not reported |
| P02-9-03 | Exclusion criteria and number excluded | None stated | Sec. 3.1.1 Participants; Sec. 3.2 Results; Sec. 4.1 Experiment Setup | Not reported |
| P02-9-04 | Attention or manipulation checks | No attention or manipulation checks; a 10-second countdown per trial was used to encourage attention | Sec. 3.1.4 Procedure | Not reported |
| P02-9-05 | Payment and basis of bonus | S1: $3 base; +5 cents correct, -2 cents wrong final prediction; mean bonus $1.16, total $4.16. S2: not stated separately | Sec. 3.1.2 Task and Materials; Sec. 3.1.4 Procedure | Reported (S1, Sec. 3.1.2, Sec. 3.1.4) |
| P02-9-06 | Condition assignment | S1: random assignment, 9 per condition. S2: not described | Sec. 3.1.3 Design; Sec. 4.1 Experiment Setup | Reported (S1, Sec. 3.1.3) |
| P02-9-07 | Order of trials | Randomized | Sec. 3.1.3 Design | Reported (Sec. 3.1.3) |
| P02-9-08 | Selection of task instances | Stratified sampling: 8 random trials from each of five 10% confidence bins, from the held-out data | Sec. 3.1.2 Task and Materials; Sec. 3.1.3 Design | Reported (Sec. 3.1.2, Sec. 3.1.3) |
| P02-9-09 | AI accuracy reported and data | Full 84%, partial 83% on reserved test set (stated as 20%, vs. 30% held out in Sec. 3.1.2); 75% on experiment trials | Sec. 3.1.2; Sec. 3.1.3 Design; Sec. 3.2.2 Accuracy; Sec. 4.2.2 Accuracy | Reported (Sec. 3.1.3, Sec. 3.2.2, Sec. 4.2.2) |
| P02-9-10 | Participants told AI accuracy | Told model's accuracy on the last 10 training trials after training; trial-by-trial correctness feedback during task | Sec. 3.1.4 Procedure | Reported (Sec. 3.1.4) |
| P02-9-11 | Training, practice, feedback | 20 training trials with ground truth and AI prediction feedback; correctness feedback for participant and model after each of 40 task trials | Sec. 3.1.4 Procedure | Reported (Sec. 3.1.4) |
| P02-9-12 | Unit of analysis | Not stated; only inferable from degrees of freedom | Sec. 3.2 Results; Sec. 4.2 Results | Not reported |
| P02-9-13 | Handling of repeated measures | Confidence level entered as ANOVA factor; repeated-measures structure not stated explicitly | Sec. 3.2.1 Trust; Sec. 4.2.1 Trust | Not reported |
| P02-9-14 | Correction for multiple comparisons | Tukey HSD post-hoc in S2; no other correction | Sec. 3.2 Results; Sec. 4.2.1 Trust | Reported (S2, Sec. 4.2.1) |
| P02-9-15 | Pre-registration | Not mentioned | Whole paper | Not reported |
| P02-9-16 | Data, materials or code availability | Not mentioned | Whole paper | Not reported |
| P02-9-17 | Ethics approval | No ethics board approval mentioned; participants gave consent | Sec. 3.1.4 Procedure; Sec. 6 Limitations | Not reported |
