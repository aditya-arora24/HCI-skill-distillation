# P02: Zhang, Liao, Bellamy (2020). Effect of Confidence and Explanation on Accuracy and Trust Calibration in AI-Assisted Decision Making. FAT* 2020.

Paper file: papers/extraction/<file>.pdf (file name not given to the extractor; text read from paper.md converted from the PDF)
Version: arXiv v1 (7 Jan 2020), 11 pages
Page numbers: page markers in the converted copy (PDF pages 1–11); per the prompt these match the page numbers to cite for this copy
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Keep the two experiments separate

## 0. Study context

### S1: Experiment 1 (effect of showing AI confidence score)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | 3 |
| Task | Predict whether a person's annual income exceeds $50K from 8 profile attributes (with a "chance" value per attribute), using the 1994 Census / UCI Adult Data Set; own prediction first, then final prediction after seeing AI information | 3, 4 |
| Participants | Amazon Mechanical Turk; N = 72 (19 women, 2 declined to state gender); 9 per condition | 3 |
| AI behaviour | ML model trained on 70% split; full model (8 features) or partial model without marital status (83% vs 84% accuracy on a reserved 20% test set); confidence shown as "correct N times out of 10"; AI accuracy on experiment trials 75% due to stratified sampling; prediction shown or not shown (blind delegation) | 3, 4, 5 |
| Design | 2x2x2 between-subjects (confidence shown/not, prediction shown/not, full/partial model), 8 conditions; AI confidence level (5 bins) varied across trials within participants | 4 |
| Main measures | Switch percentage; agreement percentage; participants' own accuracy; AI accuracy; AI-assisted prediction accuracy; difference between AI-assisted and AI accuracy; demographic survey | 5, 6 |

### S2: Experiment 2 (effect of local explanation)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | 7 |
| Task | Same income prediction task and setup as Experiment 1 | 7 |
| Participants | N = 9 recruited (4 women); platform not restated for S2 ("same setup as Experiment 1") | 7 |
| AI behaviour | Full model, prediction shown, with a local explanation (Shapley method) bar chart of attribute contributions instead of confidence; AI accuracy on trials again 75% due to stratified sampling | 7 |
| Design | One new condition (explanation, full-model, with-prediction); analysed together with the baseline and with-confidence full-model, with-prediction conditions of Experiment 1, giving 3 model-information conditions (no info, confidence, explanation) | 7 |
| Main measures | Switch percentage; agreement percentage; human accuracy; AI accuracy; AI-assisted prediction accuracy | 7, 8 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-1-01 | all | Overall aim | Case study of AI-assisted decision making in which humans and AI have comparable performance; examines whether information revealing case-specific model information (confidence score, local explanation) can calibrate trust and improve joint human-AI performance | Calibrating trust case by case lets people apply their knowledge where the model is likely to perform poorly; prior studies used setups where humans were much worse than the model, which by default rewards relying on the AI | 1, 2 | Reported |
| P02-1-02 | all | Construct: trust calibration | Trust calibration is defined as helping people correctly distinguish situations to trust or distrust an AI on a case-by-case basis, distinct from enhancing trust | Enhancing trust for an inferior model is deceiving; high accuracy indicators may not help people distinguish cases to trust from those not to trust | 1, 2 | Reported |
| P02-1-03 | S1 | H1 | "Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence." | Confidence scores reflect the chance that the AI is correct, so in theory people should rely on the AI when confidence is high | 1, 3 | Reported |
| P02-1-04 | S1 | H2 | "Showing AI confidence score improves accuracy of AI-assisted predictions." | Based on the assumption that if H1 holds, humans may adopt the AI's recommendation at the right time and avoid following wrong recommendations | 3 | Reported |
| P02-1-05 | S1 | RQ1 | How does showing AI's prediction versus not showing affect trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? | Not showing represents blind delegation, which can happen when delegation must happen beforehand or AI decisions have latency; also a stricter test of trust and trust calibration, following the setup of Bansal et al. [2] | 3 | Reported |
| P02-1-06 | S1 | RQ2 | How does knowing to have more domain knowledge than the AI affect humans' trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? | Human experts often possess domain knowledge not captured by the training data | 3, 4 | Reported |
| P02-1-07 | S2 | H3 | Showing local explanation could support trust calibration | Local explanation is suggested to help people judge whether to trust a particular prediction [28] and could expose uncertainty underlying an AI prediction | 7 | Reported |
| P02-1-08 | S2 | H4 | Showing local explanation could improve AI-assisted predictions | Same reason as H3 | 7 | Reported |
| P02-1-09 | S2 | Motivation for testing explanation | In low-certainty cases no feature may stand out, so the explanation may appear ambivalent and alarm people to distrust the prediction; the authors state this assumption had not been empirically tested in AI-assisted decision making | As stated | 2 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-2-01 | S1 | Task | Income prediction: predict whether a person's annual income would exceed $50K based on demographic and job information | Designed so participants could achieve comparable performance to an AI model; task is the foundation for both experiments | 3 | Reported |
| P02-2-02 | S1 | Dataset | 1994 Census Data, the Adult Data Set in the UCI Machine Learning Repository; 48,842 instances, 14 attributes; binary income above/below $50K used as ground truth for participant accuracy | None given | 3 | Reported |
| P02-2-03 | S1 | Feature selection | 8 most important of the 14 attributes selected using feature importance values of a Gradient Boosting Decision Tree model over all the data; used as model features and as profile features shown to participants | None given | 3 | Reported |
| P02-2-04 | S1 | Train/trial split | Model trained on a 70% random split; prediction trials drawn from the remaining 30% | None given | 3 | Reported (inconsistent) |
| P02-2-05 | S1 | Model test accuracy | Partial model 83%, full model 84% "when evaluated on a reserved 20% test set" (p. 4). This conflicts with the 70% / remaining 30% split described on p. 3 | None given | 3, 4 | Reported (inconsistent) |
| P02-2-06 | S1 | Model algorithm | The paper says "ML models are trained" and names a Gradient Boosting Decision Tree only for selecting features; the algorithm of the advice models is not named | None given | 3 | Reported |
| P02-2-07 | S1 | Model calibration check | Authors checked their models and found predicted probabilities matched outcome probabilities very well; no method of the check is described | Some ML models' predicted probabilities deviate from true outcome probabilities (poor calibration) | 4 | Reported |
| P02-2-08 | S1 | Profile table interface | Each trial shows the 8 attributes in a table with columns Attributes, Value, Chance (Figure 1) | None given | 3, 4 | Reported |
| P02-2-09 | S1 | Chance column | Chance a person with that attribute value earns above $50K, on a scale of 0 to 10, calculated from the training dataset as the percentage of people with that attribute value earning above 50K, multiplied by 10 and rounded; for continuous attributes (e.g. Age, Years of Education) computed over a range (e.g. Age 45 to 55) shown on mouse hover | To boost MTurk workers' domain knowledge and performance since they were unlikely familiar with the task; frequencies used because people understand frequencies better than probabilities [17]; analogous to statistics experts have in real-world settings | 3, 4 | Reported |
| P02-2-10 | S1 | Instance selection | Stratified sampling by model confidence: confidence range 50% to 100% divided into five 10% bins; 8 trials randomly sampled from each bin for each participant (40 task trials) | Focus on calibration for cases where AI is more or less reliable; increases the number of low-certainty cases and allows comparison across certainty levels | 4 | Reported |
| P02-2-11 | S1 | AI accuracy experienced | AI accuracy on experiment trials was 75%, lower than test accuracy because of stratified sampling | As stated | 5 | Reported |
| P02-2-12 | S1 | Human accuracy | Participants' own accuracy averaged 65%, with 14 of 72 participants under 60%; accuracy numbers did not vary significantly across conditions | None given | 5, 6 | Reported |
| P02-2-13 | S1 | Confidence display | Confidence stated as frequency: "The model's prediction is correct _N times out of 10_ on individuals similar to this one", where N is the rounded number of confidence probability multiplied by 10 | Same frequency format as the chance number (people understand frequencies better than probabilities) | 4 | Reported |
| P02-2-14 | S1 | Partial model interface | Participants in partial-model conditions were told explicitly that the model did not consider marital status; the marital status row was distinguished in the profile table with the text "extra information for you" | To make participants subjectively know they had more domain knowledge than the AI | 4 | Reported |
| P02-2-15 | S2 | Explanation interface | Visual bar chart showing how each attribute contributes to the model's prediction (Figure 7); orange bars indicate higher likelihood of income above 50K, blue bars below 50K; a light blue bar at the bottom shows base chance | None given | 7 | Reported |
| P02-2-16 | S2 | Explanation method | Contribution values generated using the Shapley method [19], described as a state-of-the-art local explanation technique | None given | 7 | Reported |
| P02-2-17 | S2 | Task, data and model | Same setup as Experiment 1, with full model and prediction shown; AI accuracy on trials 75% due to stratified sampling; average human accuracy 63% | As stated | 7 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-3-01 | S1 | Factorial design | 2x2x2 design, 8 conditions | To evaluate the effect of showing confidence (H1, H2) and explore showing prediction (RQ1) and additional human knowledge (RQ2) | 4 | Reported |
| P02-3-02 | S1 | Condition assignment | 9 participants randomly assigned to each of the 8 conditions; randomisation procedure not described | None given | 4 | Reported |
| P02-3-03 | S1 | Factor: confidence | Show vs. not show AI confidence; confidence defined as the model's predicted probability for the most likely outcome | Main goal of the experiment | 4 | Reported |
| P02-3-04 | S1 | Factor: prediction | Show vs. not show AI prediction; in not-show conditions the participant chose whether to delegate to the AI without seeing its prediction; feedback on correctness given in both | Not-show is a stricter test of trust and trust calibration; feedback lets participants experience AI performance even when predictions are not shown | 4 | Reported |
| P02-3-05 | S1 | Factor: model completeness | Full model vs. partial model trained without the most important attribute, marital status (83% vs 84% accuracy) | To study the effect of subjectively knowing to have more domain knowledge than the AI, not trust in an inferior model | 4 | Reported |
| P02-3-06 | S1 | Within-participant factor | AI confidence level (five bins), 8 trials per bin per participant | See P02-2-10 | 4 | Reported |
| P02-3-07 | S1 | Between/within | Inferred: the three manipulated factors are between-subjects (each participant assigned to one of 8 conditions) and confidence level varies within participants (trials from all bins for each participant) | Not applicable | 4 | Inferred |
| P02-3-08 | S1 | Controlled factors | Base pay and bonus scheme, 20 training trials, 40 task trials, 10-second countdown, chance column were the same across conditions; instructions tailored to condition | See section 4 and 5 rows | 3, 4, 5 | Reported |
| P02-3-09 | S2 | Single new condition | Experiment 2 run only under the full-model, with-prediction condition, with local explanations instead of confidence scores | Full model only because Experiment 1 showed no significant effect of model completeness; with-prediction only because participants could derive predictions from the explanation graphs (sum of orange vs. blue bars) | 7 | Reported |
| P02-3-10 | S2 | Comparison conditions | Data from Experiment 2 combined with baseline and with-confidence conditions of Experiment 1 (all full-model, with-prediction); model-information factor: no info vs. confidence vs. explanation | Goal was to compare explanation to baseline and to confidence | 7 | Reported |
| P02-3-11 | S2 | Assignment to S2 | No random assignment across the three compared conditions is described; the explanation group was recruited separately for Experiment 2 and compared with Experiment 1 groups. Inferred from the description of combining data from the two experiments | Not applicable | 7 | Inferred |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-4-01 | S1 | Platform | Amazon Mechanical Turk | None given | 3 | Reported |
| P02-4-02 | S1 | Sample size | 72 participants, 9 per condition; no justification given | None given | 3, 4 | Reported |
| P02-4-03 | S1 | Demographics | 19 women, 2 declined to state gender; ages 18–29: 16, 30–39: 32, 40–49: 15, over 50: 9 | None given | 3 | Reported |
| P02-4-04 | S1 | Expertise | Participants are not experts in income prediction | Expert studies are extremely expensive; lay people as "proxy" (human grounded evaluation [9]) | 9, 10 | Reported |
| P02-4-05 | S1 | Payment | Base pay $3 plus bonus of 5 cents per correct final prediction and minus 2 cents per wrong one; average bonus $1.16, average total $4.16 for a half-hour experiment | To improve ecological validity by linking performance to money; prior research shows such reward design motivates optimizing the decision outcome [2, 31] | 3, 5 | Reported |
| P02-4-06 | S1 | Consent | Participants gave consent on the experimental website before instructions | None given | 4 | Reported |
| P02-4-07 | S1 | Eligibility, exclusions, attention checks | None described | None given | 3–5 | Reported |
| P02-4-08 | S2 | Sample size | Nine participants recruited; no justification given | None given | 7 | Reported |
| P02-4-09 | S2 | Demographics | 4 women; ages 18–29: 1, 30–39: 4, 40–49: 2, above 50: 2 | None given | 7 | Reported |
| P02-4-10 | S2 | Platform and payment | Not restated; inferred to be MTurk with the same pay scheme because Experiment 2 "had the same setup as Experiment 1" | Not applicable | 7 | Inferred (unsure) |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-5-01 | S1 | Procedure start | Accept task on MTurk, go to experimental website, give consent, read condition-tailored instructions (goal of task, how to read profile table) | None given | 4 | Reported |
| P02-5-02 | S1 | Training trials | 20 training trials; after each prediction participants saw the actual income category and the AI's prediction, plus AI confidence in with-confidence conditions | So they could learn from feedback and assess the AI's accuracy for different cases; also to boost domain knowledge | 3, 4 | Reported |
| P02-5-03 | S1 | Accuracy disclosure | After training, participants were told their own accuracy and the model's accuracy for the last 10 training trials | None given | 4 | Reported |
| P02-5-04 | S1 | Task trial sequence | 40 task trials: own prediction first; then AI information per condition (with/without confidence, with/without prediction); then choose own or model's prediction as final; then feedback on whether participant and model were correct | None given | 4 | Reported |
| P02-5-05 | S1 | Automatic final decision | In with-prediction conditions, if own prediction agreed with AI's, it was automatically taken as the final prediction | None given | 4 | Reported |
| P02-5-06 | S1 | Trial order | Order of the 40 task trials was randomized | None given | 4 | Reported |
| P02-5-07 | S1 | Countdown | 10-second countdown on each trial before the submission button was enabled | To encourage participants to pay more attention in each decision | 4, 5 | Reported |
| P02-5-08 | S1 | Post-task survey | Demographic survey after the 40 task trials | None given | 5 | Reported |
| P02-5-09 | S1 | Trust measured behaviourally | Trust measured by two behavioural indicators, not self-report | Prior work suggests self-reported trust may not reliably indicate trusting behaviours [16, 29], which are what matter; follows [17, 27, 30] | 5 | Reported |
| P02-5-10 | S1 | Switch percentage | Percentage of trials in which participant used the AI's prediction as final. With prediction shown: among trials where participant and AI disagreed. Without prediction: percentage of all trials in which participant delegated to the AI | Considered a stricter measure of trust because it counts only intentional switching | 5 | Reported |
| P02-5-11 | S1 | Agreement percentage | Percentage of trials in which participant's final prediction agreed with the AI's prediction; includes automatically accepted agreeing trials | Used in prior research [17] | 5 | Reported |
| P02-5-12 | S1 | Accuracy measures | Three predictions collected: (a) participant's own before AI info, (b) AI's, (c) final after AI info ("AI-assisted prediction"); accuracy measured for each; difference between AI-assisted and AI accuracy also analysed; difference between human and AI accuracy by confidence level shown in Figure 6 | None given | 5, 6, 7 | Reported |
| P02-5-13 | S1 | Measures not collected | Mental model of error boundaries not measured directly; focus on behavioural manifestation of trust calibration | As stated | 8 | Reported |
| P02-5-14 | S2 | Procedure and measures | Same setup as Experiment 1 with explanations instead of confidence; switch percentage, agreement percentage, human, AI and AI-assisted accuracy reported. Inferred that training, trial sequence and countdown were the same, from "same setup" | Not applicable | 7 | Inferred |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-6-01 | S1 | Main trust model | Four-factor ANOVA: confidence × prediction × model completeness × model confidence level, on switch percentage | None given | 5 | Reported |
| P02-6-02 | S1 | Unit of analysis and repeated measures | Inferred: percentages computed per participant (and per confidence level), with confidence level as a within-participant factor; inferred from degrees of freedom F(1, 64) for between factors (72 participants minus 8 groups) and F(4, 256) for confidence-level terms. Not stated directly | Not applicable | 5 | Inferred |
| P02-6-03 | S1 | Follow-up ANOVA | ANOVA on without-confidence conditions only, testing confidence level (F(4, 128)) | To check whether trust stayed level across confidence levels without confidence shown | 5 | Reported |
| P02-6-04 | S1 | Agreement analysis | Same interaction tests run on agreement percentage | None given | 5 | Reported |
| P02-6-05 | S1 | Accuracy analysis | ANOVA on AI-assisted accuracy; also analysis of the difference between AI-assisted accuracy and AI accuracy | None given | 6 | Reported |
| P02-6-06 | S2 | Trust model | ANOVA with model information factor (no info vs. confidence vs. explanation) and its interaction with model confidence level, on switch percentage; F(2, 24), F(8, 96) | None given | 7 | Reported |
| P02-6-07 | S2 | Post-hoc test | Tukey's honestly significant difference (HSD) post-hoc test comparing the three model-information conditions | None given | 7 | Reported |
| P02-6-08 | S2 | Agreement and accuracy | ANOVAs on agreement percentage and AI-assisted accuracy across model information conditions | None given | 7, 8 | Reported |
| P02-6-09 | all | Graphs | Error bars in all graphs show +/- one standard error; dots indicate mean percentages | None given | 5 | Reported |
| P02-6-10 | all | Thresholds, corrections, assumptions | No significance threshold, correction for multiple comparisons (other than Tukey HSD in S2), assumption checks or effect sizes reported | None given | 5–8 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-7-01 | S1 | Confidence main effect on switching | Showing confidence increased switch percentage, F(1, 64) = 4.64, p = .035 | None given | 5 | Reported |
| P02-7-02 | S1 | Null effects of prediction and model completeness | Prediction: F(1, 64) = 0.217, p = .643; model completeness: F(1, 64) = 0.07, p = .792; no significant main effects or interactions | Participants did not distrust the partial model; given similar accuracy, they acted rationally | 5 | Reported |
| P02-7-03 | S1 | Calibration effect | Interaction of showing confidence and AI confidence level on switching, F(4, 256) = 15.8, p < .001; trust enhanced above 80% confidence; little difference at 50–80%; participants seemed to trust less when shown confidence below 60% | None given | 5 | Reported |
| P02-7-04 | S1 | Flat trust without confidence | In without-confidence conditions, confidence level main effect not significant, F(4, 128) = 1.84, p = .126 | None given | 5 | Reported |
| P02-7-05 | S1 | Calibration held without prediction | Three-way interaction confidence × prediction × confidence level not significant, F(4, 256) = 0.266, p = .899 | None given | 5 | Reported |
| P02-7-06 | S1 | Agreement percentage | Confidence × confidence level interaction F(4, 256) = 3.82, p = .005; held with and without prediction, F(4, 256) = 0.331, p = .857; H1 fully supported | None given | 5 | Reported |
| P02-7-07 | S1 | No accuracy gain (H2 rejected) | No significant difference in AI-assisted accuracy across prediction and confidence conditions; only AI confidence level (F(4, 256) = 79.6, p < .001) and its interaction with model completeness (F(4, 256) = 2.95, p = .021) significant; no factor affected AI-assisted minus AI accuracy; AI-assisted not more accurate than AI alone at low confidence, contrary to expectation | Correlation between model and human decision uncertainty: low-confidence trials were also harder for humans; few disagreements in high-confidence zone | 6 | Reported |
| P02-7-08 | S1 | Human below AI at all levels | Humans less accurate than AI across all confidence levels, with a smaller gap in low-confidence trials (Figure 6) | None given | 6, 7 | Reported |
| P02-7-09 | S1 | Error boundary alignment | Authors suggest human and AI error boundaries were largely aligned; extra attribute may not have created sufficient human advantage | Participants not experts; chance numbers came from the same data and features the model used | 6, 9 | Reported |
| P02-7-10 | S2 | Explanation did not calibrate trust (H3 rejected) | Model information effect on switching F(2, 24) = 4.17, p = .028; interaction with confidence level F(8, 96) = 3.81, p < .001; Tukey HSD: confidence higher than baseline (p = .011) and explanation (p < .001); explanation vs baseline p = .66. Agreement: F(2, 24) = 0.637, p = .537 | None given | 7 | Reported |
| P02-7-11 | S2 | No accuracy gain (H4 rejected) | AI-assisted accuracy did not differ across model information conditions, F(2, 24) = 0.810, p = .457; reverse trend of lower accuracy with explanation | None given | 8 | Reported |
| P02-7-12 | S2 | Possible reasons for explanation null | Inferring confidence by summing contributions may not be obvious to people without ML training; marital status appears as a sensible main reason regardless of confidence; possible information overload or ignoring of explanation | Speculated by the authors | 9 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-8-01 | all | Non-expert participants | Participants are not experts in income prediction; mitigated by training task and chance column; human accuracy only 10% below the model suggests these measures worked | Real experts would be extremely expensive; lay people as proxy ("human grounded evaluation" [9]) | 10 | Reported |
| P02-8-02 | all | Contrived task | Participants not held responsible for outcomes; mitigated with outcome-based bonus | Higher-impact scenarios must be executed with caution to avoid ethical concerns | 10 | Reported |
| P02-8-03 | S1 | Dependence on calibrated probabilities | Showing confidence depends on model probabilities being well calibrated; some models (e.g. SVM) do not meet this, potentially addressed by Platt Scaling or Isotonic Regression [24] | As stated | 8, 10 | Reported |
| P02-8-04 | S1 | Mental model not measured | Did not measure mental models directly, only behavioural trust calibration | As stated | 8 | Reported |
| P02-8-05 | S1 | Numeric confidence | A numeric score may not be interpreted meaningfully by all people, especially in complex tasks; may be insufficient to foster a good mental model | As stated | 8, 9 | Reported |
| P02-8-06 | all | Aligned error boundaries | Human and AI knowledge and performance were largely aligned; results may differ where error boundaries are complementary; generalizability across studies is limited without characterizing human performance profile and error-boundary alignment | Comparison with Lai and Tan [17], where humans performed much worse | 9 | Reported |
| P02-8-07 | S2 | Explanation design | Some problems may be specific to the visual design adopted; the explanation algorithm may be limited in faithfully reflecting prediction certainty | As stated | 9 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P02-9-01 | Sample size justification (power analysis or other reason) | No justification for 72 (S1) or 9 (S2) | 3, 4, 7 | Not reported |
| P02-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Only MTurk stated; no country, language or approval-rate criteria | 3, 4, 7 | Not reported |
| P02-9-03 | Exclusion criteria and number excluded | None described | 3–7 | Not reported |
| P02-9-04 | Attention or manipulation checks | None described (a 10-second countdown was used to encourage attention, p. 4–5) | 4, 5, 7 | Not reported |
| P02-9-05 | Payment and the basis of any bonus | S1: $3 base, +5 cents correct / -2 cents wrong final prediction; mean bonus $1.16, total $4.16. S2: not restated | 3, 5, 7 | Reported (S1, p. 3, 5) |
| P02-9-06 | How condition assignment was done | S1: random assignment, 9 per condition (procedure not described). S2: separate recruitment for one new condition, compared with S1 groups | 4, 7 | Reported (p. 4, 7) |
| P02-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Task trials randomized; order of training trials not stated | 4 | Reported (p. 4) |
| P02-9-08 | How task instances were selected | Stratified sampling across 5 confidence bins, 8 per bin, from the 30% held-out data; selection of training trials not described | 3, 4 | Reported (p. 3, 4) |
| P02-9-09 | AI accuracy: what was reported, and on which data | 84% full / 83% partial on "reserved 20% test set" (conflicts with 70/30 split on p. 3); 75% on experiment trials | 3, 4, 5, 7 | Reported (p. 4, 5, 7) |
| P02-9-10 | Whether participants were told the AI's accuracy | Told model's accuracy on the last 10 training trials; confidence per trial in with-confidence conditions | 4 | Reported (p. 4) |
| P02-9-11 | Training and practice trials; feedback during the task | 20 training trials with outcome and AI prediction feedback; feedback on participant and model correctness after each task trial | 4 | Reported (p. 4) |
| P02-9-12 | Unit of analysis (trial, participant) | Not stated; participant-level percentages inferred from degrees of freedom | 5, 7 | Not reported |
| P02-9-13 | Handling of repeated measures within participants | Not stated; confidence level appears as a within factor in ANOVA (inferred from df) | 5, 7 | Not reported |
| P02-9-14 | Correction for multiple comparisons | Only Tukey HSD post-hoc in S2; no other correction | 5–8 | Reported (p. 7, Tukey HSD only) |
| P02-9-15 | Pre-registration | Not mentioned | 1–11 | Not reported |
| P02-9-16 | Availability of data, materials or code | Not mentioned | 1–11 | Not reported |
| P02-9-17 | Ethics approval | Not mentioned (participant consent is mentioned, p. 4) | 1–11 | Not reported |
