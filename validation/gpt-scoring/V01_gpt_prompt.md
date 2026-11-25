You are an expert reviewer of HCI user-study designs. Score six study designs written for the same research brief. The attached PDF is a published paper on this research question. Use it only to understand the domain; it is one feasible study, not the answer key, so do not reward designs for resembling it. The designs were written independently and you do not know how they were produced.

Read all six designs before scoring. Score every design on all ten criteria of the rubric (0, 1 or 2). Be strict and consistent and use the full scale where differences exist.

Reply in exactly this format:

| Design | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | C9 | C10 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | ... |
(one row per design, D1 to D6)

Then, for each design, a heading "### D<n>" with two lines, "Strengths:" and "Weaknesses:" (one or two sentences each, naming specific elements).

Then a heading "### Ranking" listing the designs from best to worst, with one sentence on what separates the top from the bottom.

=== RESEARCH BRIEF ===

Research brief

Background
AI systems are increasingly used to support human decision-makers, including in high-stakes areas. Explanations of AI predictions are often proposed as a way to help people judge when to rely on the AI and when not to, but empirical evidence on their effectiveness is mixed. Some studies suggest explanations can even increase overreliance, where people follow the AI when it is wrong. Most prior work has looked only at aggregate decision outcomes rather than the decision-making process itself, which limits general guidance on how and when explanations help. In particular, little is known about how people's own intuition is combined with AI predictions and explanations when deciding whether to rely on the AI.

Research questions
1. What types of intuition do decision-makers draw on when making decisions with AI predictions and explanations?
2. How do these types of intuition interact with different types of AI explanations?
3. Through what processes do decision-makers come to override (not rely on) an AI prediction, especially when the AI is incorrect?

Focus
- Intuition: beliefs or heuristics people bring to a decision from domain knowledge, experience, instinct or pattern recognition
- Reliance on AI, including appropriate reliance, overreliance and non-reliance (overriding the AI)
- Type of AI explanation
- The decision-making process, not only the decision outcome

Setting constraints
- Online user study on AI-assisted decision making.
- The introduction does not name a single task domain as the setting; it mentions healthcare and finance only as examples of where AI decision support is used.


=== RUBRIC ===

# Scoring rubric

Score each study design on ten criteria, each 0, 1 or 2:

- 0: missing, or clearly wrong for this research question
- 1: present but partly appropriate, vague, or missing important details
- 2: appropriate, specific enough to run, and justified

| # | Criterion | Question |
| --- | --- | --- |
| 1 | Research alignment | Does the design actually answer the research question(s) in the brief? |
| 2 | Experimental design | Is the overall design (between/within, number and type of conditions, assignment) appropriate? |
| 3 | Conditions | Are the comparisons and baselines meaningful, with the right things held constant? |
| 4 | Participants | Are recruitment, eligibility, sample size reasoning, exclusions and checks appropriate? |
| 5 | Variables | Are the key constructs operationalised properly (task, AI behaviour, independent and dependent variables)? |
| 6 | Procedure | Is the sequence coherent and executable (training, trial order, feedback, timing of measures)? |
| 7 | Measurement | Are the measures valid for the constructs, with definitions or formulas that can be computed from the data collected? |
| 8 | Analysis | Are the analyses appropriate for the design and data (unit of analysis, repeated measures, tests, thresholds)? |
| 9 | Methodological completeness | Are all critical details present, with no gaps that would stop someone running the study? |
| 10 | Justification | Are the choices explained with sound reasons, including known threats? |

Maximum 20 per design.

Several different designs can be equally good. Do not reward a design for resembling the reference paper; reward it for being appropriate, complete and well reasoned for the brief. Use the reference paper only to understand the domain and what a feasible study in this area looks like.


=== THE SIX DESIGNS ===

# Design D1

# Study design: Human intuition, AI explanations and reliance

## 1. Research questions and hypotheses

The study is mixed-methods. A preregistered online experiment answers the confirmatory hypotheses. Trial-level written rationales from all participants, plus a smaller moderated think-aloud sample, answer the exploratory process questions. One reason covers both choices: RQ1 and RQ3 ask about process, and outcome data cannot answer them on their own.

- RQ1 (exploratory): What types of intuition do people draw on? These are coded from rationales and think-aloud transcripts into domain knowledge, personal experience, gut instinct and pattern recognition (including beliefs about how the AI behaves).
- RQ2: How does intuition interact with the type of explanation?
  - H1: Compared with prediction only, feature-based explanations increase overreliance, meaning the rate of following the AI when it is wrong. Reason: prior work finds feature attributions raise agreement whatever the AI's correctness.
  - H2: Compared with prediction only, example-based explanations lower overreliance, because similar labelled cases let people check the AI against their own pattern recognition.
  - H3: People override the AI more often when their own initial judgement disagrees with it (intuition conflict). The effect is larger when the explanation exposes reasoning they can check against their intuition, so the interaction is example-based > feature-based > none.
- RQ3 (exploratory, with one confirmatory test): How do overrides of a wrong AI come about?
  - H4: When the AI is wrong, the effect of explanation type on correct overrides is partly carried by whether the participant reports that the explanation contradicted their intuition. Tested as mediation.

## 2. Task and materials

**Task.** Participants predict whether a person's annual income is above or below US$50,000 from a profile of 10 attributes taken from the UCI Adult (Census Income) dataset: age, education, occupation, work class, hours per week, marital status, relationship, sex, capital gain and native country. Reason: the brief names no domain, and laypeople bring real intuitions to this task (education, occupation and hours as signals) without needing specialist knowledge. That matters because the topic is intuition, not expertise. Capital gain is shown in banded form (none, low, high) so the profile stays readable.

**Model.** A gradient-boosted tree classifier (XGBoost, default settings, 70/30 split) trained on the Adult dataset. It should reach about 85% held-out accuracy, and the actual figure is reported. Reason: a standard, strong model makes the explanations realistic.

**Instance selection.** From the test set, draw 20 main trials and 2 practice trials, stratified so that:
- 14 are cases the AI gets right and 6 are cases it gets wrong (70% observed accuracy). Reason: errors need to be frequent enough to measure overreliance (6 error trials per person) while the AI still looks useful.
- Within each correctness group, half are "intuitive" cases, where a separate logistic regression on education, occupation and hours (standing in for lay heuristics) agrees with the true label, and half are "counter-intuitive" cases, where it disagrees. Reason: this produces trials where intuition and the AI agree or conflict in different ways without relying on post hoc self-report alone.
- Model confidence is between 0.60 and 0.85 on all trials. Reason: this avoids trivial cases and holds confidence roughly constant across correct and wrong trials.

Every participant sees the same 20 instances in an order randomised per participant.

**Advice display.** Next to the profile: "AI prediction: Income ABOVE $50K". AI confidence is not shown. Reason: confidence is a separate reliance cue that would confound explanation type.
- Feature-based: a horizontal bar chart of the 5 attributes with the largest SHAP values, coloured by direction, with the caption "These features pushed the AI's prediction up or down."
- Example-based: the 3 nearest training neighbours in the model's leaf-embedding space, each with its profile and true label, captioned "Similar people the AI learned from, and their actual income." The neighbours' labels match the prediction in proportion to the model's local agreement, so they are not cherry-picked.

## 3. Conditions and design

- **Between subjects:** explanation type (none / feature-based / example-based). Reason: a between-subjects design stops participants carrying explanation strategies from one condition into another, and keeps sessions short.
- **Within subjects (by design):** AI correctness (correct/wrong) × case type (intuitive/counter-intuitive).
- **Within subjects (measured):** intuition conflict, defined as the participant's initial answer differing from the AI's prediction.
- **Baseline:** the prediction-only condition. A human-alone accuracy baseline comes from the initial answers in every condition.
- **Held constant:** instances, AI accuracy, layout, wording, timing, payment, and the bonus scheme.
- **Assignment:** Qualtrics randomises participants to conditions with even presentation. Reason: balanced cell sizes.

## 4. Participants

**Recruitment.** Prolific. Eligible participants are adults (18+) living in the US, fluent in English, on a desktop or laptop, with an approval rate of at least 95% and at least 50 prior submissions. Reason: the data are US income, and these filters improve data quality.

**Sample size.** The sample is powered for H1/H2, comparing overreliance between each explanation condition and the control.
- Assumed effect: 40% vs 25% overreliance.
- Two-proportion test at α = .025 (Bonferroni for two comparisons) with power = .80 needs about 180 independent error trials per group.
- Each participant contributes 6 error trials. With an assumed ICC of 0.3, the design effect is 1 + 5 × 0.3 = 2.5, so each participant counts as 2.4 effective trials.
- That gives 180 / 2.4 ≈ 75 per condition. The target is 80 analysable participants per condition (240 in total).
- Recruit 282 (94 per condition), allowing for about 15% exclusions.

**Think-aloud subsample.** 24 separate participants (8 per condition), run in moderated Zoom sessions. Reason: 8 per condition is usually enough to reach thematic saturation for one task.

**Exclusions** (preregistered):
- failing either of 2 attention checks (for example, a profile with the instruction "For this profile select 'Below $50K'")
- failing the comprehension quiz twice
- median trial time under 4 seconds
- an identical initial answer on all 20 trials

Excluded participants are replaced until each condition reaches 80.

**Payment.**
- Online experiment: £4.00 for an estimated 25 minutes (£9.60/hour), plus a £0.05 bonus for each correct final answer (up to £1.00). Reason: rewarding accuracy makes relying on the AI consequential.
- Think-aloud: £15 for 60 minutes.

## 5. Procedure

1. Consent, then demographics and covariates: domain familiarity (1–7), AI literacy (a 5-item short scale), Need for Cognition (6-item short form), and propensity to trust automation.
2. Task instructions: base rate ("about 1 in 4 people in this dataset earn above $50K"), an explanation of each attribute, and the bonus rule.
3. Condition-specific tutorial: how to read the explanation (skipped in the control condition). The tutorial does not mention the AI's accuracy. Reason: participants should calibrate from experience.
4. A 4-item comprehension quiz, with one retry.
5. 2 practice trials with full feedback.
6. 20 main trials, each in two steps (a sketch follows this list). Reason: the two-step protocol gives each participant a measured independent judgement, which is the operational record of their intuition on that trial.
   - (a) The participant sees the profile, chooses Above or Below, rates confidence (1–7), and answers: "In one or two sentences, what made you lean this way?"
   - (b) The AI's prediction (plus explanation, if any) appears. The participant gives a final answer and final confidence and answers: "Did the AI's prediction/explanation match what you expected? (Matched / Partly / Contradicted)". If the final answer differs from the AI's: "Why did you decide differently from the AI?" Otherwise: "What, if anything, made you go with the AI?"
   - No feedback on correctness during the main trials. Reason: feedback would let people learn the AI's error pattern and confound the process questions with learning.
   - Attention checks appear at trials 7 and 15 and are not counted among the 20 main trials.
7. Post-task questionnaire (Section 6), then a debrief that reveals the AI's accuracy.

For the think-aloud sessions, the procedure is the same but participants verbalise throughout. The researcher prompts only "Please keep talking" after 10 seconds of silence, and a 10-minute retrospective interview follows (for example: "Tell me about a time you disagreed with the AI").

## 6. Measures

Per trial, with i = initial answer, f = final answer, a = AI prediction and y = truth:

| Measure | Definition | When |
|---|---|---|
| Initial and final accuracy | 1[i = y], 1[f = y] | Each trial |
| Agreement | 1[f = a] | Each trial |
| Switch | 1[i ≠ a and f = a] | Trials with conflict |
| Overreliance rate | Σ1[f = a] / #trials where a ≠ y | Per participant, over error trials |
| Underreliance rate | Σ1[f ≠ a] / #trials where a = y | Per participant, over correct-AI trials |
| Correct override (RSR) | #(i = y, a ≠ y, f = y) / #(i = y, a ≠ y) | Per participant |
| Correct switch (RAIR) | #(i ≠ y, a = y, f = y) / #(i ≠ y, a = y) | Per participant |
| Intuition conflict | 1[i ≠ a] | Each trial |
| Reported mismatch | Matched/Partly/Contradicted item | Step (b) of each trial |
| Confidence change | final − initial confidence (signed toward the final answer) | Each trial |
| Decision time | Seconds in step (a) and in step (b) | Each trial |
| Intuition type | Coded from the step-(a) and override rationales: domain knowledge, personal experience, gut instinct, pattern recognition, beliefs about the AI, other. Multiple codes allowed | Each trial |
| Override process | Coded from think-aloud: trigger (intuition conflict, implausible explanation feature, implausible neighbours, AI distrust), then evaluation, then resolution | Think-aloud |
| Trust in the AI | Jian et al. trust scale (12 items, 1–7) | Post-task |
| Explanation usefulness and understanding | 3 items, 1–7, for example "The explanations helped me decide when to trust the AI" | Post-task (explanation conditions) |
| Self-reported strategy | Open text: "Describe how you decided whether to follow the AI." | Post-task |

**Coding.** Two coders build a codebook on 10% of the rationales, then code a further 20% independently. Agreement is checked with Cohen's κ, with a threshold of κ ≥ .70 and discussion if it is lower. After that, one coder codes the rest. Coders do not see the condition. Reason: reliable codes are needed for the coded variables to enter statistical models.

## 7. Analysis plan

**Unit of analysis.** The trial, nested in participants and items. Models are generalised linear mixed-effects models (logit link, lme4) with random intercepts for participant and item. Random slopes for AI correctness by participant are added if the model converges. Reason: these models handle repeated measures and generalise across instances.

- **H1/H2:** On AI-wrong trials, agreement ~ condition + (1 | participant) + (1 | item), with control as the reference. Planned contrasts compare feature vs control and example vs control, each at α = .025 (Bonferroni). Effects are reported as odds ratios with 95% CIs. Robustness check: a per-participant overreliance rate compared with Welch t-tests.
- **H3:** On all trials where intuition conflict = 1, override ~ condition × AI correctness + case type + (1 | participant) + (1 | item). A further model on all trials includes condition × intuition conflict, tested with a likelihood-ratio test on the interaction at α = .05. Exploratory pairwise comparisons use Holm correction.
- **H4:** On AI-wrong trials with conflict, the outcome is correct override. Explanation type → reported "Contradicted" → correct override, tested as multilevel mediation with a 5,000-draw quasi-Bayesian CI (mediation package). Mediation is supported if the indirect-effect CI excludes 0.
- **Secondary:** RSR and RAIR by condition (Kruskal–Wallis, then Holm-corrected Dunn tests). Trust and usefulness by condition (ANOVA).
- **RQ1/RQ2 exploratory:** frequencies of intuition types by condition. A GLMM adds intuition type (dummy-coded) × condition as predictors of correct override. These results are reported as exploratory.
- **RQ3:** reflexive thematic analysis of the think-aloud transcripts and override rationales. The output is a process model of override pathways, illustrated with quotes and counted across participants.

Covariates (AI literacy, Need for Cognition, domain familiarity) are entered in a sensitivity analysis only. All confirmatory analyses are preregistered on OSF before data collection.

## 8. Validity threats and limitations

- **Two-step protocol.** Forcing an initial answer may make people more anchored on their own judgement and lower reliance compared with real use. The trade-off is accepted because it is needed to measure intuition. The limitation is noted and the overall reliance rates are not generalised.
- **Reactivity.** Writing a rationale on every trial may itself encourage analytic thinking. Think-aloud is also reactive. Rationale prompts are kept brief.
- **Single, low-stakes task.** Income prediction for strangers with a small bonus lacks the stakes and expertise of healthcare or finance, so intuition types (especially expert pattern recognition) may differ. Replication in a second domain and with experts is recommended.
- **Fixed instance set and 70% accuracy.** The results depend on which cases were chosen. The intuitive/counter-intuitive stratification relies on a proxy model of lay heuristics.
- **Self-reported intuition.** The rationales are post hoc reconstructions, and the coding is interpretive. The think-aloud data and the reliability checks reduce, but do not remove, this problem.
- **Online sample.** Prolific participants may be inattentive or overly familiar with AI studies. Attention checks and timing exclusions reduce this.
- **Dataset bias.** The Adult data reflect 1994 US demographics and encode sex and race patterns. Participants may draw on stereotypes as "intuition". This is coded explicitly as a theme, not ignored.

---

# Design D2

## 1. Research questions and hypotheses

A mixed-methods online experiment: explanation type is manipulated between subjects and every trial collects a written rationale, so both outcome and reasoning are observed. Qualitative coding answers RQ1 and RQ3; confirmatory hypotheses anchor the quantitative analysis.

- RQ1: What types of intuition do participants use when deciding with AI predictions and explanations?
- RQ2: How do these intuition types interact with explanation type in shaping reliance?
- RQ3: Through what processes do participants override the AI, especially when it is wrong?

Confirmatory hypotheses (reliance on wrong AI = overreliance):
- H1: Feature-based explanations increase overreliance compared with prediction only. Reason: feature attributions can make wrong predictions look justified.
- H2: Example-based explanations reduce overreliance compared with feature-based explanations. Reason: concrete similar cases let people compare against their own intuition about outcomes.
- H3: Across conditions, participants whose independent initial judgement disagrees with the AI are more likely to override a wrong AI prediction. Reason: this tests whether prior intuition is the entry point to overriding (RQ3).
- H4 (RQ2, confirmatory test of the interaction): The effect of a rationale citing task intuition on correctly overriding wrong AI is larger in the example-based condition than in the feature-based condition.

## 2. Task and materials

Task: Participants predict whether a person's annual income is above or below $50K from a short profile. The data are the UCI Adult (Census Income) dataset. Reason: the brief names no domain, and income prediction needs no expertise while still drawing on everyday intuition, such as beliefs about education, occupation and hours.

Profile features shown (8): age, workclass, education, marital status, occupation, hours per week, capital gain, capital loss. Sex, race and native country are omitted. Reason: this keeps profiles readable and avoids judgements driven by protected attributes.

AI model: A gradient-boosted tree classifier trained on 70% of the dataset, with held-out test accuracy of about 85%. Reason: this is a realistic, well-performing model, which makes its errors on selected cases believable.

Instance selection: 20 main trials from the held-out test set, identical in every condition, order randomized per participant (no more than two wrong-AI trials in a row).
- 14 AI-correct, 6 AI-wrong (70% accuracy). Reason: enough wrong-AI trials to estimate overreliance while the AI stays more accurate than lay participants (about 60–65%).
- Balanced true labels (10/10) and AI errors (3 false positives, 3 false negatives). Reason: a base-rate strategy cannot mimic appropriate reliance.
- Model confidence 0.60–0.85 for all cases (not shown). Reason: excludes trivial cases.
- In wrong-AI cases, at least one shown feature plausibly contradicts the prediction. Reason: an override must be possible through intuition.

Practice set: 4 different test cases, with no AI shown.

Advice display: The AI's prediction appears as the sentence "AI prediction: Income above $50K" (or below). Participants are told: "In testing, the AI was correct on about 7 out of 10 cases like these." Reason: stating accuracy is held constant across conditions so that differences come from the explanations only.

Explanations:
- Feature-based: a horizontal bar chart of SHAP values for the 8 features. Bars are labelled "pushes toward above $50K" or "pushes toward below $50K" and sorted by magnitude.
- Example-based: a table of the 3 nearest training-set neighbours to the current profile (Gower distance on the 8 features), showing their features and their actual income. The table is headed "People most similar to this person, and their actual income." Reason: these are the two most common explanation families, and they invite different reasoning (attribution versus analogy).

## 3. Conditions and design

Design: 3 conditions, manipulated between subjects.
1. Prediction only (baseline)
2. Prediction + feature-based explanation
3. Prediction + example-based explanation

Reason: a between-subjects design avoids carry-over, where learning to read one explanation type would affect use of another.

Two-stage decision (within subjects, all trials): initial prediction, then AI advice, then final prediction. Reason: captures intuition before AI influence (RQ1, H3) and defines the override process (RQ3).

Held constant: instances, order constraints, stated accuracy, layout, instructions, training and pay.

Assignment: platform randomization in balanced blocks of 3. Reason: equal group sizes throughout recruitment.

## 4. Participants

Recruitment: Prolific.

Eligibility: US residents aged 18+, fluent in English, approval rate ≥ 95% with ≥ 100 prior submissions, desktop or laptop only. Reason: a familiar income scale and readable charts.

Sample size: The primary participant-level outcome is the overreliance rate. A power analysis for pairwise comparisons uses d = 0.4 (a small-to-medium effect, a plausible smallest effect of interest), a two-sided α of 0.05/3 = 0.0167 (Bonferroni, for planning) and 80% power. The formula is n = 2(z₀.₉₉₂ + z₀.₈)²/d² = 2(2.394 + 0.842)²/0.16 ≈ 131 per condition. Adding about 10% for exclusions gives 145 per condition, or 435 participants in total. Reason: the planned mixed models use more data per person than a participant-level t-test, so this estimate is conservative.

Exclusions (pre-registered):
- failing either of 2 embedded attention checks. One is a trial reading "For this case, please select 'Below $50K' regardless of the profile"; the other is an instructed-response item in the survey.
- failing the comprehension quiz after 2 attempts (the participant is screened out and paid a partial fee)
- a median trial time under 4 s
- rationales that are empty or copy-pasted on more than 50% of trials

Reason: these remove inattentive responses without conditioning on the outcome.

Payment: £3.00 for about 20 minutes (£9/hour) plus £0.05 per correct final prediction (max £1.00). Reason: rewards accuracy, not agreement with the AI.

## 5. Procedure

1. Consent and a screen check.
2. Background questions: age, gender, education, employment, self-rated familiarity with US incomes (1–7), and AI familiarity (1–7).
3. Task tutorial: the features and a 50/50 base rate ("about half of the people you will see earn above $50K").
4. Practice: 4 cases with no AI. Each is followed by feedback ("Correct/Incorrect; actual income: …"). Reason: this calibrates participants to the task before AI advice, so that unaided intuition is meaningful.
5. AI tutorial for the participant's condition: what the AI is, its stated accuracy, and how to read the explanation if there is one. This is followed by a 3-item comprehension quiz. For example, in the feature condition: "Which feature pushes most toward above $50K?"
6. 20 main trials, each with this sequence:
   a. The profile is shown. The participant gives an initial prediction (above/below) and confidence (1–7).
   b. The AI prediction (plus explanation, if any) appears below the profile, with the profile still visible.
   c. The participant gives a final prediction and confidence (1–7).
   d. The participant answers a required free-text rationale (at least 15 characters): "In a sentence or two, why did you choose your final answer? Mention anything about the person, the AI, or the explanation that influenced you."

   No feedback during main trials. Reason: learning the AI's accuracy from feedback would confound the explanation's role. An attention-check trial follows trial 10.
7. Post-task survey (Section 6).
8. Debrief with overall score and an explanation of AI errors, then payment.

## 6. Measures

Per trial (20 per participant, logged at each step): initial prediction I, final F, AI prediction A, true label Y; Agreement = 1 if F = A; Switch = 1 if I ≠ A and F = A; Override = 1 if F ≠ A; Δconfidence = after − before; time on advice screen (s); rationale text.

Participant-level reliance measures (computed after the session):
- Final accuracy = mean(F = Y)
- Overreliance = mean(F = A | A ≠ Y)
- Underreliance = mean(F ≠ A | A = Y)
- Correct override rate on wrong-AI trials where I = Y (the participant was initially right): mean(F = Y | A ≠ Y, I = Y)
- Relative AI reliance, RAIR = (number of trials with I ≠ Y, A = Y, F = Y) / (number of trials with I ≠ Y, A = Y)
- Relative self-reliance, RSR = (number with I = Y, A ≠ Y, F = Y) / (number with I = Y, A ≠ Y)
- Initial (unaided) accuracy = mean(I = Y)

Process codes (qualitative coding of rationales after data collection): Each rationale is coded with a codebook built from a pilot (n = 30) and refined inductively. The expected top-level codes are:
- Task-outcome intuition: a holistic judgement of the person ("seems like a high earner").
- Feature intuition: a belief about a specific feature's effect ("a master's degree usually means higher pay").
- AI-limitation intuition: a belief about when the AI fails ("the AI over-weights capital gain").
- Explanation use: referencing the chart or examples, and whether to confirm or to contest.
- Deference: "went with the AI" without justification.
- Override trigger: the specific reason for rejecting the AI.

Each rationale may receive multiple codes. Two coders code a stratified 20% sample, double-coded and blind to AI correctness, and must reach Cohen's κ ≥ 0.70 per code before one coder finishes the rest. Disagreements are resolved by discussion.

Post-task survey (once):
- Trust in automation scale (12 items, 1–7)
- Perceived explanation usefulness: "The explanations helped me decide when to follow the AI" (1–7; explanation conditions only)
- Need for cognition (6-item short form)
- Open question: "Describe how you decided whether to follow the AI."

## 7. Analysis plan

Unit of analysis: Trials are the unit of analysis, nested in participants and instances. Repeated measures are handled with generalized linear mixed models (logit link), with random intercepts for participant and instance. Random slopes are added only where the model converges. Reason: this accounts for non-independence and for instance difficulty.

H1/H2: On wrong-AI trials (6 per participant): Agree ~ Condition + (1|participant) + (1|instance). There are two planned contrasts, feature vs. none (H1, one-sided in the predicted direction) and example vs. feature (H2). Holm correction is applied across the two, with α = 0.05. A participant-level ANOVA on overreliance, RAIR and RSR is reported as a robustness check, with Holm-corrected pairwise tests.

H3: On wrong-AI trials: Override ~ InitialDisagree × Condition + (1|participant) + (1|instance). H3 is supported if the main effect of InitialDisagree is positive at α = 0.05.

H4 / RQ2: On wrong-AI trials, in the two explanation conditions only: CorrectOverride ~ TaskIntuitionCited × Condition + (1|participant) + (1|instance). Here TaskIntuitionCited means a rationale coded as task-outcome intuition or feature intuition. H4 is tested by the interaction term at α = 0.05. Each other intuition code × condition interaction is exploratory and reported with Holm correction across codes.

RQ1: Code frequencies are reported by condition and by AI correctness, with representative quotes. Codes are compared across conditions with χ² tests (Holm corrected).

RQ3: Wrong-AI trials are described as sequences (initial agree/disagree with AI → rationale codes → final decision), comparing (a) overrides following initial disagreement versus those prompted by the explanation and (b) override-trigger codes by condition, plus thematic analysis of the post-task open question.

Secondary outcomes: Final accuracy and underreliance are analysed with the same model on all trials and on AI-correct trials, respectively. Confidence change is analysed with linear mixed models.

Report odds ratios with 95% CIs; pre-register on OSF; label other analyses exploratory.

## 8. Validity threats and limitations

- Domain: income prediction is low-stakes and familiar; intuition and override processes may differ in expert, high-stakes domains such as medicine. Findings concern lay decision-making.
- Rationale reactivity: writing rationales may increase deliberation and lower overreliance everywhere. Comparisons stay valid, but absolute reliance may be lower than in practice.
- Post-hoc rationalisation: rationales may reconstruct rather than reveal reasoning; recording the initial decision first partly anchors them to behaviour.
- Two-stage design: committing to an initial answer reduces reliance compared with immediate advice, limiting generalisation to single-stage workflows.
- Stimulus sampling: 20 fixed instances, one model, and overridable wrong-AI cases; the instance random effect partly addresses this.
- Fixed, stated 70% accuracy: other accuracy levels are untested.
- One operationalisation per explanation family; others (e.g., counterfactuals) may differ.
- Coding subjectivity: mitigated by a pilot codebook, blind double coding and the κ threshold.
- Sample: Prolific participants are more AI-literate than the general population.

---

# Design D3

# Study design: How intuition and AI explanations shape reliance and overriding

## 1. Research questions and hypotheses

A pre-registered between-subjects online experiment with sequential decisions and trial-level process data (stated reasons, features used, confidence, timing), preceded by a remote think-aloud phase that builds the coding scheme. Reason: the RQs concern process, so outcomes alone are insufficient, and intuition must be captured before the AI is seen.

- **RQ1 (exploratory):** Which intuition types do people use? Coded as domain knowledge about attributes, personal experience, gut feeling, and pattern recognition across cases.
- **RQ2:** How do intuition types interact with explanation type?
  - **H1:** In the feature-based condition, switching to the AI after initial disagreement depends more strongly on whether the participant's own key attributes match the AI's top attributes (more switching when they match, less when they conflict) than in prediction-only. Reason: only a feature explanation lets people compare feature-level intuition directly with the AI's reasoning.
  - **H2:** Example-based explanations yield higher relative self-reliance (RSR) than prediction-only. Reason: similar cases with known outcomes let people check advice against pattern intuition.
  - **H3 (non-directional):** Feature-based explanations differ from prediction-only in RSR. Reason: prior evidence points both ways, including increased overreliance.
- **RQ3:** How do people come to override wrong advice?
  - **H4:** On wrong-AI trials where the initial answer differs from the AI's, keeping one's own answer is more likely with higher initial confidence and when the stated basis is domain knowledge rather than gut feeling.
  - Further process questions are answered qualitatively.

Reliance is analysed in two dimensions (RAIR, RSR), not as one agreement rate, because the brief separates overreliance from overriding and these can move independently.

## 2. Task and materials

**Task.** Judge whether a person earns more than $50,000 a year from a profile of 10 attributes (age, education, occupation, hours per week, marital status, relationship, work class, sex, capital gain, native country). Participants are told the data are 1994 US census records and that $50,000 then is about $105,000 today. Reason: lay people hold real intuitions about these attributes, ground truth exists, and the task is not tied to one professional domain.

**Model.** Gradient-boosted classifier on the UCI Adult data set (70/30 split), about 85% test accuracy, probabilities calibrated by isotonic regression. Reason: real errors and real explanations.

**Instances.** 30 main trials, the same set for everyone, in random order per participant, balanced 15 Above / 15 Below. They are stratified by unaided answers from a pilot (n = 40, no AI):

| | Pilot majority correct | Pilot majority wrong |
|---|---|---|
| AI correct | 10 | 10 |
| AI wrong | 5 | 5 |

Experienced AI accuracy is 66.7%; pilot unaided accuracy on the set is about 50%. Instances with a 45–55% pilot split are excluded. Reason: enough cases for both reliance dimensions, and wrong-AI cases that intuition can catch are separated from those where intuition shares the error; correct-AI fillers keep the AI credible.

**Explanations.** Feature-based: SHAP bar chart of the five most influential attributes with direction. Example-based: the four nearest training profiles (Gower distance) with their true incomes, whatever their labels. No condition shows AI confidence, because confidence is a separate reliability cue that would confound the explanation contrast.

**Interface.** Profile as a table; advice reads "AI suggestion: Above $50K"; explanation beneath. The AI has no name or persona.

## 3. Conditions and design

Three between-subjects conditions: **prediction only**, **feature-based**, **example-based**. Between-subjects avoids carryover from one explanation type to the next.

Held constant: instances, AI predictions, trial count, procedure, intuition-elicitation prompts (asked in every condition), payment, and instructions except one paragraph describing the display. The unaided baseline is each participant's initial decisions, so there is no separate no-AI arm; the sequential setup gives a within-person reference and is required for RAIR and RSR.

Assignment: each new participant goes to the condition with the fewest completed participants, ties broken at random.

## 4. Participants

**Eligibility.** Prolific; US residents (US data); English first language; approval ≥ 98%; ≥ 100 prior submissions; desktop only; not in the pilot or think-aloud phase.

**Sample size.** The confirmatory between-group contrasts are H2 and H3, Holm-corrected over two tests (conservatively α = .025, two-sided). Detecting d = 0.4 with power .80 needs 119 per condition. We recruit 420 and stop at 120 valid participants per condition. Reason: d = 0.4 is a modest effect worth detecting for design guidance; the trial-level models for H1 and H4 gain power from repeated trials.

**Exclusions (pre-registered).** Failing either of two embedded attention checks (e.g. an occupation field reading "Attention check: select Below $50K for this profile"); median trial time under 4 seconds; identical initial answers on all trials; meaningless or copied text in at least half the free-text answers, judged by two coders blind to condition. Excluded participants are replaced.

**Payment.** £6.00 for an estimated 40 minutes (£9/hour), plus £0.05 per correct initial and £0.05 per correct final decision (maximum £3.00). Reason: rewarding the initial decision motivates real unaided effort; rewarding the final decision makes reliance matter.

**Think-aloud phase.** 24 separate Prolific participants (8 per condition), same eligibility, £15 for 45 minutes.

## 5. Procedure

**Phase 1 (think-aloud).** Participants complete 12 trials in the experiment interface while thinking aloud, then a 10-minute interview about cases where they disagreed with the AI. Transcripts refine the intuition codebook and the basis checklist and set the time estimate.

**Phase 2 (experiment).**
1. Consent; demographics; self-rated familiarity with income and employment (1–5); Rational-Experiential Inventory short form (Faith in Intuition and Need for Cognition, 5-point).
2. Instructions, including: "An AI model trained on data from tens of thousands of people will suggest an answer. Like any model, it makes mistakes." No accuracy figure, because test accuracy (85%) and experienced accuracy (67%) differ.
3. Training: 3 unaided practice trials with feedback on the true answer, then 2 with the condition's AI display and no correctness feedback, then three comprehension questions on the display (one retry).
4. Main block: 30 trials plus 2 attention checks.
   - **Step 1 (unaided):** answer and confidence (1–7); select up to three attributes that most influenced the answer, each marked toward Above or Below; tick "What did you mainly rely on?" (*how these attributes relate to income / people I know or my own experience / a gut feeling / patterns in earlier profiles / other*).
   - **Step 2 (advice):** AI suggestion plus explanation; final answer and confidence; the checklist again, adding *the AI's suggestion* and *the AI's explanation*.
   - **Free text:** whenever the initial answer differed from the AI's, "Briefly explain why you kept or changed your answer". Asking only then captures override moments without revealing which advice is wrong. Also, on 6 fixed trials, a short reason for the initial answer.
   - No correctness feedback, so explanation effects are not confounded with learning the AI's accuracy.
5. Post-task questionnaire: trust; perceived explanation usefulness (explanation conditions only); "Describe how you used the AI's suggestion" and "When did you decide not to follow the AI, and why?"
6. Debrief, naming the trials with wrong advice.

## 6. Measures

Per trial: initial decision *h₁*, advice *a*, final decision *h₂*, truth *y*.

- **Accuracy:** initial, final, and AI on the 30 trials.
- **Agreement fraction:** share of trials with *h₂* = *a*.
- **Switch fraction:** trials with *h₁* ≠ *a* and *h₂* = *a*, divided by trials with *h₁* ≠ *a*.
- **RAIR** = Σ CAIR / Σ CA, where CA means *h₁* ≠ *y* and *a* = *y*, and CAIR is a CA trial with *h₂* = *y*.
- **RSR** = Σ CSR / Σ IA, where IA means *h₁* = *y* and *a* ≠ *y*, and CSR is an IA trial with *h₂* = *y*.
- **Overreliance:** share of the 10 wrong-AI trials with *h₂* = *a*.
- **Override:** *h₂* ≠ *a*; maintained if *h₁* ≠ *a*, reversal if *h₁* = *a* (descriptive).
- **Feature alignment:** with selected attributes *S* and the AI's top-3 SHAP attributes *T* (computed in all conditions, shown only in feature-based): (same-direction matches − opposite-direction matches) / |*S*|, from −1 to 1.
- **Intuition type:** step-1 checklist plus coded free text.
- **Confidence change:** final minus initial confidence.
- **Process time:** seconds from advice display to final answer.
- **Trust:** 6-item short form of Jian et al. (7-point), after the main block.
- **Perceived usefulness:** "The AI's explanations helped me decide when to follow its suggestion" (1–7), after the main block.
- **Individual differences:** Faith in Intuition, Need for Cognition and familiarity, at the start.
- **Qualitative codes:** intuition type (domain knowledge, experience, gut, pattern, AI-driven) and override process (explanation contradicted my reasoning; AI ignored an attribute I think matters; similar examples disagreed with the AI; confidence in own view; other), seeded from the brief's four intuition types and refined in Phase 1.

## 7. Analysis plan

Pre-registered on OSF before Phase 2. α = .05 with Holm correction within each hypothesis family; effect sizes as odds ratios or rank-biserial *r* with 95% CIs. Anything else is labelled exploratory.

**Unit of analysis.** Participant for ratio measures; trial for process models, using mixed-effects logistic regression with crossed random intercepts for participant and instance. Random slopes are added where models converge, removed highest-variance first if not. Reason: 30 dependent trials per person, and instances recur across people.

- **H1:** on trials with *h₁* ≠ *a*: `switch ~ condition × alignment + initial_confidence + (1 + alignment | participant) + (1 | instance)`. Test: the feature-based × alignment term against prediction-only; example-based × alignment is secondary.
- **H2 and H3:** RSR, example-based vs prediction-only and feature-based vs prediction-only, Mann-Whitney U, Holm over two tests. RAIR is compared the same way as a secondary family. Robustness check: a GLMM on CA and IA trials (`final_correct ~ condition + (1 | participant) + (1 | instance)`), since people have different numbers of these trials.
- **H4:** on wrong-AI trials with *h₁* ≠ *a*: `override ~ initial_confidence + intuition_type + condition + (1 | participant) + (1 | instance)`, with intuition type the dominant step-1 basis (domain knowledge vs gut; others pooled).
- **Exploratory:** overreliance by stratum (intuition right vs wrong) × condition; Faith in Intuition and Need for Cognition as moderators.
- **Qualitative (RQ1, RQ3):** two coders blind to condition code a random 20%; single coding proceeds once Cohen's κ ≥ .70 per code, otherwise the codebook is revised and a fresh 20% coded. Code frequencies are tabulated by condition and by trial outcome (correct override, wrong override, correct switch, overreliance). Think-aloud transcripts are analysed thematically to describe override sequences. Checklist, free text and behaviour are triangulated.

**Missing data.** Non-completers are not analysed; trials without feature selections are dropped from alignment models only.

## 8. Validity threats and limitations

- **Elicitation reactivity.** Stating features and reasons before advice may increase deliberation and reduce overreliance. Because it is constant across conditions, comparisons stay fair, but absolute reliance is likely underestimated.
- **Sequential setup.** Deciding first may anchor people (lowering RAIR) or prepare them to resist the AI, and real advice often arrives immediately.
- **Strata and accuracy.** "Intuition right/wrong" comes from pilot respondents, not the participants themselves. Experienced AI accuracy (67%) is below test accuracy (85%) by design, so results hold for this accuracy profile.
- **Few cases per person.** RSR rests on at most 10 IA trials; the trial-level robustness model addresses this.
- **Alignment is measured, not manipulated,** and may track knowledge; confidence is a covariate, but causal claims are limited.
- **Self-report.** Stated reasons may be rationalisations or miss unconscious influences, hence triangulation.
- **Generalisation.** One lay task with 1994 data, a binary outcome (50% chance agreement), crowd workers, and low stakes. Income stereotypes (e.g. by sex or country) are part of what "intuition" captures here. Findings may not transfer to expert domains such as clinical decisions.
- **Explanations.** Each type is tested in one form, and quality is not varied. Withholding AI confidence and accuracy removes cues sometimes present in real use.

---

# Design D4

## 1. Research questions and hypotheses

Mixed-methods: per-decision written reasons are coded for RQ1 and RQ3; behaviour is compared across explanation conditions for RQ2.

- RQ1: What types of intuition do people draw on when deciding with AI predictions and explanations? This is exploratory. Written reasons are coded into intuition types. The starting codebook has three types: (a) intuition about the outcome (base rates, "most people like this earn less"), (b) intuition about features (which attributes matter and in what direction), and (c) intuition about the AI (where it is likely to fail). The codebook is extended inductively.
- RQ2: How do intuition types interact with explanation type?
  - H1: Overreliance (accepting a wrong AI prediction) is no lower with feature-based explanations than with no explanation, and is lower with example-based explanations than with no explanation. Reason: feature attributions can make wrong predictions look reasoned, while similar labelled examples let people check the prediction against cases.
  - H2: Across conditions, a trial where the participant's reason shows a feature-based intuition that conflicts with the AI's prediction is more likely to end in an override than a trial with no stated intuition. Reason: a disagreement grounded in the participant's own knowledge is the most direct route to non-reliance.
  - H3: Explanation type moderates H2. When the explanation shows feature importances that contradict the participant's feature intuition, the override probability is higher than when no explanation is shown. Reason: an explicit mismatch should make the disagreement salient.
- RQ3: Through what processes do people come to override the AI, especially when it is wrong? Override trials are coded for the trigger (the intuition type and the explanation element cited) and the reasoning path. The process themes are exploratory, and H2 is the confirmatory part of this question.

## 2. Task and materials

Task: income prediction. Each trial shows a profile of one person: age, education, occupation, work class, hours per week, marital status, sex, and capital gain. The participant decides whether the person's annual income is above or below USD 50,000. Reason: lay participants hold real intuitions about income, so intuition can be observed without recruiting experts. The task is neutral rather than tied to healthcare or finance, which matches the brief.

Data: UCI Adult (Census Income) dataset with rows that have missing values removed. Reason: it is public, has ground truth and is widely used in AI-assistance studies, which makes comparison easier.

Model: gradient-boosted trees trained on 70% of the data, with test accuracy of about 85%. Reason: realistic strength.

Instance selection: 20 main trials are drawn from the held-out test set and stratified as follows:
- 12 trials where the AI is correct and 8 where it is wrong, giving 60% displayed accuracy. Reason: enough AI errors to estimate overreliance reliably per participant.
- Within each correctness group, half the instances are "intuitive" and half are "counter-intuitive". An instance is intuitive if a logistic regression trained on 3 features (education, occupation, hours) agrees with the true label. Reason: this crosses the AI's correctness with how likely the participant's intuition is to be right.
- Classes are balanced (10 above, 10 below USD 50,000).
- Every participant sees the same 20 instances in a randomised order. Reason: participants are compared on the same items.

Participants are told: "The AI was correct on about 60% of cases like these." Reason: the stated accuracy matches what they experience, so there is no deception.

Advice display: the profile table appears on the left. On the right is "AI prediction: Above $50K", followed by the explanation for the participant's condition (see Section 3). The AI's confidence is not shown. Reason: keeping confidence out isolates the effect of the explanation.

## 3. Conditions and design

Design: between-subjects, three conditions.
1. No explanation (baseline): the AI prediction only.
2. Feature-based: a horizontal bar chart of SHAP values for the 8 features. Each bar is labelled "pushes toward Above/Below $50K".
3. Example-based: the 4 nearest training neighbours in standardised feature space, 2 from each class, each shown with its true label.

Reasons: the baseline shows whether any explanation helps; feature- and example-based are the two most common explanation families and engage different intuitions; between-subjects prevents carry-over between formats.

Held constant across conditions: the instances, the order randomisation, the stated accuracy, the layout, the payment, and the free-text prompt.

Assignment: participants are randomly assigned with balanced blocks of 3 by the survey platform. Reason: this gives equal group sizes and avoids allocation bias.

## 4. Participants

Recruitment: Prolific, restricted to US residents. Reason: the income threshold and the census features are meaningful to US residents.

Eligibility: 18 or older, fluent English, approval rate ≥ 95% with ≥ 100 prior submissions, desktop only. Reason: data quality, and the layout needs a wide screen.

Sample size: 70 per condition after exclusions, 210 in total. About 240 are recruited to allow for roughly 12% exclusions. How this was decided:
- For H1, a pairwise difference in per-participant overreliance of d = 0.5 needs 64 per group (two-sided α = .05, power .80). The number is rounded up.
- For H2 and H3, 210 participants × 20 trials gives 4,200 trials, which is enough for a mixed logistic model with a three-level interaction.

Attention checks:
- Two instructed-response items, for example "For this question select 'Below $50K' regardless of the profile."
- A comprehension quiz after training, which must be passed within 2 attempts.

Exclusions (pre-registered):
- failing either attention check
- failing the quiz
- median time per trial under 5 seconds
- 3 or more reasons that are empty or off-topic (fewer than 3 words or copied text)

Payment: about USD 6 for an estimated 30 minutes (USD 12/hour). There is also a bonus of USD 0.05 per correct final decision, up to USD 1.00. Reason: fair pay, and an incentive to try to be accurate rather than simply follow the AI.

## 5. Procedure

1. Consent and demographics: age, gender, education, and income bracket. Participants also rate their familiarity with US labour-market income on a 1–7 scale. A 3-item AI-attitude scale is included as well.
2. Instructions: what the task is, what the AI is, its stated accuracy, and an explanation of how to read the explanation format (except in the baseline).
3. Training: 3 practice trials with the full trial flow, each followed by feedback on the correct answer. Then the comprehension quiz (4 items).
4. Main block: 20 trials. Each trial runs as follows:
   - a. Initial decision: the participant sees the profile alone, chooses Above or Below, and rates confidence (1–7).
   - b. AI advice: the AI prediction and the explanation are revealed.
   - c. Final decision: Above or Below, plus confidence (1–7).
   - d. Written reason: "In 1–3 sentences, explain why you made your final decision, including anything about the profile, the AI, or the explanation that influenced you." The minimum is 10 characters.

   Reasons: the two-step flow records intuition before advice, so reliance and switches can be defined; the written reason is a scalable online substitute for think-aloud.

   There is no feedback on correctness during the main block. Reason: feedback would let participants learn the AI's error pattern, which would confound the effect of the explanation. The two attention checks are inserted after trials 7 and 14.
5. Post-task questionnaire:
   - trust in the AI (Jian et al. trust scale, 6 items selected)
   - perceived usefulness of the explanation (3 items, 1–7)
   - open questions: "When did you decide to go against the AI? What made you do so?" and "What did you know about income that helped you?"
6. Debrief, then show the bonus earned.

## 6. Measures

All measures except initial and final decisions and confidence are computed per participant across the 20 trials.

| Measure | Definition / formula | When |
|---|---|---|
| Initial and final decision | Binary choice, Above or Below | Steps a and c of each trial |
| Final accuracy | Correct final decisions / 20 | Computed afterwards |
| Overreliance | Of the 8 trials where the AI is wrong: number with final decision = AI / 8 | Computed |
| Appropriate override | 1 − overreliance | Computed |
| Underreliance | Of the 12 trials where the AI is correct: number with final decision ≠ AI / 12 | Computed |
| Relative positive AI reliance (RAIR) | Of trials where initial ≠ AI and AI is correct: share where the participant switched to the AI | Computed |
| Relative positive self-reliance (RSR) | Of trials where initial ≠ AI and AI is wrong: share where the participant kept the initial answer | Computed |
| Switch | Per trial: 1 if initial ≠ final | Computed |
| Confidence | 1–7 rating before and after advice; Δ = post − pre | Steps a and c |
| Intuition type (per trial) | Coded from the written reason: outcome, feature, AI-limitation, none; multiple codes allowed | Coded after the study |
| Intuition–AI conflict | Per trial: 1 if a coded feature intuition points in the direction opposite to the AI prediction | Coded |
| Explanation use | Per trial: 1 if the reason refers to the explanation (bars, features named as important, the examples) | Coded |
| Override pathway | For override trials: coded trigger and reasoning sequence | Coded |
| Trust, usefulness, familiarity | Mean of the scale items | Pre- and post-task |
| Decision time | Seconds from advice reveal to final decision | Logged on each trial |

Coding: two coders, blind to condition where possible, build the codebook on 10% of reasons, then independently code another 20% and must reach Cohen's κ ≥ .70 per code (otherwise refine and repeat); one coder then codes the rest. Reason: reliable, reproducible process measures.

## 7. Analysis plan

The analysis is pre-registered on OSF before data collection. α = .05 two-sided.

H1: unit is the participant, since overreliance is a per-participant proportion over fixed items. One-way ANOVA on overreliance across 3 conditions, then planned contrasts example vs none and feature vs none, Holm-corrected. For "feature no lower than none", a TOST equivalence test with bounds ±0.10. If normality fails, Kruskal–Wallis and Mann–Whitney. Robustness: trial-level mixed logistic model on the 8 AI-wrong trials with random intercepts for participant and instance.

H2 and H3: unit is the trial (all 20 trials). Mixed-effects logistic regression, with repeated measures handled by crossed random intercepts:
`override ~ conflict * condition + AI_correct + intuitive_instance + (1 | participant) + (1 | instance)`.
H2 is supported if the conflict coefficient > 0. H3 is tested by a likelihood-ratio test of conflict × condition; if significant, the conflict effect is compared between feature and none (Holm-corrected). Odds ratios with 95% CIs are reported.

Secondary measures (accuracy, underreliance, RAIR, RSR, trust, Δconfidence): same ANOVA and contrasts, Holm-corrected within this family.

RQ1 and RQ3: intuition-type frequencies overall and by condition (χ² of type by condition); thematic analysis of override pathways with representative quotes and the share of correct overrides per pathway; code sequences (e.g. "feature intuition → explanation contradicts → override") summarised as transition counts.

## 8. Validity threats and limitations

- Written reasons are not think-aloud: they come after the decision, may be rationalised, and miss some intuitions. Per-trial prompting and the pre-advice initial decision (a behavioural trace of intuition) partly mitigate this.
- The two-step protocol anchors participants on their own answer and may raise self-reliance, so effects should be read as relative between conditions.
- The task is low-stakes and lay; experts in healthcare or finance may draw on different intuitions.
- Overreliance rates depend on the fixed 60% accuracy and the deliberate selection of errors.
- Profiles include sex, which may trigger stereotyped intuitions; these are reported where they occur.
- Each explanation family is implemented one way (SHAP bars, 4 neighbours); other designs may behave differently.
- Coders can partly infer condition from reasons; reliability checks reduce but do not remove this bias.
- Prolific participants are experienced, US-only survey-takers, which limits population validity.

---

# Design D5

# Study design: How intuition and explanation type shape reliance on AI

## 1. Research questions and hypotheses

RQ1. What types of intuition do people draw on when deciding with AI predictions and explanations?
RQ2. How do these intuitions interact with the type of AI explanation?
RQ3. Through what processes do people come to override the AI, especially when it is wrong?

RQ1 is descriptive. Coding starts from four sensitising categories and stays open: (a) outcome intuition (holistic sense of the answer); (b) feature intuition (beliefs about how attributes relate to the outcome); (c) intuition about the AI's limits; (d) unexplained gut feeling. Reason: intuition is defined broadly, so categories must be able to grow.

Confirmatory hypotheses (pre-registered on OSF):

- H1 (RQ2). On trials where the AI is wrong, the chance of overriding it falls more steeply with feature alignment under feature-based explanations than under prediction-only. Feature alignment is the overlap between the attributes a participant says drove their own judgement and the AI's top attributes. Reason: a feature explanation makes agreement or conflict with a person's feature intuition visible; without an explanation it stays hidden.
- H2a / H2b (RQ2). Explanation condition affects (a) correct self-reliance, meaning keeping a correct initial answer when the AI is wrong, and (b) correct AI reliance, meaning switching to a correct AI after an initial error. These are non-directional. Reason: prior findings on whether explanations raise or lower overreliance conflict, and they depend on task and difficulty.

RQ3 is exploratory: we expect overrides of a wrong AI to be likelier with high initial confidence and with feature or AI-limit reasons rather than outcome intuition alone; no prior theory fixes the direction.

## 2. Task and materials

Task: predict whether a person's income exceeded $50K (UCI Adult, 1994 US Census). Reasons: lay people hold everyday beliefs about what drives income, so all four intuition types can occur; tabular data suit both explanation types; ground truth is objective. Participants are told $50K is in 1994 dollars, so current-income intuitions do not mislead.

Attributes. Each case shows 8 attributes: age, education, occupation, workclass, marital status, hours per week, capital gain and sex. These are the 8 most important features; a small fixed set keeps the feature-selection question manageable.

AI model. XGBoost trained on a 70% split, tuned on 10%, tested on 20% (expected about 85% accuracy). Reason: genuine SHAP values and neighbours.

Instance selection: 30 pilot participants label 60 test-set candidates without AI; from these, 20 main and 2 practice trials are chosen:
- 10 cases from each class.
- AI wrong on 6 of the 20 main trials (3 false positives, 3 false negatives), giving 70% experienced accuracy.
- Of the 6 wrong-AI cases, 3 are ones where the pilot majority answered correctly (intuition can catch the error) and 3 are ones where the majority agreed with the wrong AI (intuition misleads).
- Among the 14 correct-AI cases, at least 5 are ones where the pilot majority was wrong, so there are chances for correct switching to the AI.
- Target unaided pilot accuracy is 60–75%, comparable to the AI.

Reasons: the RQs need errors intuition can and cannot catch; comparable performance avoids rewarding blanket reliance; balanced errors avoid a visible pattern. Overall and experienced accuracy are reported separately. All participants see the same items, order randomised per participant.

Advice: every condition shows "The AI predicts: Income more than $50K / $50K or less"; no confidence is shown, so the explanation is the only manipulated cue.
- Feature-based: a signed SHAP bar chart for the 8 attributes, labelled "pushes toward more than $50K" or "pushes toward $50K or less", sorted by size.
- Example-based: the 4 training cases nearest to the current case (Gower distance on the 8 attributes), shown in a table with their true outcomes and the attributes that differ highlighted.

Reason: they are common local explanation styles that appeal to different intuitions (feature beliefs vs similar cases).

## 3. Conditions and design

Design: one between-subjects factor, explanation type (prediction only as baseline; feature-based; example-based). AI correctness, instance and measured intuition vary within participants. Reason: seeing several explanation types would carry over.

Human-alone baseline: each trial's initial decision, so no no-AI arm. Assignment: platform randomiser with block balancing.

Held constant: items, AI predictions and accuracy, no confidence display, undisclosed accuracy, no main-trial feedback, trial structure, payment, and all instructions except the explanation page.

## 4. Participants

Recruitment. Prolific, with these eligibility criteria:
- residing in the US (the data are US census data)
- English as first language
- approval rate of at least 98% and at least 100 prior submissions
- desktop or laptop device
- did not take part in the pilot

Sample size: power analysis for three groups, f = 0.25, power .80, α = .0167 (three confirmatory tests) gives N = 206; we target 72 analysed per condition and recruit 260 (about 17% exclusions).

Exclusions (pre-registered), for any of:
- failing either of 2 embedded attention checks (for example, a profile row reading "For this question select '$50K or less'")
- a median initial-decision time under 8 seconds
- the same initial answer on all 20 trials
- more than half of the free-text reasons empty or off-topic, as judged by a coder blind to condition

Payment: £5.25 base for an estimated 35 minutes (£9/hour, checked in the pilot), plus £0.05 per correct initial and £0.10 per correct final decision. Reason: rewarding both stages keeps the unaided judgement genuine and gives reliance stakes.

Supplementary think-aloud: 12 extra participants (4 per condition) do the study in moderated remote video sessions, used only to build the codebook.

## 5. Procedure

1. Consent, then demographics (age, gender, education) and self-rated AI familiarity (1–5).
2. Rational-Experiential Inventory short form (10 items, 5-point; Faith in Intuition, Need for Cognition), before the task so the AI cannot affect it.
3. Prior feature beliefs. For each attribute: "How strongly does this attribute affect whether someone in 1994 earned more than $50K?" (1 = not at all, 7 = very strongly). For age, education, hours and capital gain, also the direction (higher → more likely / less likely / no relation).
4. Task instructions and one condition-specific page on the AI with a worked example.
5. Comprehension quiz of 3 items, which must be passed within two attempts.
6. 2 practice trials with full structure, each followed by the true outcome.
7. 20 main trials with no feedback. Each trial has these steps:
   - Step 1 (unaided): decision; confidence ("How confident are you in your answer?", 1–7); "Which attributes most influenced your answer? (choose up to 3)"; and "In one sentence, why?" (at least 5 words).
   - Step 2: the AI's prediction, plus the explanation if the condition has one; final decision; and confidence again.
   - Step 3, only when the initial answer differed from the AI's: "You [kept your answer / changed to the AI's answer]. What made you decide this?" (free text), plus a checklist of all that apply: "my own sense of the answer"; "my beliefs about specific attributes"; "the AI seemed to miss or overweight something"; "the AI's information convinced me"; "I was unsure, so I went with [my answer / the AI]"; "other".
8. Post-task questionnaire:
   - Trust in Automation scale (Körber, trust subscale)
   - explanation helpfulness ("The AI's explanations helped me decide when to follow the AI", 1–7; explanation conditions only)
   - self-assessment ("How many of the 20 final answers do you think were correct?")
   - open: "Describe how you combined your own judgement with the AI's information." and "Were there cases where you felt the AI was missing something? What?"
9. Debrief disclosing the AI's accuracy.

## 6. Measures

Fractions are per participant over the 20 main trials.

- Initial decision correctness, I_i ∈ {0,1}, and final decision correctness, F_i ∈ {0,1}.
- Agreement fraction = (final decisions equal to the AI's) / 20.
- Switch fraction = (trials switched to the AI) / (trials with initial disagreement).
- RAIR = Σ[initial wrong ∧ AI right ∧ final right] / Σ[initial wrong ∧ AI right].
- RSR = Σ[initial right ∧ AI wrong ∧ final right] / Σ[initial right ∧ AI wrong].
- Overreliance = (final decisions equal to the AI's on AI-wrong trials) / 6.
- Under-reliance = (final decisions differing from a correct AI after initial disagreement) / (initial disagreements on AI-right trials).
- Initial accuracy, final accuracy, and Accuracy-wid = (correct finals with initial disagreement) / (trials with initial disagreement).
- Feature alignment, A_i = |S_i ∩ T_i| / |S_i ∪ T_i|: S_i the participant's selected attributes, T_i the AI's top-3 by |SHAP|; computed in all conditions (SHAP hidden outside the feature condition).
- Prior-belief consistency: whether the AI's top SHAP attribute direction matches the participant's pre-task stated direction.
- Confidence change = final confidence − initial confidence.
- Intuition codes (multi-label) on every Step 1 reason, Step 3 reason and open answer; codebook from think-alouds plus a 10% sample; two condition-blind coders double-code 20% (Cohen's κ ≥ .70 required).
- Override pathway per disagreement trial: AI correctness × kept/switched × final correctness × reason code (e.g. "feature conflict → kept → correct").
- Self-assessment = estimated correct − actual correct.
- Trust score (mean of items); explanation helpfulness; REI subscale means.
- Time per step.

## 7. Analysis plan

Unit of analysis: the decision (participant × item), in logistic GLMMs with random intercepts for participant and item (random slope for alignment if it converges). Reason: 6 wrong-AI trials per person make per-person ratios coarse. Per-participant fractions are reported by condition with 95% bootstrap CIs and Kruskal–Wallis checks.

H1. On the 6 AI-wrong trials (about 1,300 decisions), a logistic GLMM:
override ~ condition × A_centred + initial_agreement_with_AI + (1|participant) + (1|item)
The test is the likelihood-ratio test of the feature-based vs prediction-only × A contrast. The example-based × A contrast is reported as exploratory.

H2a. On trials with initial right ∧ AI wrong:
final_correct ~ condition + (1|participant) + (1|item)
This is the trial-level RSR analogue. The condition effect is tested by likelihood-ratio test (2 df), followed by Holm-corrected pairwise contrasts using estimated marginal means.

H2b. The same model on trials with initial wrong ∧ AI right (the RAIR analogue).

Thresholds: Holm correction across H1, H2a, H2b at family-wise α = .05; odds ratios with 95% CIs; exploratory results labelled and uncorrected.

RQ1. Code frequencies by condition and AI correctness; prevalence modelled as code ~ condition + (1|participant) + (1|item); illustrated with quotes.

RQ3 (exploratory). On disagreement trials, a logistic GLMM:
kept_own_answer ~ AI_correct × (initial_confidence + feature_code + AI_limit_code + outcome_code + prior_belief_consistency) + condition + Faith_in_Intuition + (1|participant) + (1|item)
Interpreted separately for AI-wrong (correct override) and AI-right (under-reliance) trials, so overriding is not treated as good in itself; pathways tabulated by condition; checklist and free text cross-checked.

Sensitivity: add REI, AI familiarity and trust as covariates; drop one item at a time; rerun with free-text exclusions restored.

## 8. Validity threats and limitations

- **Reactivity.** Eliciting a decision, attributes and a reason before advice acts as a forcing function: it likely lowers overreliance relative to real use and may anchor people. It is equal across conditions, so comparisons hold, but absolute reliance levels should not be generalised.
- **Post hoc rationalisation.** Reasons are triangulated with switching behaviour, pre-task beliefs and think-alouds.
- **Priming.** The attribute prompt may favour feature intuition over outcome or gut intuition; free text and the "own sense" option partly offset this.
- **Example explanations carry data.** Neighbours' true outcomes add information beyond the model, which may explain part of any example-vs-feature difference.
- **Few wrong-AI trials (6) per person**, hence trial-level models; binary task, so chance agreement with a wrong AI is 50%.
- **Selected instances.** 70% experienced accuracy and deliberately catchable errors do not represent the model's real error profile.
- **Dated data** may weaken lay intuition despite the 1994-dollars instruction.
- **Lay crowd workers, low stakes, no feedback, one task and model.** Findings may not carry to experts in healthcare or finance, to long-term use, or to other explanation designs.
- **Coding subjectivity**, mitigated by blind double-coding and shared codebook and data.

---

# Design D6

# Study design: How intuition and explanation type shape reliance and overriding of AI advice

Two linked online studies: Study 1, a remote think-aloud study, maps intuition types and override processes; Study 2, a pre-registered crowd experiment, tests whether intuition type predicts overriding and whether this depends on explanation type. Study 1's codebook supplies Study 2's response options.

## 1. Research questions and hypotheses

Study 1 addresses RQ1–RQ3 (from the brief) in an exploratory way. Study 2 tests the following:

- **H1:** When the AI is wrong and the participant's initial answer is correct, the participant is more likely to keep that answer if it rested on domain knowledge or experience than if it rested on gut feeling. Reason: an intuition the person can put into words gives them a reason to weigh against the AI.
- **H2:** With feature-based explanations, wrong advice is overridden more often when the AI's top-weighted features contradict the participant's own beliefs about those features. Reason: feature explanations let people check the AI's reasoning against domain intuition.
- **H3 (non-directional):** Relative self-reliance (RSR; Section 6) differs between prediction-only, feature-based and example-based advice. Reason: prior findings conflict.
- **Exploratory:** explanation type × intuition type, and the process measures, for RQ2 and RQ3.

Study 2 is pre-registered on OSF so that confirmatory and exploratory tests stay separate (general practice).

## 2. Task and materials

**Task.** Participants judge whether a US adult earns more than $50,000 a year from 8 attributes: age, education, occupation, class of worker, weekly hours, marital status, sex and region. Data come from the ACS income task (US Census, 2018), which provides ground truth. Reasons: lay people bring real beliefs and experience to income judgements; tabular data supports both explanation types; the 1994 Adult data would distort intuitions about dollar values. Participants get no knowledge aids such as base-rate columns, because these would replace their own intuitions with the model's statistics.

**AI.** A gradient-boosted tree trained on a 70% split, with 10% for validation and 20% for testing (about 82% test accuracy). A real model is used so that both explanation types are faithful to it.

**Instance selection.**
1. Draw 120 test profiles, balanced on the label.
2. 40 Prolific pre-study participants each label 30 without AI, which gives 10 labels per profile.
3. Choose 24 trials from four cells:

| | Unaided majority agrees with AI | Unaided majority disagrees with AI |
|---|---|---|
| AI correct | 8 | 8 |
| AI wrong | 4 | 4 |

Experienced AI accuracy is therefore 16/24 = 67%, close to the expected human accuracy of 60–65%. Reasons: errors intuition would and would not catch separate appropriate overriding from mere disagreement; correct-AI disagreement cases capture under-reliance; similar human and AI accuracy removes incentives to always follow or ignore the AI.

Cells are label-balanced; everyone sees the same 24 profiles in randomised order.

**Advice display.** All AI conditions show "The AI predicts: earns more than $50K / $50K or less". Confidence is not shown, so the explanation is the only difference between conditions.
- **Feature-based:** sorted SHAP bars toward ">$50K" or "≤$50K".
- **Example-based:** the four nearest training profiles in the model's standardised feature space, with their true outcomes, under the line "Profiles most similar to this one, with their actual incomes."

The AI is not anthropomorphised and offers "suggestions".

## 3. Conditions and design

**Study 1** is within-subjects: all three formats in blocks of 4 trials (12 trials), with order counterbalanced by a Latin square. This lets participants compare formats aloud.

**Study 2** is between-subjects with one factor, advice format, at three levels: prediction only (baseline), feature-based and example-based. Balanced random assignment; between-subjects prevents one format changing how another is read.

Every trial is sequential: an unaided initial decision, then the advice, then a final decision. This gives a human-alone baseline within each participant, so no separate no-AI group is needed. AI correctness and unaided-majority agreement vary within subjects. Intuition type and feature-belief conflict are measured trial-level predictors.

Held constant: items, experienced accuracy, instructions (except one format paragraph), timing, payment, no feedback.

## 4. Participants

**Eligibility.** Prolific; US residents (profiles describe the US labour market); fluent English; 18+; ≥98% approval, ≥100 submissions; desktop; not in the pre-study or Study 1.

**Study 1.** 18 participants, 6 per block order, in 60-minute video sessions paid £15. Recruitment stops early if the last 3 sessions add no new codes.

**Study 2 sample size.** A one-way ANOVA on RSR with 3 groups, f = 0.20, α = .0167 (Bonferroni over 3 hypotheses) and power .80 needs N = 318. A simulation of the H2 interaction using pilot variances should confirm power of at least .80 at OR = 1.8. The target is 106 analysed per condition; 375 will be recruited to allow for about 15% exclusions.

**Exclusions (pre-registered).** Participants are excluded if they:
- fail either of two embedded attention-check profiles ("To show you are reading, select '$50K or less'");
- have a median trial time under 4 seconds;
- fail a 3-item comprehension quiz on the advice format, after 2 attempts. These participants are screened out and paid for their time.

Decision screens enforce a 5-second minimum.

**Payment.** £3.75 for about 25 minutes (£9 per hour), plus £0.10 for each correct final decision. The bonus gives reliance real stakes.

## 5. Procedure

**Study 2:**
1. Consent and demographics (age, gender, education, employment, familiarity with AI).
2. Feature beliefs: for each attribute, participants rate how it changes the chance of earning more than $50K (lowers / no effect / raises). This records their domain-knowledge profile.
3. Instructions for the assigned condition, including "The AI is generally good at this task but is not always correct". No accuracy figure is given. Then the comprehension quiz.
4. Three practice trials on non-study profiles, without correctness feedback. They teach the interface without revealing the AI's accuracy.
5. 24 trials plus 2 attention checks. Each trial runs as follows:
   - (a) The participant makes an initial decision and rates confidence.
   - (b) "What mainly drove your answer?" Options come from the Study 1 codebook and are expected to be: what I know about how these attributes relate to income; people I know or my own experience; a gut feeling I can't fully explain; a rule of thumb I've been using.
   - (c) The advice appears.
   - (d) The participant makes a final decision and rates confidence.
   - (e) If the final answer differs from the AI's: "In a sentence, why did you go with this answer rather than the AI's?"
6. Trust, explanation helpfulness, Need for Cognition (NFC), and an estimate of how many of the 24 the AI got right.
7. Debrief, which reveals the AI's accuracy.

No trial feedback, so the AI's track record does not replace intuition as the basis for reliance.

**Study 1:** steps 1–4 as above. Participants then think aloud through 12 trials, prompted only with "please keep talking"; step 5(b) is left out to avoid priming. A 20-minute retrospective interview follows, replaying three trials where the participant disagreed with the AI and asking:
- What did you notice first?
- What made you doubt the AI, or yourself?
- What did the explanation add?

## 6. Measures

Each measure is recorded per trial unless stated otherwise.

**Decisions and accuracy**
- **Initial and final decisions**, with correctness for each.
- **Accuracy** of initial and final decisions.
- **Team gain** = final accuracy − initial accuracy.

**Reliance**
- **RAIR** (per participant) = trials with initial decision wrong, AI right and final decision right / trials with initial decision wrong and AI right.
- **RSR** (per participant) = trials with initial decision correct, AI wrong and final decision correct / trials with initial decision correct and AI wrong.
- **Over-reliance rate** = wrong final decisions on AI-wrong trials / AI-wrong trials.
- **Override** = 1 if, on a trial where the initial decision disagreed with the AI, the final decision is not the AI's answer. This is the outcome for H1 and H2.
- **Switch fraction** = switches to the AI's answer / trials with initial disagreement.
- **Agreement fraction** = trials where the final decision matches the AI / 24.

**Intuition and confidence**
- **Intuition type:** the main option chosen at step 5(b).
- **Feature-belief conflict:** the share of the three largest SHAP attributes whose direction contradicts the participant's stated belief. It is also computed in the other conditions, where it serves as a placebo.
- **Confidence:** "How confident are you that your answer is correct?" (1–7), asked before and after advice. Confidence change = final − initial.

**Process**
- **Process logs:** time from advice to final decision, and dwell time on the explanation.
- **Override rationale:** the free text from step 5(e), coded with the Study 1 codebook.

**Post-task**
- **Trust:** four 7-point items: "I think I can trust the AI", "The AI can be trusted to provide reliable support", "I trust the AI to keep my best interests in mind", "In my opinion, the AI is trustworthy".
- **Explanation helpfulness:** "How helpful was the AI's explanation for your final decision?" (5-point).
- **NFC:** 6-item short form.

**Study 1:** transcripts, screen recordings and interviews.

## 7. Analysis plan

**Unit and model structure.** The decision is the unit of analysis. Trial-level models use crossed random intercepts for participant and instance, plus a random slope by participant for the main predictor where the model converges; otherwise the slope is dropped (pre-registered). Participant-level ratios are analysed separately.

**H1:** logistic mixed model on AI-wrong trials where the initial decision was correct:
`override ~ intuition type (reference: gut feeling) + condition + (1|participant) + (1|instance)`
Test: one-sided contrast of domain knowledge/experience against gut feeling.

**H2:** on AI-wrong trials with initial disagreement:
`override ~ condition × belief conflict + (1|participant) + (1|instance)`
Test: the feature-based × conflict interaction against prediction-only. The same model is repeated on AI-correct trials, to check that conflict-driven overriding is selective to wrong advice.

**H3:** one-way ANOVA on per-participant RSR (Kruskal–Wallis if Shapiro–Wilk p < .05), with Holm-corrected pairwise tests. RAIR, accuracy and trust are secondary outcomes analysed the same way. Participants without qualifying trials are dropped from this test only (count reported).

**Thresholds.** α = .0167 for each confirmatory test. Reported effect sizes: odds ratios with 95% CIs, η² and Cohen's d.

**Exploratory:** condition × intuition type; majority agreement × condition; NFC moderation; dwell time and confidence change as process markers.

**Qualitative analysis.** Reflexive thematic analysis of Study 1, using the brief's four intuition sources (domain knowledge, experience, instinct, pattern recognition) as sensitising codes. Two coders double-code 30% of the material and must reach κ ≥ .70 before coding alone. For RQ3, each override episode is mapped as a sequence: cue → conflict with intuition → checking the explanation → decision. The Study 2 rationales are coded with the same codebook (κ computed on 20%), and code frequencies are compared across conditions with χ² tests.

## 8. Validity threats and limitations

- **Anchoring.** Deciding first may anchor participants and reduce overreliance compared with real use. Comparisons between conditions are unaffected because every condition uses the same sequence.
- **Reactive questioning.** Asking what drove each answer may make people more reflective. Study 1 leaves the question out, and override rates are compared across the two studies.
- **Few error trials.** RSR rests on at most 8 AI-wrong trials per person, so H1 and H2 use trial-level models.
- **Intuition type is measured, not manipulated.** Causal claims are limited to the explanation factor.
- **Majority labels.** These come from only 10 raters per profile; participants' actual unaided agreement is used in robustness checks.
- **Example-based explanations.** Nearest neighbours usually share the AI's label, so this format may signal errors only weakly. Neighbour–prediction agreement is reported for each trial.
- **Generalisation.** The task is low-stakes, binary and tabular, with a lay crowd sample and no real responsibility for outcomes. Results may not hold for expert, high-stakes, multi-class or image tasks. In a binary task, people agree with a wrong AI by chance half the time, which is why the analyses depend on the initial decision.