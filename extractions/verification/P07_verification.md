# Verification of P07

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 114.

| Verdict | Count |
| --- | --- |
| Correct | 109 |
| Minor | 4 |
| Wrong | 1 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P07-7-11 | Wrong | Low accuracy group (63): 46 over (73.0%), "6 accurate, 11 under". | "while only 6 participants and 11 participants showed underestimation of their performance and demonstrated accurate self-assessment, respectively" (p. 12) | Low accuracy group: 46 overestimated, 6 underestimated, 11 accurate. |
| P07-7-05 | Minor | No difference between XAI and non-XAI in batch 1, "nor within self-assessment groups". | Overall null across XAI vs non-XAI; for the within-group comparison the paper only states "No significant effects were found ... for participants with overestimated self-assessment" (p. 11). Results for under- and accurate groups are not reported. | Overall null in batch 1; within groups a null is reported only for overestimators. |
| P07-6-04 | Minor | Reason: "Batch 1 not affected by the tutorial." | Section 5.2.1 gives no reason for using batch 1 metrics; it only says "the performance metrics are calculated based on the first batch of tasks (i.e., 6 tasks)" (p. 10). The "not affected by the tutorial intervention" wording is the reason given for the H4 analysis (p. 12). | Reason: None given (the batch 1 restriction is implied by the design, not stated as a reason for H1). |
| P07-2-07 | Minor | Reason: "None given (k = 5 'to highlight the most important logic units')". | The paper gives a reason for the method: "Following this interpretability design [of LogiFormer], we also relied on the self-attention matrix A ..." (p. 5). | Reason: follows LogiFormer's interpretability design; k = 5 "to highlight the most important logic units". |
| P07-1-08 | Minor | Constructs; reason "None given". | Reasons are given for the measures: Agreement/Switch Fraction "commonly used in the literature" [83, 87]; appropriate reliance restricted to initial disagreement because agreement cases "do not clearly signal reliance"; TiA "a validated instrument to measure (subjective) trust" (p. 8). | Reason: as given per measure on p. 8 (see P07-5-05 to 5-17). |

## Important omissions

1. Covariate distributions in the final sample: ATI M = 3.73, SD = 0.99 (6-point); TiA-Propensity to Trust M = 2.95, SD = 0.60 (5-point) (pp. 9-10).
2. For H2 the authors also ran a Kruskal-Wallis H-test among the 87 tutorial participants on whether the presence of explanations amplified the tutorial's calibration of self-assessment; no significant result (p. 11). The extraction records only the explanation test on reliance/performance improvement (P07-6-08).
3. The Spearman results are also reported as shared variance: self-assessment change accounted for 59.3% of improved Accuracy, 55.5% of Accuracy-wid, 32.0% of RAIR and 12.9% of RSR among overestimators, and 26.2% / 14.8% of decreased Accuracy / Accuracy-wid among underestimators (p. 12).
