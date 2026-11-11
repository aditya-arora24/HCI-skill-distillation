# HCI skill distillation

Remote research internship of Aditya Arora with Gaole He (NUS) and Nilay Aishwarya (Deeploy), introduced by Prof. Ujwal Gadiraju (TU Delft).

The project explores an AI agent that helps researchers turn a research question into a rigorous empirical user study. The agent's know-how comes from **skills**: folders with a `SKILL.md` file distilled from published HCI papers. This repository holds the pilot: one paper, one skill, one test, all logged.

## Pilot 1: appropriate reliance

- **Paper:** Schemmer et al. (2023), *Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations*, IUI '23. Version: arXiv v3; all page numbers are its printed pages.
- **Skill:** `skills/appropriate-reliance-protocol/` (v0.3). It plans the measurement protocol and per-trial data record for studies of appropriate reliance on AI advice, using RAIR and RSR.
- **Test:** a new study brief (fact-checking claims), run with and without the skill on the same model. Results are in `tests/review.md`.

## Structure

```
check-ins/   one folder per supervisor meeting: status, prep, follow-up email
paper/       source details (the PDF itself is not committed)
evidence/    the checked evidence record and its version history
skills/      the skill; skills/drafts/ keeps every raw AI-generated draft
runs/        one folder per agent run: prompt, raw output, notes
tests/       the study brief, both runs, and the review
notes/       reading notes, exploration note, skill-structure notes, questions
tools/       helper scripts
docs/        planning documents
materials/   supervisors' materials (kept locally, not committed)
```

## Rules for this repository

1. AI-generated drafts and outputs are never edited after they are first committed: `runs/*/output.md`, `skills/drafts/*`, `evidence/*_draft.md` and the raw outputs in `tests/`. Corrections go in separate files. The difference is part of the research evidence.
2. Every run records the date, model, interface, settings, skill version, how the skill was loaded, the prompt and the raw output.
3. Every substantive claim in an evidence record has a page locator and a status: Reported, Inferred or Not reported.
4. Notes keep "read the documentation" separate from "ran it".
5. Work done by Claude is logged as such in the run notes, including edits made at Aditya's request.

## Tools

```bash
./tools/check_versions.sh          # final files state arXiv v3 and contain no ACM page numbers
./tools/make_with_skill_prompt.sh  # rebuilds tests/with-skill/prompt_full.md from the current skill
```

The skill's format can be checked with the Agent Skills reference validator:

```bash
git clone https://github.com/agentskills/agentskills.git
pip install ./agentskills/skills-ref
skills-ref validate skills/appropriate-reliance-protocol
```

## Check-ins

| Check-in | Date | Folder |
| --- | --- | --- |
| 1 | 12 November 2026 | `check-ins/check-in-1/` |

## Status

- [x] Paper chosen and version fixed (arXiv v3)
- [x] Reading notes (raw and cleaned)
- [x] Evidence record, checked against the PDF (v4)
- [x] Existing skill repositories inspected; exploration note written
- [x] Skill drafted (v0.1, v0.2) and revised (v0.3)
- [x] Baseline and with-skill runs (ChatGPT GPT-5, Auto mode, logged out)
- [x] Review drafted by Claude
- [ ] Review checked by Aditya
- [ ] scientific-critical-thinking run on the paper (optional)
- [ ] Repeat runs with a fixed model mode
