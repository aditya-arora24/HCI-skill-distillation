| Design | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | C9 | C10 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 19 |
| D2 | 2 | 2 | 1 | 2 | 1 | 2 | 2 | 1 | 1 | 2 | 16 |
| D3 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 1 | 2 | 19 |
| D4 | 2 | 2 | 1 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 18 |
| D5 | 2 | 2 | 1 | 2 | 1 | 2 | 1 | 1 | 1 | 2 | 15 |
| D6 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 20 |

### D1
Strengths: A within-subjects 2x2 with a stated Williams Latin square, an explicit expected-cost rule that makes ground truth computable, uncertainty that replaces cues rather than adding them, trust measured per block, and trial-level GLMMs with Holm correction and TOST for null claims.
Weaknesses: The power calculation (f = 0.15 for a generic within-subject contrast) does not match the GLMM on small trial subsets, so it relies on a later simr check. The pilot targets (45-85% item accuracy against 60-75% overall) are slightly inconsistent, and the 45-minute, 48-trial session risks fatigue.

### D2
Strengths: A clean between-subjects 2x2 with fixed AI accuracy and error positions, clear formulas for agreement, switch, RAIR and RSR, and a trust trajectory alongside the post-task scale.
Weaknesses: High complexity raises the option count from 3 to 6, which changes chance agreement and confounds the complexity contrast. The "published" utility function is unspecified and only paraphrased to participants, so correctness may not be reachable. The primary analysis is participant-level ANCOVA on ratios built from 3 AI-error trials, with no handling of zero denominators.

### D3
Strengths: Four options and a fixed best-to-second-best gap in every cell, a scoring rule shown to participants with stated consequences for probabilistic attributes, sample size driven by the limiting outcome (trust, N = 360), trial-level GLMMs for reliance, and an initial-accuracy robustness covariate.
Weaknesses: The pilot is thin (40 people across 120 pooled scenarios, with allocation unspecified), so per-scenario accuracy screening is unreliable. Trust dynamics rest on a single mid-task item.

### D4
Strengths: A sound between-subjects design with trial-level mixed models for reliance and appropriateness (avoiding zero-denominator loss), a believability check, a margin rule for ground truth, and well-argued threats.
Weaknesses: The option count changes with complexity (3 against 6), confounding the complexity contrast with chance agreement. It does not say how probabilistic attributes (on-time rate, rain chance) convert into the weighted score, so the expected-score ground truth is underspecified. The AI is also described deceptively as "trained on past bookings".

### D5
Strengths: Realistic probabilistic attributes, per-trial feedback justified for trust calibration, a two-time trust trajectory, and a clear list of exclusions and threats.
Weaknesses: Defining high-uncertainty ground truth by a sampled realised outcome makes 25% of answers unknowable and changes what an AI "error" means across uncertainty levels. Plan count (2 against 4) and time limits differ by complexity. The main analysis is participant-level ANOVA on ratios from 4 error trials, and manipulation checks use simple t-tests.

### D6
Strengths: A within-subjects 2x2 with a Latin square and a first-block between-subjects robustness check, a constant option count, ground truth defined objectively in both uncertainty levels, and an explicit simulation-based power analysis for the weakest test (N = 280). Trial-level GLMMs use primary and secondary error control.
Weaknesses: Instance selection spans pilot accuracy without floor or ceiling bounds. With only 3 wrong-advice trials per cell and a 55-minute session, fatigue is handled only by position terms.

### Ranking
D6, D1, D3, D4, D2, D5. The top designs hold the option count and ground-truth definition constant across cells and analyse sparse reliance trials with trial-level mixed models backed by explicit power reasoning. The bottom designs confound complexity with option count, leave ground truth underspecified or outcome-dependent, and rely on noisy participant-level ratios.
