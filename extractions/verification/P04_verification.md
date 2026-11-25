# Verification of P04

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 151.

| Verdict | Count |
| --- | --- |
| Correct | 148 |
| Minor | 3 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P04-3-09 | Minor | The paper says "random assignment to one of our study conditions" | "The main task randomly assigned participants to one of our study conditions" (p7). The quoted wording is not verbatim. The rest of the row is right: "between-subject" is used only for the pilot (p4), and p12 mentions a within-subject design only as a possible future alternative | Quote verbatim: "randomly assigned participants to one of our study conditions" |
| P04-3-10 | Minor | Reason: "humans could not obtain the bonus by blindly following the AI" given as a reason for the controlled factors | The sentence explains the bonus scheme: "Since we fixed the AI performance at 84%, humans could not obtain the bonus by blindly following the AI's recommendations" (p7). The paper does not give it as a reason for controlling AI accuracy, false-positive/false-negative balance or item order. The row also leaves out that LSAT AI accuracy was controlled through item selection (65% versus 67% human, p6) | Reason: comparable accuracy enlarges the zone of complementarity (p2, p3). Move the bonus point to the payment rows. Add the LSAT 65% versus 67% control |
| P04-5-08 | Minor | Reason: "To examine the effect of explanations by AI correctness" | The paper gives no stated purpose of this form. The split is introduced as a "further analysis [that] may point a way forward by combining the strengths of Explain-Top-1 and Explain-Top-2" (p8) | Use the paper's framing or mark the reason as inferred |

Note on pages: from PDF page 10 onward, many page references are one page too high. Examples: footnote 9, Section 5.2 and the start of Section 5.3 are on p10, not p11. Table 3 and the kappa values are on p11, not p12. Section 6.1 is on p12, not p13. The anchoring discussion is on p13, not p14. All of these are within one page, so they were not counted as errors.

## Important omissions

1. Table 1 (p4) is the authors' baseline evidence for prior work: human-alone, AI-alone and team scores for eight studies, none of them complementary. The table also states its selection rule: "For papers with multiple domains or experiments, we took one sample with the most comparable human and AI performance." This matters directly for the supervisors' note on selecting baselines.
2. The authors criticise prior work for not using simple baselines. Bilgic & Mooney "did not compare explanations against simple baselines, such as showing the book title or the system confidence (rating)" (p3). They also name incentives, explanation format and whether AI uncertainty was displayed as collaboration factors that shape the result (p3).
3. The final-study unassisted Beer accuracy (0.82 ± 0.09, p7) is below the pilot estimate of 87% (p5) that was used to set AI accuracy at 84%. Measured against the final study, the AI was therefore slightly more accurate than unassisted humans on Beer. The extraction reports both numbers but never sets them side by side.
4. Alternative advice-timing designs suggested for future studies (p13): show the AI's prediction only after the human's first answer, have the AI explain only when it disagrees (the Update and Feedback methods of Green & Chen), use slower or delayed AI, or use evidence-only agents. The paper notes a trade-off between speed, accuracy and independence (p13 to p14).
5. Uncertainty is reported in two different ways. Figure 4 shows 95% confidence intervals (p8), while the text reports team accuracy as μ ± σ, for example "𝜇 = 0.89 ± 𝜎 = 0.05" (p7). The paper also does not report the size of any effect beyond the z and p values.
