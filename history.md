# History: what happened and who did what

Everything listed here as removed is still saved in git under the tag `check-in-1` (11 November 2026). To see it: `git checkout check-in-1`, then `git checkout main` to come back.

## Timeline

| Date | What | Who |
| --- | --- | --- |
| 9 Nov | Repository structure, project plan, starter evidence draft (ACM page numbers) | Claude |
| 9 Nov | Inspected 5 skill repositories, wrote exploration note | Claude (Aditya to confirm) |
| 11 Nov | Read the paper; first-pass evidence table (E1–E18); voice notes | Aditya |
| 11 Nov | Evidence record v1 | Aditya |
| 11 Nov | v2–v4: page fixes, limitations section, reclassifications, version label | Claude, at Aditya's request, after review |
| 11 Nov | Skill v0.1 (independent draft) | Claude |
| 11 Nov | Skill v0.2, rebuilt from Aditya's notes and evidence record | Claude |
| 11 Nov | Skill v0.3: four review edits suggested by a second AI and checked | Claude, at Aditya's request |
| 11 Nov | Run 1 and run 2 (ChatGPT GPT-5, Auto mode, logged out) | Aditya |
| 11 Nov | Review scoring | Claude; Aditya to check |
| 12 Nov | scientific-critical-thinking run on the paper (ChatGPT GPT-5, logged in) | Aditya |
| 12 Nov | First-pass check of that run against the paper | Claude; Aditya to confirm |

## Where the skill's content came from

From Aditya's notes and record: the opening framing (appropriate reliance, not maximum trust); the Reported / Inferred / Not reported labels; why AoR has two numbers; why TP/FP/TN/FN sampling makes both measures possible; why better RAIR does not mean better performance; CTP as gain vs loss; trust means vs trust–reliance links.

From Claude, labelled "Added" or "General practice" in the skill: the expected-count check; the zero-trials rule; the multi-option options; reporting CA/IA counts; the per-trial data table; feedback and payment reasoning.

## Files removed in the clean-up (all still in tag `check-in-1`)

- Evidence: Claude's starter draft and merged draft (both superseded); Aditya's first-pass table E1–E18; record versions v1–v3.
- Skill: draft v0.1 and a duplicate copy of v0.3. Kept: `3-skill/ai-draft_v0.2.md`, the AI draft the current skill was corrected from.
- Runs: separate prompt/output/notes files (now merged into one file per run); logs of the evidence merge, record edits and skill drafts (summarised above); unused prompt templates (standard extraction, skill draft). The critical-thinking run was done later, in `6-critical-thinking/`.
- Notes: raw reading notes (now an appendix in `5-notes/reading-notes.md`); skill-structure notes (now an appendix in `5-notes/exploration-note.md`); the early project plan.

## Check-in 2 setup (23 November 2026, Claude)

- Chose the extraction corpus from `instruction_Nov2.md` section 8 (Schemmer plus the seven listed papers), after Aditya decided to follow the supervisors' list.
- Built the holdout pool from `dissertation.bib` (titles and venues only) and ran the random draw (seed 20261123). Record in `papers/README.md`.
- Wrote `papers/corpus.csv`, `papers/README.md`, `papers/holdout/README.md`, `tools/download_papers.sh`, `check-in-2/plan.md` and the README stubs in `extractions/`, `taxonomy/`, `validation/`, `cost/`. Added `papers/**/*.pdf` to `.gitignore`.
- Wrote the extraction schema (`extractions/schema.md`), prompt template (`extractions/prompt.md`) and `tools/make_extraction_prompt.sh`; built the eight prompts in `extractions/prompts/`. Schema based on Aditya's check-in 1 evidence record (status labels, page rule) and the five design decisions in `instruction_Nov2.md` section 8; Participants, Findings, Limitations and the reporting-gap checklist are Claude's additions and are marked as such in the schema.
- Wrote `tools/run_extraction.sh`: runs each extraction with Claude Code in a clean temporary folder (paper and prompt only, Read tool only) and saves the raw output and token usage.
- Wrote `tools/estimate_tokens.py` to estimate API tokens and cost for extractions run in ChatGPT (token count of prompt, paper text and output, priced at API rates).
- 24 Nov: ran all eight extractions with fresh Claude helpers (one per paper, PDF and prompt only); raw outputs in `extractions/raw/`. Wrote `extractions/P01_prompt-test.md` (comparison with the check-in 1 record), `extractions/first-pass-check.md` (automatic structure and quotation checks) and `cost/extraction_usage.json`. Rows still to be verified by Aditya.
- 24 Nov: built the taxonomy in 8 incremental merges (one fresh Claude helper per paper; specification in `taxonomy/spec.md`), checked every cited row ID, split it into entry files with an index, wrote the skill `skill/study-design-knowledge/SKILL.md`, and froze both (`taxonomy/FROZEN.md`, SHA-256 hashes) before the holdout papers were opened.
- 24 Nov: validation. Briefs for V01 and V02 written by fresh helpers from abstract and introduction only (after the freeze); 12 design runs (3 baseline, 3 with the skill, per paper); blinded scoring by two independent Claude scorers per paper. Results in `validation/results.md`; cost estimate in `cost/summary.md`.
- 24 Nov: deleted the failed Claude Code files; wrote `check-in-2/scope.md`, `check-in-2/related-tools.md` (Zeta Alpha, Elicit and similar tools), the check-in 2 report (Claude Docs, shared separately) and `check-in-2/slides.html` (5 slides).
- 24 Nov: independent verification of all eight extractions by fresh Claude helpers (PDF and extraction only): 985 rows, 953 correct, 28 minor, 4 wrong, 0 unverifiable. Corrected copies `extractions/P01.md`–`P08.md` (four wrong rows fixed, full log appended); reports in `extractions/verification/`. None of the wrong facts appears in the taxonomy.
- 24 Nov: input-format experiment on P01 and P02 (PDF, plain text, Markdown from PDF, arXiv HTML): six extractions by fresh helpers, each independently verified. Results in `cost/format-experiment.md`.
- 24 Nov: repeat runs for the format experiment: 8 more P01 extractions (3 per format in total), scored blind against 42 key facts from Aditya's evidence record. No difference between formats (38.2–38.8 of 42). Added to `cost/format-experiment.md`.

## 28 November 2026: review before making the repository public (Claude)

- Checked the full git history: no paper PDFs, full texts, API keys or tokens were ever committed.
- Added `.env` to `.gitignore` for the API key.
- Removed a reference to a company account from `check-in-2/explained.md` and rewrote the git history so the old wording and the laptop-based commit email do not appear in any commit.
- Holdout draw: rerunning it shows the draw returns `salimzadeh2024dealing`, `chen2023understanding` in that order; the V01/V02 labels were given alphabetically. `papers/README.md` now says so. The two papers selected are unchanged.
- Replaced the promised `taxonomy-frozen` git tag (never created) with references to the hashes in `taxonomy/FROZEN.md`.
- Added `tools/draw_holdout.py`, `tools/check_frozen.sh` and `tools/score_summary.py`; all three reproduce the recorded results (same two papers, 101 files unchanged, every number in `validation/results.md`).
- Fixed `tools/download_papers.sh` (P01 now downloads if the local copy is missing), `tools/estimate_tokens.py` (created its output folder), wrong paths in `cost/format-experiment.md`; marked unused scripts as unused.
- Rewrote `README.md` with a "How the system works" section; added `tools/README.md`, `6-critical-thinking/README.md` (source and licence of the copied skill), updated `cost/README.md`.
