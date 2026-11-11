# Run notes

Date: 2026-11-11
Purpose: Merge Aditya's evidence table, reading notes and the starter draft into one checked record, using arXiv v3 page numbers
Model: Claude Opus 5.5
Interface: claude.ai (Project chat; not a clean session, which is acceptable here because this is not a test run)
Inputs:
- evidence/schemmer2023_aditya_table.md
- notes/reading-notes_raw.md
- evidence/schemmer2023_draft.md (ACM page numbers)
- arXiv v3 PDF text, fetched by the model from https://arxiv.org/pdf/2302.02187v3
Output: evidence/schemmer2023_checked.md (this file is then edited by Aditya)

## What changed compared with Aditya's table

- Added a status column (reported / inferred / not reported) to every row.
- Added the method details the skill needs: exact formulas and eligible cases (5.6–5.8), confirmation-case exclusions (5.3–5.4), per-trial observations (5.2), training and feedback (4.1–4.3), the 50% in-study AI accuracy (2.6), payment and bonus (2.12–2.13), and the not-reported items (2.9, 2.11, 2.13, 4.5, 5.10, 6.11, 6.12).
- Kept Aditya's "what this tells us" interpretations out of the evidence tables. They are summarised separately as inference.
- Checked all 18 of Aditya's rows against the arXiv v3 text. All were accurate. Precision added:
  - E12: p values (RAIR p = 0.05; RSR p = 0.54).
  - E14: H1b, H2 and H3b are supported only at p < 0.1.
  - E14: the "explanations increase confidence change" interpretation is in tension with Table 3.
  - E15: the mediation claim has no formal test.
  - E16: added footnote 7's assumption.
- Page corrections to Aditya's locators: the data set starts on p. 10, not p. 11 (2.1–2.2); Table 2 is on p. 13 (2.10); the hypothesis text runs pp. 9–10 (1.8); Eq. 6 is on p. 17 (7.1).

## Still to do by Aditya

Settle the 8 issues at the end of the checked record against the PDF, then sign off.
