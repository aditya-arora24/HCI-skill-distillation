# Verification of P01

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 108.

| Verdict | Count |
| --- | --- |
| Correct | 104 |
| Minor | 4 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P01-4-03 | Minor | Eligibility: "No eligibility criteria ... are reported"; status Reported | No eligibility criteria are given; only the platform is named (p. 12) | Status should be Not reported (consistent with P01-9-02) |
| P01-5-05 | Minor | Trial order: "The order in which the 16 reviews were presented is not reported"; status Reported | The paper does not state the order of the 16 reviews (p. 11–12) | Status should be Not reported (consistent with P01-9-07) |
| P01-6-11 | Minor | Multiple comparisons: "No correction for multiple comparisons is described"; status Reported | No correction is described (p. 13–16) | Status should be Not reported (consistent with P01-9-14) |
| P01-8-02 | Minor | Reason quoted as: authors "deliberately chose the most modern form of explanation to maximize the impact" | "we have deliberately chosen the most modern form of explanation to maximize the impact of our results" (p. 17) | Quote verbatim: "deliberately chosen the most modern form of explanation to maximize the impact of our results" |

## Important omissions

1. RAIR and RSR are reported with standard errors of about ±3 pp per condition (Fig. 6 and text), which gives the precision of the main AoR estimates (p. 14).
2. When the CTP condition (eq. 6) is not met, the paper gives a fallback rule: if the human performs worse than the AI and has low RSR and RAIR, always favour the AI advice; if the human performs better on average, the AI should not be used from a performance perspective (p. 17).
3. Suggested measurement for future work: measure learned knowledge by having humans do some task instances alone before and after working with the AI, and read the performance improvement as learned knowledge (a candidate added mediator for RAIR) (p. 18).
4. Table 1 lists the AR metrics used in prior XAI studies (accuracy on correct/incorrect advice, ratio of reliance on correct/incorrect advice) and their effects, which shows the alternatives to AoR a designer could choose (p. 4).
