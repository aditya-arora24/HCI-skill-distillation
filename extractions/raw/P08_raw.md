# P08: Ma et al. (2025), Towards Human-AI Deliberation, CHI 2025

Paper file: paper.pdf (as supplied for extraction; repository file name not given in the instructions)
Version: CHI 2025 authors' copy (mingyin.org), 23 pages
Page numbers: PDF page numbers (1-23). The pages of this copy carry no printed page numbers (running headers show only venue, title and author), so all page references below are PDF page numbers.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Evaluating conversational assistance and deliberation

## 0. Study context

The paper reports one main user study (S1). It also describes pilot work (S2) used to build system components and select task cases; the paper does not say whether this was one pilot or several (it refers to "a pilot study", "our pilot study" and "two pilot studies").

### S1: Exploratory user study

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | |
| Task | Graduate admission prediction: participants predicted an applicant's chance of getting an offer from a U.S. university based on the applicant's profile (GRE Verbal, GRE Quant, GRE Writing, GPA, Statement of Purpose Strength, Diversity Statement Strength, Country, Major, Undergraduate Institution Rank, Recommendation Letter Strength), using a synthesized dataset of 100 profiles. One tutorial case and four main task cases. | 3, 6, 10, 12 |
| Participants | Prolific; participants residing in the US who had been admitted to a US graduate program; 174 recruited, 153 valid responses (Deliberative AI: 48, XAI: 51, Human Alone: 54) | 12 |
| AI behaviour | Domain-specific model: linear regression decision classifier (multi-category linear model) trained on a 70% random split; 80% accuracy on the 30% test set (binarized labels). On the selected ambiguous task cases, AI and human performance was between 50% and 60%; Figure 6 shows AI accuracy as a dashed line at 50%. LLM: GPT-3.5 (August 2023) used for conversation. Deliberative AI: dimension-level opinions (feature contributions derived from SHAP converted to probabilities) shown after participants submit their own opinions, plus a dialogue interface; XAI: AI recommendation with feature-contribution explanations shown after an initial prediction. | 6, 7, 10, 14 |
| Design | Between-subjects; three conditions (Deliberative AI, XAI, Human Alone) | 10, 12 |
| Main measures | Decision accuracy; agreement fraction; switch fraction; over-reliance ratio; under-reliance ratio; perceived helpfulness, trustworthiness, understanding; decision confidence, mental demand, effort, complexity, satisfaction; open-ended feedback; conversation logs | 12, 23 |

### S2: Pilot work for system building and task selection

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | |
| Task | Conversations about graduate admission decisions with a preliminary version of Deliberative AI (basic deliberative discussion capability); participants expressed opinions on dimensions of applicant profiles and discussed with the AI | 7 |
| Participants | 30 participants from Prolific | 7 |
| AI behaviour | Preliminary Deliberative AI; LLM GPT-3.5 | 7 |
| Design | Not stated as an experiment; used to collect 226 deliberative statements, build the Intention Analyzer, check Argument Evaluator reliability, select task cases where human and AI opinions conflicted, and set the number of tasks | 2, 7, 8, 10, 18 |
| Main measures | Intention categories of statements (qualitative coding); Intention Analyzer accuracy; LLM-human agreement on argument scores (Cohen's kappa) | 7, 8 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-1-01 | S1 | RQ1 | "How will Human-AI Deliberation affect task performance and humans' reliance on AI suggestions?" | Human-AI deliberation is designed both to resolve conflicts and to mitigate inappropriate human reliance on AI. | 2 | Reported |
| P08-1-02 | S1 | RQ2 | "How will Human-AI Deliberation affect humans' perceptions of the AI partner and their user experience?" | Because deliberation explicitly highlights conflicts, the authors are interested in its effect on perceptions of AI and the decision-making experience. | 2 | Reported |
| P08-1-03 | S1 | RQ3 | "How will humans perceive the effectiveness of the proposed Human-AI Deliberation and what can be improved for future Human-AI Deliberation design?" | None given | 2 | Reported |
| P08-1-04 | S1 | Framing as exploratory | The study is called "exploratory"; the objective was not to assess the effectiveness of Human-AI Deliberation specifically for graduate admissions, but to use admissions as an illustrative task to explore potential effects. Human-AI Deliberation is used as a "research probe". | Stated as the reason for the label: objective was exploration, not assessing effectiveness for admissions specifically. | 2, 10 | Reported |
| P08-1-05 | S1 | Hypotheses | No formal hypotheses or predicted directions are stated. | None given | 2, 10 | Inferred (the RQs on p.2 and the study description on p.10 are posed as open questions; no section or sentence states hypotheses) |
| P08-1-06 | all | Constructs | Constructs named: task performance (decision accuracy), reliance (agreement fraction, switch fraction), appropriateness of reliance (over-reliance and under-reliance ratios), perceptions of AI (helpfulness, trustworthiness, understanding), user experience (decision confidence, mental demand, effort, complexity, satisfaction). | Mental demand, effort, complexity and satisfaction were added because "deliberation requires additional effort". | 12 | Reported |
| P08-1-07 | all | Conceptual basis | Human-AI Deliberation built on the Weight of Evidence (WoE) framework; decisions decomposed into Decision, Dimension, Opinion, Evidence; deliberation at the dimension level. Design considerations DC1-DC5 adapted from the Discourse Quality Index (participation equality, justification rationality, constructive updates, interactivity, respect and agreement). | Disagreements often arise in the "weighing the evidence" step and lead to divergent outcomes later; DQI provides a framework for assessing human deliberation. | 4, 5 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-2-01 | S1 | Task domain | Graduate admission: participants decide on admitting or rejecting applicants to a U.S. university based on their profiles; in the study, participants predict the applicant's chance of getting an offer. | Task widely used in AI-assisted decision-making research with real-world use of AI; graduate admission often involves deliberation among committee members. | 3, 6 | Reported |
| P08-2-02 | S1 | Dataset | Synthesized dataset [23] simulating profiles of applicants at a U.S. public university based on publicly available aggregate statistics and distributions; 100 student applications; attributes listed (GRE Verbal, GRE Quant, GRE Writing, GPA, Statement of Purpose Strength, Diversity Statement Strength, Country, Major, Applicant's Undergraduate Institution Rank, Recommendation Letter Strength); decision label: strong reject, weak reject, weak accept, strong accept. | Footnote: due to privacy issues, public graduate admission datasets are all synthesized; authors acknowledge it may deviate from the real-world setting. | 6 | Reported |
| P08-2-03 | S1 | Ground truth | Original labels binarized: strong/weak reject to "reject" and strong/weak accept to "accept"; used as ground truth for assessing the AI model's and participants' prediction accuracy. | "Consistent with common practices [34]". | 6 | Reported |
| P08-2-04 | S1 | Domain-specific model | Multi-category linear model trained on a 70% random split as in [23]; a linear regression model used as a decision classifier, discretizing predicted responses into one of the four labels. | As in [23] (following prior work). | 6 | Reported |
| P08-2-05 | S1 | AI accuracy (test set) | The trained model achieved 80% accuracy on the remaining 30% test set. | None given | 6 | Reported |
| P08-2-06 | S1 | AI accuracy (study cases) | For the selected cases, predicting the outcome was challenging for both humans and AI, "leading to performance levels between 50% and 60% for both" (p.10); limitations: "the independent decision accuracy of both humans and AI was relatively low (50-60%)" (p.18); Figure 6 shows "AI Accuracy" as a dashed line at 50% (p.14). The exact AI accuracy on the four study cases is not stated in the text. | Ambiguous cases requiring conflict resolution were chosen deliberately; the authors state this does not imply the AI model is of unrealistically low performance. | 10, 14, 18 | Reported |
| P08-2-07 | S1 | Instance selection | Task samples were selected from the test set. Five task cases selected based on the length of the pilot study (one tutorial, four main). Cases selected from a pilot study where human and AI opinions conflicted, often ambiguous applicant profiles near the admission borderline. | To ensure manageable study durations and prevent participant fatigue (five cases); to investigate human-AI deliberation (conflicting cases); since the purpose of deliberation is to resolve conflicts, cases with notable human-AI disagreements were selected intentionally. | 2, 6, 10 | Reported |
| P08-2-08 | S1 | Number of tasks | Four main tasks. In the pilot, 8-10 tasks led to fatigue and a drop in engagement after 3-4 tasks, so the task count was reduced to four. | To maintain engagement. | 10, 18 | Reported |
| P08-2-09 | S1 | AI opinion representation | Feature contribution (WoE) per dimension. AI side uses SHAP; raw SHAP values converted into probabilities with a regression model mapping the four-category label range to a 0-100% scale. "Meta-explanations" generated by the Knowledge Extractor to give evidence from training data for each dimension. | SHAP captures feature interactions and its additive nature mirrors how humans combine evidence; raw SHAP values are hard for non-experts to interpret; SHAP does not explain why a feature is important. | 6, 7 | Reported |
| P08-2-10 | S1 | LLM | GPT-3.5 used during the experiment (conducted in August 2023); referred to as "LLM". All Communication-layer components are prompts, not additional predictive models. | None given | 7 | Reported |
| P08-2-11 | S1 | Deliberative AI architecture | Three layers: Communication (LLM: Intention Analyzer, Deliberation Facilitator, Argument Evaluator), Control (Dialogue Controller, Regulator, Knowledge Extractor, Opinion Update Controller), Knowledge (DS model and training data). Opinions and evidence are retrieved in real time from the DS model and training data through logic code (like retrieval augmented generation). | DS models provide reliable information instead of potential hallucination; LLMs bridge interactions; minimise potential hallucination. | 6, 9 | Reported |
| P08-2-12 | S1 | Knowledge Extractor functions | Query functions mapped to intent types: get_distribution(attr_val); get_global_feature_importance(attr); get_correlation(attr); get_influence_on_admission_chance(attr); get_current_value_influence(attr); get_contrastive(attr, contrast); get_holistic_analysis(attr, fix_attr). | Help pull evidence for the LLM to generate responses appropriately. | 8, 9 | Reported |
| P08-2-13 | S1 | Regulator | Consistency-ensuring prompts based on (1) Knowledge Extractor findings, (2) the DS model's overall decisions, (3) the DS model's viewpoint on the current attribute. | Make LLM responses always align with the DS model's knowledge and decisions. | 9 | Reported |
| P08-2-14 | S1 | AI opinion update formula (Eq. 1) | Ô_AI = (1 − U_AI) / (1 − U_AI + S_Human) · O_AI + S_Human / (1 − U_AI + S_Human) · O_Human, (1). O_Human and O_AI are current opinions on the attribute; S_Human is argument strength (0-1) from the Argument Evaluator; U_AI is AI uncertainty from 0 to 1 measured and calibrated via Uncertainty Quantification 360. The update adjusts the AI's expressed viewpoints for the current case, not the DS model itself; the LLM only generates the strength score. | Inspired by result aggregation in crowd intelligence [43, 84]. | 9 | Reported |
| P08-2-15 | S1 | Dialogue flow | Thought elicitation (participants express WoE per dimension; AI responds), discussion (AI highlights commonalities and discrepancies, selects the dimension with the largest difference and asks for justification, responds critically), then options to update, keep, or tell/ask AI more; move to next dimension; continue discussion; final check. Participants can start dialogue on any dimension via quick options or free text. | None given | 8, 10 | Reported |
| P08-2-16 | S1 | Deliberative AI interface | Three regions: Profile Region (attribute values, ranges, hover for definitions and distribution statistics); Opinion and Prediction Region (overall prediction bars for AI and human with average admission line, initial and updated predictions; dimension-level "concrete opinion" sliders starting at 0%, status indicators discussed/discussing/to discuss); Discussion Region (chat). Users must complete opinion inputs and click [Submit Opinion] before seeing AI's initial suggestions. Opinion and dialogue changes are synchronised. | Simplified profile in the middle reduces attention shifts; side-by-side display for easy comparison. | 9, 10, 11 | Reported |
| P08-2-17 | S1 | XAI interface | Profile region; AI's feature contribution explanation; region to (1) indicate initial prediction, (2) see AI's suggestion, (3) indicate final decision. AI suggestions and explanations shown only after the initial prediction. | None given | 21, 22 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-3-01 | S1 | Deliberative AI (DAI) | Participants share thoughts on dimensions before viewing AI recommendations; AI's "thoughts" on each dimension then presented; after comparing conflicting viewpoints, a dialogue interface lets participants and AI discuss any of the perspectives. | None given | 10 | Reported |
| P08-3-02 | S1 | XAI baseline | After individuals provide their predictions, they receive AI recommendations with feature-contribution-based explanations, then make final judgments. | None given | 10, 22 | Reported |
| P08-3-03 | S1 | Human Alone baseline | Participants make predictions independently without any AI assistance. | None given | 12 | Reported |
| P08-3-04 | S1 | Design | Between-subjects study with three conditions. | None given | 12 | Reported |
| P08-3-05 | S1 | Condition assignment | The method of assigning participants to conditions is not described. | None given | 12 | Inferred (only "between-subjects" and final group sizes 48/51/54 are given on p.12; no assignment procedure is stated) |
| P08-3-06 | S1 | Controlled factors: independent judgment first | Both DAI and XAI elicit the participant's own judgment before showing AI output (DAI: opinions submitted before AI suggestions; XAI: initial prediction before AI suggestion). | Discussion: XAI baseline "also promotes independent opinion formation". | 10, 16, 22 | Reported |
| P08-3-07 | S1 | Controlled factors: same tasks and explanation basis | Same profile region and feature-contribution style explanations appear in the XAI and DAI interfaces (Figures 5 and 10 show the same applicant profile layout and per-attribute contribution bars). | None given | 11, 22 | Inferred (from comparing Figures 5 and 10; not stated as a control in the text) |
| P08-3-08 | S1 | Disclosure of update mechanism | Participants were told the AI could update opinions, but not the specifics of the adjustment mechanism. | Reflects real-world scenarios where non-technical users focus on functionality rather than technical details. | 12, 15 | Reported |
| P08-3-09 | S1 | Covariates | Background questionnaire collected demographics and AI expertise; no use of covariates in analysis is reported. | None given | 12 | Reported |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-4-01 | S1 | Platform | Prolific. | None given | 12 | Reported |
| P08-4-02 | S1 | Eligibility | (1) residing in the United States; (2) having been admitted to a US graduate program before; (3) at least 99% approval rate with at least 1000 previous submissions; (4) English as first language; (5) using a desktop computer. Introduction describes the criterion as "at least once admitted to a graduate program". | To ensure high-quality responses; criterion (2) because the task involved predicting graduate admission in a US university. | 2, 3, 12 | Reported |
| P08-4-03 | S1 | Sample size justification | Power analysis in G*Power with default effect size f=0.25 (moderate effect), α=0.05, power 1−β=0.8; required total sample of 159 for the three conditions. | None given beyond the power analysis | 12 | Reported |
| P08-4-04 | S1 | Recruited and final N | 174 recruited; 153 valid responses after filtering (DAI 48, XAI 51, Human Alone 54). | None given | 12 | Reported |
| P08-4-05 | S1 | Exclusions | Filtering based on attention-check questions. Content of the attention checks not described. Number excluded not stated directly: 174 − 153 = 21. | None given | 12 | Inferred (21 excluded computed from 174 recruited and 153 valid) |
| P08-4-06 | S1 | Final N below power target | Final N (153) is below the 159 required by the power analysis; the paper does not comment on this. | None given | 12 | Inferred (comparison of two numbers reported on p.12) |
| P08-4-07 | S1 | Qualification check | After the tutorial, qualification questions checked understanding; only those answering all questions correctly proceeded to the main task. | None given | 12 | Reported |
| P08-4-08 | S1 | Demographics | 84 male, 67 female, 2 other; ages 23 (24-29), 42 (30-39), 33 (40-49), 30 (50-59), 25 (over 59); 125 MA/MSc/MPhil, 28 Doctorate; AI knowledge: 9 no knowledge, 86 basic concepts, 50 experience using AI algorithms, 8 AI experts. | None given | 12 | Reported |
| P08-4-09 | S1 | Admissions experience profile | Limitations: most participants had experience applying to master's programs, only a few familiar with PhD admissions; participants were not actual admissions committee members. | None given | 17, 18 | Reported |
| P08-4-10 | S1 | Payment and bonus | DAI participants received bonuses based on actual study length; $0.50 bonus if overall accuracy exceeded 75%; average earnings about $12 per hour. Base payment amount not stated. | Bonus for accuracy: to motivate high-quality work. | 12 | Reported |
| P08-4-11 | S2 | Pilot participants | 30 participants from Prolific for the Intention Analyzer pilot; eligibility and payment not reported. | None given | 7 | Reported |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-5-01 | S1 | Procedure | Consent; background questionnaire (demographics, AI expertise); introduction of study, task, workflow and AI functions including ability to update opinions; interactive tutorial with one example task and distribution and summary statistics per attribute; qualification questions; four main task cases presented randomly; exit survey on perceptions, experiences and feedback. | None given | 12 | Reported |
| P08-5-02 | S1 | Trial order | The four main task cases were "presented randomly". | None given | 12 | Reported |
| P08-5-03 | S1 | Feedback during task | No feedback on correctness during the task is described. | None given | 12 | Inferred (procedure on p.12 describes no outcome feedback) |
| P08-5-04 | S1 | Decision accuracy | Accuracy of participants' final predictions. | Cites [8, 137] | 12, 23 | Reported |
| P08-5-05 | S1 | Agreement fraction | "Percentage of tasks where participants' final prediction agreed with AI's prediction." Formula: Number of final decisions same as the AI suggestion / Total number of decisions. The paper does not state, for DAI, whether the AI's initial or updated prediction is used. | Cites [55, 137] | 12, 23 | Reported |
| P08-5-06 | S1 | Switch fraction | "Percentage of tasks where AI's prediction was used when initial disagreement existed." Formula: Number of decisions user switched to agree with the AI model / Total number of decisions with initial disagreement. | Cites [55, 137] | 12, 23 | Reported |
| P08-5-07 | S1 | Over-reliance ratio | "Fraction of tasks where participants used an incorrect AI prediction." Formula: Number of incorrect human final decisions with incorrect AI suggestions / Total number of incorrect AI suggestions. | Cites [100, 125, 127] | 12, 14, 23 | Reported |
| P08-5-08 | S1 | Under-reliance ratio | "Fraction of tasks where participants did not use a correct AI prediction." Formula: Number of incorrect human final decisions with correct AI suggestions / Total number of correct AI suggestions. | Cites [100, 125, 127] | 12, 14, 23 | Reported |
| P08-5-09 | S1 | Perceptions of AI | 7-point Likert (1: Strongly disagree, 7: Strongly agree). Helpfulness: "I think the AI model's assistance is helpful/useful for me to make good decisions." Trustworthiness: "The AI model can be trusted to provide reliable decision support." Understanding: "I understand how the AI model works to predict an applicant's chance of being admitted." | Cites [15, 18, 73], [16, 45], [127] | 12, 23 | Reported |
| P08-5-10 | S1 | User experience | 7-point Likert. Decision confidence: "I feel confident in the decisions I made." Mental demand: "The decision-making process is mentally demanding." Effort: "I have to work hard (mentally and physically) to accomplish my level of performance." Complexity: "The decision-making process and the interaction with AI models are complex." Satisfaction: "I am satisfied with the AI model's assistance and the decision-making process." | "Established measures [93]"; mental demand, effort, complexity, satisfaction added because deliberation requires additional effort. | 12, 23 | Reported |
| P08-5-11 | S1 | Open-ended feedback | Exit-survey questions: "Do you think the discussion with AI is (or not) helpful? Could you tell us the reasons why you think the discussion is helpful (or not helpful)?"; "What do you think of the AI updating its own views during the discussion?"; "To make a better discussion, which parts do you think the current AI needs to be improved, and how should it be improved?" | To gain a deeper understanding of perceptions of Deliberative AI and the deliberative process. | 12, 23 | Reported |
| P08-5-12 | S1 | Conversation logs | Conversation logs of DAI participants were coded and used in analysis (e.g., percentages of dialogues with doubts, acknowledgement, self-reflection). | None given | 12, 15 | Reported |
| P08-5-13 | S1 | Timing of measures | Decision data collected during the four tasks; perceptions, experience and open-ended feedback collected in the exit survey. Whether Likert items were asked in the Human Alone condition for AI-specific items is not stated; Figure 8(a) shows perceptions of AI for DAI and XAI only. | None given | 12, 14 | Reported |
| P08-5-14 | S2 | Intention Analyzer development | 226 deliberative statements from 30 pilot participants; two authors coded with thematic analysis into six themes (Table 1); prompts refined iteratively; Intention Analyzer reached 96% accuracy in identifying themes. | To formulate effective prompts for intention analysis. | 7, 8 | Reported |
| P08-5-15 | S2 | Argument Evaluator reliability | Nine criteria (Clarity, Relevance, Evidence, Logic, Consistency, Counterarguments, Depth, Credibility, Alignment) in a prompt; scores averaged and scaled into S_Human (0-1). Two authors independently scored arguments from the Intention Analyzer pilot data using predefined schemas, resolving disagreements; Cohen's κ between LLM and human scores = 0.78. | Drawn from theories of argumentation evaluation [53, 123, 124]; to evaluate reliability of LLM scoring. | 7, 8 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-6-01 | S1 | Normality check | Shapiro-Wilk tests; data did not fit the normality assumption. | Used to decide between parametric and non-parametric tests. | 12 | Reported |
| P08-6-02 | S1 | Two-condition comparisons | Mann-Whitney U test to compare DAI and XAI (e.g., reliance on AI, perceptions of AI). | Data did not fit normality; only two conditions involve AI. | 12 | Reported |
| P08-6-03 | S1 | Three-condition comparisons | Kruskal-Wallis tests with Bonferroni post-hoc correction, adjusted p-values reported (e.g., task performance, user experience). | Data did not fit normality. | 12 | Reported |
| P08-6-04 | S1 | Unit of analysis | Not stated explicitly. Measures are defined as per-participant fractions over tasks (e.g., "percentage of tasks"), and results are reported as condition means and SDs. | None given | 12, 13, 23 | Inferred (participant-level unit inferred from metric definitions as fractions of tasks and from reported M/SD per condition) |
| P08-6-05 | S1 | Repeated trials | No modelling of repeated trials within participants is described; trial-level data appear aggregated into per-participant fractions. | None given | 12, 23 | Inferred (from metric definitions; no repeated-measures model reported) |
| P08-6-06 | S1 | Significance thresholds | p<0.05, p<0.01, p<0.001 marked in figures; 95% confidence-interval error bars. | None given | 14 | Reported |
| P08-6-07 | S1 | Effect sizes | No effect sizes reported in results; only M, SD and p-values. | None given | 13 | Inferred (results text on p.13 reports only M, SD and p) |
| P08-6-08 | S1 | Qualitative analysis | Two authors independently coded open-ended feedback and conversation logs with an inductive thematic analysis approach; final themes through discussion and harmonization over several iterations; representative examples selected. | None given | 12 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-7-01 | S1 | Decision accuracy | DAI higher than XAI (M=0.598, SD=0.169 vs M=0.524, SD=0.16, p<0.05). Human Alone shown in Figure 6 (around 55%) but no numeric value given in text. | Authors suggest XAI may not improve or may harm performance when tasks are hard for both humans and AI. | 13, 14 | Reported |
| P08-7-02 | S1 | XAI below Human Alone | "the final accuracy of participants in XAI is even lower than those in Human Alone" (from Figure 6); no significance test reported for this comparison. | Interpreted as possible illusory confidence. | 13, 14 | Reported |
| P08-7-03 | S1 | Agreement and switching | DAI agreed less with AI (M=0.57, SD=0.24) than XAI (M=0.68, SD=0.27, p<0.05); switched less (M=0.23, SD=0.35 vs M=0.51, SD=0.41, p<0.001). | Possibly because people invest more in independent thinking and see problematic aspects of AI. | 13 | Reported |
| P08-7-04 | S1 | Under-reliance null effect | No significant difference in under-reliance between DAI (M=0.32, SD=0.28) and XAI (M=0.29, SD=0.30). | Contrasted with [16], where cognitive effort increased under-reliance. | 13 | Reported |
| P08-7-05 | S1 | Over-reliance | Significantly lower over-reliance in DAI (M=0.47, SD=0.31) than XAI (M=0.65, SD=0.33, p<0.001). | None given | 13 | Reported |
| P08-7-06 | S1 | Perceptions of AI | No significant differences in perceived helpfulness and understanding between DAI and XAI; trust significantly lower in DAI (M=4.47, SD=1.68) than XAI (M=5.52, SD=1.27, p<0.01). | May be attributed to participants identifying more AI flaws through deliberation. | 13 | Reported |
| P08-7-07 | S1 | Confidence | XAI participants reported significantly higher confidence (M=6, SD=1.10) than Human Alone (M=5.59, SD=1.12, p<0.05). | None given | 13 | Reported |
| P08-7-08 | S1 | Workload null effects; satisfaction | No significant difference among conditions in Mental Demand, Effort, Perceived System Complexity; satisfaction significantly lower in DAI than Human Alone. | May be due to AI exposing more conflicts for humans to resolve. | 13, 14 | Reported |
| P08-7-09 | S1 | Perceived benefits (qualitative) | Of 48 DAI participants, 43 felt deliberation helped them make more informed decisions; identify AI's limitations (21/48), consider different perspectives (10/48), reflect on and correct mistakes (15/48); 18 reported new knowledge; 9 said it helped recognise biases; 15 said it balanced AI objective data with human subjective judgment. | None given | 13, 15 | Reported |
| P08-7-10 | S1 | Conversation log behaviour | Participants expressed doubts in 32% of dialogues, acknowledged AI arguments in 17%, self-reflection and correction in 15% (p.15); 15/48 identified biases in AI's reasoning (e.g., more importance to U.S. applicants). Discussion states "31% of conversations involve participants questioning AI's logic" (p.16). | None given | 14, 15, 16 | Reported (inconsistent) |
| P08-7-11 | S1 | Limitations perceived | Five felt reduced sense of agency; four found the discussion mentally demanding and criticised verbose responses; AI relied too heavily on data over logic (15); failed to consider human reasoning (10); poor memory of earlier discussion (5); broader context (3); lack of transparency (3). | None given | 15 | Reported |
| P08-7-12 | S1 | Perceptions of AI updates | 25/48 felt updates improved user experience (interacting with a real person: 6; heard and respected: 19; more engaging: 8; more collaborative: 5). 11 felt AI adjusted views too frequently; 13 uncertain why and how AI updated; 8 felt AI could incorporate qualitative information; 5 felt AI was learning; 3 said lack of transparency made them doubt AI's initial opinions. | Authors note the update mechanism was not disclosed, so the process was not transparent to participants. | 15 | Reported |
| P08-7-13 | S1 | Suggested improvements | Deeper understanding of human thoughts and arguments (15); remembering previous interactions (8); move beyond statistical reasoning (12); deeper analysis (10); explanations about changing opinions (8); more conversational interaction (8) vs more concise responses (11); gradual disclosure (2); more user control (3); faster generation and better visual display. | None given | 15, 16 | Reported |
| P08-7-14 | S1 | Low-accuracy task cases | Independent human and AI accuracy on selected cases was low (50-60%) because ambiguous cases were selected deliberately. | Deliberation is meant to resolve conflicts; ambiguous cases need conflict resolution. | 10, 14, 18 | Reported |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P08-8-01 | S1 | Task realism | The admissions task does not capture real-world processes with in-depth discussions about SOP, background and fit; the public dataset quantifies SOP and recommendation letter strength as a scale value. | None given | 17 | Reported |
| P08-8-02 | S1 | Expertise gap | Participants were not admissions committee members; most had master's application experience, few PhD; findings may not generalise to PhD admissions. | Different evaluation criteria for master's and PhD admissions. | 17, 18 | Reported |
| P08-8-03 | S1 | Ground truth subjectivity | Graduate admissions is a subjective task lacking definitive ground truth; dataset labels from a professional admissions committee are used as objective metrics "to some extent"; future work should explore more objective tasks. | None given | 18 | Reported |
| P08-8-04 | S1 | Number of tasks | Only four tasks limits generalisability; future work should run long-term evaluations to collect more deliberative decision data. | Pilot showed fatigue with 8-10 tasks. | 18 | Reported |
| P08-8-05 | S1 | Ambiguous cases only | Low independent accuracy (50-60%) due to ambiguous cases; study did not address less ambiguous cases. | None given | 18 | Reported |
| P08-8-06 | all | Task suitability | Less suited for repetitive, low-stakes tasks (e.g., content moderation); more appropriate for high-stakes complex tasks. | None given | 17 | Reported |
| P08-8-07 | all | Discussion effort | Discussing every feature may be impractical with many attributes. | None given | 17 | Reported |
| P08-8-08 | all | Opinion representation | WoE quantification may not be intuitive for all users. | None given | 17 | Reported |
| P08-8-09 | all | Data type | Designed for tabular data; may extend to text; image data may need vision-language advances. | None given | 17 | Reported |
| P08-8-10 | all | LLM reasoning | LLM used mainly for language understanding; challenges remain in reasoning capability; inaccuracies can still occur even with DS models. | None given | 17 | Reported |
| P08-8-11 | all | Ethics of AI updates | Accountability concerns if AI updates from a correct to an incorrect prediction; updates may create impression of learning even though the model is unchanged. | None given | 17 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P08-9-01 | Sample size justification (power analysis or other reason) | G*Power analysis, f=0.25, α=0.05, power 0.8, required N=159 for three conditions. | 12 | Reported (p.12) |
| P08-9-02 | Eligibility criteria (country, language, approval rate, expertise) | US residence; previously admitted to a US graduate program; ≥99% approval with ≥1000 submissions; English first language; desktop computer. | 12 | Reported (p.12) |
| P08-9-03 | Exclusion criteria and number excluded | Filtering on attention checks; 174 recruited, 153 valid. Number excluded not stated directly (21 by subtraction). | 12 | Reported (p.12) |
| P08-9-04 | Attention or manipulation checks | Attention-check questions used for filtering (content not described); qualification questions on task understanding after tutorial. No manipulation check reported. | 12 | Reported (p.12) |
| P08-9-05 | Payment and the basis of any bonus | $0.50 bonus if overall accuracy exceeded 75%; DAI bonuses based on actual study length; about $12/hour on average. Base pay not stated. | 12 | Reported (p.12) |
| P08-9-06 | How condition assignment was done | Only "between-subjects" stated; assignment method not described. | 10, 12 | Not reported |
| P08-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Four main task cases "presented randomly". | 12 | Reported (p.12) |
| P08-9-08 | How task instances were selected | From the test set; cases from a pilot where human and AI opinions conflicted, ambiguous profiles near the borderline; five cases based on pilot length. | 6, 10 | Reported (p.6, p.10) |
| P08-9-09 | AI accuracy: what was reported, and on which data | 80% on the 30% test set; 50-60% for selected cases (text), dashed line at 50% in Figure 6. | 6, 10, 14, 18 | Reported (p.6, p.10, p.14, p.18) |
| P08-9-10 | Whether participants were told the AI's accuracy | Not stated whether participants were told the AI's accuracy; they were told about AI functions and its ability to update opinions. | 9, 10, 12, 22 | Not reported |
| P08-9-11 | Training and practice trials; feedback during the task | Interactive tutorial with one example task and attribute statistics; qualification questions. Feedback during task not described. | 12 | Reported (p.12) (training); feedback Not reported |
| P08-9-12 | Unit of analysis (trial, participant) | Not stated explicitly; metrics defined as fractions over tasks per participant. | 12, 13, 23 | Not reported |
| P08-9-13 | Handling of repeated measures within participants | No repeated-measures handling described. | 12 | Not reported |
| P08-9-14 | Correction for multiple comparisons | Bonferroni post-hoc correction for Kruskal-Wallis comparisons, adjusted p-values. No correction described for the multiple Mann-Whitney tests. | 12 | Reported (p.12) |
| P08-9-15 | Pre-registration | No mention of pre-registration. | 10, 12 | Not reported |
| P08-9-16 | Availability of data, materials or code | Prompts, scoring schemas and Knowledge Extractor codes and examples referred to "supplementary materials". Data availability not mentioned. | 7, 8, 23 | Reported (p.7, p.8, p.23) (materials/code); data Not reported |
| P08-9-17 | Ethics approval | Institutional IRB approval. | 12 | Reported (p.12) |
