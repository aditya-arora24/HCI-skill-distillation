# Check-in 2 plan

Meeting: Thursday 26 November 2026, 3:30pm IST.

## Aim

Test whether methodological knowledge extracted from eight papers, organised into a taxonomy, helps an AI agent design studies for two papers it has not seen, compared with the same agent without that knowledge. Also estimate the cost per paper.

Scope: experimental study design in AI-assisted decision making (conditions, procedure, participants, measures, analysis). Not literature review or full end-to-end research.

## Corpus

See `papers/README.md` and `papers/corpus.csv`.

- Extraction: P01 Schemmer 2023, P02 Zhang 2020, P03 Buçinca 2021, P04 Bansal 2021, P05 Vasconcelos 2023, P06 Zhang 2024, P07 He 2023, P08 Ma 2025. These are the check-in 1 paper plus the seven listed by Gaole and Nilay in `instruction_Nov2.md` section 8.
- Holdout (drawn at random, sealed): V01, V02.

## Starting points from the supervisors' instructions

- Taxonomy: start from the five design decisions in section 8 (refining the RQ or hypothesis, designing task scenarios, specifying conditions, planning measurement and collection, planning analysis). Change them only where the papers require it, and record each change.
- Background: Lai et al. 2023 (design space of human-AI decision studies) and Vereschak et al. 2021 (how to evaluate trust), for categories and terms.
- Consolidation reference: Anything2Skill, https://arxiv.org/abs/2606.09316
- Rule for combining papers: "preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

## Monday 23 November

- [x] Admin: report and repo shared, WhatsApp group, shared notes document, supervisors messaged
- [x] Corpus chosen and holdouts drawn (`papers/README.md`)
- [x] Download papers: `./tools/download_papers.sh`
- [x] Scope page (`check-in-2/scope.md`)
- [x] Extraction schema and prompt (`extractions/schema.md`, `extractions/prompt.md`, prompts built in `extractions/prompts/`)
- [ ] Test the prompt on P01 and compare with `2-evidence/evidence-record.md`; adjust if it misses things

## Tuesday 24 November

- [x] Extract P02–P08 with the same prompt and schema (raw outputs in `extractions/raw/`)
- [x] Verify each extraction against its PDF (independent AI review, `extractions/verification/`)
- [ ] Follow the supervisors' per-paper notes in `corpus.csv`
- [ ] Decide extraction unit for multi-study papers (per study, as the supervisors suggest for P02 and P05) and apply it consistently
- [ ] Cost run on one paper through the API: tokens and cost per stage, PDF vs HTML version of the same paper; record which papers have an HTML version (`cost/`)
- [ ] Short note on Zeta Alpha and similar tools: what they extract and how this differs

## Wednesday 25 November

- [ ] Cross-paper table per taxonomy category: agreements, differences, contradictions, context-dependent choices
- [ ] Build the taxonomy: categories, definitions, entries with evidence (paper and page), applicability conditions, contradictions, relationships between categories
- [ ] Record how the categories changed from the starting five
- [ ] Store the taxonomy as structured files (one entry per item) plus a short skill telling the agent how to look up and cite entries
- [x] Freeze: recorded with SHA-256 hashes in `taxonomy/FROZEN.md` instead of a git tag (check with `./tools/check_frozen.sh`)
- [ ] Only now open V01 and V02; write each brief from the abstract and introduction only
- [ ] Validation runs: baseline and knowledge-assisted, 3 runs each per paper (12 runs), fresh sessions, same model and settings; save outputs under random labels

## Thursday 26 November (until 3:30)

- [ ] Score all 12 outputs blind on the 10-criterion rubric (0/1/2, max 20); second scoring by a separate AI session given only the rubric
- [ ] Unblind; validation table with scores, strengths and missing elements
- [ ] Cost per paper and extrapolation to 8 and 100 papers (taxonomy merging may not scale linearly)
- [ ] Limitations of extraction, taxonomy and validation (only 2 holdouts; holdout briefs written by the person who built the taxonomy; model may have seen the papers; self-scoring; Gaole co-authored V02 and P07)
- [ ] Report, 5 slides, update the shared notes document
- [ ] Send to Gaole and Nilay about an hour before the meeting

## Risks

- API access needed by Tuesday for the cost run.
- Wednesday is the heaviest day. If the taxonomy runs late, move validation runs to early Thursday, but do not open the holdouts before the freeze.
- Check this plan against the supervisors' new Markdown guidance document when it arrives.

## Provenance

As in check-in 1: save every prompt and raw output unedited, and record AI contributions in `history.md`.
