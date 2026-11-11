# Run notes

Date: 2026-11-11
Model: Claude Opus 5.5, claude.ai (Project chat, not clean)
Output: SKILL.md v0.2 (raw copy in `skills/drafts/`); v0.1 kept unchanged.
Checks: `skills-ref validate` passed; `tools/check_versions.sh` OK.

## Where the content of v0.2 comes from

From Aditya's notes, tables and record:
- Opening framing: "the goal is not maximum trust or maximum reliance; it is appropriate reliance" (his reading notes, last line).
- Status labels Reported / Inferred / Not reported (his record's status convention).
- "Two numbers because one score would hide following vs rejecting" (his first-read table, §3.2).
- Plain-language RAIR / RSR definitions using "eligible cases" (his first-read table).
- Why TP/FP/TN/FN sampling makes both measures possible (his first-read table and notes).
- "Better RAIR does not mean better performance" (his first-read table, §7, and his notes on CTP).
- CTP condition as gain from rejecting bad advice vs loss from ignoring good advice (his notes).
- Trust group means vs trust–reliance links are different (his first-read table and record).
- Section structure of the limitations and not-reported items (his record, sections 4–5).

From Claude (labelled "Added" or "General practice" in the skill):
- Expected-count check for CA/IA with the worked example (about 4 each per person).
- Reporting CA/IA/confirmation counts; the zero-denominator rule; the multi-option rule.
- Per-trial data table layout, trial_position and timestamp fields.
- Feedback and incentive reasoning marked General practice.

Style: plainer wording and shorter sections than v0.1. No errors were added on purpose.

## For Aditya
Edit `skills/appropriate-reliance-protocol/SKILL.md` directly and list your changes below. Your edits, and your decisions on the "Added" items, are the part that is yours.

## Changes v0.2 → v0.3 (made by Claude at Aditya's request, 11 November 2026)

Based on a second AI's review that Aditya shared, and that Claude agreed with:
1. Step 5: the 4 CA / 4 IA example is now called a rough illustration, with its assumption stated.
2. Checks: "aren't tiny" replaced with a researcher-set minimum expected CA and IA count.
3. Checks: added "justify the new study's own sample size and tests" (General practice).
4. More than two answer options moved from "stop and tell the researcher" to a "use it when" condition.
5. Step 4: the multi-option rule now lists both options (keep in CA / drop and report) for the researcher to choose. No single rule was imposed.

Not changed, on purpose: the baseline's point that explanations must not reveal the answer. Adding it after seeing the baseline would tune the skill to the test; it is a candidate for after the comparison.

## Aditya's changes
