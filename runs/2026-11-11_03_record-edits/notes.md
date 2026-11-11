# Run notes: edits to Aditya's evidence record

Date: 2026-11-11
Model: Claude Opus 5.5, claude.ai (Project chat)
Input: `evidence/aditya_record/v1_aditya.docx` (Aditya's record), the arXiv v3 PDF

## v1 → v2 (requested by Aditya after Claude's review)
- Page numbers corrected to arXiv v3 printed pages: CTP condition 17; confirmation cases 6; 16; in-study AI accuracy 12; 15; CTP result and SEM checks 15; hypothesis results 15–16; trust means 14; 16.
- Duplicate trial-order row removed and its point merged into the kept row.
- Significance levels added to hypothesis results (H1b, H2, H3b at p < .1; H5a, H5b at p < .01).
- New section 5, limitations and boundaries (7 rows).
- Added: manipulation vs attention check wording; footnote 7 assumption on the CTP row; bonus basis (not reported); confidence-change text vs Table 3.

## v2 → v3 (suggestions from a second AI, checked against the paper by Claude before applying)
- AR row uses the paper's subscript notation (Eq. 4, p. 8).
- "Paper does not state which data the 86% was measured on" moved out of a Reported row into reporting gaps as Not reported.
- Confidence-change row split into a Reported (inconsistent) row and an Inferred row about possible scaling.
- Status-convention sentence updated, since the record now contains an inferred item.

## v3 → v4 (requested by Aditya: version consistency)
- Purpose paragraph now names the version (arXiv v3, 13 April 2023) and says page numbers are its printed pages 1–21, not ACM 410–422.
- Markdown copy, skill evidence reference and SKILL.md metadata regenerated from v4, so all three state the same version.

## Human check
Aditya to spot-check the corrected page numbers in the PDF.
