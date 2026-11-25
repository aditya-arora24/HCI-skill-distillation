# P03: Buçinca, Malaya, Gajos (2021), To Trust or to Think

Paper file: P03/paper.pdf (supplied as paper.pdf; corpus file name not given to the extractor)
Version: arXiv v1 (19 Feb 2021), 21 pages
Page numbers: Printed page numbers of this copy, written as 188:N (Article 188). Page 188:N is PDF page N. The first page has no "188:1" running header (it shows only the article number 188 in a side tab); it is cited here as 188:1.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Designing an advice-interaction procedure and measuring its benefits and costs

## 0. Study context

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 (one experiment reported) | 188:5 |
| Task | Participants saw meal images and had to replace the ingredient highest in carbohydrates with an ingredient low in carbohydrates but similar in flavor. Two discrete choices: which ingredient to remove (from a list of about 10 choices including all main ingredients in the image plus several others), then which ingredient to put in its place (list of roughly 10 choices). Nutrition chosen as a domain approachable for laypeople. | 188:5, 188:6 |
| Participants | Amazon Mechanical Turk, adults residing in the United States; 260 recruited in three batches, 199 retained for analysis (191 of them completed an optional demographic survey). | 188:8, 188:9 |
| AI behaviour | Simulated AI (no trained ML model), 75% accuracy at recognizing the ingredient with the highest carbohydrate impact. Showed the list of recognized ingredients and top four replacement suggestions, each with a feature-based explanation (estimated carb reduction and flavor similarity, shown as bars). Errors came from simulated visual misrecognition (suggesting replacement of the second-highest-carb ingredient). Presentation varied by condition: shown immediately (explanation), with a confidence prompt when uncertain (uncertainty), on click (on demand), after an initial unassisted decision (update), or after a 30-second wait (wait). | 188:6, 188:7, 188:8 |
| Design | Mixed between- and within-subject design; condition is both the within- and between-subject factor. Six reported conditions (no AI; two simple explainable AI (SXAI): explanation, uncertainty; three cognitive forcing functions (CFF): on demand, update, wait) out of nine run (three exploratory conditions not reported). Each participant saw two conditions, one per block. | 188:7, 188:8, 188:9 |
| Main measures | Overall performance; carb source detection performance; carb reduction; flavor similarity; overreliance; human error (on incorrect AI predictions); preference; trust; mental demand; system complexity; Need for Cognition (4-item); demographics. | 188:8, 188:9 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-1-01 | S1 | Research aim | Examine whether cognitive forcing functions are successful in reducing human overreliance on the AI in a decision-making task, compared with simple explainable AI conditions and a no-AI baseline. | Dual-process theory: people rarely engage analytically with each AI recommendation and explanation and instead develop general heuristics about following the AI; evaluating every explanation requires effort people are averse to. | 188:2, 188:5 | Reported |
| P03-1-02 | S1 | Construct: overreliance | Overreliance described as people accepting/following an AI's suggestion even when it is wrong and the person would have made a better choice on their own. | None given | 188:1, 188:2, 188:4 | Reported |
| P03-1-03 | S1 | Construct: cognitive forcing functions | Interventions applied at decision-making time to disrupt heuristic reasoning and cause analytical thinking (examples from medicine: checklists, diagnostic time-outs, asking to rule out an alternative). | Studies in clinical decision-making indicate they are more effective than educational strategies. | 188:2, 188:4 | Reported |
| P03-1-04 | S1 | H1a | "Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams in situations where the AI's top prediction is incorrect." Predicted direction: CFF > SXAI on incorrect-prediction instances. | Cognitive forcing functions push analytical engagement with explanations. | 188:5 | Reported |
| P03-1-05 | S1 | H1b | "Compared to simple explainable AI approaches, cognitive forcing functions will improve the performance of human+AI teams." Presented as following "consequently" from H1a. | Follows from H1a. | 188:5 | Reported |
| P03-1-06 | S1 | H2 | "There will be a negative correlation between the self-reported acceptability of the interface and the performance of human+AI teams in situations where the AI's prediction is incorrect." | Cognitive forcing functions cause extra cognitive effort, so people would over-rely less when forced to think harder but prefer such interfaces less; prior work shows people prefer simpler constructs though they learn/perform better with more complex ones. | 188:5 | Reported |
| P03-1-07 | S1 | Stated expectation in introduction | Authors hypothesized that stricter interventions will push people to think harder but will be found complex and less usable. | Usability and acceptability of the interventions are an important aspect of the design. | 188:2 | Reported |
| P03-1-08 | S1 | Per-condition hypotheses | On demand hypothesized to be a light form of cognitive forcing (engagement because explicitly requested). Update hypothesized to motivate engagement, especially when the AI disagrees with the initial decision (curiosity about why). Wait hypothesized to be a cognitive forcing function: user forms a hypothesis while waiting, then checks the AI explanation against it. | On demand: none beyond explicit request; update: curiosity about disagreement; wait: prior work that a slow algorithm improves user accuracy [50]; related work on anchoring [26] and reactance [21]. | 188:5, 188:7 | Reported |
| P03-1-09 | S1 | Intervention-generated inequality question (NFC) | Investigated whether cognitive forcing functions were equally effective for people with low and high Need for Cognition, or whether they increased the performance gap. Stated as an audit, not as a numbered hypothesis. | High-NFC people are considered the already privileged group, since prior work suggests they benefit more from complex interface features; IGIs arise when benefits accrue disproportionately to a privileged group. | 188:3, 188:12, 188:14 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-2-01 | S1 | Domain | Nutrition: turning a plate of food into a low-carb meal while keeping its flavor as much as possible. | Accessing experts (judges, clinicians) is challenging and costly; nutrition is approachable for laypeople. | 188:5, 188:6 | Reported |
| P03-2-02 | S1 | Decision structure | Two choices per question: ingredient to remove (list of about 10 choices including the main ingredients in the image plus several others), then a replacement (list of roughly 10 choices). Selection through two pull-down menus. | None given | 188:6, 188:7 | Reported |
| P03-2-03 | S1 | Instance design | All meals included a single ingredient with substantially more carbs than the others on the plate, so the second-highest-carb ingredient was a low-carb ingredient. | Designed so that the simulated AI's error (picking the second-highest-carb ingredient) would be an incorrect choice. | 188:6, 188:8 | Reported |
| P03-2-04 | S1 | Number of instances | 26 questions, split into two blocks of 13; the first question of each block was a practice question discarded from analysis. | Practice question helps participants familiarize themselves with a new design. | 188:8 | Reported |
| P03-2-05 | S1 | Instance selection / source of images | How meals or images were chosen or sourced is not described. | None given | 188:5–188:8 | Inferred (not stated in the paper; absence noted) |
| P03-2-06 | S1 | Simulated AI | A simulated AI was designed; no actual machine learning model was trained. | To have control over the type and prevalence of error the AI would make. | 188:7 | Reported |
| P03-2-07 | S1 | AI accuracy | 75% accuracy of correctly recognizing the ingredient with the highest carbohydrate impact; Discussion says "its accuracy was set to 75%". | None given | 188:7, 188:16 | Reported |
| P03-2-08 | S1 | Number of incorrect AI questions | Six questions with incorrect model predictions overall (three per block). | None given | 188:8 | Reported |
| P03-2-09 | S1 | Consistency of 75% with question counts | 24 analysed questions (26 minus 2 practice) with 6 incorrect gives 18/24 = 75% correct, matching the stated accuracy, assuming the practice questions are not among the six incorrect ones. The paper does not state whether practice questions had correct AI predictions. | None given | 188:7, 188:8 | Inferred (unsure) |
| P03-2-10 | S1 | Replacement lookup table | Lookup table for each ingredient in the image and its top ten replacements, selected as most similar in flavor, using a flavor database (FlavorDB) of flavor molecules for 936 ingredients [23]. | Ingredients that share the most flavor molecules can be paired. | 188:8 | Reported |
| P03-2-11 | S1 | Flavor similarity formula | Flavor similarity between two ingredients with sets of flavor molecules A and B: F_AB = \|A∩B\| / \|A∪B\| | The number of molecules the ingredients do not share is also important for how similar they are, not only the shared ones. | 188:8 | Reported |
| P03-2-12 | S1 | Ranking of replacements | For the top ten flavor-similar ingredients, percent carb reduction relative to the original was computed; ingredients were ranked by the harmonic mean of flavor similarity and carb reduction. Top four shown as AI suggestions. | Harmonic mean chosen to optimize for both flavor and carbs, not only one. | 188:8 | Reported |
| P03-2-13 | S1 | Explanation type | Feature-based explanation per suggested replacement: estimated carb reduction and flavor similarity (bar chart in Fig. 1a). | Intended to be comparable to commonly used explanations generated by techniques such as SHAP. | 188:6, 188:7, 188:8 | Reported |
| P03-2-14 | S1 | Recognized ingredient list | Interface showed "The main ingredients on this plate are: ..." listing the ingredients the simulated AI recognized. | None given | 188:6, 188:7 | Reported |
| P03-2-15 | S1 | Error generation | Errors designed as visual misrecognition: AI would not recognize the ingredient highest in carbs and would suggest replacing the second-highest-carb ingredient. | None given | 188:8 | Reported |
| P03-2-16 | S1 | Second (replacement) list | For all conditions, once participants selected an ingredient to replace, the second list was populated by the top ten ingredients for that ingredient. | None given | 188:8 | Reported |
| P03-2-17 | S1 | Confidence display | In the uncertainty condition: "The AI is X % confident in its suggestion." shown only when the AI was uncertain; Fig. 1b shows 87%. Criterion for "uncertain" and how X values were set are not reported. | Captures another common approach for human-AI collaboration interfaces [2, 40, 66]. | 188:6, 188:7 | Reported |
| P03-2-18 | S1 | Chance levels | Probability of being correct by chance approximately 1% for the overall decision and 10% for carb source detection (lists of about 10 ingredients each). | None given | 188:10 | Reported |
| P03-2-19 | S1 | Definition of "correct" | "Correct" refers to the optimal ingredient replacement in terms of flavor similarity and carb reduction for the ingredient highest in carbs on the plate. | None given | 188:10 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-3-01 | S1 | Number of conditions | Six conditions reported, varying in whether and how the simulated AI assisted. Nine conditions were run: the six plus three exploratory designs not reported in the paper. | None given | 188:7, 188:8 | Reported |
| P03-3-02 | S1 | No AI baseline | Only the meal image and the two pull-down menus. | None given | 188:7 | Reported |
| P03-3-03 | S1 | Explanation (SXAI) | Recognized ingredients list and top four substitutions for the highest-carb recognized ingredient, each with carb reduction and flavor similarity; suggestion and explanation shown immediately. | Reflects a common approach to designing human-AI collaborative interfaces. | 188:7 | Reported |
| P03-3-04 | S1 | Uncertainty (SXAI) | As explanation, plus the confidence prompt "The AI is X % confident in its suggestion." shown only when the AI was uncertain. | Captures another common approach [2, 40, 66]. | 188:7 | Reported |
| P03-3-05 | S1 | On demand (CFF) | AI suggestion not shown by default; participants could click "See AI's suggestion" to see suggestion and explanation (identical to explanation condition). | Hypothesized light cognitive forcing: engagement because explicitly requested; related work: unsolicited contradicting advice may trigger reactance [21]. | 188:5, 188:7 | Reported |
| P03-3-06 | S1 | Update (CFF) | Participants first made the initial decision without AI (as in no AI), then were shown the AI suggestion and explanation and could update their decision. | Motivates engagement, especially when AI disagrees with initial decision; related work on anchoring bias [26]. | 188:5, 188:7 | Reported |
| P03-3-07 | S1 | Wait (CFF) | Message "AI is processing the image" shown for 30 seconds before the AI suggestion and explanation (identical to explanation condition). | Prior work that a slow algorithm improves user accuracy [50]; user forms a hypothesis while waiting. | 188:6, 188:7 | Reported |
| P03-3-08 | S1 | Categories | Conditions grouped into categories: no AI, simple explainable AI (SXAI), cognitive forcing functions (CFF). Primary analyses by category; then tests among individual designs within SXAI and CFF. | None given | 188:9 | Reported |
| P03-3-09 | S1 | Design | Mixed between- and within-subject; "Both the within subject factor and between subject factor was the condition." Each participant interacted with two of the nine conditions. | None given | 188:9 | Reported |
| P03-3-10 | S1 | Assignment | Participants were randomly shown a different condition in each block. Not all participants interacted with both CFF and SXAI categories, producing unbalanced data. | None given | 188:8, 188:9, 188:10 | Reported |
| P03-3-11 | S1 | Counterbalancing of condition order | Whether the order of the two conditions across blocks was counterbalanced is not stated beyond random assignment per block. | None given | 188:8 | Inferred (not stated; random per-block assignment is the only information) |
| P03-3-12 | S1 | Exclusion of exploratory conditions | 12 participants excluded because they were assigned only to exploratory conditions not reported. | None given | 188:9 | Reported |
| P03-3-13 | S1 | Moderator / covariate: NFC | Need for Cognition measured (4 items) and used to split participants at the median into low and high NFC groups for disaggregated analyses. | Audit for intervention-generated inequalities; NFC chosen instead of race/gender because the relevant variable is intrinsic cognitive motivation. | 188:12, 188:14 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-4-01 | S1 | Platform | Amazon Mechanical Turk, recruited in three batches. | None given | 188:8 | Reported |
| P03-4-02 | S1 | Eligibility | Adults residing in the United States; each person could take part only once. No approval-rate or other criteria reported. | None given | 188:8 | Reported |
| P03-4-03 | S1 | Recruited N | 260 participants. | None given | 188:8 | Reported |
| P03-4-04 | S1 | Exclusion 1 | 49 participants filtered because they selected as the ingredient to replace one that was not on the plate for more than 55% of the questions; these participants also had an accuracy of 0. | None given (the accuracy of 0 is reported as an observation) | 188:9 | Reported |
| P03-4-05 | S1 | Exclusion 2 | 12 participants excluded because they were assigned only to exploratory conditions not reported. | None given | 188:9 | Reported |
| P03-4-06 | S1 | Final N | 199 retained (abstract and introduction: N=199). 260 − 49 − 12 = 199. | None given | 188:1, 188:2, 188:9 | Reported |
| P03-4-07 | S1 | Sample size justification | No power analysis or other justification given. | None given | 188:8, 188:9 | Inferred (absence: no justification found in the paper) |
| P03-4-08 | S1 | Demographics | 191 of 199 completed an optional demographic survey at the beginning of the study: M_age = 37.09, SD = 10.74; 125 (65.44%) self-identified male, rest female; 164 (85.86%) received or pursuing a college degree, 13 high school, 13 PhD (receiving or received), 1 pre-high school. | None given | 188:9 | Reported |
| P03-4-09 | S1 | Payment | $2.5 (USD) per participant, for an estimated $10 per hour; study took 15 minutes on average. | None given | 188:8 | Reported |
| P03-4-10 | S1 | Bonus | Top performer of each batch rewarded with a $3 bonus. | To motivate participants to perform well on the task. | 188:8, 188:9 | Reported |
| P03-4-11 | S1 | Attention checks | No attention check reported; the exclusion rule (ingredient not on plate >55% of questions) is the only quality filter described. | None given | 188:8, 188:9 | Inferred (absence of attention check in text) |
| P03-4-12 | S1 | NFC groups | Participants split into low and high NFC at the median of the NFC score distribution. Decision counts on incorrect AI predictions: N = 357 (high NFC) and N = 306 (low NFC) in chi-square tests. | None given | 188:14, 188:15 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-5-01 | S1 | Procedure | Consent form and instructions; 26 questions in two blocks of 13; a different (random) condition per block; questionnaire after each block; NFC questionnaire after the first block. | None given | 188:8 | Reported |
| P03-5-02 | S1 | Practice / training | First question of each block was a practice question, discarded from analysis. No other training reported. | To help participants familiarize themselves with a new design. | 188:8 | Reported |
| P03-5-03 | S1 | Feedback during task | Not described whether participants received feedback on correctness during the task. | None given | 188:8 | Inferred (absence noted) |
| P03-5-04 | S1 | Trial order | "While the positions of these questions were fixed, the order of questions where the model predictions were correct/incorrect were randomized for each participant." (Wording refers to the six incorrect-prediction questions.) | None given | 188:8 | Reported (unsure) – the sentence is ambiguous about what was fixed and what was randomized |
| P03-5-05 | S1 | Overall performance | Percentage of top replacements, including the correct ingredient to be replaced and the top replacement for it. | None given | 188:9 | Reported |
| P03-5-06 | S1 | Carb source detection performance | Percentage of correct selections of ingredients to be replaced. | None given | 188:9 | Reported |
| P03-5-07 | S1 | Carb reduction | Percentage of carbohydrate reduction with respect to replaced ingredients. | None given | 188:9 | Reported |
| P03-5-08 | S1 | Flavor similarity | Percentage of flavor similarity with respect to replaced ingredients. | None given | 188:9 | Reported |
| P03-5-09 | S1 | Overreliance | Percentage of agreement with the AI when the AI made incorrect predictions. | None given | 188:9 | Reported |
| P03-5-10 | S1 | Human error | Percentage of incorrect decisions (different from AI's suggestion) when the AI made incorrect predictions. | None given | 188:9 | Reported |
| P03-5-11 | S1 | Decision categories on incorrect predictions | On incorrect model predictions a decision is classed as overrely (follow incorrect AI suggestion), human error (different incorrect answer), or correct. Computed for overall decision and for carb source detection. | None given | 188:11 | Reported |
| P03-5-12 | S1 | Preference | "I would like to use this system frequently." 5-point Likert, 1=Strongly disagree to 5=Strongly agree, after each block. | None given | 188:9 | Reported |
| P03-5-13 | S1 | Trust | "I trust this AI's suggestions for optimal replacement." 5-point Likert, after each block. Not applicable to no AI (shown as "/" in Table 3). | None given | 188:9, 188:12 | Reported |
| P03-5-14 | S1 | Mental demand | "I found this task difficult." 5-point Likert, for each block. | None given | 188:9 | Reported |
| P03-5-15 | S1 | System complexity | "The system was complex." 5-point Likert, for each block. | None given | 188:9 | Reported |
| P03-5-16 | S1 | Acceptability (for H2) | H2 refers to "self-reported acceptability"; the analysis relates trust, preference, mental demand and system complexity to performance. No single acceptability measure is defined. | None given | 188:5, 188:12 | Inferred (link between "acceptability" and the four subjective measures follows from the analysis in 4.3) |
| P03-5-17 | S1 | Need for Cognition | Four-item NFC questionnaire, the four items with the highest factor loading from Cacioppo et al. [11]; same subset as [22]; completed after the first block. | Included in anticipation of the NFC analysis. | 188:8, 188:14 | Reported |
| P03-5-18 | S1 | Demographic survey | Optional, at the beginning of the study. | None given | 188:9 | Reported |
| P03-5-19 | S1 | Update condition initial decision | Paper does not report whether initial (pre-AI) decisions in the update condition were recorded or analysed. | None given | 188:7, 188:9 | Inferred (absence noted) |
| P03-5-20 | S1 | Time / clicks | No time-on-task or on-demand click measures reported (average study duration 15 minutes is the only timing given). | None given | 188:8, 188:9 | Inferred (absence noted) |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-6-01 | S1 | Level of comparison | Analyses first by category (no AI, SXAI, CFF), then additional analyses for differences among individual designs within SXAI and CFF. | None given | 188:9 | Reported |
| P03-6-02 | S1 | No AI on incorrect-prediction questions | No AI category included in analysis of incorrect model predictions: performance of CFF/SXAI participants on questions with incorrect predictions compared with no-AI participants on the same questions. | None given | 188:9 | Reported |
| P03-6-03 | S1 | Main test | Analysis of variance using mixed-effects models; category/condition as fixed effect, participant as random effect. | Each participant saw two of several conditions, so measurements were not statistically independent [3]; mixed-effects models handle imbalance in the data [57] since not all participants had both categories. | 188:9, 188:10 | Reported |
| P03-6-04 | S1 | Fractional degrees of freedom | Unbalanced data can lead to fractional denominator degrees of freedom. | Explains F values such as F2,141.6. | 188:10 | Reported |
| P03-6-05 | S1 | Post-hoc tests and correction | Student's t-test for post-hoc pairwise comparisons with Holm-Bonferroni corrections [28]. | To account for multiple comparisons. | 188:10 | Reported |
| P03-6-06 | S1 | Reported estimates | Marginal means (adjusted for means of other factors in the model, i.e., participant) with standard errors. | None given | 188:10 | Reported |
| P03-6-07 | S1 | Effect size | Cohen's d, calculated accounting for the random effect as described in Westfall et al. [64]. | None given | 188:10 | Reported |
| P03-6-08 | S1 | Correlation | Pearson's correlation between subjective measures and performance, separately for correct and incorrect model predictions (Fig. 2, Fig. 3). Unit of the correlation (participant-block or other) not stated. | None given | 188:10, 188:13 | Reported |
| P03-6-09 | S1 | Distribution of decision types | Chi-square tests comparing distributions of overreliance, human error and correctness between categories, e.g. χ²(2, N = 663) = 13.30, p = .0013 (overall) and χ²(2, N = 663) = 44.35, p ≪ .0001 (carb source). N = 663 appears to count decisions on incorrect-prediction questions. | None given | 188:11 | Reported (N as decision count is Inferred: 357 + 306 = 663 in the NFC split) |
| P03-6-10 | S1 | Unit of analysis | Mixed-effects models with participant as random effect over repeated measurements; the paper does not state explicitly whether the dependent variable was entered per trial or per participant-block. | None given | 188:9 | Inferred (unsure) |
| P03-6-11 | S1 | Significance wording | "significantly" used for "statistically significantly". No explicit alpha level stated. | For improved readability. | 188:10 | Reported |
| P03-6-12 | S1 | NFC analyses | Median split; compared overall performance and subjective ratings between NFC groups combining categories; then category effects (CFF vs SXAI) separately within each NFC group (Tables 4–6); chi-square tests within groups. | Audit for intervention-generated inequalities. | 188:14, 188:15, 188:16 | Reported |
| P03-6-13 | S1 | Practice questions | Practice question of each block discarded from analysis. | None given | 188:8 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-7-01 | S1 | All instances: no CFF vs SXAI difference | On all instances, SXAI and CFF both improved all measures over no AI; no significant differences between CFF and SXAI, nor within categories. Overall performance marginal means: no AI 0.17, SXAI 0.35, CFF 0.33 (F2,141.6 = 15.43, p ≪ .0001; d = .03 CFF vs SXAI). | None given | 188:10 | Reported |
| P03-7-02 | S1 | Incorrect AI predictions: CFF > SXAI | Overall performance on incorrect predictions: no AI 0.18, SXAI 0.03, CFF 0.09 (F2,261.7 = 12.59, p ≪ .0001; d = .37). Carb source detection: 0.49, 0.08, 0.27 (F2,242.6 = 35.59; d = .66). Carb reduction: 23.58, 2.96, 11.37 (d = .53). Flavor similarity: 24.00, 3.37, 11.28 (d = .53). Order {SXAI} < {CFF} < {no AI}. | None given | 188:10 | Reported |
| P03-7-03 | S1 | Overreliance not eliminated | No AI participants performed significantly better than CFF or SXAI participants on incorrect-prediction questions; CFF reduced but did not eliminate overreliance; human+AI teams still performed worse than the AI alone (75%). | None given | 188:3, 188:11, 188:16 | Reported |
| P03-7-04 | S1 | Decision distribution (overall) | Overall: correct SXAI 0.03 vs CFF 0.09 (F1,207.6 = 8.95, p = .003, d = .37); overrelied 0.30 vs 0.26 (F1,180.9 = 1.02, n.s., d = .12); human error 0.68 vs 0.65 (F1,95.5 = 0.12, n.s., d = .07). | None given | 188:11 | Reported |
| P03-7-05 | S1 | Decision distribution (carb source) | Carb source: correct 0.08 vs 0.27 (F1,197.4 = 24.11, p ≪ .0001, d = .66); overrelied 0.64 vs 0.48 (F1,145.8 = 9.24, p = .003, d = .36); human error 0.27 vs 0.26 (F1,95.5 = 0.12, n.s., d = .04). Table 2 gives the same F value (F1,95.5 = 0.12) for both human-error rows. | None given | 188:11 | Reported |
| P03-7-06 | S1 | No within-category differences | No significant differences among conditions within SXAI or within CFF on any objective metric or subjective rating; individual condition results not tabulated. | None given | 188:10, 188:11, 188:12 | Reported |
| P03-7-07 | S1 | Subjective ratings by category | Trust: SXAI 3.91 vs CFF 3.72 (F1,146.4 = 2.84, n.s.). Preference: no AI 3.13 < SXAI 3.78, CFF 3.62 (F2,169.5 = 10.52, p ≪ .0001). Mental demand: no AI 3.66 > SXAI 2.86, CFF 2.84 (F2,183.4 = 11.70, p ≪ .0001). System complexity: SXAI 2.64 < CFF 2.95, no AI 3.19 (F2,172.2 = 6.19, p = .002). | None given | 188:11, 188:12 | Reported |
| P03-7-08 | S1 | Subjective vs performance (H2) | Trust and preference significantly negatively correlated with overall and carb source performance on incorrect predictions (Fig. 2a: trust r = −.24, p = .0003 overall; r = −.29, p = .0008 carb source; preference r = −.18, p = .0002 overall; r = −.21, p = .0005 carb source). Mental demand and system complexity negatively correlated with performance on correct predictions; mental demand positively correlated with carb source performance on incorrect predictions (r = .13, p = .03). Discussion states H2 trade-off "as hypothesized". | None given | 188:12, 188:13, 188:16 | Reported |
| P03-7-09 | S1 | Trust vs overreliance | Trust significantly positively correlated with overreliance for carb source detection (r = .14, p = .04), not for correct predictions; not significant for overall decision. | None given | 188:12, 188:13 | Reported |
| P03-7-10 | S1 | Hypothesis outcomes | H1a supported; H1b not supported (no significant difference in performance between SXAI and CFF); H2 supported as a trade-off. | None given | 188:16 | Reported |
| P03-7-11 | S1 | NFC: baseline differences | High-NFC participants had higher overall performance (M = 0.44 vs 0.23; F1,172.5 = 29.13, p ≪ .0001) and carb source detection (0.67 vs 0.44; F1,172.2 = 32.11, p ≪ .0001). Low-NFC found the task more mentally demanding (3.10 vs 2.62; F1,165 = 7.07, p = .009) and the system more complex (3.04 vs 2.65; F1,162.4 = 5.86, p = .02); trust and preference differences n.s. | None given | 188:14, 188:15 | Reported |
| P03-7-12 | S1 | NFC: CFF benefit concentrated in high NFC | On incorrect predictions high-NFC participants improved with CFF on overall (0.02 vs 0.11; F1,100.6 = 10.55, p = .002, d = .57) and carb source (0.08 vs 0.29; F1,90.51 = 14.75, p = .0002, d = .69), and overrelied less on carb source (0.77 vs 0.57; F1,71.22 = 8.80, p = .004, d = .50). Low-NFC improved carb source (0.09 vs 0.26; F1,99.15 = 9.39, p = .003, d = .57) but not overall (0.03 vs 0.06, n.s., d = .15); overreliance and human error n.s. | None given | 188:14, 188:15 | Reported |
| P03-7-13 | S1 | NFC: subjective cost only in high NFC | High-NFC: lower trust in CFF (3.56 vs 3.89; F1,64.22 = 5.90, p = .02), lower preference (3.44 vs 3.75; F1,62.04 = 4.63, p = .03), higher complexity (2.95 vs 2.64; F1,57.53 = 6.26, p = .01). Low-NFC: no significant differences. | None given | 188:15, 188:16 | Reported |
| P03-7-14 | S1 | Proxy tasks | Authors state results support prior work that proxy-task evaluations are likely to give more optimistic results than evaluations on actual decision-making tasks with simple XAI. | Proxy tasks may act as a strong cognitive forcing intervention. | 188:16, 188:17 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P03-8-01 | S1 | Single non-critical task | Key limitation: conducted in a single non-critical decision-making task; further work needed to see if effects generalize across domains and settings. Authors express some confidence in generalization. | Prior research shows even experts making critical decisions resort to heuristic thinking [4, 6, 17, 42]. | 188:17 | Reported |
| P03-8-02 | S1 | Usability cost | CFF improved performance at the cost of perceived usability; systems using CFF may find less adoption. Suggest adaptive strategies applying CFF only where predicted to substantially improve the decision, accounting for AI uncertainty and individual differences in cognitive motivation. | Users will resist using them. | 188:17 | Reported |
| P03-8-03 | S1 | Intervention-generated inequality | CFF might produce IGIs by widening performance differences between NFC groups; future interventions could be tailored to cognitive motivation. | Improvements held mostly for high-NFC participants. | 188:17 | Reported |
| P03-8-04 | S1 | Limited audit | Described as "a limited internal audit" of the work for inequalities. | None given | 188:12 | Reported |
| P03-8-05 | S1 | Simulated AI | No actual ML model was trained; the AI was simulated. | Control over type and prevalence of errors. | 188:7 | Reported (stated as a design choice, not as a limitation) |
| P03-8-06 | S1 | Unreported conditions | Three additional exploratory designs were run but not reported. | None given | 188:8 | Reported (stated as a design fact, not as a limitation) |
| P03-8-07 | S1 | Lay participants | Task built for laypeople rather than experts. | Experts are challenging and costly to access. | 188:5 | Reported (stated as a design choice, not as a limitation) |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P03-9-01 | Sample size justification (power analysis or other reason) | No power analysis or justification for N. | 188:8, 188:9 | Not reported |
| P03-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Adults residing in the US; one participation per person. Language, approval rate and expertise not reported. | 188:8 | Reported (partial) |
| P03-9-03 | Exclusion criteria and number excluded | 49 excluded (ingredient not on plate in >55% of questions); 12 excluded (only exploratory conditions). | 188:9 | Reported |
| P03-9-04 | Attention or manipulation checks | No attention or manipulation checks described. | 188:8, 188:9 | Not reported |
| P03-9-05 | Payment and the basis of any bonus | $2.5 (est. $10/hour); $3 bonus to the top performer of each batch. | 188:8, 188:9 | Reported |
| P03-9-06 | How condition assignment was done | Random assignment of a different condition to each block (2 of 9 conditions per participant). | 188:8, 188:9 | Reported |
| P03-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Positions of incorrect-prediction questions fixed; order of correct/incorrect questions "randomized for each participant" (ambiguous wording). Practice question first in each block. Counterbalancing of condition order not reported. | 188:8 | Reported (unsure) |
| P03-9-08 | How task instances were selected | Meals designed to have one ingredient substantially higher in carbs; source/selection of meal images not reported. | 188:6, 188:8 | Reported (partial) |
| P03-9-09 | AI accuracy: what was reported, and on which data | 75% accuracy at recognizing the highest-carb ingredient; set by design (6 incorrect questions, three per block). | 188:7, 188:8, 188:16 | Reported |
| P03-9-10 | Whether participants were told the AI's accuracy | Not stated whether overall accuracy was disclosed; uncertainty condition showed per-item confidence only when the AI was uncertain. | 188:7, 188:8 | Not reported |
| P03-9-11 | Training and practice trials; feedback during the task | One practice question per block (discarded); instructions at start. Feedback during task not reported. | 188:8 | Reported (feedback: Not reported) |
| P03-9-12 | Unit of analysis (trial, participant) | Mixed-effects models with participant random effect; chi-square on decisions (N = 663). Unit for F-tests and correlations not stated explicitly. | 188:9, 188:11, 188:13 | Not reported (partially inferable) |
| P03-9-13 | Handling of repeated measures within participants | Participant modelled as random effect because each participant saw two conditions. | 188:9 | Reported |
| P03-9-14 | Correction for multiple comparisons | Holm-Bonferroni for post-hoc pairwise t-tests. | 188:10 | Reported |
| P03-9-15 | Pre-registration | No pre-registration mentioned. | whole paper | Not reported |
| P03-9-16 | Availability of data, materials or code | No data, material or code availability statement. | whole paper | Not reported |
| P03-9-17 | Ethics approval | Consent form mentioned; no IRB/ethics approval statement. | 188:8, whole paper | Not reported |
