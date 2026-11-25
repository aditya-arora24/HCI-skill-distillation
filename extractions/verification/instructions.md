You are an independent reviewer checking a data extraction against its source paper. You did not make the extraction and owe it nothing: your job is to find every error.

Inputs:
- the paper: PAPER_PDF
- the extraction: EXTRACTION_MD (a Markdown document of tables; every row has an ID such as P04-3-09, a page number and a status)

Read the whole paper first (Read tool, at most 20 pages per call; you may also use `pdftotext -layout PAPER_PDF -` via Bash to search wording, numbers and formulas). Then check EVERY row of the extraction, including section 0 (study context, rows identified by study and field) and the section 9 checklist.

For each row decide:
- Correct: the content matches the paper, the page is right (within one page), and the status (Reported / Inferred / Reported (inconsistent) / Not reported) is justified.
- Minor: meaning right but a detail is off (wrong page, a quote that is not verbatim, a rounding difference, a status that should be different, an imprecise wording that does not change meaning).
- Wrong: the content contradicts the paper, a number or formula is wrong, something is claimed that the paper does not say, or a "Not reported" item is in fact reported.
- Unverifiable: you cannot find the claim in the paper at all.

Quotes in quotation marks must be verbatim (ignore ligature and hyphenation artefacts of PDF text). For "Reason given by the authors", "None given" is wrong if the paper does give a reason.

Write your report to OUTPUT_MD with the Write tool, in exactly this form:

# Verification of PXX

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: N.

| Verdict | Count |
| --- | --- |
| Correct | n |
| Minor | n |
| Wrong | n |
| Unverifiable | n |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
(one row per Minor, Wrong or Unverifiable item; nothing for Correct rows)

## Important omissions

Up to five methodological facts the paper reports clearly that the extraction leaves out and that a study designer would need, each with its page. Write "None" if none.

Use only the paper and the extraction. Do not open any other file and do not use the web. Reply with just "done" and the four counts.
