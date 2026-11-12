# Trying an existing skill on the paper: scientific-critical-thinking

The pilot instructions asked to try one existing skill on the source paper and check its output against the PDF. This is that run.

## Run details

- Date: 2026-11-12
- Model and mode: ChatGPT GPT-5, TODO confirm mode (Thinking?)
- Interface: chatgpt.com
- Logged in / Temporary Chat / incognito: logged in (needed for the PDF upload); TODO confirm Temporary Chat and custom instructions off
- Skill: scientific-critical-thinking v1.5, from github.com/K-Dense-AI/scientific-agent-skills, commit 2d2065fb4520fa3f3f2bcf61cff26ec8b7eba4b5
- Skill loading: pasted manually (SKILL.md only; its 8 reference files were not supplied)
- Files attached: paper.pdf (arXiv v3)
- Prompt: `prompt.txt`, pasted exactly
- Follow-up questions answered: no

## Output (exactly as received, not edited)

Critical appraisal: Schemmer et al. (2023)
Paper: Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations

Conference: 28th ACM International Conference on Intelligent User Interfaces (IUI ’23).

The appraisal below follows the supplied scientific-critical-thinking framework. It separates three things throughout:
- Reported: What the authors explicitly state or demonstrate.
- Inference: What can reasonably be concluded from their methodology.
- Uncertainty: What the paper does not report sufficiently to establish.
1. Research question and hypotheses
Research question
The authors do not formulate one explicit, numbered research question. However, their research objective can be reconstructed as:

How do explanations of AI advice influence appropriate reliance on AI, and what roles do changes in human self-confidence and trust in the AI advisor play in this relationship?

The paper addresses two related problems:
1. How should appropriate reliance on AI advice be defined and measured?
2. Do explanations improve appropriate reliance, and through what mechanisms?
Reported: The authors introduce Appropriateness of Reliance (AoR), a two-dimensional measurement concept, and test the effects of explanations through a behavioral experiment involving 200 participants.

Locator: Abstract, p. 1; Introduction, pp. 2–3; Sections 3–4, pp. 6–10.
Hypotheses
The authors formulate eight hypotheses:
Hypothesis	Proposed relationship
H1a	Explanations influence relative self-reliance (RSR).
H1b	Explanations increase relative AI reliance (RAIR).
H2	Explanations increase the change in self-confidence.
H3a	Increased change in self-confidence increases RSR.
H3b	Increased change in self-confidence increases RAIR.
H4	Explanations increase trust in the AI advisor.
H5a	Trust decreases RSR.
H5b	Trust increases RAIR.

Locator: Section 4, pp. 9–10; research model, Figure 4, p. 11.

An important distinction: H1a is non-directional, whereas H1b, H2, H3a, H3b, H4 and H5b predict positive relationships, and H5a predicts a negative relationship.

The hypotheses concern different aspects of reliance. The authors are not simply testing whether explanations make people trust AI more. They are testing whether explanations improve people's ability to accept correct AI advice while rejecting incorrect advice.
2. Study design
Reported study design
Type: Quantitative behavioral experiment.

Setting: Online experiment.

Design: Between-subjects experiment with two conditions.
Experimental conditions
Control group
100
Participants

AI advice without explanations.


Treatment group
99
Participants

AI advice with LIME feature-importance explanations.



200 recruited initially; one participant excluded, leaving 199 in the reported condition counts.

Independent variable: Presence or absence of AI feature-importance explanations.

Dependent variables: RAIR and RSR.

Proposed mediators: Change in self-confidence and trust.

Locator: Section 5.2, p. 12; Table 2, p. 13.
Task and AI system
Participants classified hotel reviews as either deceptive or genuine.
- Dataset: 400 deceptive and 400 genuine reviews.
- Deceptive reviews were created by crowd-workers.
- AI advisor: Support Vector Machine (SVM).
- Reported AI accuracy: 86%.
- Explanation method: LIME feature importance.
- Explanations highlighted words according to their influence on the AI prediction, including direction and three effect-size categories.
Locator: Section 5.1, pp. 10–11.
Experimental procedure
1. Attention check
   
   Participants were asked to identify the colour of grass.
2. Random assignment
   
   Participants were allocated to the control or feature-importance condition.
3. Introduction and training
   
   Participants received an introduction, completed two training reviews and received feedback.
4. Initial human decision
   
   Participants classified each of 16 hotel reviews without AI assistance and rated their confidence.
5. AI advice
   
   Participants received an AI prediction, with explanations in the treatment condition.
6. Revised human decision
   
   Participants could change their original classification and rated their confidence again.
7. Post-task measurements
   
   Trust in the AI advisor and demographic information were collected.

During the main tasks, participants did not receive performance feedback.

Participants received €5.83 as base payment and an additional €0.12 for every correct decision.

Locator: Section 5.2, p. 12; Figure 5, p. 11.
3. Measurements and operationalization
This is one of the most important parts of the paper because the authors' central contribution is the measurement of appropriate reliance.
3.1 Appropriateness of Reliance (AoR)
The authors argue that simply measuring how often participants follow correct AI advice and reject incorrect AI advice is insufficient.

They introduce two dimensions:

A. Relative AI Reliance (RAIR)

Measures how often participants correctly adopt AI advice when their initial decision was incorrect and the AI advice was correct.
\[
RAIR=\frac{\sum CAIR_i}{\sum CA_i}
\]

Where:
- CAIR = correct AI reliance.
- CA = instances where the human was initially incorrect and AI advice was correct.
B. Relative Self-Reliance (RSR)

Measures how often participants correctly reject incorrect AI advice when their initial decision was correct.
\[
RSR=\frac{\sum CSR_i}{\sum IA_i}
\]

Where:
- CSR = correct self-reliance.
- IA = instances where the human was initially correct and AI advice was incorrect.
The combined measurement is:
\[
AoR=(RSR,RAIR)
\]

Both dimensions range from 0 to 1.

Locator: Section 3.2, pp. 6–8; Equations 1–3; Figures 1–2.

Important methodological decision: The authors exclude cases where the initial human decision and AI advice agree. They argue that it is impossible to determine whether the participant relied on AI or independently maintained their original decision.

This is a deliberate operationalization choice, not an accidental omission.
3.2 Other measurements
Construct	Operationalization
Self-confidence	7-point Likert scale, measured before and after AI advice
Change in confidence	Difference between post-advice and initial confidence
Trust	Four-item, 7-point Likert scale
Human accuracy	Accuracy of initial human decisions
AI-assisted accuracy	Accuracy after participants could revise their decisions

The four trust statements assess whether participants consider the AI trustworthy, reliable, benevolent and worthy of confidence.

The reported Cronbach's alpha for the trust scale is 0.89, indicating high internal consistency.

Locator: Section 5.3, p. 13.
Measurement-related uncertainty
There are several considerations:

1. Confidence is measured using one question. The paper does not provide a multi-item confidence scale. This limits the extent to which the construct's measurement reliability can be assessed.

2. Trust is measured globally after the task. The measurement captures participants' overall perception of the advisor rather than trust on individual decisions.

3. RAIR and RSR have different denominators. They are calculated over different eligible subsets of task instances. Consequently, their values should not be interpreted as percentages of all 16 decisions.

4. Exclusion of agreement cases limits coverage. The metric intentionally focuses on observable reliance decisions, but it does not capture every possible form of human-AI collaboration.

These are limitations or interpretive considerations, not proof that the measures are invalid.
4. Results and hypothesis testing
4.1 Descriptive results
The paper reports the following:
Measurement	Control	Explanations
RAIR	29.59%	38.87%
RSR	71.87%	69.45%
Trust	4.45	4.40
Change in confidence	0.19	0.06
AI-assisted accuracy	53.94%	56.30%
Human accuracy	55.50%	53.85%

Locator: Table 3, p. 14.

The main findings are:
- RAIR increased significantly in the explanation condition (p = 0.05).
- RSR did not increase significantly.
- Confidence change differed significantly between conditions (p = 0.02).
- Neither human accuracy nor AI-assisted accuracy differed significantly between conditions.
The authors also report a significant difference between human and AI-assisted performance within the conditions, with a difference of 2.45 percentage points in the explanation condition and -1.56 percentage points in the control condition (p = 0.02).
4.2 Structural Equation Modelling
The authors use Structural Equation Modelling (SEM) to examine the relationships in their research model, including mediation.

They report:
- No missing data or outliers.
- Deviations from normality in several variables.
- Use of the MLR estimator to accommodate non-normality through robust standard errors and scaled test statistics.
- A logistic model for RAIR and RSR, implemented using Lavaan 0.6-9 in R.
Locator: Section 6.3, p. 15.
Hypothesis outcomes
Hypothesis	Result	Reported finding
H1a	Not supported	Explanations did not significantly influence RSR.
H1b	Supported	Explanations increased RAIR.
H2	Supported	Explanations increased confidence change.
H3a	Not supported	Confidence change was not related to RSR.
H3b	Supported	Confidence change was positively related to RAIR.
H4	Not supported	Explanations did not significantly influence trust.
H5a	Supported	Trust negatively influenced RSR.
H5b	Supported	Trust positively influenced RAIR.

Locator: Table 5, p. 16.

One particularly interesting finding is that the effect of explanations on RAIR was partially mediated by the change in self-confidence.

However, the authors did not find evidence that confidence change mediated the relationship with RSR.
4.3 Did the study achieve appropriate reliance?
No
The authors distinguish between measuring AoR and actually achieving appropriate reliance (AR).

They define AR in terms of complementary team performance (CTP): human-AI team performance must exceed both individual human and individual AI performance.

In their experiment:
- Down-sampled AI performance was 50%.
- Human-AI team performance was not significantly different from human accuracy.
- Therefore, CTP was not achieved, and AR was not demonstrated.
Locator: Section 6.2, p. 15.

This distinction matters: the study finds an improvement in one dimension of reliance, but does not establish that the resulting human-AI team performs better than either individual.
5. Methodological uncertainties and critical appraisal
This section distinguishes limitations explicitly acknowledged by the authors from additional methodological concerns that can be inferred from the reported design.
5.1 Sampling and generalizability
What the paper reports
- Participants were recruited through Prolific.
- The initial sample contained 200 participants.
- One participant was excluded.
- The authors acknowledge that crowd-worker recruitment may limit generalizability.
- They suggest future research in professional deception-detection screening services.
Locator: Section 5.2, p. 12.

Critical inference

The findings may not generalize to professional decision-makers, such as doctors, financial analysts or other domain experts.

Professional users may possess substantially different levels of domain knowledge, experience and confidence. These characteristics could influence how they evaluate AI explanations.

Uncertainty: The paper does not establish whether the observed effects would persist across different professional populations.
5.2 Experimental task and ecological validity
What the paper reports

The experiment uses deceptive hotel review classification, with deceptive reviews created by crowd-workers. The authors acknowledge that humans find this task difficult and generally perform only slightly better than chance.

Locator: Sections 5.1 and 7, pp. 10–11 and 17.

Critical inference

Hotel review classification is a relatively constrained experimental task. It does not fully represent complex real-world decisions where users have substantial domain expertise, different levels of responsibility and potentially serious consequences.

Furthermore, the AI explanations are tested in only one classification setting.

Uncertainty: Whether LIME feature-importance explanations would have similar effects in medical, financial or other high-stakes decisions remains unknown.
5.3 Sequential decision-making and anchoring
Important methodological concern
What the paper reports

Participants first make a decision independently, then receive AI advice and revise their decision.

The authors explicitly acknowledge that this sequential arrangement can influence behavior.

Locator: Section 7, pp. 17–18.

Critical inference

The initial decision may anchor participants to their original judgment.

This could discourage participants from changing their decisions even when the AI provides correct advice.

It may therefore underestimate AI reliance, particularly RAIR.

The authors themselves identify this possibility and suggest that the sequential task setup may have contributed to the relatively low RAIR observed.

Uncertainty: The experiment does not establish how much of the observed reliance behavior is attributable to the sequential procedure itself.
5.4 Statistical and measurement concerns
There are several additional issues worth examining.
Concern	Critical assessment
Sample size	199 participants were used for SEM. The paper does not report a prospective power calculation.
Repeated observations	Each participant completes 16 tasks. The paper does not sufficiently detail how dependence between repeated decisions is handled in the statistical analysis.
Unequal denominators	RAIR and RSR are calculated using different eligible task subsets. The number of eligible observations may vary across participants.
Multiple hypothesis testing	Eight hypotheses are examined. The paper does not clearly report a correction for multiple testing.
Effect size interpretation	Some reported relationships are statistically significant but have relatively small standardized coefficients.
Confidence measurement	A single confidence question is used, limiting assessment of measurement reliability.

Locator: Sections 5.2–6.3, pp. 12–16.

Two particularly important reporting uncertainties deserve additional attention.

A. Confidence results appear internally inconsistent.

Table 3 reports:
- Control: 0.19
- Feature importance: 0.06
However, the text interprets the results as explanations increasing the change in confidence. Equation 5 defines confidence change as post-advice confidence minus initial confidence.

The descriptive values therefore appear inconsistent with the stated interpretation, unless an additional coding or reporting detail explains the difference.

This should be clarified rather than silently reconciled.

Locator: Equation 5, p. 13; Table 3 and Section 6.1, p. 14; Table 5, p. 16.

B. Participant exclusion is not described consistently.

Section 5.2 reports excluding one participant in the feature-importance condition because of a failed manipulation check. Section 6.3 describes one participant failing an attention check.

Both passages report a final sample of 199, but the paper does not clearly establish whether these descriptions refer to the same exclusion.

Locator: Sections 5.2 and 6.3, pp. 12 and 15.
5.5 Interpretation of mediation and causality
What the paper reports

The SEM results suggest that the effect of explanations on RAIR is partially mediated by changes in self-confidence.

Trust is associated with higher RAIR and lower RSR, but explanations do not significantly influence trust.

Locator: Section 6.3, p. 16; Table 5.

Critical inference

Random assignment strengthens the interpretation of the causal effect of the explanation condition on outcomes.

However, the mediation relationships require additional assumptions.

For example, the association between confidence change and RAIR does not independently establish that confidence change causes improved reliance.

Other participant characteristics could influence both confidence and reliance.

The paper does not establish that all potential mediator-outcome confounding has been eliminated.

Therefore, the mediation findings are better interpreted as evidence consistent with the proposed mechanism rather than definitive proof of that mechanism.

6. Overall assessment
Strengths
1. Clear conceptual contribution: The distinction between RAIR and RSR addresses an important weakness in earlier reliance measurements.

2. Initial human decisions are recorded: This makes it possible to distinguish genuine reliance from simple agreement between the human and AI.

3. Experimental comparison: Random assignment to two conditions provides a reasonable basis for examining the effects of explanations.

4. Multiple behavioral and attitudinal measurements: The researchers examine actual decisions, confidence, trust and team performance rather than relying exclusively on self-reported trust.

5. Acknowledgement of limitations: The authors explicitly discuss generalizability, sequential decision-making and the restricted scope of their explanation technique.
Most important concerns
Priority	Concern	Implication
High	Sequential decision-making	May introduce anchoring and alter natural reliance behavior.
High	Restricted experimental task	Limits generalization to other domains.
High	Confidence reporting inconsistency	Creates uncertainty about the interpretation of H2.
Medium	Mediation assumptions	Limits causal interpretation of the proposed mechanism.
Medium	Repeated observations and denominators	Requires clearer reporting of statistical treatment.
Medium	Single explanation technique	Limits conclusions about explanations more generally.

Final judgement
The study provides a useful conceptual and empirical contribution to research on human-AI collaboration.

Its strongest contribution is the introduction of a two-dimensional measurement framework that distinguishes appropriate AI reliance from appropriate self-reliance.

Its experimental results provide evidence that feature-importance explanations can increase relative AI reliance without a statistically significant reduction in relative self-reliance.

However, the study does not demonstrate that explanations achieve appropriate reliance or complementary team performance. Its findings are also constrained by the experimental task, sequential decision procedure and limited generalizability.

The most defensible conclusion is that explanations can improve one measurable dimension of appropriate reliance in the particular experimental setting, but the evidence does not establish a general improvement in human-AI decision-making across contexts.

7. Source locator summary
For quick verification against the original paper:
Topic	Paper location
Research motivation	Abstract, p. 1; Section 1, pp. 2–3
Research gaps	Section 2, pp. 3–5
AoR conceptualization	Section 3, pp. 6–8
Definition of AR	Section 3.3, p. 9
Hypotheses	Section 4, pp. 9–10
Research model	Figure 4, p. 11
Task and AI model	Section 5.1, pp. 10–11
Experimental procedure	Section 5.2, p. 12
Participant characteristics	Table 2, p. 13
Measurement operationalization	Section 5.3, p. 13
Descriptive results	Section 6.1, p. 14
AoR and CTP findings	Section 6.2, p. 15
SEM and hypothesis results	Section 6.3, pp. 15–16
Discussion and limitations	Section 7, pp. 16–18
Conclusion	Section 8, p. 18

Primary source: Schemmer et al. (2023), Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations. 
paper.pdf

Overall appraisal: A valuable conceptual paper supported by a controlled behavioral experiment, with promising but context-specific empirical evidence. The measurement framework is arguably a stronger contribution than the evidence for the effectiveness of explanations themselves.

## Checked against the PDF

First pass by Claude Opus 5.5 against the arXiv v3 text, 12 November 2026. Aditya to confirm against the PDF.

| What to check | Result | Page / note |
| --- | --- | --- |
| Research aim and hypotheses H1a–H5b stated correctly | Right | Reconstructed aim; all 8 hypotheses and directions correct (pp. 9–10, Fig. 4 p. 11) |
| Design: between-subjects, two conditions, 16 main tasks, 199 analysed | Right | 100 / 99, 200 recruited, 1 excluded (p. 12, Table 2 p. 13) |
| Sequential procedure: first answer, AI advice, final answer | Right | Full procedure incl. training with feedback, no feedback in main tasks (p. 12) |
| RAIR and RSR defined correctly, with the right denominators | Right | Correct formulas and eligible cases; notes they are not percentages of all 16 decisions |
| Confirmation cases excluded | Right | Agreement cases explained (p. 6); does not mention the "collaboration" cases |
| 86% overall vs 50% on study items | Partly | States both numbers (pp. 11, 15) but never connects the 50% to the stratified sampling |
| AR as team performance; not reached | Right | p. 15. But its locator summary puts the AR definition on p. 9; it is p. 8 |
| Spotted: confidence-change text vs Table 3 | Right | Flags it and says it should be clarified, not silently reconciled |
| Spotted: RAIR p = 0.05; H1b, H2, H3b only at p < .1 | Missed | Reports p = 0.05 as significant without comment; hypothesis table says "Supported" without the p < .1 levels |
| Spotted: manipulation check vs attention check | Right | pp. 12 and 15 |
| Spotted: zero-denominator handling not reported | Partly | Says eligible counts "may vary across participants"; does not say what happens at zero |
| Spotted: small number of CA/IA trials per person | Missed | Never mentions the 4-per-cell sampling or how few eligible trials each person has |
| Sequential setup / anchoring limitation | Right | p. 17; misses the authors' two alternatives (simulated initial decision, latent construct) |
| Page or section locators given and correct | Mostly | Almost all correct. Slips: AR definition p. 9 (is p. 8); Section 3 "pp. 6–8" (starts p. 5); Section 6.1 "p. 14" (starts p. 13) |
| Kept reported vs inferred apart | Right | Consistent Reported / Critical inference / Uncertainty structure |
| Anything invented (claim not in the paper) | One misreading | "Significant difference between human and AI-assisted performance within the conditions": the paper's t-test compares the change between conditions (pp. 13–14) |
| Forced clinical frameworks (GRADE, RoB 2) onto this HCI study | No | Did not apply GRADE or RoB 2 |
| Added the Scientific Agent Skills citation or tried to fetch arXiv (a side effect of the skill's last section) | No | No citation added |

## What it caught that our evidence record missed

- No correction for multiple testing across eight hypotheses.
- Dependence between each participant's 16 decisions is not described in the analysis.
- Confidence is a single question, so its reliability can't be assessed.
- Small standardised coefficients (Table 5: 0.00 to 0.13), even where "supported".
- Mediation needs a no-confounding assumption; at best the results are consistent with the mechanism.
- Trust is measured once, after all tasks, not per decision.

## What it got wrong or missed

- Missed the stratified TP/FP/TN/FN sampling entirely, and so never explains why AI accuracy was 50%.
- Missed that H1b, H2 and H3b are supported only at p < .1, and treated RAIR at p = 0.05 as plainly significant.
- Did not quantify how few CA/IA trials each person has, or say that zero-denominator handling is not reported.
- Missed: bonus basis and trial order not reported; the CTP condition (Eq. 6) and complementarity potential (p. 17); the alternatives to a sequential setup (pp. 17–18).
- One misreading of the performance-difference test, and three small page slips (see table).

## Worth reusing in our own skill (structure, checks, wording)

- The three-way split in every section (Reported / Critical inference / Uncertainty) is close to our labels and reads well.
- The prioritised concerns table (High / Medium, with implication).
- The phrase "should be clarified rather than silently reconciled" for inconsistencies in a source.
- Candidate v0.4 checks (General practice): dependence across repeated trials and multiple-testing correction, if the skill ever covers the analysis plan.

## Overall

A general critical-appraisal skill gave an accurate, well-structured appraisal and caught some analysis problems our record missed. It missed the details that matter most for reusing the measurement (sampling, eligible-trial counts, p < .1). That is the gap a measurement-specific skill like ours is meant to fill.
