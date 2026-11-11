# Check-in 1

Meeting: Thursday 12 November 2026, 3:30 pm IST, with Gaole He and Nilay Aishwarya. Paths are relative to the repository root. The state of the repository at this meeting is tagged `check-in-1`.

## The four deliverables

| Deliverable | Files | Status |
| --- | --- | --- |
| 1. Paper and evidence record | `paper/source.md`, `evidence/schemmer2023_checked.docx` (+ `.md`), `evidence/README.md` | Done. Record v4, arXiv v3 pages, checked against the PDF |
| 2. One candidate skill | `skills/appropriate-reliance-protocol/` (v0.3), raw drafts in `skills/drafts/`, logs in `runs/2026-11-11_04_skill-draft/` and `runs/2026-11-11_05_skill-redraft/` | Done. Passes `skills-ref validate` |
| 3. Worked application | `tests/brief.md`, `tests/without-skill/`, `tests/with-skill/`, `tests/review.md` | Both runs done (ChatGPT GPT-5, Auto mode, logged out); review drafted by Claude, to be checked by Aditya |
| 4. Exploration note | `notes/exploration-note.md`, `notes/skill-structure-notes.md` | Done (read docs vs ran recorded per repo) |

## Supporting work

| Item | Where |
| --- | --- |
| Reading notes, raw and cleaned (with corrections) | `notes/reading-notes_raw.md`, `notes/reading-notes.md` |
| Questions for the supervisors | `notes/questions-for-gaole-nilay.md` |
| Meeting prep (60-second update, test result, questions) | `check-ins/check-in-1/meeting-prep.md` |
| Draft follow-up email | `check-ins/check-in-1/update-email-draft.md` |

## Test result in brief

On a 15-item checklist, the run without the skill scored 2 Yes, 1 Mostly, 3 Partly, 9 No; the run with the skill scored 11 Yes, 2 Mostly, 2 Partly, 0 No (Claude's scoring). The skill added the measurement mechanics (initial answer, eligible cases, RAIR/RSR, verdict classes, AI accuracy on selected items, anchoring). It also introduced an unlabelled extension and narrowed the design. Caveats: one run each, Auto mode, a checklist that favours the skill, and a much longer prompt. Details in `tests/review.md`.

## Not done

- scientific-critical-thinking run on the paper (prompt ready in `runs/2026-11-09_01_critical-thinking/`)
- Repeat runs with a fixed model mode

## Next steps proposed

1. Rerun both conditions at least three times each with a fixed mode, scored blind.
2. Skill v0.4 changes listed in `tests/review.md`.
3. Agree the next paper or design decision with Gaole and Nilay.
