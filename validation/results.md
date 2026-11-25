# Validation results

24 November 2026. Taxonomy frozen at 09:13 UTC before the holdout papers were opened (`taxonomy/FROZEN.md`).

## Method

- **Briefs.** For each holdout paper, a fresh Claude helper wrote a research brief (background, research questions, focus, setting) from the abstract and introduction only, with instructions to leave out anything about the paper's design or findings (`brief-instructions.md`, `V01/brief.md`, `V02/brief.md`). Both briefs were read and contain no design details.
- **Design runs.** Same model (Claude Opus 5.5), same task prompt (`design-task.md`), one fresh helper per run, 3 runs per condition per paper (12 runs):
  - A, baseline: brief only, plus the model's own knowledge.
  - B, knowledge-assisted: brief plus the skill (`skill/study-design-knowledge/`), which tells the agent to look up the taxonomy and apply only entries whose context fits.
  Every design used the same eight headings and a 2,000-word limit, plus a "Sources" section.
- **Blinding.** "Sources" sections were removed and the six designs per paper were put in a random order with labels D1 to D6, with a different order for each scorer (`blind/`, key in `blind/key.json`). Checked: no design body names the knowledge base or an entry ID.
- **Scoring.** Two independent Claude scorers per paper, each given the brief, the rubric (`rubric.md`), the reference paper (for domain context only, "not the answer key") and the six blinded designs. Ten criteria, 0–2 each, maximum 20.

## Scores

Mean of the two scorers.

| Paper | Run | Baseline (A) | Knowledge-assisted (B) |
| --- | --- | --- | --- |
| V01 (intuition and reliance) | 1 | 17.0 | 19.0 |
| | 2 | 17.5 | 20.0 |
| | 3 | 15.0 | 19.0 |
| | **Mean** | **16.5** | **19.3** |
| V02 (task complexity and uncertainty) | 1 | 15.5 | 20.0 |
| | 2 | 16.0 | 19.5 |
| | 3 | 18.5 | 19.0 |
| | **Mean** | **16.7** | **19.5** |

On the two-scorer mean, every knowledge-assisted run scored 19 or more and every baseline run 18.5 or less. By total score, the knowledge-assisted designs took the top three places for each scorer on each paper, with one tie (V02, scorer 2: knowledge-assisted run 3 and baseline run 3 both scored 19).

Agreement between scorers: identical score on 88% of the 120 criterion ratings; totals differed by at most 1 point.

### By criterion (mean over both papers, both scorers, 0–2)

| Criterion | Baseline | Knowledge-assisted |
| --- | --- | --- |
| Research alignment | 1.92 | 2.00 |
| Experimental design | 2.00 | 2.00 |
| Conditions | 1.33 | 2.00 |
| Participants | 1.83 | 1.67 |
| Variables | 1.25 | 1.92 |
| Procedure | 1.83 | 2.00 |
| Measurement | 1.50 | 1.92 |
| Analysis | 1.17 | 2.00 |
| Completeness | 1.75 | 1.92 |
| Justification | 2.00 | 2.00 |

The gains are in conditions, variables, measurement and analysis. Participants scored slightly lower with the taxonomy.

## Check with a second model (GPT)

To address "Claude scored Claude", the same 12 designs were scored by ChatGPT (run by Aditya, 24 November 2026, one new chat per paper, holdout PDF attached for context). Designs were blinded with a new random order (`gpt-scoring/`, key in `gpt-scoring/gpt_key.json`); the prompt contained the brief, the same rubric and the same instructions as the Claude scorers.

| Paper | Baseline (A), GPT | With taxonomy (B), GPT | Gap, GPT | Gap, Claude scorers |
| --- | --- | --- | --- | --- |
| V01 | 17.7 | 18.3 | +0.7 | +2.8 |
| V02 | 16.7 | 19.7 | +3.0 | +2.8 |
| Both | 17.2 | 19.0 | +1.8 | +2.8 |

- GPT also scores the knowledge-assisted designs higher on both papers, but the gap on V01 is much smaller: one baseline design tied for GPT's top score there, and the design both Claude scorers gave 20 received 18.
- On V02, GPT agrees closely with the Claude scorers. It gave the two designs that change the number of options with complexity (baseline runs 1 and 2) its lowest scores, for the same confound.
- GPT and the Claude scorers' design totals correlate at r = 0.84 across the 12 designs.
- On V01, GPT independently made the same main criticism of two baseline designs as the Claude scorers: the reasoning is recorded after the AI advice, not before.

So the advantage holds with an independent scorer from a different model family, but its size depends on the scorer, especially for V01.

## What made the difference (from the scorers' comments)

- **V01:** baseline designs coded intuition from reasons written after the final decision, which made their main intuition-override tests nearly circular. Knowledge-assisted designs recorded intuition and an initial decision before the AI advice. This matches the taxonomy's entries on two-stage decisions and recording the initial decision.
- **V02:** two baseline designs changed the number of options with complexity (3 vs 6), which confounds complexity with chance agreement. One defined ground truth by a sampled outcome. Baselines also analysed reliance as participant-level ratios built from 3–4 error trials. Knowledge-assisted designs held the option count and AI accuracy constant across conditions and analysed trials with mixed models. This matches the taxonomy's entries on controlling AI accuracy across conditions and on sparse denominators for reliance ratios.
- Weaknesses remaining in knowledge-assisted designs: power analyses that do not match the planned models, thin pilots, long sessions.

## Limitations of this validation

1. **Two holdout papers, three runs each.** This is exploratory. No statistical test is meaningful here.
2. **The model already knows the literature.** Baseline designs cited extraction papers (Schemmer, Buçinca, Zhang et al., He et al.) from the model's own knowledge, and two V02 baselines cited Salimzadeh et al. 2024, the holdout paper itself. So the baseline is not "without knowledge"; the comparison measures the effect of giving organised, context-tagged knowledge on top of what the model knows. It also means the model may have seen the holdout papers during training.
3. **AI scored AI.** The designs were written by Claude and scored by two Claude scorers and one GPT scorer. GPT confirms the direction but shows a smaller gap on V01. A human expert (for example Gaole or Nilay) should still score a sample.
4. **Ceiling effect.** Knowledge-assisted designs scored 19–20 out of 20, so the rubric cannot show differences among them. A finer rubric would be needed.
5. **More tokens, more reading.** Knowledge-assisted runs used about twice the tokens (mean 151,000 vs 73,000). Part of the gain could come from the extra deliberation the skill asks for, not the content. A control with an equally long but generic checklist would separate the two.
6. **Briefs and reference.** The briefs were written by an AI from the introductions, and the scorers saw the published paper. Both were instructed carefully, but either could leak information.
7. **Gaole co-authored V02 and P07**, so his paper is in both the extraction and holdout sets. Recorded in `papers/README.md`.
