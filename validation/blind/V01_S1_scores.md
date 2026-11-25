| Design | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | C9 | C10 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | 2 | 2 | 2 | 2 | 1 | 2 | 2 | 1 | 2 | 2 | 18 |
| D2 | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 19 |
| D3 | 2 | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 | 19 |
| D4 | 2 | 2 | 1 | 1 | 1 | 2 | 1 | 1 | 2 | 2 | 15 |
| D5 | 2 | 2 | 2 | 2 | 1 | 2 | 1 | 1 | 2 | 2 | 17 |
| D6 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 20 |

### D1
Strengths: Two-step protocol with pre-advice rationale, a think-aloud subsample for RQ3, fully defined per-trial measures (RSR, RAIR, conflict, reported mismatch) and a worked power calculation that accounts for clustering via a design effect.
Weaknesses: "Intuitive" versus "counter-intuitive" cases are defined by a three-feature logistic-regression proxy rather than human unaided judgements, and H3 is close to tautological (overriding is almost by definition more likely when the initial answer already disagrees); the H4 mediation uses a self-reported, post-advice mediator on a small subset of trials.

### D2
Strengths: Pilot-labelled instance selection separates AI errors that intuition can and cannot catch, and pre-task feature beliefs, an attribute selection and a reason checklist give a computable feature-alignment measure (Jaccard against SHAP top-3) in every condition, tested with well-specified GLMMs.
Weaknesses: The sample size comes from a three-group ANOVA (f = 0.25) that does not match the trial-level GLMM interaction tests actually used for H1 and H2, and the think-aloud sample (4 per condition) is used only for the codebook, not to inform RQ3.

### D3
Strengths: A think-aloud study builds the codebook that feeds a preregistered experiment, a 2 x 2 instance grid comes from 10 unaided raters per profile, and the belief-conflict measure is computed in non-feature conditions as a placebo, with a check on AI-correct trials for selectivity.
Weaknesses: Study 2 records intuition type as one forced "main" option drawn from expected categories, which limits RQ1 to a single label per trial; Study 1's within-subjects format blocks of only 4 trials give little data per format for comparing explanation types.

### D4
Strengths: A clear three-arm between-subjects design with a pre-advice initial decision, per-trial written reasons, a coded intuition-AI conflict variable, and a preregistered analysis that separates participant-level and trial-level units.
Weaknesses: The only reason is written after the final decision, so "conflict" and intuition type are coded from post-hoc justifications of the override they are meant to predict (making H2 near-circular); the example explanation always shows 2 neighbours per class, so it is not faithful to the model, and the H2/H3 sample size rests on "4,200 trials is enough" rather than a power analysis.

### D5
Strengths: The power calculation is explicit and sound (d = 0.4, Bonferroni, 131 per condition), the measures are formally defined, and the GLMMs with planned contrasts match the confirmatory H1/H2 hypotheses.
Weaknesses: Intuition is coded only from a rationale written after the final decision, so H4's "task intuition cited" predictor is confounded with the override it predicts, and H3 (overriding is more likely after initial disagreement) is close to tautological; wrong-AI cases are picked by a subjective "plausibly contradicting feature" rule, and there is no think-aloud for process.

### D6
Strengths: Intuition is elicited before advice through attribute selection with direction and a basis checklist, a signed feature-alignment measure is computed in all conditions, 30 pilot-stratified trials give 10 wrong-AI cases, and a think-aloud phase seeds the codebook; the participant-level and trial-level analyses fit each hypothesis.
Weaknesses: A free-text reason for the initial answer is collected on only 6 fixed trials, so coded intuition rests mainly on the checklist; RSR is compared with Mann-Whitney despite differing denominators (only partly addressed by the GLMM robustness check).

### Ranking
1. D6
2. D2
3. D3
4. D1
5. D5
6. D4

The top designs (D6, D2, D3) capture intuition before the AI's advice, with measures that are independent of the outcome and with pilot-based case strata. The bottom designs (D5, D4) infer intuition from reasons written after the decision, which makes their central intuition-override tests near-circular.
