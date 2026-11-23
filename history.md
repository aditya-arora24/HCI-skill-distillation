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
