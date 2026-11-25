# Verification of P05

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 109.

| Verdict | Count |
| --- | --- |
| Correct | 102 |
| Minor | 7 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P05-1-05 | Minor | Reason for H1A: "Explanations will not reduce overreliance when the reduction of cost in engaging with the task is small (e.g., easy task)" | That sentence is the rationale for the explanation-vs-prediction hypotheses (H1B in particular). H1A compares easy vs medium within the prediction-only condition; the paper gives no specific a priori reason for it in 5.2, and the cost-based explanation (harder task raises the cost of engaging while relying on the AI does not) appears only after the results in 5.6 (129:13, 129:14) | Reason: "None given specifically in 5.2; post hoc explanation in 5.6: an increase in task difficulty increases the cost of engaging, while relying on the AI does not incur the same cost" (129:14) |
| P05-7-02 | Minor | "Figure 7a shows overreliance near 0% in both easy conditions, consistent with a floor." Status Reported | Figure 7a does show easy-task overreliance of roughly 2% in both conditions (129:14), but the paper never mentions a floor effect for Study 1; "consistent with a floor" is the extractor's interpretation | Keep the figure reading but mark it as Inferred (read from figure), and drop or flag "consistent with a floor" as the extractor's interpretation |
| P05-3-08 | Minor | Status: Inferred (absence) | Paper gives no assignment procedure for Study 1 (129:12-129:14); the same item is marked "Not reported" in P05-9-06 | Status: Not reported |
| P05-4-06 | Minor | Status: Inferred (absence) | No attention check is described (129:11-129:14); P05-9-04 marks it Not reported | Status: Not reported |
| P05-5-13 | Minor | Status: Inferred | No time or effort measure is listed in 4.5 (129:12) | Status: Not reported |
| P05-6-11 | Minor | Status: Inferred (absence of these details in the text) | Likelihood, priors, fitting software and convergence checks are not given (129:14, 129:37) | Status: Not reported |
| P05-6-12 | Minor | Status: Inferred (absence in text) | No multiple-comparison correction is mentioned (129:14, 129:37); P05-9-14 marks it Not reported | Status: Not reported |

## Important omissions

1. Reliance taxonomy (129:2, Fig. 1): overreliance is one cell of a 2x2. "Appropriate reliance" means accepting a correct AI prediction or correcting an incorrect one, and "underreliance" means failing to accept a correct prediction. Study 1 analyses only the overreliance cell, so only the AI-incorrect trials (6 of 30 test trials in the easy/medium configuration) count towards the main measure.
2. Values in Figure 7 beyond the hard-task overreliance (129:14): medium-task overreliance is about 22% (prediction) vs about 13% (explanation). The paper reports this difference as not notable. Accuracy is about 99% (easy, both conditions), 92% vs 94% (medium) and 72% vs 86% (hard). These values are read from the figure. The extraction gives no accuracy levels at all.
3. Study 1 data were reused as comparison groups in later studies (129:17, 129:19): the 170 highlight-explanation participants from Study 1 make up the highlight condition of Study 2. In Study 3, the hard-task prediction and highlight groups (N = 85 each) come from Studies 1 and 2. This matters for anyone interpreting or replicating the Study 1 samples.
