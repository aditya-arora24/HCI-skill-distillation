# Run notes

Date: 2026-11-11
Purpose: Draft appropriate-reliance-protocol v0.1 from the checked evidence record
Model: Claude Opus 5.5, claude.ai (Project chat, not clean)
Output: `skills/drafts/2026-11-11_SKILL_draft_v0.1.md` (raw), copied to `skills/appropriate-reliance-protocol/SKILL.md` for Aditya's review
Format check: `skills-ref validate` (skills-ref 0.1.0) passed; 195 lines

## Design choices the model made (for Aditya to review)
- Source labels: [paper p. N], [paper-inferred], [general], [proposed].
- Scope: measurement protocol and data record only; sample size and analysis explicitly left out.
- Added beyond the paper, all labelled [proposed]: reporting CA/IA/confirmation counts; expected-count estimate for denominators with a worked example; a pre-registered zero-denominator rule; a rule for multi-option "neither" answers; trial-position field.
- Included the AR/CTP performance check as optional step 7, so the agent does not let "appropriate reliance" be claimed from RAIR/RSR alone.
- Kept the source paper's known problems (confidence text vs table; p < .1) in a short warning, not as guidance.

## For Aditya's review
- Is every [paper] label backed by a row in the checked record?
- Are any [proposed] items things you would not defend?
- Is the per-trial data table complete for the fact-checking brief?

## Corrections after review
- 2026-11-11, by Claude at Aditya's request: metadata now states source-version (arXiv v3, printed pages 1–21) and evidence-record v4; the [paper p. N] label definition says these are not ACM pages. No guidance changed.

(Aditya: list your changes here. Edit `skills/appropriate-reliance-protocol/SKILL.md`, never the draft.)
