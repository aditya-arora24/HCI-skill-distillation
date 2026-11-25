# First-pass check of the eight extractions

Date: 24 November 2026. Automatic checks by Claude on the raw outputs in `raw/`. This is not the full verification: every row still needs checking against its PDF before `PXX.md` is final.

## How the extractions were made

One fresh Claude helper per paper, given only the PDF and `prompts/PXX_prompt.md` (same prompt for all eight). No access to the rest of the repository, the web, or the holdout papers. Run on 24 November 2026, in parallel.

## Structure

| Paper | Sections | Rows (1–9) | Checklist items | "unsure" | Inconsistent | Inferred | Page numbers used |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P01 | 10/10 | 112 | 17/17 | 2 | 3 | 4 | Printed 1–21 |
| P02 | 10/10 | 110 | 17/17 | 7 | 1 | 6 | PDF 1–11; two experiments kept separate |
| P03 | 10/10 | 124 | 17/17 | 4 | 0 | 10 | Printed 188:N |
| P04 | 10/10 | 133 | 17/17 | 6 | 2 | 11 | PDF 1–16; pilot, accuracy pilots and final study separate |
| P05 | 10/10 | 104 | 17/17 | 7 | 1 | 11 | Printed 129:N; Study 1 only, as the supervisors asked |
| P06 | 10/10 | 114 | 17/17 | 0 | 1 | 9 | PDF 1–15 |
| P07 | 10/10 | 108 | 17/17 | 3 | 2 | 6 | PDF 1–18 |
| P08 | 10/10 | 109 | 17/17 | 0 | 1 | 9 | PDF 1–23; main study and pilot work separate |

## Quotation check

Every phrase in quotation marks (12 characters or longer, 294 in total) was searched for in the PDF's text layer. Phrases not found were checked by hand. Most were formulas (written differently from the PDF's maths layout), interface text inside figures (not in the text layer), or ligatures lost in text extraction ("afect" for "affect").

Real problems found:

1. **P04-3-09**: quotes "random assignment to one of our study conditions"; the paper says it "randomly assigned participants to one of our study conditions" (p. 5). Same meaning, not verbatim. The row also says the paper uses "between-subjects" for the pilot; the word does not appear in the text layer. Check both.
2. **P08-5-10**: the satisfaction item "I am satisfied with the AI model's assistance and the decision-making process." was not found in the text layer. It may be in a figure or table image; if not, it is invented. Check.

## Rows to check first

- All rows marked "(unsure)" (29 in total; search for "unsure").
- All rows marked Reported (inconsistent) (11) and Inferred (66).
- The two quotation problems above.
- P01 was compared with the check-in 1 evidence record (`P01_prompt-test.md`).

## Token use

Recorded in `cost/extraction_usage.json`. Each helper used 94,000–156,000 tokens (mean about 116,000), while the papers' text is only about 16,000–33,000 tokens. Most of the difference comes from reading the PDF as page images rather than plain text. This matters for the PDF vs HTML comparison.
