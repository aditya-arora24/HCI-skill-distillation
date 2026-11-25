# Verification of P02

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 119.

| Verdict | Count |
| --- | --- |
| Correct | 113 |
| Minor | 6 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| S1 / AI behaviour | Minor | "full model (8 features) or partial model without marital status (83% vs 84% accuracy ...)", which reads as full = 83%, partial = 84% | "the accuracy of the partial model (83%) was only slightly less than that of the full model (84%)" (p. 4) | Write "full model 84%, partial model 83%" or reverse the order of the percentages |
| P02-2-06 | Minor | Algorithm of the advice models not named; status Reported | The paper says only "ML models are trained"; the GBDT is named only for feature selection (p. 3) | Content is right; status should be Not reported |
| P02-3-05 | Minor | "Full model vs. partial model ... (83% vs 84% accuracy)", which reads as full = 83% | Partial 83%, full 84% (p. 4) | Write "full 84% vs partial 83%" |
| P02-3-08 | Minor | Pay, 20 training trials, 40 task trials, countdown and chance column "were the same across conditions"; status Reported | The paper describes these elements once for the whole experiment but does not state they were held constant across conditions; training feedback differed (confidence shown only in with-confidence conditions) (pp. 3-5) | Status should be Inferred; note that training-trial feedback differed by confidence condition |
| P02-4-07 | Minor | Eligibility, exclusions, attention checks: "None described"; status Reported | Nothing reported on these (pp. 3-5) | Status should be Not reported |
| P02-6-10 | Minor | No threshold, correction (other than Tukey), assumption checks or effect sizes; status Reported | Nothing reported on these (pp. 5-8) | Status should be Not reported |

## Important omissions

1. The chance values show probabilities conditioned on single attributes only, so participants still had to learn to combine them into a prediction based on all attributes (p. 4). This matters for judging how much domain knowledge the chance column gave participants.
