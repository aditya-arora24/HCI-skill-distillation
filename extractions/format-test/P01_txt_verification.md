# Verification of P01

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 102.

| Verdict | Count |
| --- | --- |
| Correct | 101 |
| Minor | 1 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P01-3-05 | Minor | Controlled factors include "same payment in both conditions", status Reported | The task flow and reward are described once for all participants ("both condition groups receive an introduction..."; reward of 12 Cents per correct decision plus 5.83 Euro base). The paper never states explicitly that payment, sampling or training were identical across conditions; this is implied by the single description (12) | Change status to Inferred, or note that equality across conditions is implied by a single shared procedure description rather than stated |

## Important omissions

1. Trust is defined as "a belief in the integrity, benevolence, trustworthiness, and predictability of the AI advisor" (following [15, 17, 21, 49]), and the authors focus on trust in the specific AI advisor rather than in AI in general (p. 10). The extraction gives the items but not the construct definition or level of trust targeted.
2. RAIR and RSR results are reported with standard errors of about ±3 pp per condition (Fig. 6 and text, p. 14); the extraction gives the means only.
3. The authors argue the RAIR gain is not simply a result of relying more often on AI, because that would also have lowered RSR significantly (p. 14); this is the interpretive basis for treating the two AoR dimensions separately in analysis.
4. The paper explains why the initial human decision matters: without it one cannot tell whether a final wrong decision is due to over-reliance or to human and AI both being wrong, and most prior work (except [9], which measures only over-reliance) neglected it (p. 16, footnote 5).
5. The authors propose a future extension: measure learned knowledge as a mediator by having participants solve a few instances alone before and after working with the AI, interpreting the performance improvement as learned knowledge (p. 18).
