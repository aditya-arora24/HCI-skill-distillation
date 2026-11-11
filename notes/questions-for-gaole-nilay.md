# Questions for Gaole and Nilay

## Process

1. Which agent environment do you prefer for runs: Claude Code with native skills, or anything I have access to?
2. Where should I share work: this GitHub repo (and if so, which accounts to add), a shared drive, or a document?
3. How often should we check in, and what would you like to see first?

## Scope of the skill

4. Should the skill cover only the measurement protocol, or also the instance-selection strategy that keeps the denominators workable?
5. For multi-class tasks, should the skill propose a way to handle cases where the final decision differs from both the initial decision and the advice, or flag it for researcher judgment?
6. How should guidance be labelled when it comes from a later paper that critiques or extends Schemmer et al.?
7. Should we fold other papers into this same skill (for example Buçinca et al. on cognitive forcing, which also uses a sequential setup), or keep one skill per paper for now?

## Next step

8. Once this first cycle is reviewed, which paper or skill should come next?

## Issues in the paper to resolve or confirm

Settle these against the PDF first (see the end of `evidence/schemmer2023_checked.md`), and keep only those that still stand. Pages are arXiv v3.

1. Exclusion reason: "manipulation check" (p. 12) vs "attention check" (p. 15).
2. Change in self-confidence: the text says explanations increased it (p. 13), but Table 3 shows control 0.19 vs feature importance 0.06 (p. 14). Eq. 5 is a sum; the table values look like means.
3. RAIR is p = 0.05 in the t-test and supported only at p < 0.1 in the SEM.
4. "Explanations improve overall performance" (p. 14) vs "CTP not reached" (p. 15): two different comparisons.
5. Partial mediation is claimed without a formal indirect-effect test (p. 16).
6. How participants with zero CA or zero IA trials were handled is not reported.
7. Whether all participants saw the same 16 reviews, and in what order, is not reported.
8. AI accuracy is 86% overall but 50% on the study items, because of the sampling.
