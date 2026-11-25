# P04: Bansal, Wu, Zhou, Fok, Nushi, Kamar, Ribeiro, Weld (2021). Does the Whole Exceed its Parts? The Effect of AI Explanations on Complementary Team Performance. CHI 2021.

Paper file: not named to the extractor (copy supplied as paper.pdf)
Version: arXiv v3 (12 Jan 2021), 16 pages
Page numbers: PDF page numbers (1–16). The pages of this copy carry no printed page numbers (only running headers), so all page references below are PDF page numbers.
Extracted by: Claude Opus 5.5 (Claude Code agent)   Date: 2026-11-24
Verified by:    Date:
Supervisors' note for this paper: Selecting baselines for complementary human-AI performance

## 0. Study context

The paper reports a pilot study (Section 3.2), additional pilot studies used to estimate unassisted human accuracy (Section 4.2), and a final study on three datasets (Section 4). They are given separate blocks: S1 = pilot on sentiment classification, S2 = pilots to establish unassisted human accuracy, S3 = final study.

### S1: Pilot study on sentiment classification

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1 | 4 |
| Task | Crowdworkers judged the sentiment of 50 beer reviews (Beer dataset) with assistance from an AI | 4 |
| Participants | Crowdworkers; 50 workers per condition, three conditions (platform not named for the pilot) | 4 |
| AI behaviour | Logistic regression classifier; model prediction and confidence shown; in two conditions also saliency explanations (inline highlights of influential words) whose scores were based on feature weights learned by the linear model. Classifier accuracy on the pilot items not reported | 4 |
| Design | Between-subject; three conditions (prediction + confidence only; Explain-Top-1; Explain-Top-2) | 4 |
| Main measures | Aggregated team accuracy; accuracy split by whether the recommendation was correct; participant comments on explanation quality | 4–5 |

### S2: Pilot studies to establish unassisted human accuracy

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S2 | 5, 6 |
| Task | Unassisted users labelled study items (Beer, Amzbook; LSAT human accuracy also observed "in our pilot study") | 5, 6 |
| Participants | Crowd-workers; footnote 6: "Again, each condition containing 50 crowd-workers. We estimated the human accuracy on all the three datasets with another 150 crowd-workers." | 5 |
| AI behaviour | None (unassisted users) | 5 |
| Design | Not described beyond the footnote | 5 |
| Main measures | Accuracy of unassisted users: 87% Beer, 85% Amzbook, 67% LSAT | 5, 6 |

### S3: Final study

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S3 | 5–7 |
| Task | Beer and Amzbook: decide whether a review is mostly positive or negative (binary sentiment), 50 reviews per dataset. LSAT: answer 20 LSAT logical-reasoning questions with four options and a unique correct answer | 4–7 |
| Participants | Amazon Mechanical Turk, United States, approval rating at least 97%, at least 1,000 approved tasks. Recruited: 566 (Beer), 552 (Amzbook), 508 (LSAT). Final: around 100 participants per condition (ranging from 93 to 101) for sentiment; 100 per condition for LSAT. Paper also says "studies with 1626 users" (p2) and "more than 1,500 participants" (p14) | 2, 7, 14 |
| AI behaviour | Sentiment: fine-tuned RoBERTa-based classifier (AllenNLP), confidence calibrated by isotonic regression; AI accuracy on study items 84% with equal false positive and false negative rates. LSAT: RoBERTa fine-tuned on ReClor; 65% accuracy on study items. AI called "Marvin"; recommendation shown by hovering above an answer button with confidence score shown; explanations as inline highlights (sentiment) or natural-language arguments (LSAT) | 5–7 |
| Design | Participants randomly assigned to one condition (between-subjects). Beer and Amzbook: 6 conditions (Human; Team (Conf); Team (Explain-Top-1, AI); Team (Explain-Top-2, AI); Team (Adaptive, AI); Team (Adaptive, Expert)). LSAT: 5 conditions (Human; Team (Conf); Team (Explain-Top-1, Expert); Team (Explain-Top-2, Expert); Team (Adaptive, Expert)) | 5, 7, 8 |
| Main measures | Team performance (accuracy of final decision); accuracy split by AI correctness; human-AI agreement; Likert ratings of AI usefulness and explanation usefulness; coded open-ended collaboration strategy | 7–12 |

## 1. Research question and hypotheses

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-1-01 | all | Overall research question | "Can explanations help lead to complementary performance, where team accuracy is higher than either the human or the AI working solo?" | Prior studies observed improvements from explanations only when the AI alone outperformed both the human and the best team | 1 | Reported |
| P04-1-02 | all | Open questions | "Do explanations help achieve complementary performance by enabling humans to anticipate when the AI is potentially incorrect? Furthermore, do explanations provide significant value over simpler strategies such as displaying the AI's uncertainty?" | Existing work shows explanations raise team performance closer to that of the AI, but the AI alone would do better (Figure 1A, Table 1) | 2 | Reported |
| P04-1-03 | all | Construct: complementary performance | Human-AI team performs better than either alone; Figure 1 defines the "Complementary zone" as "( max (Human, AI) , 1 ]". Figure 1 asks "Is Δ𝐵 > 0?" (change of performance from adding explanations to recommendation R in the comparable-accuracy setting), versus prior work "Δ𝐴 > 0" | From a decision-theoretic perspective, a rational developer would only deploy a team if it adds utility to the decision-making process | 1, 2 | Reported |
| P04-1-04 | all | Choice of end-to-end team accuracy as outcome | Performance assessed as accuracy of the human-AI team, evaluated end-to-end | Three reasons: deploying a team is ideal if it achieves complementary performance; evaluating with proxy tasks can lead to different, misleading conclusions [12]; AI-assisted decision making is often listed as a major motivation for AI explanations | 3 | Reported |
| P04-1-05 | S1 | Role of pilot | Pilot used "to iterate on the hypotheses and the associated explanation conditions for our main study" | None given beyond this purpose | 4 | Reported |
| P04-1-06 | S3 | H1 | "Among current explanation strategies, explaining the predicted class will perform better than explaining both classes." | Formulated based on the pilot studies | 5 | Reported |
| P04-1-07 | S3 | H2 | "The better strategies, Explain-Top-1, will still perform similarly to simply showing confidence." | Formulated based on the pilot studies | 5 | Reported |
| P04-1-08 | S3 | H3 | "Our proposed Adaptive explanations, which combines benefits of existing strategies, will improve performance." | Formulated based on the pilot studies | 5 | Reported |
| P04-1-09 | S3 | H4 | "Adaptive explanations would perform even better if AI could generate higher quality explanations." | Formulated based on the pilot studies | 5 | Reported |
| P04-1-10 | S3 | LSAT hypothesis modification | For LSAT, H4 omitted; H1–H3 tested using expert- rather than AI-generated explanations | Generating AI explanations for LSAT was not feasible (Section 3.3; no automated method could generate reasonable explanations, p7) | 5, 7 | Reported |
| P04-1-11 | S3 | Hypotheses scope | Hypotheses stated "for sentiment analysis" (H1–H4); footnote 9 says hypotheses were not pre-registered for the subjective ratings, which were analysed only post hoc | None given | 5, 11 | Reported |
| P04-1-12 | all | Comparable human and AI accuracy as design target | Enlarge the zone of potential complementarity by matching AI accuracy to that of an average human | Footnote 2: complementary performance is more difficult to observe when one partner is much more accurate; "If explanations cannot provide value in such settings, it will be even more difficult to show complementary performance when teammates have disparate skills." Also p2: simulates situations with strong incentive to deploy teams and where blindly following the AI is unlikely to achieve the highest performance | 2, 3 | Reported |

## 2. Task scenario and materials

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-2-01 | all | Task types | Text classification (sentiment analysis) and question answering (LSAT) | Sentiment: popular NLP task used in prior human-AI teaming studies, requires little domain expertise, amenable to crowdsourcing. LSAT: more challenging; requires no specialised knowledge except common-sense reasoning | 3, 4 | Reported |
| P04-2-02 | all | Datasets | Beer reviews [56] and book reviews (Amzbook) [31]; LSAT questions from an LSAT prep book [71] | Two sentiment datasets "to improve the generalization of our results" | 4, 6 | Reported |
| P04-2-03 | all | Explanation type | Local explanations (explaining each individual recommendation), not global model explanations | Interest is in AI-assisted decision making | 3 | Reported |
| P04-2-04 | all | Explanation display (sentiment) | Local saliency explanations displayed as inline highlights in the input text | As in previous work; user need not go back and forth between input and explanation; feature-importance visualisation and influential training examples add cognitive cost for text | 4 | Reported |
| P04-2-05 | S3 | Explanation display (LSAT) | Narrative explanations that justify a candidate answer in natural language | Unclear how inline highlights could communicate logical constructs (e.g., contradiction) | 4 | Reported |
| P04-2-06 | S1 | Pilot AI and explanations | Logistic regression classifier; saliency scores based on feature weights learned by the linear model | None given | 4 | Reported |
| P04-2-07 | S3 | Sentiment training data | Labels binarized; 80/20 train/test split; class imbalance removed from the train split by oversampling the minority class; training set further split to create a validation set | None given | 5 | Reported |
| P04-2-08 | S3 | Sentiment AI model | Fine-tuned RoBERTa-based text classifier from AllenNLP per dataset; hyper-parameter selection on validation set | None given | 5 | Reported |
| P04-2-09 | S3 | Sentiment instance selection | 50 examples per domain selected from the test set: "50 unambiguous examples so that the AI's accuracy was 84% (i.e., comparable to human accuracy), with equal false positive and false negative rates" | Filtering for unambiguity was "for keeping the task objective: If the ground-truth answer was unclear, one cannot compute or compare the accuracy of decisions"; 84% chosen to be comparable to unassisted human accuracy (87% Beer, 85% Amzbook from pilots) | 5 | Reported |
| P04-2-10 | S3 | AI saliency explanations | LIME used to generate saliency explanations | Combination of RoBERTa and LIME was consistently ranked highest among systems tried in an explainer comparison study with human judges; details said to be in an Appendix, which is not in this 16-page copy | 5 | Reported |
| P04-2-11 | S3 | Confidence calibration | RoBERTa confidence scores were poorly calibrated; mitigated with post hoc calibration (isotonic regression) on the validation set | Poor calibration is a common issue with neural networks [28] | 5–6 | Reported |
| P04-2-12 | S3 | Adaptive threshold | Threshold = classifier's median confidence, giving 25 examples as Explain-Top-1 and 25 as Explain-Top-2. Thresholds: 89.2% (Beer), 88.9% (Amzbook). Explain-Top-2 shown for 18 correct and 7 incorrect predictions in both datasets; Explain-Top-1 for 1 incorrect and 24 correct. Threshold for LSAT not reported in the text, although Figure 5 splits LSAT examples by the adaptive threshold | Median chosen to have an equal number in each display; a better threshold could be learned but left to future work | 6, 9 | Reported |
| P04-2-13 | S3 | Expert explanations (sentiment) | One author created expert explanations by selecting one short, convincing text phrase span for each class (positive or negative) | Added to "serve as an upper bound on explanation quality" because pilot users were confused when explanations did not make intuitive sense | 5, 6 | Reported |
| P04-2-14 | S3 | LSAT AI model | RoBERTa fine-tuned on ReClor (logic-reasoning dataset with questions from standardized exams such as LSAT and GMAT), based on an open-source implementation | None given | 6 | Reported |
| P04-2-15 | S3 | LSAT instance selection | 20 examples from an LSAT prep book; verified not easily searchable online and not in the training dataset. RoBERTa achieved 65% on these, comparable to 67% human accuracy observed in the pilot | Fewer questions than sentiment because they are more time consuming and could fatigue participants (about a minute each vs about 17 seconds for Beer and Amzbook) | 6 | Reported |
| P04-2-16 | S3 | LSAT explanations | Expert explanations only: book explanations for the correct answer condensed by one author to a maximum of two sentences; for alternative choices, a logical supporting argument manually crafted for each choice in matching tone and conciseness. Experts did not determine the model predictions or uncertainties | No automated method could generate reasonable explanations (explanations rely on prior knowledge and complex reasoning) | 7 | Reported |
| P04-2-17 | S3 | Interface (sentiment) | Review in left pane, answer buttons in right pane; progress and accuracy shown; AI ("Marvin") hovers above a button and shows confidence under it; highlights coloured to match positive/negative buttons. Team (Adaptive, AI) picks multiple short phrases rather than a full sentence; Explain-Top-1 never shows the counter-argument; Team (Conf) shows no highlights | None given | 5, 6 | Reported |
| P04-2-18 | S3 | Interface (LSAT) | Progress indicator, AI recommendation and explanations for top-2 predictions; all AI information displayed on the right; confidence scaled so top-2 classes sum to 100% | AI information on the right "To discourage participants from blindly following the AI" | 6 | Reported |
| P04-2-19 | all | Explanation strategies | Explain-Top-1: explains just the predicted class by highlighting the most influential words for that class. Explain-Top-2: explains the top two predicted classes, also colour-coding and highlighting words for the other class. Adaptive: explains top-two classes only when classifier confidence is below a task- and model-specific threshold, otherwise only the top prediction | Top-1/Top-2 align with prior designs shown to be beneficial; Top-2 corresponds to Wang et al.'s suggestion to explain "multiple outcomes". Adaptive: pilot indicated Top-2 more beneficial when the classifier erred but not otherwise, and mistakes correlate with low confidence [32] | 4, 5 | Reported |

## 3. Conditions

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-3-01 | S1 | Pilot conditions | Three conditions: model prediction and confidence only; Explain-Top-1; Explain-Top-2 (all AI source, Beer only) | Strategies align with prior work | 4 | Reported |
| P04-3-02 | S1 | Pilot design | Between-subject, 50 workers per condition | None given | 4 | Reported |
| P04-3-03 | S3 | Baseline conditions | Two baselines for both domains: unassisted users (Human) and AI assistance that shows the AI's recommendation and confidence but no explanation (Team (Conf)) | Team (Conf) "serves as a stronger and broadly acknowledged baseline than the alternative, i.e., displaying AI's recommendation without confidence": most ML models generate confidence scores that correlate with the model's likelihood to err [32]; displaying uncertainty can help users make more optimal decisions. Hence the focus on whether explanations add value when shown alongside confidence | 5 | Reported |
| P04-3-04 | S3 | Baseline not used | Recommendation without confidence was not run as a condition | See P04-3-03 | 5 | Reported |
| P04-3-05 | S3 | AI-alone reference | AI accuracy (84% sentiment, 65% LSAT on study items) used as the AI-alone reference for complementary performance; shown as "AI accuracy" line and "Complementary zone" in Figure 4A | None given | 5, 6, 8 | Reported |
| P04-3-06 | S3 | Explanation conditions | Named Team (Strategy, Source). Sentiment: Team (Explain-Top-1, AI), Team (Explain-Top-2, AI), Team (Adaptive, AI), Team (Adaptive, Expert). LSAT: Team (Explain-Top-1, Expert), Team (Explain-Top-2, Expert), Team (Adaptive, Expert) | Adaptive and Expert added based on pilot results (Table 2, Section 3.3) | 4, 5, 8 | Reported |
| P04-3-07 | S3 | Explanations always with confidence | All explanation conditions also show recommendation and confidence | To evaluate whether explanations provide additional value when shown alongside confidence scores | 5 | Reported |
| P04-3-08 | S3 | Between-subjects assignment | The main task "randomly assigned participants to one of our study conditions"; each dataset recruited separately | None given | 7 | Reported |
| P04-3-09 | S3 | Between-subjects design | Design is between-subjects: each participant saw one condition. The paper says "random assignment to one of our study conditions" but does not use the word "between-subjects" for the final study (only for the pilot) | Inference from random assignment to one condition | 7 | Inferred |
| P04-3-10 | S3 | Controlled factors | AI accuracy fixed at 84% for sentiment; equal false positive and false negative rates; same ordering of examples for all conditions within a dataset; explanation source held to expert for LSAT | Comparable accuracy enlarges zone of complementarity; humans could not obtain the bonus by blindly following the AI | 5, 7 | Reported |
| P04-3-11 | S3 | Timing of AI advice | All methods showed the AI's prediction (and explanation) before the human attempted to solve the problem; for LSAT, AI recommendations were on a separate pane | LSAT pane placement intended to encourage users to solve the task themselves before consulting the AI | 6, 12, 14 | Reported |
| P04-3-12 | S3 | Covariates | No covariates reported; inferred because no covariate is named in the methods or results | None given | 5–8 | Inferred (unsure) |

## 4. Participants

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-4-01 | S1 | Pilot sample | 50 workers per condition, three conditions | None given | 4 | Reported |
| P04-4-02 | S2 | Human-accuracy pilots | Footnote 6: "Again, each condition containing 50 crowd-workers. We estimated the human accuracy on all the three datasets with another 150 crowd-workers." | None given | 5 | Reported |
| P04-4-03 | S3 | Platform | Amazon Mechanical Turk | None given | 7 | Reported |
| P04-4-04 | S3 | Eligibility | Workers within the United States, prior task approval rating at least 97%, minimum 1,000 approved tasks; LSAT used the same filters | None given | 7 | Reported |
| P04-4-05 | S3 | Screening (sentiment) | Screening phase required correctly labelling four of six reviews; only those who passed proceeded | To familiarise participants with the task and verify their understanding [51] | 7 | Reported |
| P04-4-06 | S3 | Screening (LSAT) | Two screening questions; both had to be answered correctly | Stricter requirement to avoid low-quality workers who might cheat, observed more for this task in pilots | 7 | Reported |
| P04-4-07 | S3 | Exclusions (sentiment) | Removed data from participants whose median labelling time was less than 2 seconds or who assigned the same label to all examples | To ensure data quality | 7 | Reported |
| P04-4-08 | S3 | Exclusions (LSAT) | Post hoc removal of participants whose median response time was less than three seconds | None given beyond "very similar procedure" | 7 | Reported |
| P04-4-09 | S3 | Numbers recruited and retained (sentiment) | Recruited 566 (Beer) and 552 (Amzbook); in both, 84% passed screening and post-filtering; around 100 participants per condition (93 to 101 due to filtering) | None given | 7 | Reported |
| P04-4-10 | S3 | Numbers recruited and retained (LSAT) | 508 crowd workers participated, 35% of whom passed the screening and completed the main task, "resulting in a total of 100 participants per condition". 35% of 508 is about 178, which is fewer than 100 per condition across the 4 or 5 LSAT conditions; the paper does not reconcile this (inconsistency is arithmetic from figures on the same page) | None given | 7 | Reported (inconsistent) (unsure) |
| P04-4-11 | S3 | Total participants | "studies with 1626 users on three tasks" (p2); "more than 1,500 participants" (p14). 566 + 552 + 508 = 1626, so (inference) the 1626 figure appears to equal the number recruited before screening and filtering | None given | 2, 7, 14 | Inferred |
| P04-4-12 | S3 | Human-condition sample | Whether the Human (unassisted) condition participants are among the counts above or recruited separately is not stated; Figure 4 caption says around 100 participants per condition | None given | 7, 8 | Inferred (unsure) |
| P04-4-13 | S3 | Payment (sentiment) | Base pay $0.50; performance bonus $0.05 for every correct decision plus an extra $0.50 if total accuracy exceeded 90% or $1.00 if it exceeded 95%; fixed bonus $0.25 for completing the survey. Average 13 minutes, average payment $3.35 (equivalent hourly wage $15.77) | Bonuses intended to motivate workers to strive for performance in the complementary zone and improve over AI-only performance [33]; since AI performance fixed at 84%, humans could not obtain the bonus by blindly following the AI | 7 | Reported |
| P04-4-14 | S3 | Payment (LSAT) | Base pay $0.50; $0.30 for each correct answer in the main task; fixed $0.25 for exit survey; additional $1.00, $2.00 and $3.00 for overall accuracy of 30%, 50% and 85%. Average 16 minutes, average payment $6.30 (hourly wage $23.34) | To motivate workers to answer more questions correctly and perform their best | 7 | Reported |
| P04-4-15 | S3 | Sample size justification | No power analysis or other justification for about 100 per condition (inferred from its absence in the methods) | None given | 7 | Inferred |
| P04-4-16 | S1, S2 | Pilot eligibility and payment | Not reported (inferred from its absence in Sections 3.2 and 4.2) | None given | 4, 5 | Inferred |

## 5. Measurement and data collection

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-5-01 | S3 | Procedure step 1 | Landing page explained the payment scheme; task presented; dataset-specific examples shown | None given | 7 | Reported |
| P04-5-02 | S3 | Procedure step 2 (screening/training) | Screening phase: correctly label four of six reviews (LSAT: two questions, both correct) | To familiarise participants with the task and verify understanding | 7 | Reported |
| P04-5-03 | S3 | Procedure step 3 (main task) | Random assignment to condition; condition-specific instructions including meaning and positioning of AI prediction, confidence and explanations; all 50 study samples labelled one by one (LSAT: 20 questions) | None given | 6, 7 | Reported |
| P04-5-04 | S3 | Trial order | For a given dataset, all conditions used the same ordering of examples | None given | 7 | Reported |
| P04-5-05 | S3 | Feedback | Immediate feedback on correctness after each round; interface shows progress and accuracy (sentiment: "#Correct Labels"; LSAT: "Your accuracy (so far)") | None given | 6, 7 | Reported |
| P04-5-06 | S3 | Procedure step 4 (survey) | Post-task survey: whether model assistance was helpful, rating of usefulness of explanations (if present), and strategy for using model assistance | None given | 7 | Reported |
| P04-5-07 | S3 | Team performance | Accuracy of final decision per domain and condition; reported as average accuracy with 95% confidence interval | See P04-1-04 | 7, 8 | Reported |
| P04-5-08 | S3 | Split accuracy | Team performance split by whether the AI recommendation was correct or incorrect (Figure 4B) | To examine the effect of explanations by AI correctness | 8 | Reported |
| P04-5-09 | S3 | Human-AI agreement | "Relative agreement rates between humans and AI (i.e., does the final human decision match the AI's suggestion?)", split by whether AI confidence exceeded the adaptive threshold (Figure 5) | Effects of Adaptive explanations clearer in agreement than in team performance | 8, 9 | Reported |
| P04-5-10 | S3 | Example difficulty | Average accuracy of unassisted users per study example, binned, overlaid with whether the AI recommendation was correct (Figure 6) | To understand how differences in expertise between human and AI affect team performance | 9, 10 | Reported |
| P04-5-11 | S3 | Likert items | Two survey questions with categorical ratings (Strongly disagree to Strongly agree): (A) "AI's assistance (e.g., the information it displayed) helped me solve the task", (B) "AI's explanations in particular helped me solve the task." | None given | 10, 11 | Reported |
| P04-5-12 | S3 | Open-ended collaboration response | Responses to "Describe how you used the information Marvin (the AI) provided." | To understand how users collaborated with the AI in different tasks | 11 | Reported |
| P04-5-13 | S3 | Qualitative coding | Two annotators independently read a subset to identify emergent codes; codebook created via discussion (Table 3). For each team condition and dataset, coded a sample of 30 random responses: 28 unique and 2 overlapping between annotators. Final analysis used 409 unique responses after removing 11 of poor quality | Overlap allowed computing inter-annotator agreement | 11 | Reported |
| P04-5-14 | S3 | Inter-annotator agreement | Cohen's κ and raw overlap: average 𝜇 (𝜅) = 0.71, 𝜎 (𝜅) = 0.18; average agreement 93% ± 6.5% | None given | 12 | Reported |
| P04-5-15 | S3 | Codebook categories | Overall Collaboration Approach (mutually exclusive): Mostly Follow AI, AI as Prior Guide, AI as Post Check, Mostly Ignore AI. Usage of Explanation (can overlap): Used Expl., Speed Read, Validate AI. Usage of Confidence: Used Conf., Conf. Threshold. Others: Fall Back to AI, Updated Strategy | None given | 12 | Reported |
| P04-5-16 | S3 | Number of coded responses | 14 team-condition-by-dataset cells (5 Beer, 5 Amzbook, 4 LSAT) × 30 = 420; minus 11 removed = 409, consistent with the reported figure (inference computed from counts given) | None given | 8, 11 | Inferred |
| P04-5-17 | S1 | Pilot measures | Aggregated team accuracy; accuracy when recommendation correct vs incorrect; participant comments on explanation quality | None given | 4, 5 | Reported |
| P04-5-18 | S3 | Response time | Median labelling/response time used for exclusions; average completion time reported (13 min sentiment; 16 min LSAT; LSAT questions about a minute vs about 17 seconds for Beer and Amzbook) | Exclusions for data quality | 6, 7 | Reported |

## 6. Analysis

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-6-01 | S3 | Test for team performance | "We tested the significance of our results using Student's T-tests with Bonferroni correction." The reported statistics are given as z values (e.g., 𝑧=0.85, 𝑝=.40). Version 1: t-tests (p7); version 2: statistics labelled 𝑧 (p7–8) | None given | 7, 8 | Reported (inconsistent) |
| P04-6-02 | S3 | Multiple comparisons | Bonferroni correction; number of comparisons in the family not stated | None given | 7 | Reported |
| P04-6-03 | S3 | Comparisons made | Explain-Top-1 vs Explain-Top-2 (H1); Team (Conf) vs Team (Explain-Top-1) (H2); Team (Adaptive, AI) vs Team (Conf) and, for LSAT, Team (Adaptive, Expert) vs Team (Conf) (H3); Team (Adaptive, Expert) vs Team (Adaptive, AI) (H4) | Correspond to hypotheses H1–H4 | 7, 8 | Reported |
| P04-6-04 | S3 | Complementarity check | Team accuracy compared descriptively with AI accuracy and unassisted human accuracy (e.g., Beer Team (Conf) 0.89 ± 0.05 vs AI 0.84 vs human 0.82 ± 0.09); relative gains given for Amzbook and LSAT. No test reported for team vs AI | None given | 7 | Reported |
| P04-6-05 | S3 | Unit of analysis | Not stated explicitly. Figure 4 reports average accuracy with 95% confidence interval per condition, with around 100 participants per condition; this suggests (inference) per-participant accuracy averaged per condition | None given | 8 | Inferred (unsure) |
| P04-6-06 | S3 | Repeated trials | Handling of the 50 (or 20) repeated trials per participant not described (inferred from its absence in Sections 4.3 and 5.1) | None given | 7, 8 | Inferred |
| P04-6-07 | S3 | Subjective ratings | No statistical significance analysis on Likert ratings; percentages reported descriptively | Footnote 9: "Since we did not pre-register hypotheses for the subjective ratings and only analyzed them post-hoc, we do not perform/claim statistical significant analysis on these metrics." | 11 | Reported |
| P04-6-08 | S3 | Agreement and split analyses | Agreement (Figure 5) and split accuracy (Figure 4B) presented descriptively with intervals; no tests reported | None given | 8, 9 | Reported |
| P04-6-09 | S3 | Qualitative analysis | Thematic coding with codebook; counts and percentages per code (Table 3, Figures 8–9) | See P04-5-13 | 11–13 | Reported |
| P04-6-10 | S3 | Assumption checks | None reported (inferred from its absence in Section 5.1) | None given | 7 | Inferred |
| P04-6-11 | S3 | Significance threshold | Not stated explicitly; differences with p from .19 to .87 described as not significant | None given | 7, 8 | Inferred (unsure) |
| P04-6-12 | S1 | Pilot analysis | Pilot reports "no significant changes or improvements in aggregated team accuracy"; test not named | None given | 4 | Reported |

## 7. Findings that matter for design

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-7-01 | S1 | Pilot null effect | No significant changes in aggregated team accuracy from either explanation type; Explain-Top-1 performed better than Explain-Top-2; explanations increased reliance even when recommendations were incorrect; effect less pronounced in Explain-Top-2; participants wanted higher-quality explanations | Top-2 presumably encouraged considering alternatives and deterred over-reliance | 4, 5 | Reported |
| P04-7-02 | S3 | Confidence baseline is complementary | Team (Conf) achieved complementary performance across tasks: Beer 𝜇 = 0.89 ± 𝜎 = 0.05 vs AI 0.84 and unassisted 0.82 ± 0.09; Amzbook and LSAT relative gains of 2.2% and 20.1% over unassisted | None given | 7 | Reported |
| P04-7-03 | S3 | All team conditions complementary | Across every dataset, all team conditions achieved complementary performance (Figure 4A) | None given | 2, 8 | Reported |
| P04-7-04 | S3 | H1 not supported | No significant difference between Explain-Top-1 and Explain-Top-2: Beer (𝑧=0.85, 𝑝=.40), Amzbook (𝑧=0.81, 𝑝=.42), LSAT (𝑧=0.42, 𝑝=.68) | None given | 7 | Reported |
| P04-7-05 | S3 | No improvement over confidence baseline (H2) | Beer Team (Conf) 0.89 ± 0.05 vs Team (Explain-Top-1, AI) 0.88 ± 0.06 (𝑧=-1.18, 𝑝=.24); Amzbook (𝑧=1.23, 𝑝=.22); LSAT (𝑧=0.427, 𝑝=.64). "we could not reject our hypothesis H2" | None given | 7 | Reported |
| P04-7-06 | S3 | Adaptive null (H3) | No significant difference between Team (Adaptive, AI) and Team (Conf): Beer (𝑧=-1.02, 𝑝=.31), Amzbook (𝑧=1.08, 𝑝=.28); Team (Adaptive, Expert) vs Team (Conf) for LSAT (𝑧=0.16, 𝑝=.87) | None given | 7, 8 | Reported |
| P04-7-07 | S3 | Expert source null (H4) | Team (Adaptive, Expert) vs Team (Adaptive, AI): Beer (𝑧=1.31, 𝑝=.19), Amzbook (𝑧=-0.78, 𝑝=.43); null not rejected for H3 or H4 | None given | 8 | Reported |
| P04-7-08 | S3 | Effect depends on AI correctness | Explaining the top prediction led to better accuracy when the AI was correct but worse when incorrect; for Beer and LSAT, Explain-Top-1 worsened performance when AI was incorrect; net change minimal | Consistent with psychology literature that explanations cause listeners to agree even when wrong [39] | 8, 14 | Reported |
| P04-7-09 | S3 | Amzbook exception | When the AI was incorrect, Explain-Top-1 on Amzbook improved performance by 5% over showing confidence, but decreased it for Beer and LSAT | Possibly most AI mistakes on Amzbook were predicted correctly by most humans, so participants learned to rely on the AI less; other confounds (nature of task) should be studied | 10, 11 | Reported |
| P04-7-10 | S3 | Adaptive changes agreement | Adaptive explanations reduced agreement with the AI on low-confidence examples below the threshold, but this was not sufficient to increase final team accuracy | Users still had to identify high-confidence mistakes (unknown unknowns) and solve the task correctly when disagreeing | 8, 9, 14 | Reported |
| P04-7-11 | S3 | Human-AI error overlap | Beer and LSAT had a significant fraction of examples the AI got right but humans struggled with; Amzbook showed less potential for synergy; AI errors on Amzbook correlated more strongly with humans' | Comparable accuracy does not guarantee complementary partners | 9, 10, 14 | Reported |
| P04-7-12 | S3 | Likert: AI usefulness | Improvements in ratings over confidence marginal; clearer for Team (Adaptive, Expert): Beer 70% vs 57% (Team (Conf)), Amzbook 65% vs 49%, LSAT 63% vs 45%; on LSAT Team (Explain-Top-2, Expert) 66% vs Team (Adaptive, Expert) 63% | Descriptive only (footnote 9) | 11 | Reported |
| P04-7-13 | S3 | Likert: explanation usefulness | Explanation usefulness rated lower than overall AI usefulness; expert Adaptive rated higher than AI Adaptive: Beer 53% vs 38%, Amzbook 50% vs 40%; preference did not translate to team performance | Consistent with Buçinca et al. [12] | 11 | Reported |
| P04-7-14 | S3 | Collaboration approaches | More than 70% partially took the AI into account (Table 3: Mostly Follow AI 23 (6%), AI as Prior Guide 190 (47%), AI as Post Check 102 (25%), Mostly Ignore AI 90 (22%)); AI as prior guide more than post-check for sentiment but not LSAT | LSAT pane placement encouraged solving first | 12, 13 | Reported |
| P04-7-15 | S3 | Ignoring AI by domain | Mostly ignored the AI: LSAT 11%, Beer 23%, Amzbook 30% | Possibly correlation differences between human and AI errors (Figure 6) | 12 | Reported |
| P04-7-16 | S3 | Confidence thresholds | Of 90 participants who mentioned using confidence, 27% reported an explicit threshold; thresholds mostly 80 to 100 (83 ± 8 Beer, 89 ± 7 Amzbook, 90 ± 0 LSAT), as low as 65; same proportion reported using confidence with or without explanations (Figure 9) | None given | 12, 13 | Reported |
| P04-7-17 | S3 | Fall back and explanation use | 13% went with the AI when unsure; among those who mentioned explanations, 27% (Beer) and 32% (Amzbook) used them to read faster; for Beer and Amzbook "a small percentage of users (17%)" used explanations to validate AI decisions vs 2% in LSAT. Table 3 lists Validate AI as 17 (5%); the denominators of the two figures are not stated | LSAT is harder and verifying explanations costlier | 12, 13 | Reported (unsure) |

## 8. Limitations and boundaries stated by the authors

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P04-8-01 | all | Single outcome dimension | Team performance evaluated only on accuracy of decisions; other metrics (e.g., speed) not explored; complementarity could be defined on multi-dimensional metrics | Other motivations for explanations not addressed | 13 | Reported |
| P04-8-02 | all | Crowdsourcing tasks | Restricted to tasks amenable to crowdsourcing; results may not generalize to high-stakes domains with expert users such as medical diagnosis | None given | 13 | Reported |
| P04-8-03 | all | User expertise | Effectiveness of explanations may depend on user expertise, not explored; would need lay and expert users or a within-subject design to measure expertise | None given | 13 | Reported |
| P04-8-04 | all | Presentation formats | Only two ways to present explanations explored (highlighting keywords and natural language arguments) | Alternative approaches may provide more benefit | 13 | Reported |
| P04-8-05 | S3 | Advice timing / anchoring | All methods showed the AI's prediction before the human attempted the task, making independent reasoning almost impossible; risks anchoring effect | Reflected in more "AI as Prior Guide" in sentiment than LSAT | 14 | Reported |
| P04-8-06 | S3 | Adaptive threshold | Threshold set at median confidence; a better threshold could be learned, left to future work; context limited to AI's confidence | None given | 5, 6 | Reported |
| P04-8-07 | S3 | Domain confounds | Differences between domains (e.g., binary classification vs choosing among multiple options) are possible confounds that should be studied | None given | 11 | Reported |
| P04-8-08 | all | Disparate skill settings | Study considers comparable human and AI accuracy; complementary performance may be possible with disparate accuracy but is harder to observe | Footnote 2 | 3 | Reported |
| P04-8-09 | S3 | Subjective measures | No statistical analysis of subjective ratings because hypotheses for them were not pre-registered | Footnote 9 | 11 | Reported |
| P04-8-10 | all | Limited scope | "Though conducted in a limited scope, our findings should help guide future work" | None given | 13 | Reported |

## 9. Reporting gaps

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |
| P04-9-01 | Sample size justification (power analysis or other reason) | No power analysis or justification for 50 per pilot condition or about 100 per final condition | 4, 5, 7 | Not reported |
| P04-9-02 | Eligibility criteria (country, language, approval rate, expertise) | United States, approval rating at least 97%, at least 1,000 approved tasks (final study; LSAT same filters). Not reported for pilots. Language not stated | 7 | Reported |
| P04-9-03 | Exclusion criteria and number excluded | Criteria: median labelling time < 2 s or same label for all items (sentiment); median response time < 3 s (LSAT); screening failure. Numbers given as percentages: 84% of 566/552 passed screening and post-filtering; 35% of 508 passed screening and completed (LSAT). LSAT figure not consistent with 100 per condition (see P04-4-10) | 7 | Reported |
| P04-9-04 | Attention or manipulation checks | Screening/gating test (4 of 6 reviews; LSAT 2 of 2 questions) before main task; no in-task attention or manipulation checks reported | 7 | Reported |
| P04-9-05 | Payment and the basis of any bonus | Base pay, per-correct bonus, accuracy-threshold bonuses, survey bonus, average pay and hourly wage reported for sentiment and LSAT | 7 | Reported |
| P04-9-06 | How condition assignment was done | "randomly assigned participants to one of our study conditions"; randomisation mechanism not described | 7 | Reported |
| P04-9-07 | Order of trials within a participant (randomised, fixed, counterbalanced) | Fixed: same ordering of examples for all conditions within a dataset | 7 | Reported |
| P04-9-08 | How task instances were selected | Sentiment: 50 unambiguous test-set examples chosen so AI accuracy was 84% with equal FP and FN rates. LSAT: 20 questions from a prep book, not easily searchable, not in training data | 5, 6 | Reported |
| P04-9-09 | AI accuracy: what was reported, and on which data | 84% on the 50 study examples (Beer, Amzbook); 65% on the 20 LSAT study examples. Pilot logistic regression accuracy not reported. Held-out test accuracy of models not reported | 4, 5, 6 | Reported |
| P04-9-10 | Whether participants were told the AI's accuracy | Per-item confidence shown; whether overall AI accuracy was stated to participants is not reported | 5, 6, 7 | Not reported |
| P04-9-11 | Training and practice trials; feedback during the task | Dataset-specific examples on landing page, screening phase, condition-specific instructions; immediate correctness feedback after each round | 6, 7 | Reported |
| P04-9-12 | Unit of analysis (trial, participant) | Not stated explicitly | 7, 8 | Not reported |
| P04-9-13 | Handling of repeated measures within participants | Not described | 7, 8 | Not reported |
| P04-9-14 | Correction for multiple comparisons | Bonferroni correction | 7 | Reported |
| P04-9-15 | Pre-registration | No pre-registration reported; footnote 9 states hypotheses for subjective ratings were not pre-registered, and says nothing about the other hypotheses | 11 | Not reported |
| P04-9-16 | Availability of data, materials or code | Footnote 1: "All the task examples and the collected experiment data are available at https://github.com/uw-hai/Complementary-Performance." Code availability not mentioned. Appendix with explainer comparison details referenced but not in this copy | 2, 5 | Reported |
| P04-9-17 | Ethics approval | No IRB or ethics approval mentioned | 1–16 | Not reported |
