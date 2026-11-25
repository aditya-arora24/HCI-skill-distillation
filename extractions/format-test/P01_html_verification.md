# Verification of P01

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 106.

| Verdict | Count |
| --- | --- |
| Correct | 100 |
| Minor | 6 |
| Wrong | 0 |
| Unverifiable | 0 |

Note: the extraction was made from the HTML version and cites section numbers instead of pages. Section references were accepted as locations; PDF page numbers are given below for reference.

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P01-4-02 | Minor | No eligibility criteria reported; status "Reported" | Only the platform Prolific.co is named; no eligibility criteria are given (Sec. 5.2, p. 12) | Content right, but the row records an absence: status should be "Not reported", as in P01-9-02 |
| P01-4-09 | Minor | Whether the bonus counts initial, final or both decisions is not stated; status "Reported" | "for every correct decision, they get an additional 12 Cents"; the basis is not specified (Sec. 5.2 Reward, p. 12) | Content right; status should be "Not reported" for the unspecified detail |
| P01-5-06 | Minor | Order of the 16 reviews not reported; status "Reported" | No statement on trial order (Sec. 5.2, pp. 11-12) | Status should be "Not reported", as in P01-9-07 |
| P01-5-11 | Minor | Eq. 1 and 2 sum from i=0 to N, Eq. 5 from i=1 to 16; status "Reported (unsure)" | Content matches Eq. 1, 2 and 5 (Sec. 3.2, p. 7; Sec. 5.3, p. 13) | "Reported (unsure)" is not one of the allowed statuses; use "Reported (inconsistent)" (index range inconsistent with a task of N instances) |
| P01-6-11 | Minor | No correction for multiple comparisons; status "Reported" | No correction mentioned anywhere in Sec. 6 (pp. 13-16) | Status should be "Not reported", as in P01-9-14 |
| P01-6-12 | Minor | t-tests "after controlling for normality" vs several variables deviating from normality; status "Reported (unsure)" | Both statements are in the paper (Sec. 6.1, p. 13; Sec. 6.3, p. 15) | "Reported (unsure)" is not an allowed status; use "Reported (inconsistent)" or "Reported" with a note that it is unclear what "controlling for normality" means given the non-normal variables |

## Important omissions

1. Results of the SEM pre-checks: the authors report no missing data and no outliers, not only that the checks were run (Sec. 6.3, p. 15). P01-6-05 lists the checks but not their outcomes.
2. Fallback rule when the CTP condition (Eq. 6) is not met: AR then depends on human versus AI performance; if the human is worse than the AI and has low RSR and RAIR, AI advice should always be followed; if the human is better on average, the AI should not be used (Sec. 7, p. 17).
3. Proposed way to measure knowledge gain as a further mediator: have participants solve a few task instances alone before and after working with the AI and treat the performance improvement as learned knowledge (Sec. 7 Future Work, p. 18).
4. The authors' critique of the common reliance measure (percentage of reliance on correct advice and of non-reliance on incorrect advice): it cannot tell real discrimination from simple agreement between human and AI, which is why the initial decision is needed (Sec. 3.2, pp. 5-6). P01-3-06 gives only part of this reasoning.
