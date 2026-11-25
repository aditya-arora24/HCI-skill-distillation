# P02: Zhang, Liao, Bellamy (2020). Effect of Confidence and Explanation on Accuracy and Trust Calibration in AI-Assisted Decision Making. FAT* 2020.

Paper file: Not given in the supplied files (extraction made from a text conversion, paper.txt)
Version: arXiv v1 (7 Jan 2020), 11 pages
Page numbers: PDF page numbers 1-11. No printed page numbers are visible in this copy; the PDF page markers in the text conversion are used, and the instructions state they match the page numbers to cite.
Extracted by: Claude Opus 5.5 (Claude Code subagent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Keep the two experiments separate

## 0. Study context

### S1: Experiment 1 (effect of showing AI confidence score)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | 3 |
| Task | Predict whether a person's annual income exceeds $50K from 8 demographic and job attributes (1994 Census, UCI Adult Data Set); participant first predicts, then sees AI information and chooses own or model's prediction as final (or, without prediction shown, chooses whether to delegate to the AI) | 3, 4 |
| Participants | Amazon Mechanical Turk; N = 72 (19 women, 2 declined to state gender) | 3 |
| AI behaviour | ML model trained on 70% of the data (model type not stated); full model 84% and partial model (no marital status) 83% accuracy on a reserved 20% test set; AI accuracy on the stratified-sampled experiment trials 75%. Advice shown as the AI's prediction (or not shown) with or without a confidence message "The model's prediction is correct N times out of 10 on individuals similar to this one" | 3, 4, 5 |
| Design | 2x2x2 between-subjects (show/not show confidence x show/not show prediction x full/partial model), 8 conditions, 9 participants each; AI confidence level (5 bins) varies within participants | 4 |
| Main measures | Switch percentage; agreement percentage; participants' own accuracy; AI accuracy; AI-assisted accuracy; difference between AI-assisted accuracy and AI accuracy | 5, 6 |

### S2: Experiment 2 (effect of local explanation)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | 7 |
| Task | Same income prediction task and setup as Experiment 1 | 7 |
| Participants | Recruitment platform not restated for S2 (paper says "same setup as Experiment 1"); N = 9 new participants (4 women); analysis combines them with the baseline and with-confidence conditions (full-model, with-prediction) of Experiment 1 | 7 |
| AI behaviour | Full model only, prediction shown; instead of confidence, a local explanation (bar chart of each attribute's contribution, computed with the Shapley method) shown for each AI prediction; AI accuracy on trials 75% | 7 |
| Design | One new condition (full-model, with-prediction, with explanation) compared with two Experiment 1 conditions (no info baseline, confidence): model information factor with 3 levels, between participants; AI confidence level within participants | 7 |
| Main measures | Switch percentage; agreement percentage; human accuracy; AI accuracy; AI-assisted accuracy | 7, 8 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-1-01 | all | Overall aim | Case study of AI-assisted decision making examining whether information revealing case-specific model information (confidence score, local explanation) affects trust in the AI and decision outcome, with humans performing comparably to the AI. | Prior studies used setups where humans were far inferior to the model, which by default rewards relying on the AI; the focus here is calibration of trust for cases where the AI has high or low certainty. | 2 | Reported |
| P02-1-02 | all | Trust calibration construct | Goal is calibrating trust on a case-by-case basis (knowing when to trust or distrust the AI), stated as distinct from enhancing trust. | Enhancing trust for an inferior model is deceiving; high-performance indicators may not help people distinguish cases to trust from those they should not. | 1, 2 | Reported |
| P02-1-03 | S1 | H1 | "Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence." | Confidence scores reflect the chance the AI is correct, so in theory people should rely on the AI when confidence is high. | 3, 1 | Reported |
| P02-1-04 | S1 | H2 | "Showing AI confidence score improves accuracy of AI-assisted predictions." | Based on the assumption that if H1 holds, humans may adopt the AI's recommendation at the right time and avoid following wrong recommendations. | 3 | Reported |
| P02-1-05 | S1 | RQ1 | How does showing the AI's prediction versus not showing affect trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? Not showing represents blind delegation. | Blind delegation can happen when delegation has to happen beforehand or when AI decisions have latency; also of interest as a stricter test of trust and trust calibration, following Bansal et al. [2]. | 3 | Reported |
| P02-1-06 | S1 | RQ2 | How does knowing to have more domain knowledge than the AI affect humans' trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? (labelled "Research Question (RQ2)") | Human experts often possess domain knowledge not captured by the data used to train the AI. | 3, 4 | Reported |
| P02-1-07 | S2 | H3 | Showing explanation could support trust calibration. | Local explanation is suggested to help people judge whether to trust a particular prediction [28], and could expose uncertainty underlying an AI prediction. | 7, 2 | Reported |
| P02-1-08 | S2 | H4 | Showing explanation could improve AI-assisted predictions. | Same as H3. | 7 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-2-01 | S1 | Task | Income prediction: predict whether a person's annual income would exceed $50K based on demographic and job information. | Designed so participants could achieve comparable performance to an AI model. | 3 | Reported |
| P02-2-02 | S1 | Dataset | 1994 Census data, Adult Data Set, UCI Machine Learning Repository; 48,842 instances, 14 attributes; binary above/below $50K income used as ground truth for participant accuracy. | None given | 3 | Reported |
| P02-2-03 | S1 | Feature selection | 8 most important of the 14 attributes, by feature importance values of a Gradient Boosting Decision Tree model over all the data, used as model features and as profile features shown to participants. | None given | 3 | Reported |
| P02-2-04 | S1 | Train/test split | Model trained on a 70% random split; prediction trials drawn from the remaining 30% (p. 3). Model accuracies are reported "when evaluated on a reserved 20% test set" (p. 4). The paper does not reconcile the 30% and 20% figures. | None given | 3, 4 | Reported (inconsistent) (unsure) |
| P02-2-05 | S1 | AI model type | The type of the deployed prediction model is not stated (GBDT is named only for computing feature importance). | None given | 3 | Inferred (unsure): no model type is named for the models that made recommendations |
| P02-2-06 | S1 | Full and partial models | Full model uses all 8 features; partial model trained without the most important attribute, marital status. Accuracy 84% (full) and 83% (partial) on a reserved 20% test set. | Focus was not to test trust in an inferior model but the effect of subjectively knowing to have more domain knowledge than the AI. | 4 | Reported |
| P02-2-07 | S1 | Model calibration check | Confidence defined as the model's predicted probability for the most likely outcome; authors checked their models and found probabilities matched outcome probabilities very well. | Some ML models' predicted probabilities deviate from true outcome probabilities (poor calibration). | 4 | Reported |
| P02-2-08 | S1 | Instance selection | Stratified sampling by confidence: confidence range 50%-100% divided into five 10% bins; 8 trials randomly sampled from each bin per participant (40 task trials). | Focus on calibration for cases where AI prediction was more or less reliable; increases number of less-certain cases and allows comparison across certainty levels. | 4 | Reported |
| P02-2-09 | S1 | AI accuracy on trials | AI accuracy on experiment trials was 75%, lower than test-data accuracy because of stratified sampling. | None given | 5 | Reported |
| P02-2-10 | S1 | Profile table interface | Each trial shown as a table of eight attribute values (Figure 1) with a third column giving the chance (0 to 10) that a person with that attribute value earns above $50K. | Boost domain knowledge and performance of MTurk workers unlikely to be familiar with the task; improve ecological validity. | 3, 4 | Reported |
| P02-2-11 | S1 | Chance number computation | Computed from the training dataset as the percentage of people with the attribute value earning above 50K, multiplied by 10 and rounded; for continuous attributes (e.g., Age, Years of Education) calculated over a range (e.g., Age 45-55), shown on mouse hover. | Prior work shows people understand frequencies better than probabilities [17]; the chance number is analogous to learning materials/statistics experts have. | 3, 4 | Reported |
| P02-2-12 | S1 | Confidence display | Confidence stated as frequency: "The model's prediction is correct N times out of 10 on individuals similar to this one", where N is the rounded number of confidence probability multiplied by 10. | Like the chance number (frequency format). | 4 | Reported |
| P02-2-13 | S1 | Partial-model disclosure | Partial-model participants explicitly told the model was not considering marital status; marital status row marked with "extra information for you". | To make participants subjectively know they had more domain knowledge than the AI. | 4 | Reported |
| P02-2-14 | S2 | Explanation interface | Visual explanation (Figure 7) showing how each attribute contributes to the prediction; orange bars indicate higher likelihood of income above 50K, blue bars below 50K; light blue bottom bar indicates base chance. Contributions generated with the Shapley method [19]. | Local explanation suggested to help judge whether to trust a particular prediction. | 7 | Reported |
| P02-2-15 | S2 | Same setup | Experiment 2 "had the same setup as Experiment 1" except explanations shown instead of confidence scores. | None given | 7 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-3-01 | S1 | Factorial design | Three factors in a 2x2x2 design, 8 conditions. | Evaluate confidence (H1, H2), explore showing prediction (RQ1) and human additional knowledge (RQ2). | 4 | Reported |
| P02-3-02 | S1 | Condition assignment | 9 participants randomly assigned to each condition. | None given | 4 | Reported |
| P02-3-03 | S1 | Between/within | Factors are between-subjects; AI confidence level (5 bins) varies within participants. Not stated in these words; follows from random assignment to one of 8 conditions, each participant receiving 8 trials from every bin, and ANOVA df F(1, 64) and F(4, 256). | None given | 4, 5 | Inferred |
| P02-3-04 | S1 | Factor: confidence | Show vs. not show AI confidence. Main goal of the experiment. | Studying effect of confidence on trust and AI-assisted outcomes is the main goal. | 4 | Reported |
| P02-3-05 | S1 | Factor: prediction | Show vs. not show AI prediction: with prediction, human sees AI prediction before final decision; without, human chooses whether to delegate to the AI without seeing its prediction. | Without-prediction is a stricter test of trust and trust calibration. | 4 | Reported |
| P02-3-06 | S1 | Factor: model completeness | Full vs. partial model (partial lacks marital status). | Explore whether it mattered when people knew they had more information than the AI, common in real-world settings. | 4 | Reported |
| P02-3-07 | S1 | Feedback in all conditions | In both prediction conditions, trial-by-trial feedback on correctness was given. | So participants would still experience the AI's performance in conditions where predictions were not shown. | 4 | Reported |
| P02-3-08 | S2 | Single new condition | Experiment 2 run only under full-model, with-prediction condition, with local explanation. | Full model only because Experiment 1 showed no significant effect of model completeness; with-prediction only because participants could derive the prediction from the explanation graph (sum of orange vs. blue bars). | 7 | Reported |
| P02-3-09 | S2 | Comparison conditions | Data combined with the baseline (no info) and with-confidence conditions of Experiment 1 (full-model, with-prediction), giving three model information levels: no info, confidence, explanation. | To compare explanation with baseline and with the effect of confidence scores. | 7 | Reported |
| P02-3-10 | S2 | Assignment for S2 | The 9 participants were recruited for Experiment 2 separately; no random assignment across the three compared conditions is described. | None given | 7 | Inferred: the paper says nine participants were "recruited for Experiment 2" and their data were combined with Experiment 1 conditions |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-4-01 | S1 | Platform and N | 72 participants from Amazon Mechanical Turk. | None given | 3 | Reported |
| P02-4-02 | S1 | Demographics | 19 women, 2 declined to state gender; 16 aged 18-29, 32 aged 30-39, 15 aged 40-49, 9 over 50. | None given | 3 | Reported |
| P02-4-03 | S2 | N and demographics | 9 participants; 4 women; 1 aged 18-29, 4 aged 30-39, 2 aged 40-49, 2 above 50. | None given | 7 | Reported |
| P02-4-04 | all | Sample size justification | No justification given for 9 per condition or N = 72 / N = 9. | None given | 3, 4, 7 | Reported |
| P02-4-05 | all | Eligibility, exclusions, attention checks | None described. | None given | 3, 4, 7 | Reported |
| P02-4-06 | S1 | Payment and bonus | Base pay $3; +5 cents if final prediction correct, -2 cents if wrong. Average bonus $1.16, total $4.16, for a half-hour experiment. | Link decision performance to money to improve ecological validity; prior research showed such reward design motivates optimizing decision outcome [2, 31]. | 3, 5 | Reported |
| P02-4-07 | S2 | Payment in S2 | Not separately stated; S2 "had the same setup as Experiment 1". | None given | 7 | Inferred (unsure): same payment assumed only from "same setup" |
| P02-4-08 | S1 | Participant accuracy | Participants' own accuracy averaged 65%, with 14 of 72 under 60%. | None given | 5 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-5-01 | S1 | Consent and instructions | On the experimental website, participants gave consent, then read instructions (task goal, how to read the profile table), tailored to the assigned condition. | None given | 4 | Reported |
| P02-5-02 | S1 | Training trials | 20 training trials; after each prediction, shown actual income category and AI's prediction (and AI confidence in with-confidence conditions). After training, told their own accuracy and the model's accuracy for the last 10 training trials. | So they could learn from feedback and assess the AI's accuracy for different cases; also to boost domain knowledge of MTurk workers. | 3, 4 | Reported |
| P02-5-03 | S1 | Task trial procedure | 40 task trials: own prediction first; then AI information per condition; then choose own or model's prediction as final; then feedback on whether participant and model were correct. | None given | 4 | Reported |
| P02-5-04 | S1 | Auto-final on agreement | In with-prediction conditions, if own prediction agreed with AI, it was automatically taken as final. | None given | 4 | Reported |
| P02-5-05 | S1 | Countdown | 10-second countdown on each trial before the submission button was enabled. | Encourage participants to pay more attention in each decision. | 4, 5 | Reported |
| P02-5-06 | S1 | Trial order | Order of the 40 sampled trials was randomized. | None given | 4 | Reported |
| P02-5-07 | S1 | Post-task survey | Demographic survey after the 40 task trials. | None given | 5 | Reported |
| P02-5-08 | S1 | Behavioural trust measures | Trust measured by behavioural indicators, not self-report. | Self-reported trust may not reliably indicate trusting behaviours, which are what matter; follows recent studies [17, 27, 30]. | 5 | Reported |
| P02-5-09 | S1 | Switch percentage | Percentage of trials in which participant used the AI's prediction as final. With prediction shown: among trials where participant and AI disagreed. Without prediction shown: percentage of all trials where participant chose to delegate to the AI. | Considered a stricter measure of trust because it only counts intentional switching. | 5 | Reported |
| P02-5-10 | S1 | Agreement percentage | Percentage of trials in which participant's final prediction agreed with the AI's prediction (includes auto-accepted agreements). | Used in prior research [17]. | 5 | Reported |
| P02-5-11 | S1 | Accuracy measures | Three predictions collected: (a) participant's own before AI information, (b) AI's prediction, (c) final AI-assisted prediction; accuracy measured for each. Difference between AI-assisted and AI accuracy also analysed; difference between human and AI accuracy plotted by confidence level (Figure 6). | None given | 5, 6, 7 | Reported |
| P02-5-12 | S2 | Procedure and measures | Same setup as Experiment 1; same switch, agreement and accuracy measures reported. | None given | 7 | Reported |
| P02-5-13 | all | Mental model | Mental model not measured directly; focus on behavioural manifestation of trust calibration. | None given | 8 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-6-01 | S1 | Main trust ANOVA | Four-factor ANOVA: confidence x prediction x model completeness x model confidence level, on switch percentage. | None given | 5 | Reported |
| P02-6-02 | S1 | Sub-analysis | Separate ANOVA on without-confidence conditions to test effect of confidence level. | None given | 5 | Reported |
| P02-6-03 | S1 | Agreement analysis | Interaction between confidence and confidence level, and three-way interaction with prediction, tested on agreement percentage. | None given | 5 | Reported |
| P02-6-04 | S1 | Accuracy ANOVA | ANOVA on AI-assisted accuracy across factors; also analysis of difference between AI-assisted accuracy and AI accuracy. | None given | 6 | Reported |
| P02-6-05 | all | Unit of analysis and repeated measures | Not stated. ANOVA df (F(1, 64) between, F(4, 256) for confidence level; in S2 F(2, 24) and F(8, 96)) indicate per-participant percentages per confidence bin with confidence level as a within-participant factor. | None given | 5, 7 | Inferred (unsure): from degrees of freedom only |
| P02-6-06 | S2 | Combined ANOVA | ANOVA with model information factor (no info vs. confidence vs. explanation) and model confidence level on switch percentage, agreement percentage and AI-assisted accuracy. | None given | 7, 8 | Reported |
| P02-6-07 | S2 | Post-hoc test | Tukey's honestly significant difference (HSD) post-hoc test on switch percentage. | None given | 7 | Reported |
| P02-6-08 | all | Error bars | All error bars show +/- one standard error. | None given | 5 | Reported |
| P02-6-09 | all | Significance threshold, assumptions, corrections | No alpha level, assumption checks or multiple-comparison corrections stated (apart from Tukey HSD in S2). | None given | 5-8 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-7-01 | S1 | Confidence raises switching | Main effect of showing confidence on switch percentage, F (1, 64) = 4.64, p = .035. | None given | 5 | Reported |
| P02-7-02 | S1 | Null effects of prediction and completeness | Showing prediction F (1, 64) = 0.217, p = .643; model completeness F (1, 64) = 0.07, p = .792; no significant main effects or interactions for these factors. | Two models had similar accuracy, so participants acted rationally in not distrusting the partial model. | 5 | Reported |
| P02-7-03 | S1 | Calibration effect | Interaction of showing confidence and AI confidence level on switch percentage, F (4, 256) = 15.8, p < .001; trust lower with confidence shown below 60%, higher above 80%; little difference at 50%-80%. Without confidence, level not significant, F (4, 128) = 1.84, p = .126. | None given | 5 | Reported |
| P02-7-04 | S1 | Calibration holds without prediction | Three-way interaction confidence x prediction x confidence level not significant, F (4, 256) = 0.266, p = .899. | None given | 5 | Reported |
| P02-7-05 | S1 | Agreement percentage | Interaction of confidence and confidence level F (4, 256) = 3.82, p = .005; three-way with prediction F (4, 256) = 0.331, p = .857. H1 "fully supported". | None given | 5 | Reported |
| P02-7-06 | S1 | No accuracy gain (H2 rejected) | AI-assisted accuracy not different across prediction and confidence conditions; only confidence level F (4, 256) = 79.6, p < .001, and its interaction with model completeness F (4, 256) = 2.95, p = .021, significant. No factor significant for AI-assisted minus AI accuracy. Expected joint decision to beat AI at low confidence; did not. | Model and human uncertainty correlated: low-confidence trials were also harder for humans; humans less accurate than AI at all confidence levels (gap smaller at low confidence). | 6 | Reported |
| P02-7-07 | S1 | Human vs AI accuracy | Own accuracy 65% vs AI 75%; no significant variation across conditions; AI had an advantage but not by much. | None given | 5, 6 | Reported |
| P02-7-08 | S2 | Explanation does not calibrate trust (H3 rejected) | Model information effect on switch percentage F (2, 24) = 4.17, p = .028; interaction with confidence level F (8, 96) = 3.81, p < .001. Tukey HSD: confidence higher than baseline (p=.011) and explanation (p < .001); explanation vs baseline p = .66. Agreement percentage effect not significant, F (2, 24) = 0.637, p = .537. | None given | 7 | Reported |
| P02-7-09 | S2 | No accuracy gain (H4 rejected) | Human accuracy 63%, AI 75%. AI-assisted accuracy not different across model information conditions, F (2, 24) = 0.810, p = .457; reverse trend of lower accuracy with explanation. | None given | 7, 8 | Reported |
| P02-7-10 | S2 | Why explanation may fail | Speculated that inferring confidence by summing positive and negative contributions is not obvious to people without ML training; people may focus on whether top features are sensible (marital status appears regardless of confidence); possible information overload or ignoring. | Authors' speculation; may be specific to the visual design or the explanation algorithm. | 9 | Reported |
| P02-7-11 | all | Error boundary alignment | Human and AI error boundaries largely aligned in this setup; adding a key attribute for the human may not have created sufficient advantage. | Offered as potential reason for no accuracy gain. | 9 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-8-01 | all | Non-expert participants | Participants are not experts in income prediction; mitigated by training task and chance column; accuracy only 10% below the model suggests these measures worked. Approach framed as "human grounded evaluation" using lay people as proxy. | Real experts can be extremely expensive. | 10 | Reported |
| P02-8-02 | all | Contrived task | Participants not held responsible; mitigated by outcome-based bonus. Higher-impact scenarios must be run with caution for ethical reasons. | Prior studies suggest bonuses motivate optimizing decisions. | 10 | Reported |
| P02-8-03 | all | Dependence on calibrated probabilities | Showing confidence depends on predicted probabilities being well calibrated; some models (e.g., SVM) do not meet this, potentially addressed by Platt Scaling or Isotonic Regression [24]. | None given | 10 | Reported |
| P02-8-04 | all | Confidence score drawbacks | Confidence scores not always well calibrated in ML classifiers; numeric score may not be interpreted meaningfully by all people, especially in complex tasks; may be insufficient to foster a good mental model. | None given | 8, 9 | Reported |
| P02-8-05 | all | Mental model not measured | People's mental model was not measured directly. | None given | 8 | Reported |
| P02-8-06 | all | Generalizability across setups | Discrepancies with Lai and Tan [17] attributed to different setups (unequal, unaligned error zones there); generalizability is a problem without characterizing or controlling the human's performance profile and error-boundary alignment relative to the AI. | None given | 9 | Reported |
| P02-8-07 | S2 | Explanation design specificity | Some problems may be specific to the visual design adopted; the explanation algorithm may have limits in reflecting prediction certainty. | None given | 9 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P02-9-01 | Sample size justification | No power analysis or reason given for 9 per condition (S1) or 9 participants (S2). | 3, 4, 7 | Not reported |
| P02-9-02 | Eligibility criteria | No country, language, approval rate or expertise criteria stated; only MTurk named. | 3, 4, 7 | Not reported |
| P02-9-03 | Exclusion criteria and number excluded | No exclusions described. | 3-7 | Not reported |
| P02-9-04 | Attention or manipulation checks | None described (a 10-second countdown per trial was used to encourage attention, p. 4-5, but no check). | 4, 5, 7 | Not reported |
| P02-9-05 | Payment and basis of bonus | $3 base; +5 cents correct, -2 cents wrong final prediction; average bonus $1.16, total $4.16 (S1). S2 only "same setup". | 3, 5, 7 | Reported (p. 3, 5) |
| P02-9-06 | Condition assignment | S1: random assignment, 9 per condition. S2: not described (separately recruited, combined with S1 conditions). | 4, 7 | Reported (p. 4, S1); Not reported (S2) |
| P02-9-07 | Order of trials | Trial order randomized. | 4 | Reported (p. 4) |
| P02-9-08 | Task instance selection | Stratified sampling: 8 random trials from each of five 10% confidence bins, from the 30% held-out data. | 3, 4 | Reported (p. 3, 4) |
| P02-9-09 | AI accuracy reported, on which data | Full 84%, partial 83% on a reserved 20% test set; 75% on experiment trials. | 4, 5, 7 | Reported (p. 4, 5, 7) |
| P02-9-10 | Participants told AI accuracy | Told model's accuracy on the last 10 training trials; overall model accuracy not stated as shown. | 4 | Reported (p. 4) |
| P02-9-11 | Training, practice, feedback | 20 training trials with feedback on true outcome and AI prediction (and confidence where applicable); trial-by-trial correctness feedback during the 40 task trials. | 4 | Reported (p. 4) |
| P02-9-12 | Unit of analysis | Not stated explicitly; only inferable from ANOVA df. | 5-8 | Not reported |
| P02-9-13 | Handling of repeated measures | Not stated explicitly; confidence level included as ANOVA factor with df indicating within-participant treatment. | 5-8 | Not reported |
| P02-9-14 | Correction for multiple comparisons | Tukey HSD post-hoc test in S2; no other correction described. | 5-8 | Reported (p. 7, S2 only) |
| P02-9-15 | Pre-registration | Not mentioned. | 1-11 | Not reported |
| P02-9-16 | Data, materials or code availability | Not mentioned. | 1-11 | Not reported |
| P02-9-17 | Ethics approval | No ethics board approval mentioned; participants gave consent (p. 4). | 1-11 | Not reported |
