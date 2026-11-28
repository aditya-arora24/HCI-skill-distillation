# HCI skill distillation

Research internship with Gaole He and Nilay Aishwarya: turning published user studies on AI-assisted decision making into knowledge an AI agent can use to design new studies.

- **Check-in 2 (26 November 2026):** eight papers, one taxonomy of design decisions, tested on two held-out papers. Slides: [`check-in-2/check-in-2.pdf`](check-in-2/check-in-2.pdf). Full write-up: [`check-in-2/explained.md`](check-in-2/explained.md).
- **Check-in 1 (12 November 2026):** one paper turned into one skill. Report: [`check-in-1/check-in-1-report.pdf`](check-in-1/check-in-1-report.pdf).

## How the system works

```
8 papers (PDF)
   │  1. Extract: one fresh AI session per paper fills a fixed form (extractions/schema.md)
   ▼
8 extractions ── 2. Verify: a separate AI session checks every row against the PDF; corrections logged
   │  3. Merge: one paper at a time into a shared taxonomy (taxonomy/spec.md)
   ▼
Taxonomy: 43 design decisions in 7 categories ── 4. Freeze: SHA-256 hashes in taxonomy/FROZEN.md
   │  5. Package as a skill: SKILL.md tells the agent to read the index, open matching entries, cite them
   ▼
Skill (skill/study-design-knowledge/)
   │  6. Validate on 2 held-out papers: design a study from the abstract and introduction only,
   │     3 runs with the skill and 3 without, blinded, scored on a 10-criterion rubric
   ▼
Results (validation/results.md) and cost (cost/summary.md)
```

1. **Extraction.** Each paper is read by a fresh AI session that sees only the PDF and the prompt. It fills the same form for every paper: study context, then tables of design items (research question and hypotheses, task and materials, conditions, participants, measurement, analysis, findings that matter for design, limitations stated by the authors), each with what the paper did, the reason it gave, the page and a status (Reported, Inferred, or Reported but inconsistent), plus a fixed 17-item checklist of things papers often fail to report.
2. **Verification.** A separate session re-checks every row against the PDF. The raw output is kept unedited in `extractions/raw/`; the corrected copy is `extractions/PXX.md`, with a log of each change.
3. **Taxonomy.** Extractions are merged one paper at a time. Each merge sees only the rules, the current taxonomy and one extraction. An entry records a design decision, the options papers chose and in what context, when each applies, cautions, links to other entries, how far papers agree, and the extraction rows it rests on. A snapshot is saved after each merge (`taxonomy/snapshots/`).
4. **Freeze.** After the eighth merge, and before anyone opened the held-out papers, every taxonomy and skill file was hashed. `./tools/check_frozen.sh` confirms nothing has changed since.
5. **Skill.** `skill/study-design-knowledge/SKILL.md` plus a copy of the taxonomy. The entries are separate files with an index, so an agent (or `grep`) can pull only the relevant ones.
6. **Validation.** Two papers were drawn at random and kept unopened until the freeze (`papers/README.md`, `python3 tools/draw_holdout.py`). For each, a brief was written from the abstract and introduction only, and an agent designed the study 3 times with the skill and 3 times without. The 12 designs were relabelled in random order and scored by two Claude scorers and one GPT scorer against a 10-criterion rubric (0–2 each, out of 20). `python3 tools/score_summary.py` recomputes every reported number from the score sheets.

**Result in one line:** designs made with the skill scored higher on both papers (Claude scorers: 19.3 vs 16.5 and 19.5 vs 16.7; GPT: 18.3 vs 17.7 and 19.7 vs 16.7). This is exploratory: two papers, three runs each, and the model may already know these papers. Limits are listed in `validation/results.md`.

## Where to find things (check-in 2)

| What | Where |
| --- | --- |
| Plan and scope | `check-in-2/plan.md`, `check-in-2/scope.md` |
| The 10 papers and how they were chosen | `papers/README.md`, `papers/corpus.csv` |
| Extraction form and prompt | `extractions/schema.md`, `extractions/prompt.md` |
| Extractions: raw, verified, verification reports | `extractions/raw/`, `extractions/P01.md`–`P08.md`, `extractions/verification/` |
| Taxonomy and how it was built | `taxonomy/index.md`, `taxonomy/taxonomy.md`, `taxonomy/spec.md`, `taxonomy/changelog.md`, `taxonomy/FROZEN.md` |
| Common reporting gaps across the 8 papers | `taxonomy/reporting-gaps.md` |
| The skill | `skill/study-design-knowledge/SKILL.md` |
| Validation: briefs, task, rubric, 12 designs, blind scores | `validation/` (summary in `validation/results.md`) |
| Cost per paper and input-format test | `cost/summary.md`, `cost/format-experiment.md` |
| Related tools | `check-in-2/related-tools.md` |
| Who did what (AI contributions) | `history.md` |

Check-in 1 files are in the numbered folders: `1-paper/` (paper version), `2-evidence/` (evidence table), `3-skill/` (first skill), `4-tests/` (runs with and without it), `5-notes/`, `6-critical-thinking/` (an existing skill tried on the paper).

## Scripts

All run from the repository folder; Python 3 standard library only unless noted.

```bash
python3 tools/draw_holdout.py      # reruns the random draw of the two held-out papers
./tools/check_frozen.sh            # checks the taxonomy and skill match the frozen hashes
python3 tools/score_summary.py     # recomputes the validation results from the blind score sheets
./tools/download_papers.sh         # downloads the 10 PDFs into papers/ (not stored in git)
./tools/make_extraction_prompt.sh P02   # builds the extraction prompt for one paper
```

Details, and scripts that were written but not used, are in `tools/README.md`.

## Rules followed

- Raw AI outputs are never edited. Corrections go in a separate copy with a log.
- Every extracted item has a page number in the stated paper version and a status.
- Held-out papers were not opened by anyone or any AI session until the taxonomy was frozen.
- Paper PDFs and full-text conversions are not stored in this repository (copyright); `tools/download_papers.sh` fetches them.
- AI contributions are recorded in `history.md`.

## How the AI work was run

Extraction, verification, merging, design runs and scoring were done by separate Claude (Opus) sessions in claude.ai, each told to use only the files listed in its task. The prompts each one received are saved next to its output. GPT scoring was run by Aditya in ChatGPT with the saved prompts in `validation/gpt-scoring/`.
