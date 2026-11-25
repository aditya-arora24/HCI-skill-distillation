# P06: Zhang, Buchner, Liu, Butz (2024), MuC 2024

Paper file: paper.pdf (file name in papers/extraction/ not given to the extractor)
Version: Authors' copy (LMU), 15 pages
Page numbers: The pages carry no printed page numbers (running headers show only the venue or the title/authors). All page numbers below are PDF page numbers (1-15).
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Selecting task instances; difficulty as a boundary condition

## 0. Study context

The paper reports one main study (S1). A pre-study with 12 volunteers was used only to select task instances; it is recorded in section 2 under S1 rather than as a separate study.

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | 1, 4 |
| Task | Profession classification: participants read short biographies (from the De-Arteaga et al. dataset of internet biographies) and decided which of five professions the person has (teacher, professor, physician, surgeon, psychologist) | 2 |
| Participants | Prolific; native English speakers residing in US, UK or Canada with at least an undergraduate degree and 99% approval rate; 237 completed, final N = 200 (97 with explanations, 103 without) | 4, 5 |
| AI behaviour | Logistic regression on bag-of-words features over the five classes, test set accuracy 0.89; prediction shown above the biography ("My prediction is ..."); in the explanation condition LIME feature-based explanations shown as text highlights (words for and against the prediction). Accuracy experienced in the trial phase 73.7% (excluding the attention check); accuracy not disclosed to participants | 3, 4 |
| Design | Between-subjects, two conditions (with vs. without explanations); decision difficulty varied within participants across task instances; each participant also had a no-AI labeling phase before the AI-supported trial phase | 4 |
| Main measures | Agreement with wrong AI predictions; accuracy on task instances with wrong AI predictions; self-rated consideration of AI (optional exit survey); decision difficulty score per task instance | 3, 4, 5 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-1-01 | S1 | Research question | "RQ: How does the effect of explanations on overreliance depend on decision difficulty?" | From related work it remains unclear how explanations affect overreliance under varying levels of decision difficulty | 2 | Reported |
| P06-1-02 | S1 | Construct: decision difficulty | Decision difficulty is defined as how hard it is to decide between multiple plausible options while effort stays constant across task instances; distinguished from complexity-based task difficulty (e.g., maze complexity in Vasconcelos et al.) | This notion more closely reflects difficulty in many real-world tasks (e.g., medical images where image complexity does not change but diagnosis is less clear in some cases) | 2 | Reported |
| P06-1-03 | S1 | Construct: overreliance | Overreliance is operationalised as the human accepting a wrong AI recommendation (commonly used definition) | Commonly used definition; authors note it is popular and straightforward to operationalise but has limitations (footnote 2) | 3 | Reported |
| P06-1-04 | S1 | Expectation: difficulty and overreliance | Expected that overreliance increases with decision difficulty | Previous work indicates increasing reliance with increasing decision difficulty | 2 | Reported |
| P06-1-05 | S1 | Expectation: explanations in difficult decisions | Anticipated that explanations further increase overreliance in difficult decisions | Previous work found explanations can induce blind trust in AI, especially for difficult tasks | 2 | Reported |
| P06-1-06 | S1 | Expectation: explanations in easy decisions | Expected no effect of explanations in easy decisions | Intuition that AI should not have a big impact on easy decisions, as users can easily make them themselves | 2 | Reported |
| P06-1-07 | S1 | Form of expectations | The expectations are stated as expectations, not as numbered formal hypotheses | None given | 2 | Inferred (no "H1"-style hypotheses appear in the paper; only the RQ and the stated expectations) |
| P06-1-08 | S1 | Explanation type in focus | Study focuses on feature-based explanations | Feature-based explanations are more common to the chosen study task; described as one of the most popular explanation styles | 1, 2 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-2-01 | S1 | Task | Profession classification from short biographies scraped from the internet (De-Arteaga et al. dataset); each biography labelled with one of 28 professions | (1) Accessible to non-expert participants; (2) decisions have an objective ground truth, making overreliance easier to assess. Task also used in previous AI-assisted decision-making studies | 2 | Reported |
| P06-2-02 | S1 | Restriction to five classes | Biographies restricted to the same five professions as Liu et al.: teacher, professor, physician, surgeon, psychologist | To make the decision more manageable | 2 | Reported |
| P06-2-03 | S1 | AI model | Logistic regression model with bag-of-words features trained on the five classes | None given | 3 | Reported |
| P06-2-04 | S1 | AI model accuracy (test set) | Model had a test set accuracy of 0.89 | None given | 3 | Reported |
| P06-2-05 | S1 | Explanation method | LIME used to generate feature-based explanations, shown as text highlights indicating words most influential for the prediction and words speaking most against it | Interface mimics the typical interface for text-based AI-assisted decision-making studies | 3 | Reported |
| P06-2-06 | S1 | Interface | AI prediction shown above the biography (robot icon with "My prediction is teacher."); answer chosen by buttons for the five professions; round counter ("Round 17 / 20"); explanation condition adds a colour scale ("not teacher" to "teacher") and word highlights (Figure 1) | None given | 3 | Reported |
| P06-2-07 | S1 | Timing of AI advice | AI recommendation shown before participants made an initial decision (one-step setup) | None given | 3, 8 | Reported |
| P06-2-08 | S1 | Instance selection requirements | Sought task instances where the AI prediction is (1) wrong and (2) different from what participants would decide without AI; and instances covering a wide range of decision difficulties | (1) follows from the definition of overreliance; (2) to ensure agreement with a wrong AI was overreliance rather than participants' own opinion matching the AI; range needed to answer the RQ | 3 | Reported |
| P06-2-09 | S1 | Pre-study for instance selection | Pre-study with 12 volunteers (average age 31.1 ± 13.2 years; 5 female, 7 male); overview in Figure 2 | To select task instances meeting the requirements | 3, 4 | Reported |
| P06-2-10 | S1 | Initial manual selection | Authors manually chose 30 biographies wrongly classified by the logistic regression model, one per combination of profession, gender and author-assessed decision difficulty (easy, medium, hard) | None given | 3 | Reported |
| P06-2-11 | S1 | Gender in dataset | Dataset covers only male and female genders (footnote 3) | None given | 3 | Reported |
| P06-2-12 | S1 | Pre-study labelling | Each of the 12 volunteers labelled all 30 biographies without seeing AI predictions; biographies presented in random order | Random order to avoid ordering effects | 3 | Reported |
| P06-2-13 | S1 | Exclusion of instances where crowd matched AI | Excluded eleven biographies where the volunteers' most frequent answer matched the AI prediction, leaving 19 | Follows requirement (2) in P06-2-08 | 3, 4 | Reported |
| P06-2-14 | S1 | Preliminary difficulty scores and final selection | Preliminary decision difficulty scores computed for the 19 remaining instances using Equation 1; 14 of the 19 selected (listed in Appendix A, Table 1), aiming for even coverage of a wide range of preliminary scores; also tried to balance professions and gender | Kept only 14 to keep the main study short, as excessively long studies may inadvertently contribute to overreliance | 4 | Reported |
| P06-2-15 | S1 | Preliminary scores not used in analysis | Preliminary scores were only used for selection; final difficulty scores were recalculated from main-study participants' labels and only these were used in the analysis | Volunteers did not necessarily match the demographics of study participants | 4 | Reported |
| P06-2-16 | S1 | Instances with correct AI predictions | Trial phase also contained 14 task instances with correct AI predictions, the same for all participants, selected manually so that each profession and gender was equally represented and covering a range of difficulties as assessed subjectively by the authors; not used in analyses | To ensure participants experienced a reasonable AI accuracy; overreliance can only be measured on wrong-AI instances | 4 | Reported |
| P06-2-17 | S1 | Experienced AI accuracy | Participants experienced an AI accuracy of 73.7% (excluding the attention check) in the trial phase | To be a reasonable AI accuracy | 4 | Reported |
| P06-2-18 | S1 | Composition of trial phase | Trial phase: 20 decisions = 5 wrong-AI instances of interest + 14 correct-AI instances + 1 attention check; 14/19 = 73.7% | None given | 4 | Inferred (from the counts stated on p. 4; the arithmetic matches the reported 73.7%) |
| P06-2-19 | S1 | Final instance list | Appendix A Table 1 lists the 14 wrong-AI instances with biography, ground truth, AI prediction and final decision difficulty, from 0.055 to 0.611 | None given | 10-12 | Reported |
| P06-2-20 | S1 | Range of final difficulty scores | Text: final scores "covered a range from 0.1 to 0.66, with a concentration between 0.4 and 0.5" (p. 5, Figure 4). Table 1: lowest score 0.055, highest 0.611 (pp. 10, 12) | None given | 5, 10, 12 | Reported (inconsistent) |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-3-01 | S1 | Manipulation | Two between-subject groups: AI prediction with feature-based explanations (text highlights) vs. AI prediction without explanations | None given | 3, 4 | Reported |
| P06-3-02 | S1 | Group sizes | 97 participants saw AI explanations, 103 saw no explanations | None given | 5 | Reported |
| P06-3-03 | S1 | Condition assignment | Method of assigning participants to the two groups is not described | None given | 4, 5 | Inferred (no assignment procedure stated; unequal group sizes reported) |
| P06-3-04 | S1 | Within-participant factor | Decision difficulty varied across task instances within each participant (continuous score; also grouped into easy < 0.25, medium 0.25-0.5, hard > 0.5 for follow-up analyses) | Clusters used to reduce the noise of individual task instances | 5 | Reported |
| P06-3-05 | S1 | No-AI baseline | Labeling phase without AI served as baseline in follow-up analyses (decisions without AI included as a level of the AI support factor; odds ratios relative to no AI) | None given | 5, 6 | Reported |
| P06-3-06 | S1 | Distribution of instances across phases | For each participant, the 14 wrong-AI instances were randomly split: 9 into the labeling phase (plus attention check), the remaining 5 into the trial phase; the split was randomly resampled for each new participant (Figure 3) | To get as many labels as possible for difficulty scores | 4, 5 | Reported |
| P06-3-07 | S1 | Controlled factors (held constant) | AI accuracy not disclosed; no feedback on correctness; correct-AI instance set identical for all participants | None given | 4 | Reported |
| P06-3-08 | S1 | Covariates | Participants' gender, age, education, machine learning knowledge and AI attitude added as fixed effects in models | None given | 5, 6 | Reported |
| P06-3-09 | S1 | Contrast coding | Explanation condition contrast-coded: -0.5 for with explanations and 0.5 for no explanations | None given | 13 | Reported |
| P06-3-10 | S1 | Covariate category merging | Education: undergraduate combined with other, graduate with PhD; ML knowledge: intermediate with advanced; AI attitude: positive with rather positive, negative with rather negative, then (rather) positive combined with neutral | Sparsely populated categories; (rather) positive and neutral were highly correlated | 13 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-4-01 | S1 | Platform | Online between-subject study on Prolific | None given | 4 | Reported |
| P06-4-02 | S1 | Language and country | Native English speakers residing in the US, UK or Canada | To ensure participants are familiar with the academic system referred to in the biographies | 4 | Reported |
| P06-4-03 | S1 | Education requirement | At least an undergraduate degree | Same reason as country/language (familiarity with the academic system) | 4 | Reported |
| P06-4-04 | S1 | Approval rate | Minimum approval rate of 99% on Prolific | None given | 4 | Reported |
| P06-4-05 | S1 | Data collection date and completions | 237 participants completed the study in June 2023 | None given | 5 | Reported |
| P06-4-06 | S1 | Exclusions | 34 discarded for failing at least one attention check; 3 more filtered out for spending on average less than five seconds per task instance; 200 remained | None given | 5 | Reported |
| P06-4-07 | S1 | Attention checks | One attention check in the labeling phase and one in the trial phase | None given | 4 | Reported |
| P06-4-08 | S1 | Sample size justification | No justification for N given | None given | 1, 4, 5 | Inferred (no power analysis or rationale appears in the paper) |
| P06-4-09 | S1 | Demographics | Average age 39.3 ± 14.6; 100 female, 100 male; education, ML experience and AI attitude in Appendix B (Tables 2-4) | None given | 5, 13 | Reported |
| P06-4-10 | S1 | Payment | Base payment £2.00 | None given | 4 | Reported |
| P06-4-11 | S1 | Bonus | £0.01 bonus for each correct answer; average payment including bonus £2.21 for an average time of 16.46 minutes, hourly rate £8.06 (≈ US$10.24) | Incentive for accurate answers | 4 | Reported |
| P06-4-12 | S1 | Consent | Participants gave informed consent before a demographic survey | None given | 4 | Reported |
| P06-4-13 | S1 | Ethics approval | Approved by the Ethics Committee of the Faculty of Mathematics, Computer Science and Statistics at LMU Munich | None given | 4, 5 | Reported |
| P06-4-14 | S1 | Pre-study volunteers | 12 volunteers (average age 31.1 ± 13.2; 5 female, 7 male); recruitment and payment not described | None given | 3 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-5-01 | S1 | Procedure order | Informed consent, demographic survey, instructions on task and interface, labeling phase, trial phase, optional exit survey | None given | 4 | Reported |
| P06-5-02 | S1 | Labeling phase | 10 decisions without AI support, including one attention check; instances randomly sampled from the 14 wrong-AI instances | Purposes: (1) familiarising participants with the task; (2) obtaining labels to compute final decision difficulty scores | 4 | Reported |
| P06-5-03 | S1 | Trial phase | 20 decisions with AI support according to condition, including one attention check | None given | 4 | Reported |
| P06-5-04 | S1 | Trial order | Order of all task instances in both phases randomised between participants | None given | 4 | Reported |
| P06-5-05 | S1 | Training / practice | No separate practice trials; the labeling phase served to familiarise participants with the task | Stated purpose of labeling phase | 4 | Reported |
| P06-5-06 | S1 | Feedback | No feedback on whether a task instance was answered correctly; AI accuracy not disclosed | None given | 4 | Reported |
| P06-5-07 | S1 | Rejected measure: subjective difficulty ratings | Initially planned to ask for subjective difficulty ratings after each decision; abandoned after testing | Found unreliable because ratings could drift over the experiment (footnote 1 example), and asking after each decision highly distracted from the decision task | 3 | Reported |
| P06-5-08 | S1 | Decision difficulty measure | Agreement between participants without AI: a_T is the share of participants choosing the most frequently chosen answer for instance T; linearly transformed to d_T in [0, 1] (0 easiest, 1 so hard humans can only guess randomly). Formula: "𝑑𝑇 = 1 − (𝑎𝑇 − 𝑎𝑚𝑖𝑛) / (1 − 𝑎𝑚𝑖𝑛) = 1 − (𝑎𝑇 − 0.2) / 0.8" (Equation 1), with 𝑎𝑚𝑖𝑛 = 0.2 the theoretical minimum for 𝑎𝑇 because there are five possible answers | Similar to Papenmeier et al.; high disagreement indicates more than one plausible answer, making the decision difficult | 3 | Reported |
| P06-5-09 | S1 | Scope of difficulty measure | The score reflects only the difficulty of choosing between answers, not of identifying the correct one; if one answer stood out as most obvious, the decision counted as easy even if that answer was wrong | None given | 3 | Reported |
| P06-5-10 | S1 | Labels per final difficulty score | Each final score based on answers of 128.6 ± 12.3 participants on average; in the trial phase each of the 14 instances answered by 71.4 ± 12.3 participants on average (both conditions together) | None given | 5 | Reported |
| P06-5-11 | S1 | Measure: agreement with wrong AI | Binary outcome per task instance and participant: whether the participant agreed with the wrong AI prediction | None given | 5 | Reported |
| P06-5-12 | S1 | Measure: accuracy on wrong-AI instances | Binary outcome per task instance and participant: whether the participant chose the correct profession when given a wrong AI recommendation | None given | 6 | Reported |
| P06-5-13 | S1 | Exit survey content | Optional exit survey showing the five trial-phase wrong-AI instances with participants' own answers. Asked for each: "How much did you think about the AI prediction in this case?"; if answer equalled AI: "How much did you consider to choose a different answer than the AI prediction?"; if answer differed: "How much did you consider choosing the same answer as the AI prediction?"; five-point scale (1 = not at all, 5 = very strongly) | Optional to ensure high-quality answers and keep the study short for unmotivated participants | 4 | Reported |
| P06-5-14 | S1 | Exit survey response | Answered by 91 of the 200 participants | None given | 6 | Reported |
| P06-5-15 | S1 | Self-reported covariates | Demographic survey covered gender, age, education, machine learning experience (None to Expert) and attitude toward AI (Negative to Positive) | None given | 4, 13 | Reported |
| P06-5-16 | S1 | Time filter data | Time per task instance recorded (used for the <5 s average exclusion) | None given | 5 | Inferred (exclusion based on average time per task instance implies time was recorded) |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-6-01 | S1 | Unit of analysis | Individual decision (task instance × participant), binary outcome | None given | 5, 6 | Reported |
| P06-6-02 | S1 | Agreement model | Mixed-effects logistic regression with random intercepts and slopes for participants; fixed effects decision difficulty, explanation condition, their interaction, plus gender, age, education, ML knowledge and AI attitude; 1000 observations, 200 groups (Table 5) | Random effects to account for repeated measures | 5, 14 | Reported |
| P06-6-03 | S1 | Random slope variable | Random slope is for task/decision difficulty within participants (Table 5: "Var: user_ID task_difficulty") | None given | 14 | Inferred (text says "random intercepts and slopes"; the table names the slope variable) |
| P06-6-04 | S1 | Tests | Likelihood ratio tests for main effects and interaction; results given as OR, 95% CI, χ²(1), p | None given | 5, 6 | Reported |
| P06-6-05 | S1 | Significance threshold | p < .05 unless stated otherwise (footnote 5); one effect discussed at p < 0.1 level | None given | 5, 6 | Reported |
| P06-6-06 | S1 | Accuracy model | Mixed-effects logistic regression and likelihood ratio tests akin to agreement analysis (Table 5) | None given | 6, 14 | Reported |
| P06-6-07 | S1 | Cluster follow-up models | Instances divided into easy (< 0.25), medium (0.25-0.5), hard (> 0.5); for each cluster, separate mixed-effects logistic regression with random intercepts for participants; fixed effect = form of AI support (no explanations, with explanations, no AI from labeling phase); estimated marginal means reported (Table 6: 600/1600/600 obs.) | To further investigate the interaction; clusters reduce noise of individual task instances | 5, 6, 14 | Reported |
| P06-6-08 | S1 | Linear hypothesis tests | Linear hypothesis tests of whether the increase in agreement (and reduction in accuracy) relative to no AI differed between conditions within each cluster (odds ratios, Figures 5c, 6c) | None given | 6, 7 | Reported |
| P06-6-09 | S1 | Exit survey models | Mixed-effects linear regression on five-point answers with random intercepts and slopes for participants, controlling for demographics; likelihood ratio tests for main effects and interaction (Table 7) | None given | 6, 15 | Reported |
| P06-6-10 | S1 | Treatment of Likert responses | Five-point answers analysed as continuous outcome in linear models | None given | 6 | Inferred (linear regression applied to five-point scale answers) |
| P06-6-11 | S1 | Multiple comparisons | No correction for multiple comparisons mentioned | None given | 5, 6, 7 | Inferred (no correction described anywhere) |
| P06-6-12 | S1 | Assumption checks | No assumption checks reported | None given | 5, 6, 13-15 | Inferred (none described) |
| P06-6-13 | S1 | Software/reporting | Tables created with texreg | None given | 13 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-7-01 | S1 | Difficulty effect on agreement | Significant main effect of decision difficulty on agreement with wrong AI (OR = 581.11, 95% CI [204.53, 2181.32], χ²(1) = 136.38, p < .001) | None given | 5 | Reported |
| P06-7-02 | S1 | Explanation effect on agreement | Significant main effect of explanation (OR = 2.99, 95% CI [1.3, 6.83], χ²(1) = 4.73, p = .03) | None given | 5 | Reported |
| P06-7-03 | S1 | Interaction on agreement | Significant interaction (OR = 0.11, 95% CI [0.02, 0.64], χ²(1) = 4.25, p = .039): for easy decisions agreement with wrong AI higher without explanations; agreement rose faster with difficulty with explanations, so that for the most difficult decisions agreement was higher with explanations | None given | 5 | Reported |
| P06-7-04 | S1 | Cluster estimates | Explanations led to less agreement with wrong AI for easy decisions, but more for hard decisions; both explanation conditions increased agreement compared to no AI at all difficulties; no significant differences between conditions in the increase (p = .141, .21, .585) | None given | 5, 6 | Reported |
| P06-7-05 | S1 | Accuracy | Significant main effects of difficulty (OR = 7.1 × 10⁻⁴, 95% CI [1.9 × 10⁻⁴, 1.9 × 10⁻³], χ²(1) = 151.86, p < .001) and explanation (OR = 0.36, 95% CI [0.16, 0.75], χ²(1) = 4.02, p = .045); interaction not significant (OR = 6.32, 95% CI [1.21, 33.1], χ²(1) = 2.44, p = .118); accuracy higher with explanations for easy decisions, gap disappears for most difficult ones; accuracy lower than without AI at all difficulties in both conditions, no significant difference in reductions (p = .137, .154, .714) | None given | 6, 7 | Reported |
| P06-7-06 | S1 | Overreliance even on easiest decisions | AI recommendations induced overreliance even for the easiest decisions; explanations reduced but did not prevent it | Described as a surprise to the authors | 7 | Reported |
| P06-7-07 | S1 | Null effects on self-reports | AI consideration not significantly affected by difficulty (p = .371), explanation (p = .342) or interaction (p = .119); consideration to agree (after correctly rejecting): difficulty n.s. (p = .15), explanation p = .06 (significant at p < 0.1), interaction n.s. (p = .138); consideration to disagree (after agreeing with wrong AI): no significant effects (p = .399, .52, .662) | Authors interpret effects as appearing to happen unconsciously | 6, 7 | Reported |
| P06-7-08 | S1 | Demographic covariates | None of the fixed effects for participant demographics were significant in the agreement model; in Table 7, ML knowledge intermediate/advanced (0.87*) and non-negative AI attitude (0.66**) are significant for AI consideration and male gender (0.60*) for consideration to switch to agree | None given | 5, 15 | Reported |
| P06-7-09 | S1 | Distribution of difficulty | Final difficulty scores concentrated between 0.4 and 0.5; none above about 0.66 (Figure 4) | None given | 5 | Reported |
| P06-7-10 | S1 | Possible increase for harder decisions | Trend suggests explanations might increase overreliance on decisions even harder than the most difficult ones in the experiment | Consistent with previous work on a very hard task | 8 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P06-8-01 | S1 | Single task and explanation style | Caution against overgeneralising: only a single task with a single explanation style | These factors can influence reliance behaviour, as shown by numerous studies | 8 | Reported |
| P06-8-02 | S1 | Single setup | Single specific setup: AI recommendations shown before participants made an initial decision, AI accuracy not disclosed, no immediate feedback per task instance, etc. | These factors can influence reliance behaviour | 8 | Reported |
| P06-8-03 | S1 | Definition of overreliance | Overreliance definition (accepting a wrong AI recommendation) has limitations, as argued by Fok and Weld (footnote 2) | None given beyond citation | 3 | Reported |
| P06-8-04 | S1 | Preliminary difficulty scores | Pre-study volunteers did not necessarily match study participants' demographics, so preliminary scores were only used for selection | Stated as not affecting validity because final scores were recalculated from study participants | 4 | Reported |
| P06-8-05 | S1 | Difficulty measure scope | The difficulty score captures difficulty of choosing between answers, not of identifying the correct answer | None given | 3 | Reported |
| P06-8-06 | S1 | Boundary on explanation usefulness | Explanations only seem to help for decisions people could easily make themselves; for difficult decisions users lack a reference against which to verify the AI | Consistent with Fok and Weld's theory of verifiability | 8 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P06-9-01 | Sample size justification (power analysis or other reason) | No power analysis or rationale for N = 200 | 1-8, 13 | Not reported |
| P06-9-02 | Eligibility criteria (country, language, approval rate, expertise) | Native English speakers in US/UK/Canada; at least undergraduate degree; 99% Prolific approval rate | 4 | Reported |
| P06-9-03 | Exclusion criteria and number excluded | 34 failed at least one attention check; 3 averaged < 5 s per task instance; 237 to 200 | 5 | Reported |
| P06-9-04 | Attention or manipulation checks | One attention check in each phase; no manipulation check described | 4, 5 | Reported |
| P06-9-05 | Payment and the basis of any bonus | £2.00 base; £0.01 per correct answer; average £2.21, 16.46 min, £8.06/h | 4 | Reported |
| P06-9-06 | How condition assignment was done | Two between-subject groups (97 vs. 103) but assignment method not described | 4, 5 | Not reported |
| P06-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Order of all task instances in both phases randomised; labeling phase always before trial phase; split of the 14 instances across phases randomly resampled per participant | 4 | Reported |
| P06-9-08 | How task instances were selected | Pre-study with 12 volunteers; 30 to 19 to 14 wrong-AI instances; correct-AI instances selected manually (Figure 2, Appendix A) | 3, 4, 10-12 | Reported |
| P06-9-09 | AI accuracy: what was reported, and on which data | Test set accuracy 0.89; experienced accuracy 73.7% in trial phase (excluding attention check) | 3, 4 | Reported |
| P06-9-10 | Whether participants were told the AI's accuracy | AI accuracy not disclosed | 4 | Reported |
| P06-9-11 | Training and practice trials; feedback during the task | Labeling phase (no AI) used for familiarisation; no correctness feedback | 4 | Reported |
| P06-9-12 | Unit of analysis (trial, participant) | Binary outcome per task instance and participant | 5, 6 | Reported |
| P06-9-13 | Handling of repeated measures within participants | Random intercepts and slopes for participants (intercepts only in cluster models) | 5, 6 | Reported |
| P06-9-14 | Correction for multiple comparisons | No correction mentioned | 5-7 | Not reported |
| P06-9-15 | Pre-registration | No mention of pre-registration | 1-15 | Not reported |
| P06-9-16 | Availability of data, materials or code | Task instances with wrong AI listed in Appendix A; no statement on data, code or full materials availability | 1-15 | Not reported |
| P06-9-17 | Ethics approval | Ethics Committee of the Faculty of Mathematics, Computer Science and Statistics at LMU Munich | 4, 5 | Reported |
