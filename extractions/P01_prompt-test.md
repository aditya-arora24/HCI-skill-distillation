# Prompt test on P01 (Schemmer et al. 2023)

Date: 24 November 2026. Extraction by a fresh Claude helper given only the PDF and `prompts/P01_prompt.md`. Output: `raw/P01_raw.md` (118 rows: 6 context, 95 items, 17 checklist). Compared by Claude against Aditya's check-in 1 evidence record (`2-evidence/evidence-record.md`).

## Found by the extraction, matching the evidence record

- RAIR, RSR, AoR and CTP formulas (pp. 7, 17), copied correctly
- 200 recruited, 1 excluded, final 100 / 99; Prolific
- Exclusion reason given as "manipulation check" (p. 12) and "attention check" (p. 15): marked Reported (inconsistent)
- Change in confidence: text says higher with explanations, Table 3 shows the opposite: marked Reported (inconsistent)
- SVM accuracy 86% (data not stated) vs 50% down-sampled in the study
- Stratified sampling of four reviews per confusion-matrix class
- Payment €5.83 + €0.12 per correct decision; basis of bonus not stated
- Order of the 16 trials not reported
- Hypotheses supported only at p < .1
- "Images" in the accuracy definition although the task uses reviews
- Sequential setup, anchoring, classification-only and single-explanation-type limitations

## Found by the extraction but not in the evidence record

- Footnote 6: an earlier pretest by the same team, and the effect not being significant in the larger sample
- Effect sizes reported only as standardised coefficients and percentage-point differences
- Unit of analysis and repeated-measures handling not stated (from the fixed checklist)

## In the evidence record but not in the extraction

- Zero-denominator handling for RAIR/RSR (not reported in the paper). Paper-specific, so the fixed checklist does not ask for it.
- Alternatives to the sequential setup (simulated initial decisions, latent-construct reliance; pp. 17–18): to check whether it is covered under limitations.

## Decision

The prompt is good enough. It was not changed, so all eight papers use the same prompt. Rows still need checking against the PDF before `P01.md` is final.
