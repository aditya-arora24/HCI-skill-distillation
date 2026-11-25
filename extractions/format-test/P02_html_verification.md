# Verification of P02

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 109.

| Verdict | Count |
| --- | --- |
| Correct | 103 |
| Minor | 5 |
| Wrong | 1 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P02-2-05 | Minor | AI model type: model type not named; status Reported | Only "ML models are trained based on a sample of the dataset"; the prediction model's type is never named (p. 3, Sec. 3.1.2) | Content right; status should be Not reported |
| P02-3-09 | Minor | S2 assignment not described; status Reported | Sec. 4.1 gives only the number and demographics of the 9 participants; nothing on how they were recruited or assigned relative to Exp. 1 (p. 7) | Content right; status should be Not reported. The parenthetical "(separate recruitment, not randomised together with S1 conditions)" is not stated by the paper and should be marked as the extractor's inference |
| P02-4-05 | Minor | No eligibility criteria, exclusions or attention checks described; status Reported | Nothing on these in Sec. 3.1.1 or 3.1.4 (pp. 3-4) | Content right; status should be Not reported (consistent with P02-9-02 to 9-04) |
| P02-6-07 | Minor | No alpha level stated; "p-values reported exactly"; status Reported | Most p-values are exact, but several are given as inequalities, e.g. "p < .001" (pp. 5-7) | Say "p-values mostly exact, some reported as p < .001"; status for alpha level should be Not reported |
| P02-6-09 | Minor | Assumption checks: none described; status Reported | No assumption checks mentioned (pp. 5-7) | Content right; status should be Not reported |
| P02-8-07 | Wrong | Drawbacks of confidence scores; reason "None given" | Authors give a reason for the third drawback: confidence scores alone may be insufficient to foster a good mental model "since it would require people to extract explicit knowledge from repeated experience" (pp. 8-9, Sec. 5.1); calibration problem is referenced to [23] | Reason: building a mental model from confidence scores would require people to extract explicit knowledge from repeated experience |

## Important omissions

1. The contrast case that motivates the design: in Lai and Tan's task the AI reached 87% against 51% for humans, so any feature showing the AI's advantage would raise trust and accuracy by default (p. 3, Sec. 2); the authors also state humans there were worse than the AI by 37% (p. 6, Sec. 3.2.2). The extraction mentions Lai and Tan but not these figures.
2. Human vs. AI accuracy by confidence bin (Figure 6): humans were less accurate than the AI at every confidence level, with a smaller gap at low confidence; this is the evidence for aligned uncertainty (p. 7, Sec. 3.2.2 / Figure 6). P02-7-07 states the conclusion but not that it rests on per-bin accuracy differences.
3. Explanation examples for low-confidence cases (Figure 11): marital status appeared as the main reason for higher income regardless of prediction confidence, so explanations looked sensible even when the model was uncertain; in theory confidence could be read off by summing positive and negative contributions (p. 9, Sec. 5.3).
4. Agreement trials in with-prediction conditions were counted automatically as final decisions, which is why switch percentage is computed only over disagreement trials; the extraction gives this rule in P02-5-03 but does not note that agreement percentage therefore includes these automatic trials (p. 5, Sec. 3.2.1).
5. Exp. 2 analysis note: the confidence-condition statistics differ from Figure 3 because only full-model, with-prediction data were used (p. 7, Sec. 4.2.1).
