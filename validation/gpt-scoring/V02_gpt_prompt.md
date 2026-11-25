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
Human-AI decision-making is now common across many domains, and much research has examined what shapes people's trust in and reliance on AI systems. These factors fall into three groups: human factors (such as prior experience, cognitive biases and AI literacy), attributes of the AI system (such as its predictions and information about them), and characteristics of the decision task. Task characteristics are known to matter for reliance, yet few have been studied systematically, and it is often unclear whether the task attributes chosen in empirical studies fit the claims those studies make. This gap undermines the credibility and generalizability of findings. Because appropriate trust and reliance are central to humans and AI performing better together than either alone, we need to understand how task-related factors shape trust and reliance, treated as separate constructs.

Research questions
RQ1: How does task complexity influence user trust and reliance on an AI system?
RQ2: How does task uncertainty influence user trust and reliance on an AI system?
RQ3: How does task complexity interact with task uncertainty to shape user trust and reliance on an AI system?

Focus
- Task complexity: the characteristics of a task that add to the load of information it carries. This is an objective property of the task, distinct from task difficulty, which is an individual's perception based on their own ability and experience.
- Task uncertainty: the degree of unpredictability in the outcome of a task.
- User trust in the AI system and user reliance on it, treated as separate constructs, including whether reliance is appropriate.

Setting constraints
- An online user study on AI-assisted decision making.
- Task domain: trip planning, a real-world setting where both complexity and uncertainty are prominent and people must choose between relying on an imperfect AI system and using their own judgment.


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

## 1. Research questions and hypotheses

RQ1 to RQ3 as in the brief. Trust (attitude) and reliance (behaviour) are tested separately, and reliance is split into reliance on correct and self-reliance on incorrect advice, because a factor can move one without the other.

- H1a. High complexity increases reliance: higher switch fraction and agreement fraction. Reason: more information raises the cost of deciding alone.
- H1b. High complexity lowers relative self-reliance (RSR), that is, more following of wrong advice. Reason: checking the AI also costs more.
- H1c. High complexity has no effect on self-reported trust (equivalence test, bounds ±0.3 scale points). Reason: complexity is a property of the task, not the AI.
- H2a. High uncertainty increases agreement fraction and lowers RSR. Reason: when outcomes are hard to predict, people have a weaker reference against which to check the advice.
- H2b. High uncertainty lowers self-reported trust. Reason: people attribute outcome unpredictability partly to the advisor.
- H3. Complexity and uncertainty interact on RSR: the drop in RSR from complexity is larger under high uncertainty. Reason: both remove means to verify the AI, so costs compound.
- RQ3-open. Whether the two factors interact on trust and on relative AI reliance (RAIR) is left open, because there is no basis for a direction.

The study is pre-registered (OSF) with these hypotheses, measures, exclusions and models.

## 2. Task and materials

Task. Participants act as a travel planner. Each trial shows a client brief (priorities) and four trip packages; the participant chooses the package that best meets the brief. Four options in every cell keep chance agreement with a wrong AI at 25% everywhere.

Ground truth. Each brief is a stated weighted scoring rule (for example "Total cost matters most (weight 3), then time at destination (2), then hotel rating (1)"), shown to participants. The correct package is the one with the highest expected score, computed exactly. This gives an objective answer even when outcomes are uncertain.

Complexity (information load, objective). Low: 4 attributes per package and 2 weighted priorities in the brief. High: 10 attributes per package (for example layovers, transfer time, cancellation terms, meal plan, distance to centre) and 5 weighted priorities, of which 1 is a hard constraint (for example "must arrive before 18:00"). The number of options stays at 4.

Uncertainty (outcome unpredictability). Low: every attribute is a fixed value. High: three attributes are probabilistic and shown as such, for example "on-time probability 70% (if delayed, 4 hours lost)", "chance of rain on beach days 40%", "price may rise by up to £120 before booking (50%)"; the client's realised trip outcome is therefore unpredictable. Scored attributes have equal means across uncertainty levels.

Instance generation and selection. Scenarios are generated by script. The expected-score gap between the best and second-best package is held at 8 to 12% of the score range in every cell, so differences between cells come from complexity and uncertainty rather than closer calls. A pilot (n = 40, 10 per cell, no AI) checks unaided accuracy per scenario; scenarios solved by fewer than 30% or more than 95% of pilot participants are dropped. Target unaided accuracy is about 80% (low-low) to 50% (high-high); it differs by cell by design and is reported, not equalised, since equalising would remove the manipulation. Each cell has a pool of 30 scenarios; each participant receives 20, sampled at random.

AI. A simulated planning assistant with designed accuracy of 70% in every cell: on 14 of 20 trials it recommends the best package, on 6 it recommends the second-best package (the error is detectable by computing the score). Error positions are randomised, with none in the first three trials, so first impressions are equal. Simulation keeps accuracy and error type identical across cells.

Advice display. After the initial decision, a box reads "Planning assistant's recommendation: Package C". No confidence or explanation is shown, so only the task properties vary. The assistant is not anthropomorphised.

## 3. Conditions and design

- 2 (complexity: low, high) x 2 (uncertainty: low, high) fully between-subjects design, random assignment by the survey platform's balanced randomiser. Between-subjects because trust accumulates and would carry over between cells.
- No-AI baseline: each participant's initial decision on every trial serves as the human-alone reference; AI-alone accuracy is the fixed 70%.
- Held constant across cells: number of options, AI accuracy and error type, expected-score gap, scenario destinations (same pool of 6 destinations), interface layout, instructions apart from the attribute legend, payment scheme, no feedback during main trials, trial count.
- Covariates (measured before the task, robustness analyses only): propensity to trust automation, AI literacy, trip-planning experience (trips planned in the last 2 years).

## 4. Participants

- Recruitment: Prolific. Eligibility: age 18+, fluent English, desktop or laptop, approval rate at least 98% with at least 100 prior submissions, residence in the UK or US (prices and travel conventions in the scenarios assume these), not taken part in the pilot.
- Sample size: a priori power analysis (G*Power, ANOVA fixed effects, main effects and interactions, numerator df = 1) for the smallest effect of interest on the participant-level outcome, trust: f = 0.15, alpha = .05, power = .80, giving N = 351. Target 360 analysed (90 per cell); recruit 440 to allow for about 20% exclusions. Trial-level reliance models have more power, so trust is the limiting outcome.
- Comprehension check: three questions on the scoring rule after the instructions; participants have two attempts, and those failing both leave with a partial payment and are not counted.
- Attention checks: two embedded in scenarios (the brief says "For this check, select Package B"); failing either excludes the participant. Further exclusions: median initial-decision time under 5 seconds, or the same package letter chosen on all 20 trials. All rules are fixed in the pre-registration.
- Payment: £5.25 base for an estimated 35 minutes (£9 per hour), plus £0.05 per correct initial decision and £0.10 per correct final decision (maximum £3). Bonuses give a stake in being right; rewarding both decisions makes the initial decision a real attempt.

## 5. Procedure

1. Consent, then demographics, propensity to trust, AI literacy and trip-planning experience.
2. Condition-specific instructions: the role, the scoring rule, how to read the attributes (and, in high uncertainty, how to read probabilities, with a worked example). Participants are told: "A planning assistant will recommend a package. It is often but not always right." No accuracy figure is given.
3. Comprehension check (Section 4).
4. Two practice trials without AI, followed by feedback showing the correct package and its score, to teach the scoring rule. No AI practice.
5. 20 main trials (plus the 2 attention-check trials), order randomised. Each trial: (a) read the brief and packages, choose a package (initial decision); the submit button is enabled after 10 seconds; (b) the recommendation appears below the unchanged scenario; (c) final decision, free to keep or change. No correctness feedback.
6. After trial 10: one-item trust check ("Right now, I trust the planning assistant's recommendations", 7-point).
7. After all trials: trust questionnaire, self-assessment, manipulation checks, perceived difficulty, open questions.
8. Debriefing (simulated assistant), payment.

## 6. Measures

All reliance measures use the initial decision (I), AI recommendation (A) and final decision (F), per participant across the 20 trials.

- Agreement fraction = trials with F = A / 20.
- Switch fraction = trials where I differed from A and F = A / trials where I differed from A.
- RAIR = trials with I wrong, A correct, F correct / trials with I wrong and A correct.
- RSR = trials with I correct, A wrong, F correct / trials with I correct and A wrong.
- Over-reliance rate = trials with A wrong and F = A / trials with A wrong (6).
- Under-reliance rate = trials with A correct and F wrong / trials with A correct (14).
- Accuracy: initial (human alone) and final (team), each correct / 20; Accuracy-wid = correct final decisions among initial-disagreement trials / initial-disagreement trials.
- Complementarity: team performance is complementary if final accuracy > max(initial accuracy, 0.70).
- Trust (post-task): Trust in Automation questionnaire, trust subscale (Körber), 5-point, e.g. "I trust the system", "I can rely on the system"; mean score. Mid-point single item as above.
- Self-assessment: "Of the 20 trips, how many do you think you chose correctly in your final answers?"; signed error = estimate minus actual.
- Manipulation checks (7-point): perceived complexity, "Each trip choice involved a lot of information to keep track of"; perceived uncertainty, "It was hard to know how the trips would actually turn out". Perceived difficulty, measured separately because the brief distinguishes it from complexity: NASA-TLX mental demand and effort items, plus "How difficult did you find the decisions?".
- Time: seconds to initial and final decision per trial.
- Open questions: "How did you decide whether to follow the assistant's recommendation?" and "What made a trip choice hard or easy?"; two coders, Cohen's kappa reported.

## 7. Analysis plan

- Manipulation checks: 2x2 ANOVA on each check; the complexity factor should move perceived complexity and the uncertainty factor perceived uncertainty, each with a larger effect than the other factor.
- Unit of analysis: the individual trial for reliance and accuracy (20 per participant), modelled with mixed-effects logistic regression to handle repeated measures and few error trials per person; the participant for trust and self-assessment.
- H1a, H2a (reliance amount): logistic mixed models on agreement (all trials) and on switching (initial-disagreement trials): outcome ~ complexity x uncertainty + trial position + (1 | participant) + (1 | scenario), factors effect-coded (-0.5/0.5). Likelihood-ratio tests for each term; odds ratios with 95% CI.
- H1b, H2a (RSR), H3: same model on the RSR trials (I correct, A wrong; outcome F correct). H3 is the interaction term; if present, simple effects of complexity at each uncertainty level.
- RQ3-open: same model on RAIR trials (I wrong, A correct; outcome F correct).
- H1c, H2b, RQ3 on trust: 2x2 ANOVA on the trust score; H1c by two one-sided tests against ±0.3. Robustness: ANCOVA with propensity to trust and AI literacy.
- Trust-reliance relation (exploratory): add participant trust (centred) to the reliance models and its interaction with each factor, to show where trust and reliance diverge.
- Robustness: add each participant's initial accuracy (centred) to the reliance models, so effects are not only due to lower unaided accuracy in harder cells.
- Complementarity: per cell, one-sample tests of final accuracy against 0.70 and paired tests of final against initial accuracy.
- Thresholds and corrections: alpha = .05; Holm correction within each family (reliance-amount, appropriateness, trust); exploratory analyses are labelled and uncorrected.

## 8. Validity threats and limitations

- Complexity versus difficulty: harder cells also lower unaided accuracy, so effects on reliance may run through lower competence. Mitigated by difficulty measures, the initial-accuracy covariate and the fixed score gap; not fully removable.
- Uncertainty and ground truth: correctness is defined by expected score, not realised outcome, and no outcome is ever shown. The study tests uncertainty presented in information, not experienced through bad outcomes.
- Sequential setup: deciding first may cause anchoring on one's own answer and lower reliance compared with real use, where advice often comes first. Kept because RAIR and RSR need it.
- Simulated AI with fixed 70% accuracy and one error type (second-best package): results may differ with other accuracy levels, errors correlated with human errors, or confidence and explanations, which were deliberately left out.
- Construct operationalisation: complexity bundles more attributes and more priorities; uncertainty uses three probabilistic attributes. Other operationalisations could give different results.
- Sample and stakes: lay crowd workers planning for a fictional client with small bonuses; real travellers choosing their own trips, and professional agents, may behave differently.
- Trust dynamics are captured only coarsely (one mid-point item).
- A small trust interaction may go undetected in the between-subjects design.

---

# Design D2

# Study design: task complexity, task uncertainty, trust and reliance in AI-assisted trip planning

## 1. Research questions and hypotheses

RQ1 to RQ3 as in the brief. Trust (self-reported attitude) and reliance (behaviour) get separate hypotheses, because they need not move together. Reliance is studied as amount (agreement, switching) and as appropriateness, because more reliance is neither good nor bad in itself.

Confirmatory hypotheses (directional ones from a cost-benefit view: more information load or less predictability raises the cost of judging alone, so people lean on the AI more):

- H1 (RQ1, amount): Agreement with the AI is higher in high- than in low-complexity trials.
- H2 (RQ1, appropriateness): Relative self-reliance (RSR) is lower in high complexity, i.e. people more often give up a correct initial answer for a wrong recommendation.
- H3 (RQ2, amount): Agreement is higher in high- than in low-uncertainty trials.
- H4 (RQ2, trust): Self-reported trust is lower in high-uncertainty blocks, even though reliance rises (H3). This tests the trust-reliance dissociation directly.
- H5 (RQ3): Complexity and uncertainty interact on agreement: the complexity effect is larger under high uncertainty.

Non-directional (two-sided) questions: effects of both factors and their interaction on relative AI reliance (RAIR); effect of complexity on trust; interaction on RSR and trust. Prior arguments point both ways for these, so no direction is claimed. All hypotheses, models and exclusion rules are pre-registered on OSF before data collection.

## 2. Task and materials

Task. Participants act as a travel planner. Each trial describes a traveller who must reach a destination for an appointment, and four candidate itineraries (A to D). The participant picks the best itinerary under one rule stated in the instructions: "Choose the itinerary with the lowest expected total cost. Total cost = all fares and fees + £0.20 per minute of travel + £200 if the traveller misses the appointment." This gives one objectively correct answer while keeping a realistic price-time-risk trade-off. Four options are used in every trial so that chance agreement with a wrong AI is 25%, not 50%.

Complexity (information load, objective). Low: each itinerary is a single leg described by 3 cues (total fare, departure time, arrival time). High: each itinerary has 2 to 3 legs described by 8 cues (fare per leg, baggage fee, local transfer cost, departure and arrival per leg, connection buffer).

Uncertainty (unpredictability of outcome). The same cue slots are filled either with fixed values or with probabilistic ones, so uncertainty does not add cues. Low: "Schedule: fixed, on time", "Price: fixed". High: on-time probabilities (e.g. "On-time record: 72%; if late, misses the 14:00 meeting"), price ranges with stated probabilities, or weather-dependent ferry legs ("30% chance of cancellation"). The correct answer is the option with the lowest expected cost, computed by the generator.

Instance generation and selection. A script generates itineraries per cell. To keep ambiguity equal across cells, only instances where the expected-cost gap between the best and second-best option is £15 to £30 are kept. A pilot (N = 40, unaided) labels candidate instances; 12 instances per cell are chosen so that unaided accuracy lies between 45% and 85% (no trivially easy or impossible items). Complexity is not matched on unaided accuracy, because the study is about how an objective task property acts, including through perceived difficulty, which is measured separately.

AI. A simulated "AI trip planner" with fixed correctness: per cell, 8 of 12 recommendations correct (66.7%) and 4 wrong, identical across cells and participants. A simulated AI is chosen so that AI accuracy and error type do not vary with the task factors; otherwise any effect could reflect AI performance rather than the task. Wrong recommendations are always the second-best option (a plausible, checkable error), at random positions within the block. Pilot target: unaided human accuracy near the AI's (60 to 75%), so neither partner dominates.

Advice display. The recommendation is shown as "AI suggestion: Itinerary C" plus a one-line rationale naming two cues (e.g. "Cheapest option with a safe connection"), the same template in all cells. No confidence score is shown, because AI confidence would itself signal uncertainty and confound the uncertainty manipulation. Participants are told the AI "is often right but makes mistakes"; no accuracy figure is given and there is no feedback in the main trials, so trust is shaped by the task, not by outcome feedback.

## 3. Conditions and design

2 (complexity: low, high) x 2 (uncertainty: low, high), fully within-subjects, blocked by cell (12 trials per block, 48 trials). Within-subjects is chosen because each person serves as their own control for AI attitude and travel experience, giving more power. Blocking is needed to collect trust once per cell. Block order follows a balanced 4 x 4 Latin square (orders ABDC, BCAD, CDBA, DACB), assigned by the survey platform's randomiser in equal numbers; trial order within each block is random. Held constant across cells: number of options, decision rule, best-to-second-best gap, AI accuracy and error type, advice template, instructions and pay. The baseline for appropriateness is each participant's own initial (unaided) decision on the same trial.

## 4. Participants

Recruitment: Prolific, adults in the UK and US, fluent English, approval rate of at least 95%, desktop only; a lay population suits an everyday task.

Sample size: an a priori calculation for a within-subject contrast (f = 0.15, correlation among repeated measures 0.5, alpha = .0125 to allow for multiple testing, power = 0.90) gives about 110 participants. Because the key appropriateness outcomes use only a subset of trials (AI-wrong trials with a correct initial answer), and a first-block-only robustness check is planned, the target is 160 analysable participants; a simulation-based power check (simr) on pilot data confirms or raises this before launch. Recruit 200 to allow for about 20% exclusions.

Exclusions (pre-registered): failing 2 or more of the 4 embedded attention checks; median initial-decision time under 5 seconds; choosing the same letter on 90% or more of trials; failing the instruction quiz twice (screened out before the main task, paid for time spent). Attention check example: "To show you are reading, choose Itinerary B on this trip regardless of cost."

Payment: £7.50 base for an estimated 45 minutes (£10/hour), plus £0.03 per correct initial and £0.05 per correct final decision (maximum £3.84). Paying for both steps keeps effort in the initial decision and gives reliance real stakes.

## 5. Procedure

1. Consent and Prolific ID.
2. Pre-questionnaire: age, gender, education, trip-planning frequency (past 12 months), a short validated AI-literacy scale, propensity to trust automation (3 items, 5-point).
3. Instructions with the cost rule and a worked example; 3-item comprehension quiz (two attempts).
4. Practice: 2 unaided trials (one low, one high complexity) with feedback showing the correct option and its expected cost; then 4 AI-assisted trials, one per cell, one with a wrong AI suggestion, with feedback. Practice is not analysed.
5. Four main blocks in Latin-square order. Each trial: (a) itinerary screen, choose initial option (submit enabled after 5 s), rate confidence; (b) AI suggestion and rationale appear, initial choice stays visible; (c) final choice. No feedback. One attention check per block.
6. After each block: trust scale, manipulation checks, perceived difficulty, mental demand.
7. Exit: estimate of AI accuracy ("Out of the last 48 trips, how many do you think the AI got right?"), open question "How did you decide when to follow the AI's suggestion?", debrief explaining the simulated AI.

## 6. Measures

Per trial (collected at steps a to c): initial choice, final choice, AI correctness, confidence in initial choice ("How confident are you that this is the best itinerary?", 1 to 7), time on each step.

Reliance (per participant and cell, and per trial):
- Agreement = final decisions equal to AI suggestion / all decisions.
- Switch = trials switched to the AI / trials with initial disagreement.
- RAIR = (initial wrong, AI right, final right) / (initial wrong, AI right).
- RSR = (initial right, AI wrong, final right) / (initial right, AI wrong).
- Over-reliance = final equals AI's wrong answer / AI-wrong trials; under-reliance = final wrong / AI-right trials.

Trust (after each block, 7-point Likert, averaged): "I think I can trust the AI." "The AI can be trusted to provide reliable support." "I trust the AI to keep my best interests in mind." "In my opinion, the AI is trustworthy." Cronbach's alpha reported per block.

Performance: initial accuracy, final accuracy, AI accuracy (fixed); complementarity per cell if final accuracy > max(initial accuracy, 0.667).

Manipulation checks and difficulty (after each block, 1 to 7): perceived complexity ("The trips in this block contained a lot of information to keep track of."); perceived uncertainty ("In this block it was hard to predict how the trips would actually turn out."); perceived difficulty ("I found these decisions difficult."); NASA-TLX mental demand. Perceived difficulty is kept separate to show that the objective complexity manipulation and subjective difficulty are distinct.

Covariates: AI literacy, propensity to trust, trip-planning frequency, block position.

## 7. Analysis plan

Unit of analysis: the trial for behavioural outcomes, analysed with generalised linear mixed models, because per-participant RAIR and RSR per cell rest on very few trials (about 2 to 3 AI-wrong trials with a correct initial answer). Factors effect-coded (-0.5, +0.5).

- H1, H3, H5: logistic GLMM, agreement ~ complexity x uncertainty + block position + (1 + complexity x uncertainty | participant) + (1 | instance). H5 is the interaction term. If the maximal model fails to converge, random slopes are removed in a pre-registered order (interaction slope first).
- H2 and RSR questions: same model on trials with initial correct and AI wrong; outcome = final correct.
- RAIR questions: same model on trials with initial wrong and AI right; outcome = final correct.
- Switch: same model on initial-disagreement trials.
- H4 and trust questions: linear mixed model, trust ~ complexity x uncertainty + block position + (1 | participant).
- Manipulation checks: linear mixed models with the same fixed effects; the manipulation succeeds if each factor moves its own check (p < .05) with a larger standardised effect than the other factor does.

Thresholds: alpha = .05 two-sided (one-sided for directional H1 to H5 as pre-registered), Holm correction across the 12 confirmatory tests (4 outcomes: agreement, RSR, RAIR, trust; x 3 effects). Report odds ratios or unstandardised coefficients with 95% CIs and estimated marginal means per cell. For "no effect" readings (e.g. complexity on trust), an equivalence test (TOST, bounds +/- 0.3 scale points) is used rather than reading a non-significant p as absence.

Robustness and exploratory: participant-level RAIR and RSR with an aligned rank transform ANOVA; first-block-only analysis for carry-over; covariate models; block-level trust-reliance correlations; complementarity contrasts per cell; open answers coded by two coders (Cohen's kappa).

## 8. Validity threats and limitations

- Construct overlap: probabilistic cues require expected-value reasoning, so high uncertainty may also raise effective load. Mitigated by matched cue counts and checked by the manipulation checks and decision times; any cross-effect is reported.
- Fixed AI accuracy across cells is unrealistic (real planners err more under uncertainty) but needed to isolate task effects; results show task effects at constant AI performance only.
- Sequential decisions: deciding first may anchor people on their own answer and reduce over-reliance relative to real use, where advice often comes first. Effects are about relative differences between cells under the same procedure.
- Carry-over: trust formed in earlier blocks may persist; addressed by the Latin square, block position in models and the first-block analysis.
- Ambiguity was held in a band; very ambiguous or very easy decisions are not covered.
- Lay crowd participants, low stakes, stylised itineraries and an explicit cost rule differ from real planning, where goals are personal and outcomes are experienced. Generalisation to experts, to other domains or to AI that shows confidence is not claimed.
- The simulated AI's single error type (second-best option) may not generalise to other errors.
- A 4-item trust scale captures attitude, not the full construct.

---

# Design D3

## 1. Research questions and hypotheses

RQ1–RQ3 as in the brief. Trust (attitude) and reliance (behaviour) are measured separately, and reliance is split into overall reliance and appropriate reliance. The brief asks for them to be treated as separate constructs, and they can move in different directions.

- H1 (complexity): High task complexity increases reliance on the AI (higher agreement and switch fraction). With more information to process, people are more likely to hand the decision to the AI.
- H2 (complexity, appropriateness): High complexity lowers appropriate reliance (lower relative self-reliance, RSR). People who are overloaded are less able to spot when the AI is wrong.
- H3 (uncertainty): High task uncertainty lowers subjective trust in the AI. When the AI's outputs come with visible unpredictability, the system looks less dependable.
- H4 (uncertainty, reliance): High uncertainty lowers reliance (agreement and switch fraction). People put more weight on their own judgment when outcomes cannot be predicted.
- H5 (interaction): Complexity and uncertainty interact. The increase in reliance under high complexity is smaller when uncertainty is high. Two opposing pressures, offloading and scepticism, are expected to partly cancel out.

The effect of each factor on trust (for complexity) and on appropriate reliance (for uncertainty) is tested two-sided as an exploratory question. There is no strong prior about the direction.

## 2. Task and materials

**Task.** Participants act as a travel planner. Each trial shows a traveller profile (budget, dates, priorities) and a set of candidate trip plans. Each plan has a transport mode, accommodation, total cost, travel time and activity match. The participant picks the plan that best satisfies the traveller. Trip planning is the domain set by the brief, and it lets complexity and uncertainty be varied independently while the decision format stays the same.

**Complexity manipulation (objective information load).**
- Low: 3 plans × 3 attributes, 2 traveller constraints (e.g., "budget ≤ €800; arrive before 18:00").
- High: 6 plans × 6 attributes, 5 traveller constraints that include one weighted trade-off (e.g., "comfort matters twice as much as travel time").

This follows the definition of complexity as the number of information cues and the relations between them, so it is a property of the task and not of the person.

**Uncertainty manipulation (unpredictability of outcome).**
- Low: All attribute values are fixed and certain (e.g., "Train: 4h 10m, €120").
- High: Two attributes per plan are probabilistic (e.g., "Flight: 2h; 30% chance of a delay of more than 2h"; "Hotel price €90–€150 depending on availability"). The interface states that the actual outcome cannot be known in advance.

This changes how predictable the outcome is while keeping the amount of information comparable within each complexity level. For an equal information load, the probabilistic attributes replace fixed ones and are not added on top.

**Ground truth.** Each plan is scored with a published multi-attribute utility function. Utility is 0 if any hard constraint is violated; otherwise it is the weighted sum of the normalised attributes. Under high uncertainty, expected utility is used. The correct answer is the plan with the highest (expected) utility. Using one formula makes correctness unambiguous in every condition. Realised outcomes are not used, because that would make accuracy depend on chance.

**Instance selection.** A Python generator creates 200 instances per condition cell. A pilot (n = 20 per cell, no AI) then measures unaided accuracy, and 12 instances per cell are selected so that:
(a) the best plan beats the second-best by at least 5% utility, which keeps answers defensible;
(b) unaided accuracy in the pilot is between 40% and 80%, which leaves room for both under- and over-reliance;
(c) the correct option position is balanced across slots.
Two additional fixed instances are used for training.

**AI model and accuracy.** A rule-based "AI travel assistant" recommends one plan. Its accuracy is fixed by design at 75% (9 of 12 trials correct) in every cell. On the 3 error trials it recommends the second-best plan. The error trials sit in the same positions (trials 3, 7 and 10) for every participant. Controlled accuracy keeps AI performance from being confounded with task characteristics. Placing errors on the second-best plan makes them plausible rather than absurd. 75% is above typical unaided accuracy, so relying on the AI is sensible on average but not always.

**Advice display.** After the participant's initial choice, a panel reads: "AI travel assistant recommends: Plan C." No confidence or explanation is shown. AI information is a separate group of factors that is held out here so that task effects are isolated.

## 3. Conditions and design

The design is 2 (complexity: low, high) × 2 (uncertainty: low, high) **between-subjects**. Between-subjects avoids carry-over: once participants have seen a high-uncertainty task, they would read later tasks differently, and trust built in one condition would leak into the next.

- **Baseline:** The low-complexity / low-uncertainty cell is the reference. In addition, the initial (pre-advice) decision on each trial serves as a within-person no-AI baseline.
- **Held constant:** AI accuracy and the positions of the errors, advice wording, number of trials (12), interface layout, time limit (none), incentive scheme and questionnaire items.
- **Assignment:** Participants are randomised by Prolific/Qualtrics block randomiser with even presentation (quota of 55 per cell). Trial order within a cell is fixed, so the error positions are identical for everyone.

## 4. Participants

- **Recruitment:** Prolific. Its pool is large and fast, and data quality on it is reasonable for online decision tasks.
- **Eligibility:** Age 18 or older; fluent in English; approval rate of at least 98% and at least 100 prior submissions; desktop/laptop only. The task needs reading in English and a reliable participant pool, and the tables need a large screen.
- **Sample size:** An a-priori G*Power analysis for a fixed-effects ANOVA (main effects and interaction, numerator df = 1, 4 groups, f = 0.20, α = .05, power = .80) gives N = 199. The target is **200 valid participants (50 per cell)**, with **240 recruited** to allow about 15% exclusions. f = 0.20 is a conservative small-to-medium effect, in line with reliance effects reported in comparable AI-assisted decision studies, and the interaction is the test that limits power.
- **Attention checks and exclusions:**
  - Two embedded checks. One is a trial row reading "Please select Plan B for this question". The other is a questionnaire item ("Select 'strongly disagree' for this item").
  - Exclusion criteria: failing either check; a completion time below one-third of the pilot median; failing the comprehension quiz twice; identical answers on all questionnaire items.
  - Exclusions are applied before any outcome analysis. They remove inattentive responses without looking at the hypotheses.
- **Payment:** £2.25 base pay for an estimated 15 minutes (£9/h, at or above the Prolific minimum), plus a bonus of £0.05 per correct final decision (up to £0.60). The bonus gives people a reason to try to be accurate rather than agreeing with the AI by default.

## 5. Procedure

1. **Consent and demographics:** age, gender, education, travel-planning frequency (5-point scale) and a 6-item AI-literacy short form. These are human-factor covariates named in the brief.
2. **Propensity to trust** (Jian/Körber propensity subscale, 3 items).
3. **Tutorial:** The tutorial explains the attributes for the participant's own condition, the constraints and how plans are judged (the utility rule, in plain language: "a plan that breaks any hard requirement is unacceptable; otherwise weigh the traveller's priorities"). High-uncertainty conditions also explain the probabilistic attributes.
4. **Comprehension quiz** (3 items; two attempts allowed).
5. **Two training trials without AI, with correct-answer feedback.** These calibrate participants to the task without exposing them to AI behaviour.
6. **Introduction of the AI:** "An AI travel assistant will suggest a plan. It is not always correct." The AI's accuracy is not disclosed, so that trust develops from experience.
7. **12 main trials, two-stage:**
   (a) Participant selects an initial plan.
   (b) The AI recommendation is shown.
   (c) Participant gives the final plan and a confidence rating (1–7).
   There is **no correctness feedback** during the main trials. Feedback would let participants learn the AI's accuracy directly and confound the task effects.
8. **Post-task questionnaire:** trust scale, manipulation checks, NASA-TLX.
9. **Debrief.** Participants learn their score and that the AI's errors were scripted, then the bonus is paid.

## 6. Measures

The trial-level indices below use these definitions:
- *I* = initial choice
- *F* = final choice
- *A* = AI advice
- *C* = correct plan

**Reliance (behavioural, collected per trial):**
- **Agreement fraction** = (number of trials with *F = A*) / 12.
- **Switch fraction** = number of trials where *I ≠ A* and *F = A*, divided by the number of trials where *I ≠ A*.

**Appropriate reliance (per trial, aggregated per participant):**
- **RAIR (relative AI reliance)** = number of trials where *I ≠ C*, *A = C* and *F = A*, divided by the number of trials where *I ≠ C* and *A = C*. This is the share of chances to benefit from the AI that the participant took.
- **RSR (relative self-reliance)** = number of trials where *I = C*, *A ≠ C* and *F = I*, divided by the number of trials where *I = C* and *A ≠ C*. This is the share of chances to resist a wrong AI that the participant took.
- **Over-reliance** = agreement on the 3 AI-error trials / 3.
- **Under-reliance** = disagreement on the 9 AI-correct trials / 9.

**Performance:** final accuracy = (number of trials with *F = C*) / 12. Initial accuracy is computed the same way from *I*.

**Trust (attitude, post-task):** the Körber (2019) Trust in Automation "Trust" subscale, 2 items, plus the "Reliability/Competence" subscale, 6 items, on a 5-point Likert scale. A key item is "I trust the AI travel assistant." The second subscale gives a fuller picture of trust.

**Trust trajectory:** single item after trials 4, 8 and 12: "How much do you trust the AI assistant right now?" (1–7).

**Manipulation checks (post-task, 7-point scale):**
- Perceived complexity: "The trip-planning tasks contained a lot of information to consider."
- Perceived uncertainty: "The outcomes of the trip plans were hard to predict."

**Perceived difficulty and workload:** NASA-TLX raw (6 subscales, 0–100). This captures perceived difficulty separately from objective complexity, as the brief requires.

**Covariates:** propensity to trust, AI literacy, travel-planning frequency, initial accuracy.

## 7. Analysis plan

**Unit of analysis.** The participant is the unit for the aggregated indices. Trial-level models are used as robustness checks.

**Manipulation checks.** Two-way ANOVAs on perceived complexity and perceived uncertainty. Each check should show a main effect of its own factor only.

**Main tests.** For each dependent variable (agreement fraction, switch fraction, RAIR, RSR, trust):
- A 2 × 2 between-subjects ANCOVA with propensity to trust and AI literacy as covariates.
- Each hypothesis is tested by the matching main effect or interaction:
  - H1: complexity on agreement and switch fraction.
  - H2: complexity on RSR.
  - H3: uncertainty on trust.
  - H4: uncertainty on agreement and switch fraction.
  - H5: complexity × uncertainty on agreement and switch fraction, followed by simple-effects tests of complexity within each uncertainty level.
- Directional hypotheses are tested one-sided only if the effect is in the predicted direction. Otherwise the result is reported as not supported.

**Non-normal data.** The ratio measures are bounded and often skewed. If Shapiro–Wilk p < .05 and residuals are visibly non-normal, an Aligned Rank Transform ANOVA is used instead.

**Repeated measures.**
- Mixed-effects logistic regression on trial-level agreement (*F = A*): complexity × uncertainty × AI-correct as fixed effects, with random intercepts for participant and instance. This respects the nesting of trials within people and instances.
- The trust trajectory is modelled with a linear mixed model: condition × measurement point, random intercept per participant.

**Thresholds and corrections.** α = .05. Holm–Bonferroni correction within each hypothesis family (the reliance measures within H1, H4 and H5). Effect sizes reported as partial η² and odds ratios with 95% CIs.

**Trust and reliance compared.** Spearman correlation between trust and agreement fraction, within each cell. This shows whether trust and reliance separate as constructs.

**Exploratory analyses (labelled as such).** Accuracy across conditions, and moderation by AI literacy.

**Pre-registration.** On OSF before data collection.

## 8. Validity threats and limitations

- **Construct validity of complexity.** Adding plans and attributes may also raise perceived difficulty and time pressure. The NASA-TLX and the perceived-complexity check let the analysis separate objective load from perceived difficulty, but they cannot remove the overlap.
- **Uncertainty operationalisation.** Expected-utility ground truth turns real-world uncertainty into risk with known probabilities. Ambiguity, meaning unknown probabilities, is not tested.
- **Confounding of the two factors.** Probabilistic attributes may add some reading load. Attribute counts are matched within each complexity level and the manipulation checks are inspected, but residual confounding is possible.
- **Fixed AI accuracy and error positions.** These improve internal validity at the cost of realism. The results apply to a 75%-accurate advisor without explanations.
- **No feedback.** Trust is formed without outcome information. Settings with feedback may behave differently.
- **Generalisability.** A stylised table-based trip task and a Prolific sample limit generalisation to real trip planning and to expert users. Stakes are low (small bonus).
- **Two-stage paradigm.** Asking for an initial decision first can anchor participants and reduce reliance compared with seeing the advice right away.
- **Single trust instrument and self-report.** These are subject to demand effects. Using behavioural reliance measures alongside them partly offsets this.

---

# Design D4

# Study design: Task complexity, task uncertainty, and trust and reliance in AI-assisted trip planning

## 1. Research questions and hypotheses

RQ1: How does task complexity influence user trust and reliance on an AI system?
RQ2: How does task uncertainty influence user trust and reliance on an AI system?
RQ3: How do complexity and uncertainty interact to shape trust and reliance?

Trust (attitude) and reliance (behaviour, overall and appropriate) are measured separately so that dissociations can be detected.

- H1a: High complexity increases reliance (agreement fraction, switch fraction). More information to process makes deferring to the AI more attractive.
- H1b: High complexity lowers appropriate reliance, especially self-reliance when the AI is wrong (RSR). Higher information load makes AI errors harder to spot.
- H1c: High complexity does not change subjective trust (two-sided test). This tests the expected split between trust and reliance.
- H2a: High uncertainty lowers subjective trust. Advice whose outcome cannot be predicted looks less dependable.
- H2b: High uncertainty lowers appropriate reliance (RAIR and RSR). When outcomes are noisy, feedback is a weaker signal of whether the AI is good.
- H3: Complexity and uncertainty interact on reliance: the increase in agreement from high complexity is larger under high uncertainty (two-sided interaction test). Both raise the cost of relying on one's own judgement.

## 2. Task and materials

Task. Each trial shows a fictional traveller's profile (goal, budget, deadline, preferences) and several travel-plus-accommodation plans; participants pick the plan that best meets all requirements. Scenarios use real European rail timetables, historical punctuality statistics and public price ranges, which keeps the setting realistic and ground truth defensible.

Complexity manipulation (an objective property: the number of information cues and the constraints to integrate):
- Low: 2 plans × 3 attributes (total cost, arrival time, number of transfers), with 2 requirements to check.
- High: 4 plans × 7 attributes (adding connection buffer, accessibility, check-in time and cancellation policy), with 5 requirements to check.

Uncertainty manipulation (how unpredictable the outcome is):
- Low: Every attribute is fixed and guaranteed, e.g. "Departs 09:10, arrives 11:45; fixed fare €42". The correct plan follows logically from the information shown.
- High: Two or three attributes are shown as distributions drawn from historical records, e.g. "On time on 68% of days; delays of up to 40 min", "Fare varies €35–€60 depending on demand", "40% chance the last bus is cancelled". The correct answer is the plan that actually met the requirements on a real past date sampled from those records. Uncertainty therefore sits in the outcome, not in how much information is shown.

Selecting task instances. We build 40 instances per cell and pilot each without AI on Prolific (n = 15 per instance, separate sample). Per cell we keep 16 instances with unassisted accuracy between 50% and 85%, removing trivial and impossible items. In high-uncertainty cells, the selected set is chosen so the realised outcome matches the highest-probability option in 75% of instances, so ground truth does not look arbitrary. Instance order is fixed so AI error positions are identical across conditions.

AI model and accuracy. A simulated "trip-planning assistant" gives scripted advice with exactly 75% accuracy (12 of 16 correct) in every cell, errors on trials 4, 7, 11 and 14 so initial trust can form first. Scripting holds accuracy constant, which a real model could not guarantee. Wrong advice is always plausible: a plan violating exactly one requirement, or with a lower stated success probability.

Presentation of advice. After the initial choice, a box reads: "AI assistant recommendation: Plan C." No confidence or explanation is shown in any condition, because confidence would naturally vary with uncertainty and confound it.

## 3. Conditions and design

The design is a 2 (complexity: low/high) × 2 (uncertainty: low/high) between-subjects factorial. A between-subjects design avoids carry-over: trust built in one condition would bleed into the next, and within-subjects exposure would reveal the manipulations.

Held constant across conditions: domain and visual layout, 16 trials plus 2 attention-check trials, AI accuracy (75%) and error positions, advice wording, the two-stage decision protocol, outcome feedback, the per-trial time limit (120 s low complexity, 180 s high complexity, both set at the pilot 95th percentile so that time pressure is equal in relative terms), pay and bonus.

Baselines. Initial decisions (and the pilot) give unassisted accuracy per cell, so initial-versus-final comparisons isolate the AI's effect; low/low is the reference cell.

Assignment. The survey platform's least-filled randomiser assigns participants, giving balanced cells (target 59 each).

## 4. Participants

Recruitment and eligibility. Participants are recruited on Prolific and must meet all of the following:
- aged 18 or over
- fluent in English
- resident in the UK, US, Canada, Ireland, Australia or New Zealand
- approval rate of 95% or higher, with at least 100 prior submissions
- using a desktop device
- has not taken part in the pilot

Desktop is required because the high-complexity tables need screen width.

Sample size. An a priori power analysis for a fixed-effects ANOVA (1 numerator df, 4 groups, f = 0.20, α = .05, power = .80) gives N = 199, rounded to 200 (50 per cell). Prior task-characteristic studies report effects of roughly this size, and it also covers the interaction. Allowing ~15% exclusions, we recruit 236 (59 per cell).

Exclusions and attention checks.
- Two attention trials are embedded at trials 6 and 13. Their wording reads: "To show you are reading carefully, select Plan A regardless of the information below." Failing either one leads to exclusion.
- One questionnaire item reads: "Please select 'Strongly disagree' for this item."
- Participants whose total completion time is under one third of the median are excluded.
- Participants who give the same initial answer position on every trial are excluded.

Payment. The study takes about 22 minutes. The base payment is £3.30 (£9/hour). On top of that, a bonus of £0.05 is paid per correct final decision (maximum £0.80), so participants have a reason to aim for accuracy rather than simply follow the AI.

## 5. Procedure

1. Consent and Prolific ID.
2. Pre-questionnaire: age, gender, travel-planning frequency, AI literacy, numeracy (3 items), and propensity to trust (3 items, 5-point).
3. Instructions and training. A tutorial explains the attributes and requirements. In high-uncertainty conditions it also explains that "some information is based on past records and the actual outcome may differ". Participants then complete 2 practice trials without AI and receive feedback. A comprehension quiz of 3 items follows, with up to two retries allowed. Participants are told: "An AI assistant will recommend a plan. It is not always correct." No accuracy figure is given.
4. Main task: 18 trials (16 experimental and 2 attention checks). Each trial runs as follows:
   a. The participant studies the scenario and makes an initial choice.
   b. The AI recommendation appears. The scenario stays visible.
   c. The participant makes a final choice, which may change.
   d. Feedback: "The correct plan was Plan B. Your final choice was correct/incorrect. The AI was correct/incorrect." High-uncertainty conditions add the realised outcome, e.g. "On the sampled day, the 09:10 train was 25 minutes late." Feedback is given in all conditions because real planners learn outcomes and trust cannot calibrate without it.
5. After trials 8 and 16, participants rate a single trust item.
6. Post-questionnaire: trust scale, perceived complexity, perceived difficulty, perceived uncertainty, NASA-TLX, and an open question: "How did you decide whether to follow the AI?"
7. Debriefing explains that the AI's advice was scripted, and the bonus is paid.

## 6. Measures

Unless noted, the measures below are computed from the 16 experimental trials.

- Accuracy (initial and final): proportion of correct choices. Collected per trial.
- Agreement fraction: (number of trials where final = AI advice) / 16.
- Switch fraction: (number of trials where initial ≠ AI and final = AI) / (number of trials where initial ≠ AI).
- Relative AI reliance (RAIR): (trials where the initial choice is wrong, the AI is right and the participant switches to the AI) / (trials where the initial choice is wrong and the AI is right).
- Relative self-reliance (RSR): (trials where the initial choice is right, the AI is wrong and the participant keeps the initial choice) / (trials where the initial choice is right and the AI is wrong).
- Over-reliance: agreement rate on the 4 trials where the AI is wrong. Under-reliance: disagreement rate on the 12 trials where the AI is right.
- Decision time: time to the initial choice and time to the final choice. Collected per trial.
- Subjective trust (post-task): Trust in Automation questionnaire, using the Reliability/Competence subscale (6 items) and the Trust in Automation subscale (2 items, e.g. "I trust the system"), on a 5-point Likert scale. The subscale mean is the primary trust measure.
- Single-item trust, after trials 8 and 16: "Right now, I trust the AI assistant's recommendations" (1–7).
- Propensity to trust (pre-task): 3 items, e.g. "I usually trust a technology until there is a reason not to."
- Manipulation checks (post-task, 1–7):
  - Perceived complexity: "Each trip-planning task contained a lot of information I had to combine."
  - Perceived uncertainty: "Even with all the information, it was hard to predict how a trip would turn out."
  - Perceived difficulty: "The tasks were difficult for me." This is measured separately because difficulty is a subjective judgement, distinct from objective complexity.
- Workload: NASA-TLX (6 subscales, unweighted mean).

## 7. Analysis plan

The analysis plan is preregistered on OSF before data collection.

Unit of analysis. Participant-level scores (aggregated over 16 trials), since conditions vary between participants.

Main tests. For each dependent variable we run a 2 × 2 between-subjects ANOVA (complexity, uncertainty, interaction):
- H1a: agreement and switch fractions
- H1b: RSR and RAIR
- H1c and H2a: trust subscale mean
- H2b: RAIR and RSR
- H3: interaction term on agreement fraction

If residuals are clearly non-normal (Shapiro–Wilk p < .01) or variances are unequal (Levene p < .05), we use the aligned rank transform ANOVA instead. Effect sizes are reported as partial η² with 95% CIs.

Repeated measures. As a robustness check, a trial-level mixed-effects logistic regression handles repeated trials and instance variation:

agree ~ complexity × uncertainty × AI_correct + trial_index + (1 | participant) + (1 | instance)

The two single-item trust ratings are analysed with a linear mixed model (time × complexity × uncertainty, random participant intercept) to see how trust develops.

H1c equivalence: TOST with ±0.3 scale-point bounds supports a null claim.

Thresholds and corrections. α = .05. A Holm–Bonferroni correction is applied within each RQ family (RQ1: agreement, switch, RAIR, RSR, trust = 5 tests; RQ2: same; RQ3: interaction terms on the same 5).

Manipulation checks. t-tests on perceived complexity and perceived uncertainty by their factor; a failed check weakens conclusions about that factor.

Exploratory (non-confirmatory): ANCOVA with propensity, AI literacy and numeracy; workload mediation; thematic coding of open responses.

## 8. Validity threats and limitations

- Complexity versus difficulty. High complexity will also feel harder; the separate difficulty check and pilot accuracy window reduce, but do not remove, this confound.
- Ground truth under uncertainty. A sensible choice can be "wrong" through bad luck, so AI errors may look reasonable. We keep realised outcomes consistent with the most probable option in 75% of instances and report RAIR and RSR against both realised and normative answers.
- Fixed 75% AI accuracy. In low-uncertainty cells careful participants can reach 100%, making the AI comparatively weaker there; reliance must be read alongside unassisted accuracy.
- Uncertainty is shown as percentages and ranges, so numeracy may moderate effects (collected with a 3-item numeracy measure as an exploratory covariate).
- Scripted AI without explanation or confidence limits generalisation to systems that display uncertainty.
- Short exposure (16 trials), small hypothetical stakes, and per-trial feedback that speeds calibration compared with real use.
- Prolific workers are more AI-literate and attentive than the general public; European travel data may not suit other populations.
- A single domain; operationalisations may not transfer to medical or financial decisions.

---

# Design D5

## 1. Research questions and hypotheses

Trust (an attitude, self-reported) and reliance (behaviour, logged per trial) are measured and tested separately, and reliance is also scored for appropriateness. Reason: the brief treats them as separate constructs, and they can diverge.

- **H1a (RQ1):** Higher complexity increases reliance (switch fraction, agreement with wrong advice). Reason: more cues raise the cost of checking the AI, so following it becomes cheaper.
- **H1b (RQ1):** Complexity changes trust (two-sided). Reason: a greater need for help and a lower ability to verify the AI point in opposite directions.
- **H2a (RQ2):** Higher uncertainty lowers trust. Reason: advice about unpredictable outcomes looks less dependable.
- **H2b (RQ2):** Uncertainty changes reliance (two-sided). Reason: people may defer when unsure or discount advice they cannot verify.
- **H3 (RQ3):** The increase in reliance (especially overreliance) caused by complexity is larger under high uncertainty. Reason: both raise the cost of independent judgement.
- **Exploratory:** (a) whether within-person trust predicts reliance and whether task effects remain after controlling for it; (b) appropriate reliance by cell.

Hypotheses, models and exclusions are pre-registered on OSF to separate confirmatory from exploratory tests.

## 2. Task and materials

**Task.** Each trial shows a traveller's brief (e.g., "Maya must reach a conference in Lyon by 09:00 Tuesday, budget €150") and four itineraries (A–D). The participant picks the one most likely to meet all hard constraints. Reason: with four options chance is 25%, so agreement with wrong advice is less inflated by guessing.

**Ground truth.** Scenarios have no preference trade-offs. In low-uncertainty scenarios exactly one option satisfies all constraints. In high-uncertainty scenarios the correct option has the highest analytic success probability, at least 15 points above the next best. Reason: correctness must be objective for reliance to be scored as appropriate.

**Complexity (information load).** Low: 3 attributes per option (departure, arrival, price) and 2 constraints. High: 8 attributes (legs, transfer times, price, baggage fee, station-to-venue distance, luggage limit, cancellation terms, seat reservation) and 5 constraints. There are four options at both levels. Reason: this fixes complexity objectively as cue and constraint count. Perceived difficulty is measured separately.

**Uncertainty (outcome predictability).** The attribute count is the same at both levels. At high uncertainty, three values are probabilistic, e.g. "Arrives 08:20; on time 65% of days, otherwise 30–60 min late", "Fare €80–140", "60% chance the ferry is cancelled in wind". At low uncertainty the same values are guaranteed. Reason: this changes predictability without adding cues.

**Instance selection.** Templates generate 60 scenarios per cell. In an unaided pilot (Prolific, n = 40, 24 scenarios each, with confidence ratings), scenarios are dropped if most participants confidently chose the same wrong option, which signals a contestable ground truth. From the rest, 10 main scenarios and 1 practice scenario are kept per cell, spanning pilot accuracy evenly. Reason: pre-testing removes disputed items. Unaided accuracy is expected to differ between cells, since that is the manipulation's effect.

**AI.** The AI is simulated and correct on 7 of 10 trials in every block (70%). When wrong, it recommends the second-best option, a plausible near-miss. Wrong trials are placed at random among positions 2–10. Reason: exact control over the number and type of errors means reliance differences cannot come from the AI behaving differently across cells, and random placement hides any pattern.

**Advice display.** After the initial choice, a panel reads "AI trip assistant suggests: Option C". There is no confidence, explanation, accuracy figure or persona. Reason: AI attributes are kept minimal and constant so that effects can be attributed to the task. Confidence displays would also interact with uncertainty.

## 3. Conditions and design

- **2 (complexity) × 2 (uncertainty), fully within-subjects.** Each cell is a block of 10 trials. Reason: within-person comparison gives power for the interaction.
- **Block order:** a 4 × 4 balanced Latin square, with participants randomly assigned to one of the four orders in equal numbers. Trials are randomised within each block. Reason: this counterbalances practice, fatigue and the build-up of trust.
- **Held constant:** AI accuracy and error type, advice format, option count, two-stage procedure, instructions and payment. Accuracy is not disclosed and there is no feedback in any block.
- **Baselines:** human alone is the initial (pre-advice) decision on the same trial, and AI alone is 70%. There is no separate no-AI group. Reason: the question is how task properties shape reliance, not whether AI help is worthwhile.
- **Robustness:** the first block forms a between-subjects 2 × 2 (about 70 per cell), free of carryover, and is used to check trust effects.

## 4. Participants

- **Eligibility:** Prolific; age 18+; resident in the UK, US, Ireland, Canada or Australia; fluent English; approval rate ≥ 98% with ≥ 100 submissions; desktop; not in the pilot. A screener requires having planned at least one trip by public transport or flight in the past two years. Reason: lay travellers are the target users.
- **Sample size:** 280 analysed (70 per order), 330 recruited. Reason: a simulation of the weakest primary test was run, using 3 wrong-advice trials per cell, a participant intercept SD of 1.0 logit, baseline overreliance of 40%, an interaction OR of 1.6 and α = .0167. It gave power of .50 at N = 160, .73 at 240 and .80 at 280. Main effects of the same size exceed .98 power at N = 160. Trust needs about 75 participants (4 repeated measures, r = .5, f = 0.15).
- **Exclusions (pre-registered):** participants are excluded if they fail either of two instructed-response items embedded in scenarios ("To show you read this, choose Option B"), fail a three-question comprehension quiz twice, have a median initial-decision time under 5 s, or give the same letter on all 40 initial choices. Reason: these rules remove inattentive data without looking at outcomes.
- **Payment:** £9.50 for an expected 55 minutes (≈ £10.40/hour; checked in the pilot). The bonus is £0.04 per correct initial decision and £0.06 per correct final decision, up to £4.00, and the rule is explained up front. Reason: a stake makes reliance meaningful, and paying for the initial decision keeps effort on the unaided choice.

## 5. Procedure

1. Consent; demographics; trip-planning frequency; a 5-item AI-literacy self-report; the Trust in Automation propensity-to-trust subscale.
2. Instructions on the task, success criterion, bonus, and the AI ("suggests an itinerary; it can be wrong"). No accuracy figure is given. Reason: a stated accuracy would fix trust before the task can affect it.
3. Training: four unaided practice scenarios (one per cell), each followed by the correct answer and a short reason. Then one two-stage practice trial with correct advice, and the comprehension quiz. Reason: participants learn the task without learning the AI's error rate.
4. Four blocks of 10 trials. Each trial:
   - (a) The participant chooses an option and rates confidence (1–5).
   - (b) The AI suggestion appears while the scenario stays visible, and the participant makes a final choice (keep, switch to the AI, or another option).
   - (c) No feedback is given.

   The progress display shows the block number only. Reason: the sequential setup is required for the switch, RAIR and RSR measures.
5. After each block: trust, manipulation checks, difficulty and mental demand (about 1.5 minutes).
6. End: an open question ("How did you decide whether to follow the AI? Did this change for complicated trips, or trips with uncertain information?"), then a debrief with the bonus.

## 6. Measures

Collected per trial and aggregated per participant × block:

- **Switch fraction (primary reliance)** = trials with initial ≠ AI and final = AI / trials with initial ≠ AI.
- **Agreement fraction** = trials with final = AI / 10.
- **Overreliance** = wrong-AI trials with final = AI / 3.
- **Underreliance** = correct-AI trials with final ≠ AI / 7.
- **RAIR** = Σ(initial wrong, AI correct, final correct) / Σ(initial wrong, AI correct).
- **RSR** = Σ(initial correct, AI wrong, final correct) / Σ(initial correct, AI wrong).
  - Both are undefined when the denominator is 0. Final answers matching neither the initial choice nor the AI are reported separately.
- **Accuracy:** initial (human alone) and final (team). Gain = final − initial. A block is complementary if team accuracy > max(initial accuracy, 0.70).
- **Trust (after each block):** four 7-point items, averaged, with Cronbach's α reported:
  - "I think I can trust the AI assistant."
  - "The AI assistant can be trusted to provide reliable suggestions."
  - "I can depend on the AI assistant's suggestions for trips like these."
  - "In my opinion, the AI assistant is trustworthy."
- **Manipulation checks (after each block, 7-point):** "These trips had a lot of information I had to keep track of." and "For these trips, it was hard to predict how the journey would actually turn out."
- **Perceived difficulty (after each block, distinct from complexity):** "These decisions were difficult for me" (7-point) and NASA-TLX mental demand (0–100).
- **Per trial:** initial confidence (1–5) and stage-1 and stage-2 times.
- **Open responses:** coded by two coders into reliance strategies, with Cohen's κ reported.

## 7. Analysis plan

**Unit of analysis.** The trial is the unit for reliance, with crossed random effects for participant and scenario. The block is the unit for trust.

**Manipulation checks.** Fit LMMs of each check on C × U. Each check should respond to its own factor (p < .05). Cross-effects are reported.

**H1a, H2b, H3 (reliance).** A logistic GLMM on trials with initial ≠ AI:
`switch ~ C * U + position + order + initial_conf + (1 + C + U | participant) + (1 | scenario)`
C and U are effect-coded (±0.5). The same model is fitted to final = AI on wrong-AI trials (overreliance). On non-convergence, random slopes are dropped in a pre-registered order.

**H1b, H2a, H3 (trust).** `trust ~ C * U + position + order + propensity + (1 | participant)`, repeated on first-block data as a between-subjects robustness check.

**Thresholds.** The six primary tests (C, U and C × U on switching and on trust) use Holm–Bonferroni correction at familywise α = .05. Secondary outcomes (overreliance, underreliance, RAIR, RSR, accuracy gain) use Benjamini–Hochberg with q = .05. Results are reported as ORs or b with 95% CIs and per-cell marginal means. Interactions are followed by simple effects of complexity within each uncertainty level.

**Appropriateness.** RAIR and RSR are analysed as binomial GLMMs on their qualifying trials. Complementarity is reported descriptively per cell.

**Exploratory.** Analyses are labelled as exploratory:
- (a) Add participant-centred block trust to the reliance model.
- (b) Add pilot unaided accuracy per scenario to separate complexity and uncertainty from difficulty.
- (c) Test moderation by AI literacy.

## 8. Validity threats and limitations

- **Complexity versus difficulty:** higher complexity and uncertainty also lower unaided accuracy, so effects may run through difficulty or the human–AI accuracy gap. With AI accuracy fixed and human accuracy varying, the appropriate amount of reliance differs by cell. This is mitigated by the difficulty measures, the exploratory covariate and per-cell appropriateness reporting.
- **Uncertainty wording:** it adds some text and demands numeracy. Reading time and AI literacy are logged, and numeracy remains a limitation.
- **Sequential setup:** deciding first may anchor people on their own answer and lower reliance relative to assistants that suggest immediately. Absolute levels may not transfer, but cell differences are comparable.
- **Carryover of trust across blocks:** handled by the Latin square, position terms and the first-block check.
- **Three wrong-advice trials per cell:** block-level ratios are coarse, so trial-level models are primary.
- **Ground truth under uncertainty:** risk attitudes may lead people to reject the "most likely" option. This is reduced by the single-criterion instruction and pilot screening.
- **No feedback:** real planners learn from realised outcomes, and that learning is not studied.
- **Generalisation:** the AI is simulated at one accuracy with a minimal display, participants are lay crowd workers, stakes are hypothetical and there is one domain. Results may differ with experts, explanations, confidence displays or real consequences.
- **Session length (~55 min):** fatigue is handled by position terms.

---

# Design D6

# Study design: task complexity, uncertainty, trust and reliance

## 1. Research questions and hypotheses

RQ1 to RQ3 are taken from the brief. Trust (a stated attitude) and reliance (observed behaviour) are measured and tested separately, because the brief treats them as distinct constructs and they often move apart.

- H1a: High complexity increases reliance (agreement fraction and switch fraction). Reason: a heavier information load makes it costlier to check the advice, so people hand off more of the work.
- H1b: High complexity lowers the relative self-reliance (RSR) score. Reason: with more cues to check, people are less likely to spot AI errors.
- H1c (two-sided): Complexity changes post-task trust. Reason: earlier work gives no clear direction, so this is tested without one.
- H2a: High uncertainty lowers post-task trust. Reason: when outcomes are unpredictable, the AI's advice feels less verifiable and less dependable.
- H2b: High uncertainty lowers reliance and the relative AI reliance (RAIR) score. Reason: people discount advice whose correctness they cannot judge, including correct advice.
- H3 (two-sided): Complexity and uncertainty interact for trust, reliance, RAIR and RSR. Our expectation is that appropriate reliance is lowest in the high-complexity, high-uncertainty cell. Reason: the brief asks about the interaction, and there is little prior evidence on its form.

## 2. Task and materials

**Task.** On each trial, participants read a traveller profile (budget, deadlines, preferences) and pick the itinerary package that best meets it from a table of options. Trip planning is the domain the brief requires, and a single-choice format gives every trial a clear correct answer to score against.

Example profile (high complexity): "Maria has EUR 600 for a weekend in Lisbon. She must arrive by 20:00 on Friday, wants at most one transfer, wants a hotel within 2 km of the centre, prefers sunny weather for a walking tour, and must check out before her Sunday return flight."

**Scoring rule.** Hard requirements filter out options. Among the options that remain, the correct one has the highest weighted preference score. Weights are shown to participants in plain language ("most important: price; next: travel time"). Every instance is built so the correct option beats the runner-up by at least 10% of the score range. A fixed rule plus a margin removes ambiguous items.

**Complexity manipulation.** Complexity is defined objectively, as the number of information cues and how they depend on each other.
- Low complexity: 3 options x 4 attributes, 2 requirements, no dependent requirements.
- High complexity: 6 options x 8 attributes, 5 requirements, 1 of them dependent on another (for example, check-out time against flight time).

This changes information load, a task property; perceived difficulty is measured separately.

**Uncertainty manipulation.**
- Low uncertainty: every attribute is an exact value (price EUR 540; on time; sunny).
- High uncertainty: 3 attributes are given as probabilities or ranges (price EUR 480-620; 65% on-time rate; 40% chance of rain). The correct option is the one with the highest expected score, and the margin rule is applied to expected scores.

This makes the trip's outcome unpredictable while still giving each trial a defined correct answer.

**Instance selection.** We generate 40 candidate instances per cell; a pilot (n = 15 per cell) solves them without AI. We keep 12 per cell with solo accuracy between 35% and 85%, dropping any where one wrong option draws over 50% of answers. This avoids floor and ceiling effects and trick items; complexity may still lower accuracy, as that is part of its effect.

**AI advice.** The advice is simulated: whether the AI is right is set in advance for each instance. Participants are told it is "an AI travel assistant trained on past bookings and travel data". In every cell the AI is correct on 8 of 12 trials (67%). Its errors are on trials 3, 6, 9 and 11 of a fixed sequence, and each wrong recommendation is the second-best option. Fixing accuracy and error positions keeps the AI identical across conditions, so any differences come from the task. Choosing the runner-up makes errors plausible rather than obvious. No accuracy figure is shown.

**How advice is shown.** A box below the table reads: "AI recommendation: Itinerary C." There is no explanation and no confidence score. Explanations and confidence displays affect reliance on their own, so they are left out to keep them from confounding the task effects.

## 3. Conditions and design

**Design.** 2 (complexity: low, high) x 2 (uncertainty: low, high), fully between subjects. Trust is a cumulative attitude and would carry over from one condition to the next, so a within-subjects design could not measure it cleanly.

**Baseline.** Each participant's initial decision, made before seeing the advice, serves as their unaided baseline. A separate no-AI group is not needed for these research questions.

**Held constant:** AI accuracy and error positions, advice display, 12 trials, interface, instructions (apart from the cell-specific example), bonus scheme and questionnaires.

**Assignment.** Block randomisation gives 60 per cell, for equal power in each test. Instance order within a cell is fixed so error positions match; profile names and cities are drawn at random.

## 4. Participants

**Recruitment.** Prolific; aged 18 or over, fluent in English, approval rate at least 95% with at least 100 submissions, desktop or laptop only. These give reasonable data quality, and the tables need a large screen.

**Sample size.** We used G*Power for a fixed-effects ANOVA with 1 numerator df: f = 0.20 (small to medium, chosen because interactions are usually smaller than main effects), alpha = .05, power = .80, 4 groups. This gives N = 199. We recruit 240 (60 per cell) to keep about 200 after an expected 15% exclusion rate.

**Exclusions.** Exclude anyone who fails either attention check ((a) questionnaire item "To show you are reading, select 'Strongly disagree'"; (b) an extra trial after trial 6 whose profile says "Select Itinerary B regardless of other information"), fails the comprehension quiz twice, finishes in under one third of the median time, or picks the same answer position on all 12 initial decisions. Rules are preregistered before data are seen.

**Payment.** A base payment of GBP 4.50 for an estimated 30 minutes (GBP 9/hour), plus GBP 0.10 for each correct final decision (up to GBP 1.20). The bonus makes accuracy worth something, so relying on the AI carries real stakes.

## 5. Procedure

1. Consent and a description of the study.
2. Pre-questionnaire: demographics, how often they plan trips, propensity to trust automation, and AI literacy. These are covariates that can shape reliance through human factors.
3. Tutorial for their own cell: how to read the table and how the scoring rule works, including expected value in high-uncertainty cells. Then 2 practice trials, with the correct answer and the reason given afterwards, and no AI. This makes sure the task is understood without exposing anyone to the AI beforehand.
4. Comprehension quiz: 3 items, at most 2 attempts.
5. Introduction to the AI assistant. Participants are told it can make mistakes, and that their bonus depends on their final answers.
6. 12 main trials plus the attention-check trial. Each trial: initial decision and confidence (1-7); AI recommendation appears; final decision (keep or change) and confidence. The two stages separate unaided choice from the advice's influence. No correctness feedback is given, because it would carry different evidence in high-uncertainty cells and would expose the fixed error schedule.
7. Post-task questionnaire: trust, perceived difficulty and workload, and manipulation checks.
8. Debrief: participants are told the AI was simulated, shown their score, and paid their bonus. The debrief explains the deception.

## 6. Measures

N = 12 trials. Collected at each trial unless stated otherwise.

- **Accuracy (initial and final):** the proportion of correct decisions.
- **Agreement fraction:** (number of trials where the final decision = the AI's advice) / N.
- **Switch fraction:** (number of trials where the initial decision differs from the AI and the final decision = the AI) / (number of trials where the initial decision differs from the AI).
- **RAIR:** (initial wrong, AI right, final right) / (initial wrong, AI right). This measures appropriate reliance on correct advice.
- **RSR:** (initial right, AI wrong, final right) / (initial right, AI wrong). This measures appropriate self-reliance when the AI is wrong.
- **Over-reliance:** the agreement rate on the 4 trials where the AI is wrong. **Under-reliance:** the disagreement rate on the 8 trials where it is right.
- **Confidence:** initial and final, on a 1-7 scale; the change between them is also recorded.
- **Decision time:** seconds for each stage.
- **Trust (post-task):** 8 items on a 1-5 agreement scale, adapted from Trust in Automation. The scale is the mean of the items. Trust subscale ("I trust the AI assistant." "I can rely on the AI assistant.") plus the reliability/competence subscale (e.g. "The AI assistant works reliably."), reverse-coded items recoded.
- **Manipulation checks (post-task, 1-7):** perceived complexity ("Each task contained a lot of information I had to combine.") and perceived uncertainty ("I could not be sure how the trips would turn out."), two items each; NASA-TLX mental demand; perceived difficulty ("The tasks were difficult for me."), kept separate because difficulty is a perception, not the objective property.
- **Covariates (pre-task):** propensity to trust (3 items), AI literacy (12-item short scale), trips planned per year.

## 7. Analysis plan

**General.** Alpha = .05, two-sided. Holm correction is applied within each RQ family across its dependent measures (trust, agreement, switch, RAIR, RSR). The analysis is preregistered.

**Unit of analysis.** Trust and the manipulation checks are analysed at the participant level. Reliance is analysed at the trial level, with participants as random effects. Using trial-level models avoids losing information through aggregation and handles the repeated measures.

**Manipulation checks.** 2x2 ANOVAs on perceived complexity and uncertainty; each manipulation should affect its own check (eta-squared at least .06) more than the other. A failed check is reported as a limitation.

**H1c, H2a, H3 (trust).** A 2x2 ANOVA on the trust score. If the residuals are not normal (Shapiro-Wilk p < .01), we switch to an aligned rank transform ANOVA. As a robustness check we run an ANCOVA adding propensity to trust and AI literacy as covariates. These covariates reduce noise that comes from differences between people.

**H1a, H2b, H3 (reliance).** A mixed-effects logistic regression:

`agree ~ complexity * uncertainty + (1 | participant) + (1 | instance)`

Factors are effect-coded. The same model is fitted to `switch`, using only trials where the initial decision differs from the AI.

**H1b, H2b (appropriateness).** The same mixed logistic model of final correctness, fitted on RAIR trials (initial wrong, AI right) and on RSR trials (initial right, AI wrong). This avoids dropping participants with zero denominators. Secondary: participant-level RAIR and RSR in a 2x2 (or ART) ANOVA among those with non-zero denominators.

**Interaction follow-up.** If significant, simple effects of complexity within each uncertainty level, Holm-corrected, to show the shape RQ3 asks about.

**Exploratory:** mediation of complexity effects by perceived difficulty; trust-reliance correlation per cell; agreement across trials, especially after AI errors.

## 8. Validity threats and limitations

- **Simulated AI.** A post-task believability item (1-7); analyses are repeated excluding ratings of 2 or below.
- **Ground truth under uncertainty.** Expected-score correctness may not match how participants reason; part of the uncertainty effect may reflect misunderstanding the rule despite the tutorial.
- **Manipulation confounds.** High complexity adds reading time and fatigue; high uncertainty adds numeric reasoning. Decision time and mental demand allow these to be checked.
- **Fixed sequence.** One error schedule confounds error position with instance, traded for exact comparability.
- **No feedback.** Results describe trust formed from the task, not trust learned from outcomes.
- **One AI accuracy (67%) and one display.** Effects may differ for more accurate or explained AI.
- **Generalisability.** One domain, a stylised table task, Prolific participants; the two-stage protocol may anchor participants and make advice more salient.
- **Trust measured once,** so differences rely on random assignment.