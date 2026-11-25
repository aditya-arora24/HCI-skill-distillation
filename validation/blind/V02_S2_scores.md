| Design | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | C9 | C10 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 19 |
| D2 | 2 | 2 | 1 | 2 | 1 | 2 | 1 | 1 | 2 | 2 | 16 |
| D3 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 20 |
| D4 | 2 | 2 | 1 | 2 | 2 | 1 | 1 | 1 | 2 | 2 | 16 |
| D5 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 20 |
| D6 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 19 |

### D1
Strengths: Within-subjects 2x2 with Latin-square blocks, a single expected-cost rule giving objective ground truth, matched cue counts across uncertainty levels, constant option count and best-to-second-best gap, and trial-level GLMMs with maximal random effects and Holm correction across clearly enumerated confirmatory tests.
Weaknesses: The sample size rests on an ANOVA-style f = 0.15 calculation that does not match the GLMM on the sparse RSR/RAIR trial subsets, with the target of 160 set loosely pending a later simulation; block-wise trust in a within design is open to carry-over (acknowledged, with first-block check).

### D2
Strengths: Clear between-subjects 2x2 with separate trust and reliance hypotheses, careful eligibility and attention checks, per-trial feedback justified, and a thorough validity section including numeracy and ground-truth risks.
Weaknesses: Ground truth under high uncertainty is the realised outcome on a sampled past date (25% of items deliberately inconsistent with the most probable option), which makes AI "correctness" partly arbitrary; option count (2 vs 4) and time limits change with complexity, so chance agreement is confounded; primary participant-level ANOVAs on RAIR/RSR built on 4 AI-wrong trials ignore zero denominators.

### D3
Strengths: Within-subjects Latin-square design with a simulation-based power analysis targeted at the weakest primary test (interaction on overreliance), objective ground truth with a margin rule, four options in every cell, trial-level GLMMs with crossed random effects, a between-subjects first-block robustness check and well-separated primary/secondary correction families.
Weaknesses: Only 3 wrong-advice trials per cell make appropriateness estimates coarse, and the ~55-minute session raises fatigue risk; instance selection spans pilot accuracy "evenly" without an explicit accuracy band.

### D4
Strengths: Between-subjects 2x2 with expected-utility ground truth, curated instances with a utility margin and accuracy band, fixed AI accuracy and error positions, and a trust trajectory plus a trust-reliance correlation analysis.
Weaknesses: Complexity changes option count (3 vs 6 plans), confounding chance agreement; primary participant-level ANCOVAs on RAIR/RSR with only 3 AI-error trials leave undefined denominators unaddressed, and the rule of testing one-sided "only if the effect is in the predicted direction" is unsound; a 15-minute estimate for 12 trials including 6x6 tables plus questionnaires looks unrealistic.

### D5
Strengths: Between-subjects design powered on the limiting participant-level outcome (trust, f = 0.15, N = 360), four options and a fixed expected-score gap in every cell, 20 trials with 6 AI errors per participant, trial-level mixed models for reliance and RSR/RAIR, an initial-accuracy robustness covariate and complementarity tests.
Weaknesses: The item-calibration pilot is small (10 per cell), so per-scenario accuracy screening is noisy; trust dynamics are captured only by one mid-task item.

### D6
Strengths: Between-subjects design with explicit scoring rule and margin, trial-level GLMMs for reliance and appropriateness that avoid zero-denominator losses, a believability check for the simulated AI, and a candid limitations section.
Weaknesses: Complexity changes the number of options (3 vs 6), so chance agreement and error-detection difficulty are confounded with information load; a fixed instance sequence ties AI error position to specific instances, and the power analysis (f = 0.20 ANOVA) is not tied to the trial-level reliance models.

### Ranking
D3, D5, D1, D6, D2, D4. The top designs hold option count and decision margins constant across cells, analyse sparse appropriateness outcomes at the trial level and justify sample size against the weakest test, whereas the bottom designs confound complexity with option count and rely on participant-level ratios built from three or four AI-error trials (with D2 also using a chance-dependent realised-outcome ground truth).
