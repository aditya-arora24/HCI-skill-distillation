# Prompt / instruction

Not a clean session: the skill was drafted in the claude.ai Project chat, by Claude Opus 5.5, after Aditya asked it to "move on to the next steps and do everything". This is acceptable for drafting; the clean-session rule applies to the test runs.

Inputs the model worked from:
- `evidence/schemmer2023_checked.docx` (Aditya's record, v3)
- `paper/schemmer2023.pdf` (arXiv v3)
- Structural examples: Scientific Agent Skills commit 2d2065f, `scientific-critical-thinking` (v1.5) and `hypothesis-generation` (v2.4); notes in `notes/skill-structure-notes.md`
- The distillation instructions in `instruction_Nov2.md` Section 4B (paraphrased in `runs/next/03_skill-draft/prompt.md`)

Goals given to itself, following 4B: specify applicability, inputs, questions, procedure, outputs, checks and limitations; keep source links; separate paper evidence from general advice and proposals; do not reuse the paper's sample size or tests.
