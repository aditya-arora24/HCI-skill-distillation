# HCI skill distillation

**Main document: [Check-in 1 report (PDF)](check-in-1/check-in-1-report.pdf)**

Research internship with Gaole He and Nilay Aishwarya. Pilot 1: turn one paper (Schemmer et al. 2023, on appropriate reliance on AI advice) into a reusable AI skill, then test whether the skill helps an AI plan a new user study.

## Where to find things

| What | File |
| --- | --- |
| The paper | `1-paper/paper.pdf` (on this computer only) |
| Final evidence table | `2-evidence/evidence-record.docx` |
| The skill | `3-skill/appropriate-reliance-protocol/SKILL.md` |
| Run 1 output (without skill) | `4-tests/run1-without-skill.md` |
| Run 2 output (with skill) | `4-tests/run2-with-skill.md` |
| Comparison of the two runs | `4-tests/review.md` |
| Reading notes | `5-notes/reading-notes.md` |
| Tools explored | `5-notes/exploration-note.md` |
| Existing skill tried on the paper | `6-critical-thinking/run.md` |
| Meeting prep | `check-in-1/meeting-prep.md` |
| Who did what, and older versions | `history.md` |

## Folders

```
1-paper/      the paper and which version is used (arXiv v3)
2-evidence/   the final evidence table (.docx, plus a .md copy)
3-skill/      the skill, and the AI draft it was corrected from
4-tests/      the test brief, both runs, the exact run 2 prompt, the review
5-notes/      reading notes, exploration note, questions for supervisors
6-critical-thinking/  an existing skill (scientific-critical-thinking) tried on the paper
check-in-1/   meeting prep, summary and follow-up email for 12 November
tools/        two helper scripts
materials/    supervisors' files (on this computer only)
```

## Rules

- Raw AI outputs are never edited. In the run files, only the "Run details" section is ours; the "Output" section is exactly as received.
- Every claim in the evidence table has a page number (arXiv v3) and a status: Reported, Inferred or Not reported.
- Work done by Claude is recorded in `history.md`.

## Tools

```bash
./tools/check_versions.sh          # checks the final files all use arXiv v3 page numbers
./tools/make_with_skill_prompt.sh  # builds 4-tests/next-run-prompt.md from the current skill
```

## Check-in 2 (26 November 2026): from one paper to eight

| What | Where |
| --- | --- |
| Plan | `check-in-2/plan.md` |
| The 10 papers and how they were chosen | `papers/README.md`, `papers/corpus.csv` |
| Extraction schema and prompt | `extractions/schema.md`, `extractions/prompt.md` |
| Raw extractions (P01–P08) and checks | `extractions/raw/`, `extractions/first-pass-check.md` |
| Taxonomy (43 entries) and how it was built | `taxonomy/index.md`, `taxonomy/taxonomy.md`, `taxonomy/changelog.md`, `taxonomy/FROZEN.md` |
| Skill that uses the taxonomy | `skill/study-design-knowledge/SKILL.md` |
| Validation on the 2 holdout papers | `validation/results.md` |
| Cost estimate | `cost/summary.md` |
