# Does the input format change extraction cost and accuracy?

Experiment run 24 November 2026. Same extraction prompt and model (Claude Opus 5.5), same paper, four input formats. Each extraction by a fresh helper that saw only the paper file and the prompt; each checked row by row against the PDF by a separate fresh reviewer, as in the main verification.

## Formats

| Format | How it was made | Page numbers kept? |
| --- | --- | --- |
| PDF | The PDF itself; the model reads each page as an image plus text | Yes |
| Plain text | `pdftotext -layout`, with a marker at each page break | Yes |
| Markdown from PDF | `pymupdf4llm` (keeps headings and tables; OCR on figure pages), with page markers | Yes |
| arXiv HTML to Markdown | The ar5iv HTML version, article body only, maths kept as LaTeX, converted with pandoc | No (sections only) |

Papers: P01 (Schemmer et al. 2023, 21 pages) and P02 (Zhang et al. 2020, 11 pages). Both have an arXiv HTML version and an earlier independent check of the PDF run.

## Results

| Paper | Format | Input tokens (est.) | Output tokens (est.) | Cost of one direct API call (est.) | Rows | Correct | Minor | Wrong |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| P01 | PDF | 54,500 | 8,100 | $0.38 | 118 | 113 | 5 | 0 |
| P01 | Plain text | 24,700 | 6,600 | $0.23 | 102 | 101 | 1 | 0 |
| P01 | Markdown from PDF | 22,600 | 7,200 | $0.23 | 108 | 104 | 4 | 0 |
| P01 | arXiv HTML | 23,200 | 7,500 | $0.24 | 106 | 100 | 6 | 0 |
| P02 | PDF | 35,500 | 8,200 | $0.31 | 122 | 122 | 0 | 0 |
| P02 | Plain text | 26,700 | 7,100 | $0.25 | 110 | 107 | 3 | 0 |
| P02 | Markdown from PDF | 18,600 | 7,500 | $0.22 | 119 | 113 | 6 | 0 |
| P02 | arXiv HTML | 18,800 | 7,400 | $0.22 | 109 | 103 | 5 | 1 |

How the estimates were made: text tokens = characters / 4; PDF input = the PDF's text plus an assumed 1,600 tokens per page image; prompt about 2,100 tokens; prices $4 per million input and $20 per million output tokens.

What the helpers actually used, in total tokens: P01 PDF 138,000, the three text formats 103,000–104,000; P02 PDF 94,000, text formats 96,000–98,000. These totals include about 55,000 tokens of fixed overhead per helper (its own instructions and tools; a helper with almost no input used 58,000–60,000), which a direct API call would not have.

## Findings

1. **Text instead of PDF cuts input tokens by about half** (P01: 54,500 to 22,600; P02: 35,500 to 18,600 with Markdown). The saving grows with page count, because each PDF page also costs an image.
2. **The saving in total cost is smaller, 27–39%,** because the output (the extraction itself, 7,000–8,000 tokens at five times the input price) becomes the larger part of the bill once the input is text. Per paper, a direct call costs about $0.22–0.24 from Markdown against $0.31–0.38 from PDF.
3. **Accuracy holds.** No format produced more than one wrong row. The one wrong row (P02, HTML) was a "None given" where the paper does give a reason, the same kind of slip seen in the PDF runs.
4. **Detail is the same in every format.** Three runs per format on P01, scored blind against 42 key facts, found 38.2–38.8 facts per format; the gap between formats is smaller than the variation between runs (see Repeat runs below). The PDF's extra rows in the first comparison were chance. Information shown only in figures is still a risk for text formats.
5. **Plain text with layout wastes tokens** on spacing in two-column papers (P02's plain text was 98,000 characters against 66,000 as Markdown).
6. **HTML is not the best option here.** It is no cheaper than Markdown made from the PDF, it loses page numbers (so citations point to sections), and only papers on arXiv or recent ACM papers have it.
7. **Agent overhead matters more than format.** Running each extraction as a separate agent adds about 55,000 tokens before the paper is read. Direct API calls, or batching several papers per call, would save more than switching format.

## Repeat runs: does PDF really give more detail?

The first comparison had one run per format, and the PDF run had the most rows. To test this, P01 was extracted two more times in each format (12 runs in total, 3 per format). Detail was then measured by content, not row count: a list of 42 key facts was taken from Aditya's check-in 1 evidence record (`extractions/format-test/scoring/keyfacts.md`), and a separate scorer checked each extraction for each fact (Yes = 1, Partial = 0.5, No = 0). The 12 extractions were relabelled X01–X12 in a random order, so the scorers did not know which format they were scoring (key in `extractions/format-test/scoring/key.json`).

| Format | Rows (runs 1, 2, 3) | Key facts found, of 42 (runs 1, 2, 3) | Mean |
| --- | --- | --- | --- |
| PDF | 118, 106, 110 | 39.5, 39.0, 38.0 | 38.8 |
| Plain text | 102, 104, 106 | 37.5, 38.5, 39.0 | 38.3 |
| Markdown from PDF | 108, 104, 130 | 38.5, 36.5, 39.5 | 38.2 |
| arXiv HTML | 106, 102, 92 | 37.5, 38.0, 39.0 | 38.2 |

**Result: no real difference.** All four formats find about 38 of the 42 facts. The spread between runs of the same format (up to 3 facts, and 92 to 130 rows) is larger than the gap between formats (0.7 facts). The PDF's extra rows in the first comparison were run-to-run variation.

**What every run missed** says more about the prompt than about the format. Three facts were missed by all 12 runs:

- K29, that Table 3's values look like per-task means rather than the sum Eq. 5 defines: Aditya's own inference, which an extraction told to record only what the paper says is not expected to make.
- K31, that the paper does not say how to handle a participant with no eligible trials for RAIR or RSR: a gap only a reader who thinks about computing the measure would notice. The fixed checklist does not ask about it.
- K41, that complementary team performance needs instances where the AI beats the human and others where the human beats the AI (p. 17): a real omission of the extraction prompt.

A fourth (how RAIR and RSR were aggregated across participants) was missed by 7 of 12 runs, in every format.

So the input format does not limit what is extracted; the extraction form does. Adding prompts for "how would you compute each measure, and what could make it undefined?" and "what conditions does the paper say are needed for the effect?" would catch K31 and K41 in future runs.

Limitations: one paper; key facts come from one person's evidence record; one scorer per extraction. The extra 8 runs were scored for coverage only, not re-verified for accuracy (the first runs of each format had 0 wrong rows).

## Recommendation

Convert each PDF to Markdown with page markers (for example with `pymupdf4llm`) and send it in a direct API call, not through an agent. Keep the PDF for checking figures, since text conversion can miss values shown only in figures (one of the main-run errors, in P03, was a number read from a figure label). Estimated extraction cost: about $0.22–0.24 per paper at list prices, about half that with the batch API.

## Limitations

Two papers; cost figures from one run per format (detail tested with three runs on P01); token counts for the direct-call estimate are approximations (characters / 4, and an assumed image cost per PDF page); the helper totals are real but include overhead.

## Files

`papers/formats/` (the converted text, Markdown and HTML-Markdown files), `extractions/format-test/` (the six extractions and their verification reports).
