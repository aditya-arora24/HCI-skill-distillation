# P02: Zhang, Liao, Bellamy (2020). Effect of Confidence and Explanation on Accuracy and Trust Calibration in AI-Assisted Decision Making. FAT* 2020.

Paper file: paper.pdf (attached copy; repository file name not given in the prompt)
Version: arXiv v1 (7 Jan 2020), 11 pages
Page numbers: PDF page numbers (1–11). The pages of this copy carry no printed page numbers (running headers only), so all page references below are PDF page numbers.
Extracted by: Claude Opus 5.5 (Claude Code extraction subagent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Keep the two experiments separate

## 0. Study context

### S1: Experiment 1 (Effect of showing AI confidence score)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | 3 |
| Task | Participants predicted whether a person's annual income would exceed $50K from 8 demographic and job attributes (profile table with per-attribute "chance" values out of 10); data from the 1994 Census Adult Data Set (UCI). After their own prediction they saw AI information (depending on condition) and chose their own or the model's prediction as final. | 3, 4 |
| Participants | Amazon Mechanical Turk; N = 72 (19 women, 2 declined to state gender; ages 18–29: 16, 30–39: 32, 40–49: 15, over 50: 9) | 3 |
| AI behaviour | ML model trained on 8 most important features (selected by Gradient Boosting Decision Tree feature importance); model type of the advice-giving model not named (unsure). Full model accuracy 84%, partial model (without marital status) 83% on a reserved test set. AI accuracy experienced on the stratified-sampled trials: 75%. Confidence shown as frequency: "The model's prediction is correct N times out of 10 on individuals similar to this one". In without-prediction conditions the AI's prediction was hidden and participants chose whether to delegate. | 3, 4, 5 |
| Design | Between-subjects 2x2x2 (show vs. not show confidence; show vs. not show prediction; full vs. partial model) = 8 conditions, 9 participants per condition; AI confidence level (5 bins) varies within participant | 4, 5 |
| Main measures | Switch percentage; agreement percentage; accuracy of participants' own predictions, AI predictions, and AI-assisted (final) predictions; difference between AI-assisted and AI accuracy | 5, 6 |

### S2: Experiment 2 (Effect of local explanation)

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | 7 |
| Task | Same income prediction task and setup as Experiment 1, but with a local explanation shown for each AI prediction instead of confidence scores | 7 |
| Participants | N = 9 (4 women; ages 18–29: 1, 30–39: 4, 40–49: 2, over 50: 2). Recruitment platform not stated for S2 (same setup as S1). Analysis combined these with the S1 full-model, with-prediction baseline and with-confidence conditions. | 7 |
| AI behaviour | Full model only, prediction shown. Explanation: bar chart of each attribute's contribution to the prediction, computed with the Shapley method; orange bars = higher likelihood of income above 50K, blue bars = below 50K, light blue bottom bar = base chance. AI accuracy on trials 75% (stratified sampling). | 7 |
| Design | Single new condition (explanation, full model, with prediction), compared with two S1 conditions (no info baseline; confidence) as a 3-level model information factor; AI confidence level varies within participant | 7 |
| Main measures | Switch percentage; agreement percentage; AI-assisted prediction accuracy; human accuracy | 7, 8 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-1-01 | S1 | H1 | "Showing AI confidence score improves trust calibration in AI such that people trust the AI more in cases where the AI has higher confidence." | Confidence scores reflect the chance the AI is correct, so people should in theory rely on the AI when confidence is high and on their own judgment when it is low | 1, 2, 3 | Reported |
| P02-1-02 | S1 | H2 | "Showing AI confidence score improves accuracy of AI-assisted predictions." | "H2 is based on the assumption that if H1 holds, then humans may be able to adopt the AI's recommendation at the right time and avoid following wrong recommendations." | 3 | Reported |
| P02-1-03 | S1 | RQ1 | How does showing AI's prediction versus not showing affect trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? | Showing the prediction is the common direct-recommendation scenario; not showing represents blind delegation, which happens in real-world cases (delegation beforehand, AI latency) and is a stricter test of trust and trust calibration, following Bansal et al. [2] | 3 | Reported |
| P02-1-04 | S1 | RQ2 | How does knowing to have more domain knowledge than the AI affect humans' trust, accuracy of AI-assisted predictions, and the effect of confidence score on trust calibration? | Human experts often possess domain knowledge not captured by the AI's training data | 3, 4 | Reported |
| P02-1-05 | S2 | H3 | Showing local explanation could support trust calibration. | Local explanation is suggested to help people judge whether to trust a particular prediction [28] and could expose uncertainty underlying an AI prediction | 7 | Reported |
| P02-1-06 | S2 | H4 | Showing local explanation could improve AI-assisted predictions. | Same as H3 | 7 | Reported |
| P02-1-07 | all | Construct: trust calibration | Calibrating trust on a case-by-case basis, i.e. correctly distinguishing situations to trust or distrust the AI; distinguished from enhancing trust. | Enhancing trust for an inferior model is deceiving; the goal is to help people know when to trust or distrust | 1, 2 | Reported |
| P02-1-08 | all | Construct: trust measured behaviourally | Trust measured through behavioural indicators rather than self-report. | "Prior work suggests that subjective self-reported trust may not be a reliable indicator for trusting behaviors [16, 29], which are what ultimately matter in AI-assisted decision tasks." | 5 | Reported |
| P02-1-09 | all | Design goal of comparable performance | Task designed so that participants could achieve performance comparable to the AI model; served as foundation for both experiments. | Prior work used setups where humans were much worse than the model (e.g. Lai and Tan, 87% vs 51%), which would by default reward reliance on the AI; focus here is calibration of trust | 2, 3 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-2-01 | all | Task | Predict whether a person's annual income exceeds $50K based on demographic and job information. | None given | 3 | Reported |
| P02-2-02 | all | Dataset | 1994 Census Data published as the Adult Data Set in UCI Machine Learning Repository; 48,842 instances, 14 attributes; binary income above/below $50K used as ground truth. | None given | 3 | Reported |
| P02-2-03 | all | Feature selection | 8 most important of the 14 attributes, determined by feature importance values of a Gradient Boosting Decision Tree model over all the data; used as model features and as profile features shown to participants. | None given | 3 | Reported |
| P02-2-04 | all | Profile table | Each trial showed the eight attributes (Age, Sex, Race, Marital Status, Years of Education, Workclass, Occupation, Hours per week) in a table with a third "Chance" column. | None given | 3, 4 | Reported |
| P02-2-05 | all | Chance numbers | Chance that a person with that attribute value earns above $50K on a scale of 0 to 10, calculated from the training dataset percentages, multiplied by 10 and rounded; for continuous values (Age, Years of Education) calculated over a range (e.g. Age 45–55), shown on mouse hover. | To boost MTurk workers' domain knowledge and performance (ecological validity); frequencies because "prior work shows that people understand frequencies better than probabilities [17]"; analogous to statistics of historical events experts have, while participants still have to combine single-attribute probabilities | 3, 4 | Reported |
| P02-2-06 | all | Train/trial split | Model trained on a 70% random split of the original data set; prediction trials drawn from the remaining 30%. Elsewhere, model accuracies are reported "when evaluated on a reserved 20% test set". | None given | 3 (70/30), 4 (20% test set) | Reported (inconsistent) (unsure) |
| P02-2-07 | S1 | Full vs. partial model | Second, partial model trained without the most important attribute, marital status. Accuracy: partial 83%, full 84% on reserved 20% test set. | Focus was not on an inferior model but on the effect of subjectively knowing to have more domain knowledge than the AI | 4 | Reported |
| P02-2-08 | all | Model calibration check | Authors checked the models and found their predicted probabilities matched outcome probabilities very well. | Some ML models' predicted probabilities deviate from true outcome probabilities (poor calibration) | 4 | Reported |
| P02-2-09 | all | Confidence definition | Confidence = the model's predicted probability for the most likely outcome; for a binary prediction ranges from 50% to 100%. | None given | 4 | Reported |
| P02-2-10 | all | Instance selection | Stratified sampling across confidence levels: range 50%–100% divided into five bins of 10% each; 8 trials randomly sampled from each bin per participant (40 trials). | Focus is calibration for cases where AI is more or less reliable; increases number of cases where AI was less certain and allows comparing features across certainty levels | 4 | Reported |
| P02-2-11 | S1 | AI accuracy experienced | AI accuracy on experiment trials 75%, lower than model accuracy on test data because of stratified sampling. | None given | 5 | Reported |
| P02-2-12 | S2 | AI accuracy experienced | AI accuracy again 75% due to stratified sampling. | None given | 7 | Reported |
| P02-2-13 | S1 | Confidence display | Confidence stated as frequencies: "The model's prediction is correct N times out of 10 on individuals similar to this one", where N is the rounded number of confidence probability multiplied by 10. | "Like the chance number" (frequency format) | 4 | Reported |
| P02-2-14 | S1 | Partial-model display | Partial-model participants explicitly told the model did not consider marital status; marital status attribute marked in the profile table with the text "extra information for you". | To make participants subjectively aware of having more domain knowledge than the AI | 4 | Reported |
| P02-2-15 | S2 | Explanation display | Visual explanation showing each attribute's contribution to the model's prediction; contributions from the Shapley method [19]. Participants told orange bars indicate higher likelihood of income above 50K, blue bars higher likelihood of income below 50K; light blue bottom bar indicates the base chance (a person with average values in all attributes is unlikely to have income above 50K). | Described as a state-of-the-art local explanation technique | 7 | Reported |
| P02-2-16 | all | Platform / interface | Participants accepted the task on Amazon Mechanical Turk and were brought to the authors' experimental website. | None given | 4 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-3-01 | S1 | Factorial design | Three experimental factors, 2x2x2 design, 8 conditions. | To evaluate the effect of showing confidence scores (H1, H2) and explore showing prediction (RQ1) and additional human knowledge (RQ2) | 4 | Reported |
| P02-3-02 | S1 | Factor: confidence | Show vs. not show AI confidence. | Main goal of the experiment | 4 | Reported |
| P02-3-03 | S1 | Factor: prediction | Show AI prediction vs. choose whether to delegate to the AI without seeing the prediction. | Blind delegation is a stricter test of trust and trust calibration | 4 | Reported |
| P02-3-04 | S1 | Factor: model completeness | Full model vs. partial model (without marital status). | To explore whether it matters when people know they have more information than the AI | 4 | Reported |
| P02-3-05 | S1 | Within-participant factor | AI confidence level (five 10% bins, 50–100%) varies across trials within each participant (8 trials per bin) and is used as a factor in the ANOVAs. | Stratified sampling rationale (see P02-2-10) | 4, 5 | Reported |
| P02-3-06 | S1 | Assignment | "we randomly assigned 9 participants to each condition". | None given | 4 | Reported |
| P02-3-07 | S1 | Condition-tailored instructions | The instruction was tailored to the condition the participant was assigned to. | None given | 4 | Reported |
| P02-3-08 | S1 | Feedback held constant across prediction conditions | In both show and not-show prediction conditions, feedback was given on whether each trial was correct. | So participants would still experience the AI's performance where its predictions were not shown | 4 | Reported |
| P02-3-09 | S2 | Single condition | Explanation shown instead of confidence scores; run only under full-model, with-prediction condition. | Full model only because Experiment 1 showed no significant effect of model completeness; with-prediction only because even without the prediction participants could derive it from the explanation (orange vs. blue bar lengths) | 7 | Reported |
| P02-3-10 | S2 | Comparison conditions | Data from S2 combined with the S1 baseline (no info) and with-confidence conditions, all full-model, with-prediction, giving a 3-level model information factor (no info vs. confidence vs. explanation). | To compare explanation with baseline and with confidence | 7 | Reported |
| P02-3-11 | S2 | Non-concurrent comparison groups | The S2 explanation group was recruited separately from the S1 comparison groups; no random assignment across the three levels is described. | None given | 7 | Inferred (follows from S2 recruiting 9 new participants and reusing S1 data for the other two levels) |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-4-01 | S1 | Platform | Amazon Mechanical Turk. | None given | 3, 4 | Reported |
| P02-4-02 | S1 | Sample size | 72 participants; 9 per condition across 8 conditions. | None given | 3, 4 | Reported |
| P02-4-03 | S1 | Demographics | 19 women, 2 declined to state gender; 16 aged 18–29, 32 aged 30–39, 15 aged 40–49, 9 over 50. | None given | 3 | Reported |
| P02-4-04 | S2 | Sample size and demographics | Nine participants; four women; one aged 18–29, four 30–39, two 40–49, two above 50. | None given | 7 | Reported |
| P02-4-05 | S2 | Platform | Not stated for Experiment 2; paper says it "had the same setup as Experiment 1". | None given | 7 | Inferred (unsure) (MTurk assumed from "same setup", not stated) |
| P02-4-06 | S1 | Payment and bonus | Base pay $3 plus performance bonus: +5 cents if final prediction correct, −2 cents if wrong. Average bonus $1.16; average total $4.16 for a half-hour experiment. | To improve ecological validity / motivate optimizing the decision outcome; "Prior research showed that such a reward design is effective in motivating participants to optimize the decision outcome [2, 31]" | 3, 5 | Reported |
| P02-4-07 | S2 | Payment | Not separately reported; same setup as Experiment 1. | None given | 7 | Inferred (unsure) |
| P02-4-08 | all | Consent | Participants were asked to first give their consent. | None given | 4 | Reported |
| P02-4-09 | all | Expertise | Participants were not experts in income prediction (lay MTurk workers). | Mitigated by training and chance column; approach described as "human grounded evaluation" using lay people as proxy | 9, 10 | Reported |
| P02-4-10 | all | Eligibility, exclusions, attention checks | No eligibility criteria, exclusions or attention checks are described. | None given | 3, 4, 5, 7 | Reported (absence; see section 9) |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-5-01 | S1 | Procedure start | Accept on MTurk, go to experimental website, give consent, read instructions (goal of the task, how to read the profile table; tailored to condition). | None given | 4 | Reported |
| P02-5-02 | S1 | Training trials | 20 training trials; after each prediction, shown the actual income category and the AI's prediction, plus AI confidence in with-confidence conditions. After training, told their own accuracy and the model's accuracy for the last 10 training trials. | So that they could learn from the feedback and assess the AI's accuracy for different cases; also to boost domain knowledge | 3, 4 | Reported |
| P02-5-03 | S1 | Task trial sequence | 40 task trials: (1) own prediction, (2) shown AI information per condition (with/without confidence, with/without prediction), (3) choose own or model's prediction as final, (4) feedback message on whether participant and model were correct. | None given | 4 | Reported |
| P02-5-04 | S1 | Automatic final decision on agreement | In with-prediction conditions, if the participant's own prediction agreed with the AI's, that prediction was automatically taken as final. | None given | 4 | Reported |
| P02-5-05 | S1 | Countdown | 10-second countdown on each trial before the submission button was enabled. | Encouraging participants to pay more attention in each decision | 4, 5 | Reported |
| P02-5-06 | S1 | Trial order | Order of the 40 sampled trials was randomized. | None given | 4 | Reported |
| P02-5-07 | S1 | Post-task survey | Demographic survey after the 40 task trials. | None given | 5 | Reported |
| P02-5-08 | all | Switch percentage | Percentage of trials in which the participant used the AI's prediction as final. With prediction shown: percentage of trials using the AI's prediction among trials where participant and AI disagreed. Prediction not shown: percentage of trials in which participants chose to delegate to the AI among all trials. | Considered a stricter measure of trust because it only counts cases of disagreement requiring an intentional act of switching | 5 | Reported |
| P02-5-09 | all | Agreement percentage | Percentage of trials in which the participant's final prediction agreed with the AI's prediction (includes automatically agreed trials in with-prediction conditions). | Used in prior research [17] | 5 | Reported |
| P02-5-10 | all | Accuracy measures | Three types of predictions collected: (a) participants' own prediction before seeing AI information, (b) AI's prediction, (c) participants' final prediction after seeing AI information ("AI-assisted prediction"); accuracy measured for each. | None given | 5 | Reported |
| P02-5-11 | S1 | Difference between AI-assisted and AI accuracy | Difference between AI-assisted accuracy and AI accuracy analysed; Figure 6 shows difference between human and AI accuracy across confidence levels. | None given | 6, 7 | Reported |
| P02-5-12 | all | No self-reported trust | Trust was not measured by questionnaire. | Self-reported trust may not be a reliable indicator of trusting behaviour [16, 29] | 5 | Reported |
| P02-5-13 | all | Mental model not measured | Authors did not measure participants' mental model directly; they focused on behavioural manifestation of trust calibration. | None given | 8 | Reported |
| P02-5-14 | S2 | Procedure | Same setup as Experiment 1, with local explanations shown for each AI prediction instead of confidence scores. Details of S2 training trials not separately described. | None given | 7 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-6-01 | S1 | Main trust ANOVA | Four-factor ANOVA: confidence × prediction × model completeness × model confidence level, on switch percentage. | None given | 5 | Reported |
| P02-6-02 | S1 | Sub-ANOVA | ANOVA on the without-confidence conditions testing main effect of confidence level. | To check that trust stayed at the same level across confidence levels without confidence shown | 5 | Reported |
| P02-6-03 | S1 | Agreement analysis | Interaction between confidence and confidence levels tested on agreement percentage; and its dependence on showing prediction. | None given | 5 | Reported |
| P02-6-04 | S1 | Accuracy ANOVA | ANOVA on AI-assisted accuracy (effects of AI confidence level and its interaction with model completeness reported); further analysis of difference between AI-assisted accuracy and AI accuracy. | None given | 6 | Reported |
| P02-6-05 | all | Repeated measures handling | Confidence level treated as a within-participant factor: degrees of freedom F(1, 64) for between factors and F(4, 256) for confidence-level effects in S1 (72 participants − 8 groups = 64; 64 × 4 = 256), and F(2, 24), F(8, 96) in S2, imply a mixed (repeated-measures) ANOVA with per-participant percentages per confidence level. | None given | 5, 7 | Inferred (unsure) (from reported degrees of freedom; design not named) |
| P02-6-06 | all | Unit of analysis | Percentages computed per participant (and per confidence level), not per trial. | None given | 5, 7 | Inferred (unsure) (from degrees of freedom) |
| P02-6-07 | S2 | Trust ANOVA | ANOVA with model information factor (no info vs. confidence vs. explanation) and its interaction with model confidence level on switch percentage. | None given | 7 | Reported |
| P02-6-08 | S2 | Post-hoc test | Tukey's honestly significant difference (HSD) post-hoc test comparing the three model information conditions on switch percentage. | None given | 7 | Reported |
| P02-6-09 | S2 | Agreement and accuracy | Model information factor tested on agreement percentage and on AI-assisted accuracy. | None given | 7, 8 | Reported |
| P02-6-10 | all | Error bars | All error bars in graphs show +/- one standard error. | None given | 5 | Reported |
| P02-6-11 | all | Significance threshold | No alpha level stated; results described as significant with p values such as .035, .028, .021, .011, .005. | None given | 5, 6, 7 | Inferred (unsure) (conventional .05 threshold implied by which results are called significant, not stated) |
| P02-6-12 | all | Assumption checks | None reported. | None given | 5–8 | Reported (absence) |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-7-01 | S1 | Confidence raised switching | Main effect of showing confidence on switch percentage significant, F(1, 64) = 4.64, p = .035. | None given | 5 | Reported |
| P02-7-02 | S1 | Null effect of showing prediction | Showing prediction did not affect switch percentage, F(1, 64) = 0.217, p = .643. | None given | 5 | Reported |
| P02-7-03 | S1 | Null effect of model completeness (failed RQ2 manipulation effect) | F(1, 64) = 0.07, p = .792; participants did not distrust the partial model. Prediction and model completeness had no significant main effect or interaction. | "Given that the two models had similar accuracy, participants acted rationally."; later: knowing about an additional key attribute may not have created sufficient advantage | 5, 7, 9 | Reported |
| P02-7-04 | S1 | Calibration by confidence level | Interaction between showing confidence and AI confidence level on switch percentage, F(4, 256) = 15.8, p < .001. Little difference at 50–80% confidence; trust lower with confidence shown when confidence < 60%; trust significantly enhanced above 80%. | None given | 5 | Reported |
| P02-7-05 | S1 | No calibration without confidence | Without-confidence conditions: confidence level main effect not significant, F(4, 128) = 1.84, p = .126. | None given | 5 | Reported |
| P02-7-06 | S1 | Calibration holds for blind delegation | Three-way interaction confidence × prediction × confidence level not significant, F(4, 256) = 0.266, p = .899. | None given | 5 | Reported |
| P02-7-07 | S1 | Agreement percentage | Interaction of confidence and confidence levels significant, F(4, 256) = 3.82, p = .005; held with and without prediction shown, F(4, 256) = 0.331, p = .857. H1 fully supported. | None given | 5 | Reported |
| P02-7-08 | S1 | Comparable performance achieved | Participants' own accuracy 65% (only 14 of 72 under 60%); AI 75%; differences not significant across conditions. Contrasted with [17], where humans performed substantially worse than the AI (by 37%). | None given | 5, 6 | Reported |
| P02-7-09 | S1 | No accuracy gain (H2 rejected) | No significant difference in AI-assisted accuracy across prediction and confidence conditions; only AI confidence level F(4, 256) = 79.6, p < .001, and its interaction with model completeness F(4, 256) = 2.95, p = .021, significant. No factor significant on difference between AI-assisted and AI accuracy. AI-assisted prediction was not more accurate than AI alone at low confidence, contrary to expectation. | Correlation between model and human decision uncertainty: low-confidence trials were also hard for humans; humans less accurate than AI across all confidence levels (Figure 6), so humans' predictions were not better substitutes in low-confidence zone | 6 | Reported |
| P02-7-10 | S2 | Explanation did not calibrate trust (H3 rejected) | Model information factor significant on switch percentage, F(2, 24) = 4.17, p = .028; interaction with confidence level F(8, 96) = 3.81, p < .001. Tukey HSD: confidence higher than baseline (p = .011) and explanation (p < .001); explanation not different from baseline (p = .66). Switch percentage with explanation stayed roughly constant across confidence levels. Agreement percentage effect not significant, F(2, 24) = 0.637, p = .537. | Possible reasons: inferring confidence from summed contributions may not be obvious without ML training; people may focus on whether top features are sensible (e.g. marital status); information overload; being ignored; specific visual design; explanation algorithm limitation | 7, 9 | Reported |
| P02-7-11 | S2 | Explanation did not improve accuracy (H4 rejected) | No significant difference in AI-assisted accuracy across model information conditions, F(2, 24) = 0.810, p = .457; "If anything, there was a reverse trend of decreasing the AI-assisted accuracy by showing explanation." Human accuracy 63%. | None given | 7, 8 | Reported |
| P02-7-12 | all | Error boundary alignment | Authors attribute the lack of accuracy improvement to human and AI error boundaries being largely aligned in this setup. | Participants not experts; domain knowledge injected via chance numbers while model trained on same data and features | 9 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P02-8-01 | all | Non-expert participants | Participants are not experts in income prediction; mitigated by training and chance column; participants' accuracy only 10% less than the model suggests domain-knowledge enhancement was effective. Real experts desirable but expensive; approach framed as "human grounded evaluation" with lay people as proxy. | Cost of experts | 10 | Reported |
| P02-8-02 | all | Contrived task | Participants would not be held responsible; mitigated by outcome-based bonus. Future studies with more significant real-world impact need caution to avoid ethical concerns. | None given | 10 | Reported |
| P02-8-03 | all | Dependence on calibrated probabilities | Showing confidence depends on the model's predicted probabilities being well calibrated; some models (e.g. SVM) do not meet this, possibly addressed via Platt Scaling or Isotonic Regression [24]. | None given | 10 | Reported |
| P02-8-04 | all | Mental model not measured | Did not measure people's mental model directly, only behavioural manifestation of trust calibration. | None given | 8 | Reported |
| P02-8-05 | all | Confidence score drawbacks | Confidence scores are not always well calibrated in ML classifiers; a numeric score may not be interpreted meaningfully by all people; confidence alone may be insufficient to foster a good mental model. | None given | 8, 9 | Reported |
| P02-8-06 | all | Aligned error boundaries | Results may differ where AI and human have complementary error boundaries; "Future work should test this hypothesis." | None given | 9 | Reported |
| P02-8-07 | all | Generalizability across setups | Discrepancies with Lai and Tan [17] reflect different human-AI performance profiles; studies should characterize or control human performance and error-boundary alignment beyond overall performance. | None given | 9 | Reported |
| P02-8-08 | S2 | Explanation design specificity | Some problems may be specific to the visual design adopted; the explanation algorithm may have limitations in reflecting prediction certainty; other explanation methods may be more effective. | None given | 9, 10 | Reported |
| P02-8-09 | S1 | Uncertainty correlation caveat | If the correlation between human and model uncertainty decreases (e.g. human has unique knowledge), better calibration could lead to improved AI-assisted decisions. | None given | 6 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P02-9-01 | Sample size justification (power analysis or other reason) | No power analysis or reason for N = 72 (9 per condition) or N = 9 in S2. | 3, 4, 7 | Not reported |
| P02-9-02 | Eligibility criteria (country, language, approval rate, expertise) | No MTurk qualifications or eligibility criteria stated; only that participants were not experts. | 3, 4, 7, 10 | Not reported |
| P02-9-03 | Exclusion criteria and number excluded | None described for either study. | 3, 4, 5, 7 | Not reported |
| P02-9-04 | Attention or manipulation checks | No attention or manipulation checks described; a 10-second per-trial countdown was used to encourage attention. | 4, 5 | Not reported |
| P02-9-05 | Payment and the basis of any bonus | S1: $3 base, +5 cents correct / −2 cents wrong final prediction; average bonus $1.16, total $4.16, half-hour. S2 payment not separately stated. | 3, 5 | Reported (3, 5) |
| P02-9-06 | How condition assignment was done | S1: participants randomly assigned, 9 per condition. S2: single condition; comparison groups taken from S1. | 4, 7 | Reported (4, 7) |
| P02-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Order of the 40 stratified-sampled trials randomized. | 4 | Reported (4) |
| P02-9-08 | How task instances were selected | Stratified sampling: 8 trials randomly sampled from each of five 10% confidence bins (50–100%), from the 30% held-out data. | 3, 4 | Reported (3, 4) |
| P02-9-09 | AI accuracy: what was reported, and on which data | Full model 84%, partial model 83% on a reserved 20% test set (split elsewhere described as 70/30); AI accuracy on experiment trials 75% (S1 and S2). | 3, 4, 5, 7 | Reported (3, 4, 5, 7) |
| P02-9-10 | Whether participants were told the AI's accuracy | After training, participants were told their own and the model's accuracy for the last 10 training trials; per-trial feedback on AI correctness; no overall accuracy figure stated to participants. | 4 | Reported (4) |
| P02-9-11 | Training and practice trials; feedback during the task | 20 training trials with feedback (actual outcome, AI prediction, confidence if applicable); feedback after each of 40 task trials on whether participant and model were correct. | 4 | Reported (4) |
| P02-9-12 | Unit of analysis (trial, participant) | Not stated; degrees of freedom suggest participant-level percentages per confidence level. | 5, 7 | Not reported |
| P02-9-13 | Handling of repeated measures within participants | Not stated explicitly; confidence level enters ANOVAs as a factor with degrees of freedom consistent with a within-participant factor. | 5, 6, 7 | Not reported |
| P02-9-14 | Correction for multiple comparisons | S2 used Tukey's HSD post-hoc test; no correction described for the multiple ANOVAs in S1. | 5, 6, 7 | Reported (7) |
| P02-9-15 | Pre-registration | Not mentioned. | 1–10 | Not reported |
| P02-9-16 | Availability of data, materials or code | Not mentioned. | 1–10 | Not reported |
| P02-9-17 | Ethics approval | No ethics board approval mentioned; participants gave consent. | 4, 10 | Not reported |
