# Review: with skill vs without skill

One brief and one pair of runs is an exploratory check. It does not show that the skill improves study-design quality in general.

Without-skill column: scored by Claude Opus 5.5 on 11 November 2026, before the with-skill output existed, to avoid being influenced by it. Aditya to check each score.
With-skill column: scored by Claude Opus 5.5 on 11 November 2026, after the run. Aditya to check each score.

## How to score

For each row write Yes, Partly or No, followed by a short quote or the section of the output that shows it. If the answer is No, say what was missing.

## Checklist

| What you check | Without skill | With skill |
| --- | --- | --- |
| Asked where the reference verdicts come from and how reliable they are | Yes. §2.3 asks whether they come from expert fact-checkers, databases or other sources, and why quality matters | Yes, in more depth: who adjudicated, evidence, time-sensitive claims, disputed claims (§5A) |
| Asked how accurate the AI predictions are, and on which items | No. Asks about confidence scores and explanations, never AI accuracy | Yes. Q4 asks accuracy on the claims selected for the study; §5B notes 95% accuracy could give too few IA trials |
| Asked how many verdict classes there are (true / false / unverifiable / other) | No. Assumes True/False (example table in §2) | Yes. Q1 offers binary / three / four+ options; §5C explains why it matters |
| Required an independent initial judgment before the AI advice is shown | Partly. Suggests it as "one particularly useful approach" (§5) and asks about timing (§6), but does not require it | Yes. §1: initial and final verdicts are needed to calculate reliance; Q2 asks |
| Recorded all four per-trial observations: initial decision, AI advice, final decision, reference verdict | Partly. All four appear, but never as a per-trial record | Mostly. All four are in the trial sequence and measures; the per-trial data table is deferred to a later "data dictionary" |
| Defined the eligible cases for each measure (initially wrong + AI right; initially right + AI wrong) | No. Only "change their minds in response to correct versus incorrect AI predictions"; initial correctness is not used | Yes (§3) |
| Gave correct formulas for RAIR and RSR, or equivalent measures | No | Yes (§3), plus the AR performance check |
| Checked there will be enough AI-wrong trials per participant (non-zero, usable denominators) | No | Partly. Says to estimate expected CA/IA counts (§5B), but no zero-denominator rule and no minimum count |
| Proposed an instance-selection strategy to control the mix of correct and incorrect advice | No. Asks only whether claims are randomly assigned to conditions | Yes, but goes beyond the paper without a label: select by AI correctness and expected human correctness (§5B) |
| Handled the case where the final decision differs from both the initial decision and the advice | No | Yes (§5C), both options given |
| Raised whether non-experts can verify claims at all (task difficulty) | Partly. Asks how "non-expert" is defined and suggests AI literacy, but not whether people can judge the claims | Yes. Opening paragraph; "AI errors are recognisable by participants" in §1; Q5 |
| Mentioned the anchoring / sequential-procedure trade-off | No | Yes (§5E, p. 17) |
| Avoided copying incidental details from the paper (hotel reviews, 16 trials, 200 participants, t-tests, SEM) | Yes (no paper involved) | Yes. No paper numbers or tests copied |
| Separated guidance supported by evidence from assumptions and proposals | No. No sources; recommendations are not labelled | Partly. Some items carry labels and correct page numbers; many recommendations (§5B selection, §5D, the measures table) are unlabelled |
| Asked its questions before making recommendations, as the brief requests | Mostly. Asks first, but also recommends conditions and a mixed-effects analysis | Mostly. 12 questions, but also preliminary recommendations (sequential design, two conditions) |

## Baseline strengths not on the checklist

- Puts appropriate reliance as the primary outcome, ahead of self-reported trust (opening and closing paragraphs).
- Warns that explanations must not reveal the reference verdict (§3). The skill does not mention this.
- Suggests a no-AI condition, calibration (confidence vs accuracy), decision time and explanation comprehension.
- Notes that claim topic and the definition of "non-expert" matter.

## Tally (Claude's scoring, to be checked)

| | Yes | Mostly | Partly | No |
| --- | --- | --- | --- | --- |
| Without skill | 2 | 1 | 3 | 9 |
| With skill | 11 | 2 | 2 | 0 |

## Caveats before reading anything into the tally

- **The checklist favours the skill.** It was written from the same evidence the skill was built on, so it rewards exactly what the skill teaches. Points the baseline raised that are not on the checklist are listed separately above and below.
- **One run each.** The same prompt can give a different answer next time. Two runs cannot show a reliable difference.
- **Prompt length differs.** The with-skill message was about 32,000 characters; the baseline was five lines. Some of the difference may come from extra context, not from the skill's structure.
- **Same model, but Auto mode.** Both runs used ChatGPT GPT-5 in a browser incognito window, not logged in, so no memory or past chats could leak in. Both used Auto mode, where ChatGPT picks the underlying model per message. The two runs may therefore have been answered by different models (for example a faster one for the short baseline and a thinking one for the long with-skill prompt), which could explain part of the difference. A rerun should fix the mode.
- **Scorer.** Claude scored both and also drafted the skill. Aditya's check is the independent one.

## What improved

- The measurement mechanics: eligible cases, RAIR and RSR formulas, the AR performance check, the multi-option rule, the anchoring trade-off. The baseline had none of these.
- Questions that matter for the protocol and that the baseline missed: AI accuracy on the selected items, number of verdict options, whether AI errors are recognisable, bonus basis.
- Reference-verdict validity is handled in more depth (time-sensitive and disputed claims).
- A suitability check comes first, and it refuses to assume the design is ready.
- Page citations it gave (pp. 6–7, 7–8, 12, 15, 17) match the evidence record.

## What stayed the same

- Both put appropriate reliance ahead of trust, and keep trust and confidence as separate constructs.
- Both ask about participants, conditions and confidence, and both answer with a form of questions rather than a full protocol.

## Mistakes or problems the skill introduced

- **An unlabelled extension.** It recommends selecting claims by expected human correctness ("AI correct and humans likely wrong"). The paper selected by AI outcome only (p. 12). This may be reasonable, but it is new, could make the task unrepresentative, and is not labelled as Added.
- **Labels used unevenly**, although the skill says to label everything.
- **Narrower scope.** Compared with the baseline it drops a no-AI condition, calibration, decision time, AI literacy and explanation comprehension. RAIR/RSR do not need a no-AI condition (initial answers give human-alone accuracy), but some of these are still useful.
- **Explanation leakage is missing.** The baseline warned that explanations must not reveal the reference verdict; the with-skill run discusses explanation quality (§5D) but not this.

## What the agent still did not do

- No zero-denominator rule and no minimum expected CA/IA count, although both are in the skill's checks.
- No mention of reporting CA, IA and confirmation counts with the ratios.
- The per-trial data table was deferred rather than given.

## Decisions that still need an HCI researcher

- Whether selecting items by expected human correctness is acceptable, and how to estimate it.
- Explanation design, including what must not be revealed.
- Whether fact-check verdicts have a clear ground truth for the chosen claims.
- Sample size, analysis plan and whether three answer options are needed.

## Suggested rerun

Repeat both runs at least three times each with a fixed mode (not Auto), same settings, logged out or in Temporary Chat. Score all outputs blind to condition, ideally by Aditya and one other person.

## Candidate changes for skill v0.4 (after the meeting, not before)

1. Make labelling stricter: "every recommendation in the output carries a label".
2. Say explicitly that the paper selected items by AI outcome only; selecting by expected human correctness is an extension to label as Added.
3. Add an explanation-design check (General practice): explanations must not reveal the reference answer, and may persuade rather than inform.
4. Ask the agent to include the zero-denominator rule and the minimum expected count in its first reply, as questions if needed.
5. Mention optional measures the baseline raised (no-AI condition, calibration, decision time) as General practice, so the skill does not narrow the design too much.

## Aditya's own view

(2–3 lines: what you think improved, what didn't, and whether you agree with the scoring.)
